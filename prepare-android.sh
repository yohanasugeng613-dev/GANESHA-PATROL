#!/usr/bin/env bash
set -e
M=android/app/src/main/AndroidManifest.xml
# Izin kamera (scan QR, foto tamu) dan lokasi (GPS); layar potret
sed -i 's#<application#<uses-permission android:name="android.permission.CAMERA"/>\n    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>\n    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>\n    <uses-feature android:name="android.hardware.camera" android:required="false"/>\n    <application#' $M
sed -i 's#<activity#<activity android:screenOrientation="portrait"#' $M
# Ikon launcher dari logo
RES=android/app/src/main/res
rm -rf $RES/mipmap-anydpi-v26
for d in mdpi:48 hdpi:72 xhdpi:96 xxhdpi:144 xxxhdpi:192; do
  n=${d%%:*}; s=${d##*:}; mkdir -p $RES/mipmap-$n
  convert icon-512.png -resize ${s}x${s} $RES/mipmap-$n/ic_launcher.png
  cp $RES/mipmap-$n/ic_launcher.png $RES/mipmap-$n/ic_launcher_round.png
  cp $RES/mipmap-$n/ic_launcher.png $RES/mipmap-$n/ic_launcher_foreground.png
done
