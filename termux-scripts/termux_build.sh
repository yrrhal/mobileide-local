#!/usr/bin/env bash
set -e

PROJECT_DIR="$HOME/mobileide-project"  # غيّر المسار إذا لزم
cd "$PROJECT_DIR"

chmod +x ./gradlew
./gradlew clean assembleRelease --no-daemon -Dorg.gradle.jvmargs="-Xmx768m"

APK=$(find app/build/outputs/apk -name "*release*.apk" | head -n1)
cp "$APK" /sdcard/Download/
echo "APK جاهز في Downloads: $(basename "$APK")"
