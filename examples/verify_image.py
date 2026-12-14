"""Independent reference utility: verify a migration image before upload."""
import argparse
import hashlib
import hmac
from pathlib import Path

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("image", type=Path)
    parser.add_argument("--expected", help="Expected SHA-256 digest")
    args = parser.parse_args()
    if args.expected and (len(args.expected) != 64 or any(c not in "0123456789abcdefABCDEF" for c in args.expected)):
        parser.error("Expected digest must contain 64 hexadecimal characters")
    digest = hashlib.sha256()
    with args.image.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    actual = digest.hexdigest()
    print(actual)
    if args.expected and not hmac.compare_digest(actual, args.expected.lower()):
        raise SystemExit("Checksum mismatch")

if __name__ == "__main__":
    main()
