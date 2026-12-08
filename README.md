# EnVaste

EnVaste includes a Flutter application for community members and a responsive
web application for staff. The interfaces follow the supplied EnVaste UI
reference and mostly use sample data. The mobile waste scanner can connect to
the local Python detection API for testing; authentication and other features
are not connected to production services.

## Community mobile app

The Flutter project is in [`mobile/`](./mobile/).

```powershell
cd mobile
flutter pub get
flutter run
```

The app includes separate login and registration screens, followed by the
member home, AI scan demo, scan history, environmental impact, and profile
screens. Each screen is maintained in its own Dart file under `mobile/lib/screens/`.

## Python detection API

The API and its YOLO model are separate from the Flutter project in
[`backend/`](./backend/). From the repository root, run:

```powershell
cd backend
python -m pip install -r requirements.txt
python main.py
```

The API is available at `http://127.0.0.1:8000`; interactive documentation is
at `http://127.0.0.1:8000/docs`.

Leave the API running in that terminal. In another terminal, run the Flutter
app in Chrome on the development computer:

```powershell
cd mobile
flutter pub get
flutter run -d chrome
```

Choose **สแกน** → **เลือกรูปจากอัลบั้ม** → **เริ่มวิเคราะห์ภาพ** to try a
real image with the model. For an Android emulator, the app connects to the
API on the development computer automatically; run `flutter run -d <device>`
to target the emulator.

For a physical phone using the web app, start Flutter's web server so other
devices on the network can open it:

```powershell
cd mobile
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 5000
```

Open `http://<computer-ip>:5000` on the phone, replacing `<computer-ip>` with
the computer's IPv4 address from `ipconfig`. The web app will use that same
computer address for the API automatically. Keep both devices on the same
Wi-Fi network and allow inbound connections to ports 5000 and 8000 through the
computer's firewall if prompted.

For the native Android app on a physical phone, pass the computer's local
network address, for example:

```powershell
flutter run --dart-define=API_BASE_URL=http://192.168.1.10:8000
```

Replace the example IP with the computer's actual local IP. Keep the phone and
computer on the same network. Restart the API with `python main.py` after
updating the code so it listens for connections from the phone. This local
trial API has no authentication and is intended for trusted development
networks only.

## Staff web app

The static web application is in [`staff/`](./staff/). Open `staff/index.html`
in a browser, or serve the repository root locally:

```powershell
python -m http.server 8000
```

Then open `http://localhost:8000/staff/`. The staff interface includes the GIS
overview, AI review queue, fraud alerts, activity and Geofence management,
and system settings. Search, filters, review actions, CSV export, and report
controls are interactive.
