"""Ma hoa lai app_lite.py thanh encrypted.txt de upload len GitHub."""
import base64
import hashlib
import os
import sys
from cryptography.hazmat.primitives.ciphers.aead import AESGCM

PASSWORD = b"BoxAnswer2026"
SALT = b"salt1234567890ab"


def main():
    src = sys.argv[1] if len(sys.argv) > 1 else "app_lite.py"
    dst = sys.argv[2] if len(sys.argv) > 2 else "encrypted.txt"
    key = hashlib.pbkdf2_hmac("sha256", PASSWORD, SALT, 200000, dklen=32)
    nonce = os.urandom(12)
    with open(src, "rb") as f:
        pt = f.read()
    ct = AESGCM(key).encrypt(nonce, pt, None)
    with open(dst, "wb") as f:
        f.write(base64.b64encode(nonce + ct))
    print(f"Encrypted {src} -> {dst} ({len(pt)} bytes)")


if __name__ == "__main__":
    main()
