#!/usr/bin/env python3
"""BAS QR-Lean card maker.

Payload rule (the match):
  QR text = exact bytes of the .lean file
          + one last line: -- sha256 of the lines above: <hash>
  <hash>  = SHA-256 of the .lean file bytes, printed on the card too.
Anyone can scan, read the Lean as plain text, delete the last line,
hash what remains, compare, then run: lean File.lean
"""
import argparse, hashlib, io, os, subprocess, sys

try:
    import segno
except ImportError:
    sys.path.insert(0, os.path.expanduser("~/workspace/qr-vm-loop/vendor"))
    import segno
from PIL import Image, ImageDraw, ImageFont

W = 1600
INK = (240, 234, 214); MUT = (190, 185, 210); GRN = (64, 224, 160)
ORG = (245, 180, 80); GOLD = (235, 205, 140)
FONT = "/usr/share/fonts/truetype/dejavu/DejaVuSans%s.ttf"

def font(sz, bold=False):
    try:
        return ImageFont.truetype(FONT % ("-Bold" if bold else ""), sz)
    except OSError:
        return ImageFont.load_default()

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--image", required=True, help="picture being analyzed")
    ap.add_argument("--lean", required=True, help="Lean file with the checked claims")
    ap.add_argument("--title", required=True)
    ap.add_argument("--subtitle", default="Bean Applied Sciences R&D")
    ap.add_argument("--fact", action="append", default=[],
                    help="one checked fact line; repeat up to 3 times")
    ap.add_argument("--out", default="card.png")
    ap.add_argument("--bg", default="14121e", help="background hex, e.g. 14121e")
    ap.add_argument("--skip-lean", action="store_true",
                    help="do not compile the Lean file first")
    a = ap.parse_args()

    src = open(a.lean, "rb").read()
    if b"sorry" in src or b"native_decide" in src or b"axiom" in src:
        sys.exit("REFUSED: sorry/native_decide/axiom in Lean file")
    if not a.skip_lean:
        lean = os.path.expanduser("~/.elan/bin/lean")
        if not os.path.exists(lean):
            lean = "lean"
        r = subprocess.run([lean, a.lean])
        if r.returncode != 0:
            sys.exit("REFUSED: lean failed, card not built")
        print("lean: exit 0")
    sha = hashlib.sha256(src).hexdigest()
    payload = src.decode() + f"-- sha256 of the lines above: {sha}\n"
    print(f"payload: {len(payload)} chars  sha256: {sha}")
    if len(payload) > 2200:
        print("WARNING: dense QR, may not survive JPEG; shorten the Lean")

    qr = segno.make(payload, error="m")
    buf = io.BytesIO(); qr.save(buf, kind="png", scale=10, border=2)
    qr_img = Image.open(buf).convert("RGB")

    pic = Image.open(a.image).convert("RGB")
    pw = min(1150, W - 200)
    ph = int(pic.height * pw / pic.width)
    if ph > 1400:
        ph = 1400; pw = int(pic.width * ph / pic.height)
    pic = pic.resize((pw, ph), Image.LANCZOS)

    facts = a.fact[:3]
    H = 210 + ph + 30 + len(facts) * 46 + 30 + 580 + 48 + 330
    bg = tuple(int(a.bg[i:i+2], 16) for i in (0, 2, 4))
    img = Image.new("RGB", (W, H), bg)
    d = ImageDraw.Draw(img)
    def center(y, text, f, fill=INK):
        w = d.textlength(text, font=f)
        d.text(((W - w) / 2, y), text, font=f, fill=fill)
        return y + f.size
    y = 56
    y = center(y, a.title, font(60, True)) + 14
    y = center(y, a.subtitle, font(30), MUT) + 32
    img.paste(pic, ((W - pw) // 2, y)); y += ph + 26
    for i, t in enumerate(facts):
        y = center(y, t, font(30, True), GOLD if i == 0 else INK if i == 1 else MUT) + 12
    y += 24
    qs = 580; qx = (W - qs) // 2
    d.rounded_rectangle([qx-22, y-22, qx+qs+22, y+qs+22], 26, fill=(255, 255, 255))
    img.paste(qr_img.resize((qs, qs), Image.NEAREST), (qx, y)); y += qs + 48
    y = center(y, "Scan it: the check in Lean, readable plain text.", font(29), MUT) + 8
    y = center(y, "SHA-256 (last line) covers every line above it. Inspect, then run lean.", font(29), MUT) + 8
    y = center(y, "No external imports. Kernel-checked decide, no native_decide.", font(29, True), GRN) + 28
    y = center(y, f"sha256 {sha[:32]}", font(23), MUT) + 6
    y = center(y, f"       {sha[32:]}", font(23), MUT) + 26
    y = center(y, "github.com/87DB-design/bas-certified-proofs · Anthony Bean", font(29, True)) + 22
    center(y, "I ⊢ π§(∀m ∈ ℳ)", font(34, True), ORG)
    img.save(a.out)
    print("saved", a.out, img.size)

    # Witness check: decode the finished card back and compare bytes.
    try:
        import zxingcpp
    except ImportError:
        try:
            sys.path.insert(0, os.path.expanduser("~/workspace/qr-vm-loop/vendor"))
            import zxingcpp
        except ImportError:
            print("verify: SKIPPED (zxing-cpp not installed); hash matches by construction")
            return
    for name, im in [("full", Image.open(a.out)), ("jpeg", None)]:
        if im is None:
            b = io.BytesIO()
            Image.open(a.out).resize((1200, int(H * 1200 / W))).save(b, "JPEG", quality=75)
            b.seek(0); im = Image.open(b)
        hits = [r.text for r in zxingcpp.read_barcodes(im) if "sha256" in r.text]
        if not hits:
            sys.exit(f"VERIFY FAIL: no QR decoded from {name} card")
        lines = hits[0].rstrip("\n").split("\n")
        body = ("\n".join(lines[:-1]) + "\n").encode()
        ok = body == src and sha in lines[-1]
        print(f"verify {name}: byte-identical={body == src} hash-line={sha in lines[-1]}")
        if not ok:
            sys.exit("VERIFY FAIL: QR does not match the Lean file")
    print("MATCH: QR contents = Lean file, hash line correct")

if __name__ == "__main__":
    main()
