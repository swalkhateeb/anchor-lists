#!/bin/sh
# Signs lists-v1.json into lists-v1.txt, the file the app downloads.
# Usage: sh sign.sh path/to/anchor-lists-private.pem
set -e
sig=$(openssl dgst -sha256 -sign "$1" lists-v1.json | openssl base64 -A)
{ printf '%s\n' "$sig"; cat lists-v1.json; } > lists-v1.txt
