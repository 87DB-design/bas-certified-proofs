# Bean Applied Sciences R&D — Certified Proofs

Author: Anthony Bean / Bean Applied Sciences R&D. License: MIT (see LICENSE).

Lean 4 proofs, zero imports, kernel `decide` / core tactics. Every file
compiles standalone with Lean 4.36:

    lean PadicProofs/Lv1.lean
    make lean        # compile every .lean file
    make test        # Python tool tests (needs: pip install -r requirements.txt)

## Scope — exact

Concrete verified statements only. A level is added when its proofs compile,
not before. No label-only theorems: a file named for a topic contains
statements about that topic's actual parameters/objects, at concrete scope.
These are parameter checks, lifts, bounds arithmetic, and small general
kernel lemmas — not proofs of the named theories (no Fargues–Fontaine,
p-adic Langlands, Iwasawa main conjecture, SNARK soundness, etc.).

Current: 31 Lean files, 99 theorems, all compiling zero-import.

- PadicProofs Lv1–Lv5: sqrt(2) in Z_7 three keys + lifts to 7^16, conjugate,
  i in Z_5, Teichmüller lift, corrected Witt carry (=1, scaffold draft said 6),
  squares mod 7, irregular prime 37 (Bernoulli B_32 numerator), Frobenius /
  Lubin–Tate polynomial mod 7.
- LatticeProofs Lv1–Lv6: Kyber/Dilithium moduli, corrected Kyber root
  (17^128 = -1 mod 3329), SIS/Ring-LWE/ML-DSA arithmetic, Falcon modulus +
  corrected root (49^512 = -1 mod 12289; draft's 11^12 claim was false),
  module ranks, CKKS/gadget arithmetic, hybrid X25519+ML-KEM-768 lengths.
- ZkProofs Lv1–Lv3: BabyBear/Goldilocks parameters, Plonkish degree and
  Schwartz–Zippel arithmetic, BLS12-381/KZG size arithmetic, difference of
  squares over Nat.
- QuantumProofs Lv1–Lv2: Steane [[7,1,3]] dimensions/distance, CHSH bound
  arithmetic.
- VerifiedKernels: transversality T(w) exact counts (|GL(2,3)|=48,
  |Stab_T|=16, |Stab_L|=48; T-preservers are orthogonal similitudes),
  wave energy/dispersion examples, Kyber NTT butterfly bounds + Steane
  syndrome injectivity (general).
- Cards: the exact Lean sources carried in the QR codes of thirteen
  checked infographic cards (Curve37a1, Carrier001, FRACTRAN cryptids and
  dictionary, ShtukaGlider honest-scope, EinsteinTile/Spectre, WrapDrive
  1.0472=pi/3, SecretPattern, GodelNumbering, ArchiveKey, TheLeader,
  MusicalDna). Each card's QR holds its file as readable plain text plus a
  final SHA-256 line covering the lines above; scan, delete the last line,
  rehash, compare, then run lean. Card scope is stated on each card:
  identified theorems are not reproved, lore is labeled lore, and TheLeader
  arithmetic is from the printed platform card, not verified onchain.

## Tools

- `tools/build_card.py` — signs each Lean file (SHA-256 + Ed25519 footer,
  readable plain text in the QR), builds a QR card PNG and `manifest.json`
  with a root signature. `--verify` re-checks hash + signature per file.
- `tools/ed25519_pure.py` — pure-Python RFC 8032 Ed25519 (stdlib only,
  slow; manifest signing only). Tested against RFC 8032 test vector 1.
- `tools/make_card.py` — builds a QR-Lean card from a picture and a .lean
  file: compiles the Lean first and refuses on failure or on
  sorry/native_decide/axiom, embeds the exact source plus its SHA-256 line
  in the QR, and decodes the finished card back to verify the match.
- `tools/test_tools.py` — end-to-end: RFC vector, build, verify, tamper
  detection, QR decode round-trip (if zxingcpp installed).

Private keys (`*.priv`) are gitignored and must never be committed.

## Deliberately omitted

- Mathlib-dependent general theorems (Hensel existence in Z_[7], Eisenstein
  irreducibility, cyclotomic irreducibility): real statements, but they need
  Mathlib; not included until that dependency is adopted and builds here.
- Padic Lv6 / ZK Lv4–Lv6 label levels from the scaffold draft: their
  statements were trivial arithmetic wearing theory names.
- Rust verifier, PQ vault/signer (ML-KEM/ML-DSA), in-toto adapter: design
  sketch only; no tested implementation yet.

## Related Bean Applied Sciences R&D repositories

- [r3XOF](https://github.com/87DB-design/r3XOF) — balanced-ternary hash; GF(27) S-box formalized in Lean (`lean/`)
- [bt-alu](https://github.com/87DB-design/bt-alu) — balanced-ternary ALU, Lean formalization
- [TW-Rx_4_SOL](https://github.com/87DB-design/TW-Rx_4_SOL) — QEF-GCPED specification package

The signing tools in `tools/` certify Lean files from any of these repositories the same way they certify this one.
