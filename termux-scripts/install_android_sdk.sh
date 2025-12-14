#!/usr/bin/env bash
set -e

ANDROID_SDK_ROOT="/opt/android-sdk"

echo "إعداد Android SDK في $ANDROID_SDK_ROOT"

sudo mkdir -p "$ANDROID_SDK_ROOT/cmdline-tools"
sudo chown -R \( (whoami): \)(whoami) "$ANDROID_SDK_ROOT"

cd /tmp

# تحميل أحدث commandline-tools (رابط ثابت ويعمل في 2025 - تحقق من developer.android.com إذا تغير)
wget -q --show-progress https://dl.google.com/android/repository/commandlinetools-linux-10406996_latest.zip -O cmdline-tools.zip

unzip -q cmdline-tools.zip
mv cmdline-tools "$ANDROID_SDK_ROOT/cmdline-tools/latest"
rm cmdline-tools.zip

# إعداد PATH مؤقتًا
export PATH="$PATH:$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$ANDROID_SDK_ROOT/platform-tools"

# قبول التراخيص
yes | "$ANDROID_SDK_ROOT/cmdline-tools/latest/bin/sdkmanager" --sdk_root="$ANDROID_SDK_ROOT" --licenses

# تثبيت الحزم الأساسية (أحدث: API 35 لـ Android 15، مطلوب لـ Google Play 2025)
"$ANDROID_SDK_ROOT/cmdline-tools/latest/bin/sdkmanager" --sdk_root="$ANDROID_SDK_ROOT" \
  "platform-tools" \
  "platforms;android-35" \
  "build-tools;35.0.0"

# جعل PATH دائم
echo 'export ANDROID_SDK_ROOT="/opt/android-sdk"' >> ~/.bashrc
echo 'export PATH="$PATH:$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$ANDROID_SDK_ROOT/platform-tools"' >> ~/.bashrc

echo "تم الإعداد! شغل: source ~/.bashrc"
echo "ثم تحقق: sdkmanager --list | grep installed"
