"""Pure-Python Ed25519 (RFC 8032) sign/verify. Slow; for manifest signing only.
Implemented from the RFC 8032 reference algorithm; tested against RFC test vector 1.
"""
import hashlib

_b = 256
_q = 2**255 - 19
_l = 2**252 + 27742317777372353535851937790883648493
_d = -121665 * pow(121666, _q - 2, _q) % _q
_I = pow(2, (_q - 1) // 4, _q)

def _H(m): return hashlib.sha512(m).digest()
def _expmod(b, e, m):
    return pow(b, e, m)
def _inv(x): return pow(x, _q - 2, _q)
def _xrecover(y):
    xx = (y * y - 1) * _inv(_d * y * y + 1)
    x = pow(xx, (_q + 3) // 8, _q)
    if (x * x - xx) % _q != 0: x = (x * _I) % _q
    if x % 2 != 0: x = _q - x
    return x
_By = 4 * _inv(5) % _q
_Bx = _xrecover(_By)
_B = [_Bx % _q, _By % _q]
def _edwards(P, Q):
    x1, y1 = P; x2, y2 = Q
    denom = _inv(1 + _d * x1 * x2 * y1 * y2)
    x3 = (x1 * y2 + x2 * y1) * denom % _q
    denom2 = _inv(1 - _d * x1 * x2 * y1 * y2)
    y3 = (y1 * y2 + x1 * x2) * denom2 % _q
    return [x3, y3]
def _scalarmult(P, e):
    if e == 0: return [0, 1]
    Q = _scalarmult(P, e // 2)
    Q = _edwards(Q, Q)
    if e & 1: Q = _edwards(Q, P)
    return Q
def _encodeint(y):
    return y.to_bytes(_b // 8, "little")
def _encodepoint(P):
    bits = [(P[1] >> i) & 1 for i in range(_b - 1)] + [P[0] & 1]
    return bytes(sum(bits[i * 8 + j] << j for j in range(8)) for i in range(_b // 8))
def _bit(h, i): return (h[i // 8] >> (i % 8)) & 1
def _publickey(sk):
    h = _H(sk)
    a = 2**(_b - 2) + sum(2**i * _bit(h, i) for i in range(3, _b - 2))
    return _encodepoint(_scalarmult(_B, a))
def _Hint(m):
    h = _H(m)
    return sum(2**i * _bit(h, i) for i in range(2 * _b))
def sign(sk: bytes, msg: bytes) -> bytes:
    """sk: 32-byte seed. Returns 64-byte signature."""
    h = _H(sk)
    a = 2**(_b - 2) + sum(2**i * _bit(h, i) for i in range(3, _b - 2))
    pk = _encodepoint(_scalarmult(_B, a))
    r = _Hint(h[_b // 8:_b // 4] + msg)
    R = _scalarmult(_B, r)
    S = (r + _Hint(_encodepoint(R) + pk + msg) * a) % _l
    return _encodepoint(R) + _encodeint(S)
def _decodeint(s): return int.from_bytes(s, "little")
def _decodepoint(s):
    y = sum(2**i * _bit(s, i) for i in range(_b - 1))
    x = _xrecover(y)
    if x & 1 != _bit(s, _b - 1): x = _q - x
    return [x, y]
def _isoncurve(P):
    x, y = P
    return (-x * x + y * y - 1 - _d * x * x * y * y) % _q == 0
def verify(pk: bytes, msg: bytes, sig: bytes) -> bool:
    if len(sig) != 64 or len(pk) != 32: return False
    R = _decodepoint(sig[:32]); A = _decodepoint(pk)
    S = _decodeint(sig[32:])
    if S >= _l or not _isoncurve(R) or not _isoncurve(A): return False
    h = _Hint(sig[:32] + pk + msg)
    return _scalarmult(_B, S) == _edwards(R, _scalarmult(A, h))
def keypair_from_seed(seed: bytes):
    return seed, _publickey(seed)
