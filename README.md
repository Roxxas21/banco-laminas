# Turf Key System
Starter monorepo: ESP32-S3 firmware, Flutter Android app, Windows administrator and JSON catalog.

Scope: BLE identification/diagnostics and catalog metadata management. No key-reading, decoding or duplication parameters are included.

Prerequisites: VS Code, Git, Python 3.11+, PlatformIO extension, Flutter SDK and Android SDK.

Windows admin:
```powershell
cd admin/turf_key_admin
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
python main.py
```

Firmware: open `firmware/esp32-s3` in VS Code with PlatformIO.
Android: `cd mobile/turf_key_app`, then `flutter pub get` and `flutter run`.
