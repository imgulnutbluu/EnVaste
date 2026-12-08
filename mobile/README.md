# EnVaste Mobile

Flutter app for community members. The current UI uses sample data and does not
connect to a backend or provide production authentication. Sign-in and
registration validate input locally and simulate a successful flow. The scan
screen is a UI demo and does not request camera permissions.

Run locally:

```powershell
flutter pub get
flutter run
```

Run the widget tests:

```powershell
flutter test
```

Member screens are separated under `lib/screens/auth/` and
`lib/screens/member/`; shared theme and UI components are under `lib/`.
The Python detection API is maintained separately in [`../backend/`](../backend/).
Follow the repository's [API trial instructions](../README.md#python-detection-api)
to run the model and connect this app.
