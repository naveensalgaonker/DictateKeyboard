#!/usr/bin/env bash
# Drops the CPU types phones don't use, aligns and signs an APK.
# Usage: sign.sh <unsigned.apk> <signed.apk>    Env: ANDROID_HOME, KEYSTORE, KEYSTORE_PASSWORD
set -euo pipefail

in="$1" out="$2"
tools="$(ls -d "$ANDROID_HOME"/build-tools/*/ | sort -V | tail -1)"

cp "$in" work.apk
trap 'rm -f work.apk' EXIT
# arm64 is every phone of the last years, and the only one on-device translation supports.
zip -q -d work.apk 'lib/x86_64/*' 'lib/armeabi-v7a/*'
"${tools}zipalign" -f -P 16 4 work.apk "$out"
"${tools}apksigner" sign --ks "$KEYSTORE" --ks-type PKCS12 --ks-key-alias dictate \
  --ks-pass env:KEYSTORE_PASSWORD --v4-signing-enabled false "$out"
"${tools}zipalign" -c -P 16 4 "$out"
"${tools}apksigner" verify --print-certs "$out"
