#!/usr/bin/env python3
"""End-to-end test: RFC8032 vector, build card+manifest in temp dir, verify, tamper fails."""
import hashlib, json, sys, tempfile
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
import ed25519_pure as ed
import build_card

# RFC 8032 test vector 1
seed = bytes.fromhex("9d61b19deffd5a60ba844af492ec2cc44449c5697b326919703bac031cae7f60")
pk_expected = "d75a980182b10ab7d54bfed3c964073a0ee172f3daa62325af021a68f707511a"
sig_expected = ("e5564300c360ac729086e2cc806e828a84877f1eb8e5d974d873e06522490155"
                "5fb8821590a33bacc61e39701cf9b46bd25bf5f0595bbe24655141438e7a100b")
_, pk = ed.keypair_from_seed(seed)
assert pk.hex() == pk_expected, pk.hex()
sig = ed.sign(seed, b"")
assert sig.hex() == sig_expected, sig.hex()
assert ed.verify(pk, b"", sig)
assert not ed.verify(pk, b"x", sig)
print("RFC8032 vector: PASS")

root = Path(__file__).parent.parent
with tempfile.TemporaryDirectory() as td:
    td = Path(td)
    # copy one small proof dir structure via real dirs, outputs to temp
    import os; os.chdir(root)
    manifest = build_card.build(["PadicProofs"], td / "card.png", td / "manifest.json", td / "bas_rd")
    assert (td / "card.png").stat().st_size > 1000
    build_card.verify(td / "manifest.json")
    # tamper: flip a theorem digit in manifest copy -> root sig must fail
    data = json.loads((td / "manifest.json").read_text())
    data["levels"][0]["sha256"] = "0" * 64
    (td / "bad.json").write_text(json.dumps(data))
    try:
        build_card.verify(td / "bad.json"); raise AssertionError("tamper not detected")
    except SystemExit:
        print("Tamper detection: PASS")
    # QR decode if zxingcpp available
    try:
        import zxingcpp
        from PIL import Image
        import segno
        body = build_card.strip_footers((root / "PadicProofs/Lv1.lean").read_text())
        digest = hashlib.sha256(body.encode()).hexdigest()
        payload = f"{body}-- sha256 of the lines above: {digest}\n"
        segno.make(payload, error="m").save(str(td / "one.png"), scale=8, border=2)
        res = zxingcpp.read_barcodes(Image.open(td / "one.png"))
        assert len(res) == 1 and res[0].text == payload
        print("QR decode round-trip: PASS")
    except ImportError:
        print("QR decode round-trip: SKIPPED (zxingcpp not installed)")
print("ALL TOOL TESTS PASS")
