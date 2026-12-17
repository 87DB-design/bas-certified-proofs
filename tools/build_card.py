#!/usr/bin/env python3
"""Build signed QR verification card + manifest for Lean proof files.
Payload per QR: plain Lean text + sha256 footer + ed25519 footer (readable when scanned).
Deps: segno, pillow. Signing: tools/ed25519_pure.py (stdlib only).
"""
import argparse, hashlib, json, math, os, re, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
import ed25519_pure as ed

def strip_footers(text):
    lines = text.replace("\r\n", "\n").rstrip("\n").split("\n")
    while lines and (lines[-1].startswith("-- ed25519:") or lines[-1].startswith("-- sha256 of the lines above:")):
        lines.pop()
    return "\n".join(lines) + "\n"

def get_or_create_seed(prefix: Path) -> bytes:
    priv = prefix.with_suffix(".priv"); pub = prefix.with_suffix(".pub")
    if not priv.exists():
        seed = os.urandom(32)
        priv.write_text(seed.hex() + "\n"); os.chmod(priv, 0o600)
        pub.write_text(ed.keypair_from_seed(seed)[1].hex() + "\n")
        print(f"Generated keypair {priv} / {pub}")
        return seed
    return bytes.fromhex(priv.read_text().strip())

def canonical(obj): return json.dumps(obj, sort_keys=True, separators=(",", ":")).encode()

def build(proof_dirs, card_out, manifest_out, key_prefix):
    import segno
    from PIL import Image, ImageDraw
    seed = get_or_create_seed(key_prefix)
    _, pk = ed.keypair_from_seed(seed)
    files = []
    for d in proof_dirs: files += sorted(Path(d).glob("*.lean"))
    entries, tiles = [], []
    for f in files:
        body = strip_footers(f.read_text())
        digest = hashlib.sha256(body.encode()).hexdigest()
        sig = ed.sign(seed, body.encode()).hex()
        payload = f"{body}-- sha256 of the lines above: {digest}\n-- ed25519: {sig}\n"
        theorems = re.findall(r"^theorem\s+([A-Za-z0-9_']+)", body, re.M)
        entries.append({"file": str(f), "theorems": theorems, "sha256": digest, "ed25519": sig})
        qr = segno.make(payload, error="m")
        tmp = Path(f"/tmp/qr_{f.parent.name}_{f.stem}.png")
        qr.save(str(tmp), scale=6, border=2)
        tiles.append((f"{f.parent.name}/{f.name} {digest[:12]}", Image.open(tmp).convert("RGB")))
    root_sig = ed.sign(seed, canonical({"levels": entries})).hex()
    manifest = {"project": "Bean Applied Sciences R&D -- bas-certified-proofs",
                "public_key_ed25519": pk.hex(), "levels": entries,
                "manifest_ed25519": root_sig}
    Path(manifest_out).write_text(json.dumps(manifest, indent=2) + "\n")
    cols = 3; rows = math.ceil(len(tiles) / cols)
    tw = max(t[1].width for t in tiles) + 20; th = max(t[1].height for t in tiles) + 40
    canvas = Image.new("RGB", (cols * tw + 20, rows * th + 60), "white")
    draw = ImageDraw.Draw(canvas)
    draw.text((20, 20), f"Bean Applied Sciences R&D | root sig {root_sig[:24]}...", fill="black")
    for i, (label, img) in enumerate(tiles):
        r, c = divmod(i, cols); x, y = 20 + c * tw, 60 + r * th
        canvas.paste(img, (x, y)); draw.text((x, y + img.height + 8), label, fill="black")
    canvas.save(card_out)
    print(f"Signed {len(tiles)} modules -> {manifest_out}, {card_out}")
    return manifest

def verify(manifest_path):
    data = json.loads(Path(manifest_path).read_text())
    pk = bytes.fromhex(data["public_key_ed25519"])
    ok = ed.verify(pk, canonical({"levels": data["levels"]}), bytes.fromhex(data["manifest_ed25519"]))
    print(f"Root manifest signature: {'VERIFIED' if ok else 'INVALID'}")
    if not ok: raise SystemExit(1)
    for e in data["levels"]:
        body = strip_footers(Path(e["file"]).read_text())
        h = hashlib.sha256(body.encode()).hexdigest() == e["sha256"]
        s = ed.verify(pk, body.encode(), bytes.fromhex(e["ed25519"]))
        print(f"  {e['file']}: sha256={'OK' if h else 'FAIL'} ed25519={'OK' if s else 'FAIL'}")
        if not (h and s): raise SystemExit(1)

if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--dirs", nargs="+", default=["PadicProofs", "LatticeProofs", "ZkProofs", "QuantumProofs", "VerifiedKernels"])
    p.add_argument("--card", default="verification_card.png")
    p.add_argument("--manifest", default="manifest.json")
    p.add_argument("--key-prefix", type=Path, default=Path("bas_rd"))
    p.add_argument("--verify", action="store_true")
    a = p.parse_args()
    if a.verify: verify(a.manifest)
    else: build(a.dirs, a.card, a.manifest, a.key_prefix)
