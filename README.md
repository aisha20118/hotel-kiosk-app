# Hotel Self Check-in Kiosk

My final-year project for the BSc Computer Science degree at the University of Central Lancashire (2025). It's a Flutter app for a touch-screen kiosk in a hotel lobby that lets guests check in, pay, get a digital room key and check out without queuing at reception.

## Screenshots

| Start screen | Welcome | Self check-in |
|:---:|:---:|:---:|
| <img src="screenshots/1-splash.png" width="230"> | <img src="screenshots/2-welcome.png" width="230"> | <img src="screenshots/3-check-in.png" width="230"> |
| **Digital room key** | **Check-out** | **Extend your stay** |
| <img src="screenshots/4-room-key.png" width="230"> | <img src="screenshots/5-check-out.png" width="230"> | <img src="screenshots/6-extend-stay.png" width="230"> |

## Project poster

The poster I presented at the end of the project. It covers the problem, the system architecture, the user interface and the development methodology.

<img src="screenshots/poster.png" width="600">

## Features

- **Self check-in**: guests find their booking and confirm their details.
- **Card payments with Stripe**: check-in payments and payments for extra services.
- **Digital room key**: a QR code is generated for the guest's room.
- **Room services and late check-out**: guests add or remove extra services before paying.
- **Self check-out**: a stay summary with the total cost, plus an option to extend the stay.
- **English and German interface**, switchable on the home screen.
- **Built for a kiosk**: full-screen immersive mode, an animated video background, and an inactivity timer that warns the guest and returns to the home screen after a minute, so the next guest never sees someone else's details.
- **Cloud database**: bookings, payments, room keys and stay history are stored in Firebase Cloud Firestore.

## Tech stack

Flutter · Dart · Firebase Cloud Firestore · Stripe (flutter_stripe) · qr_flutter · video_player · flutter_animate · Google Fonts

## Project structure

```
lib/
├── main.dart                 App start-up: Firebase, Stripe, kiosk mode
├── home_page.dart            Start screen and language switch
├── splash_screen.dart
├── screens/                  Check-in, check-out, payment, room key, services
├── Services/                 Stripe and payment logic
├── components/               Reusable video background
├── language/                 English and German translations
└── utils/                    Inactivity timer, language provider
```

## Running it

You need your own Firebase project and a Stripe **test** account.

```bash
flutter pub get
flutterfire configure        # creates your own lib/firebase_options.dart
flutter run --dart-define=STRIPE_PUBLISHABLE_KEY=pk_test_... --dart-define=STRIPE_SECRET_KEY=sk_test_...
```

Add a looping background video at `assets/bgvideo.mp4`. The original is left out of this repository because of its file size.

## Notes and what I'd do next

- For this university prototype, the app creates Stripe PaymentIntents itself. In production that step would move to a small backend, such as a Firebase Cloud Function, so the secret key never ships inside the app.
- Next steps would be booking lookup by scanning a passport or QR code, and connecting to a real hotel property-management system.

API keys and Firebase configuration aren't included in this repository.
