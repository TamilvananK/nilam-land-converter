#!/usr/bin/env bash
set -euo pipefail

ANDROID_HOME="${ANDROID_HOME:-$HOME/android-sdk}"
BT="$ANDROID_HOME/build-tools/34.0.0"
ANDROID_JAR="$ANDROID_HOME/platforms/android-34/android.jar"
ROOT="$(pwd)"
BUILD="$ROOT/build"

rm -rf "$BUILD"
mkdir -p "$BUILD/gen" "$BUILD/classes" "$BUILD/dex"

"$BT/aapt2" compile --dir "$ROOT/res" -o "$BUILD/compiled_res.zip"
"$BT/aapt2" link -o "$BUILD/base.apk" -I "$ANDROID_JAR"   --manifest "$ROOT/AndroidManifest.xml"   --java "$BUILD/gen"   -A "$ROOT/assets"   "$BUILD/compiled_res.zip"

javac --release 11 -cp "$ANDROID_JAR" -d "$BUILD/classes"   "$ROOT/src/com/nilam/landconverter/MainActivity.java"   "$BUILD/gen/com/nilam/landconverter/R.java"

"$BT/d8" --min-api 24 --lib "$ANDROID_JAR" --output "$BUILD/dex"   $(find "$BUILD/classes" -name "*.class")

(cd "$BUILD/dex" && zip -q -u "$BUILD/base.apk" classes.dex)
"$BT/zipalign" -f -p 4 "$BUILD/base.apk" "$BUILD/aligned.apk"

KS="$BUILD/debug.jks"
keytool -genkeypair -keystore "$KS" -alias nilamkey   -keyalg RSA -keysize 2048 -validity 10000   -storepass android -keypass android   -dname "CN=Nilam Land Converter, O=Tamilvanank, L=Chennai, ST=Tamil Nadu, C=IN" >/dev/null 2>&1

"$BT/apksigner" sign --ks "$KS" --ks-key-alias nilamkey   --ks-pass pass:android --key-pass pass:android   --out "$BUILD/NilamLandConverter.apk" "$BUILD/aligned.apk"

echo "Built: $BUILD/NilamLandConverter.apk"
