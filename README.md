# Local Services App

A full-stack mobile application built with Flutter and Firebase that connects users with nearby service providers.

## Features Included
1. **Authentication**: Email/password registration and login with Firebase.
2. **State Management**: Uses `provider` for auth state and GPS tracking.
3. **Map Integration**: Integration with `flutter_map` (OpenStreetMap) to show user GPS location and nearby providers.
4. **Database Models**: Pre-built services targeting Firestore collections (users, providers, services, bookings).
5. **UI Scaffold**: Material Design with a custom Theme, Bottom Navigation Bar, Provider Lists, and Booking pages.

---

## 🚀 Step-by-Step Setup Instructions

### 1. Flutter Requirements
- Ensure you have the Flutter SDK installed on your machine.
- In the project root, run to fetch dependencies:
  ```bash
  flutter pub get
  ```

### 2. Firebase Configuration Guide
You **must** connect this app to your Firebase project before you can run it effectively.

1. **Create Firebase Project**: Go to [Firebase Console](https://console.firebase.google.com/) and create a new project.
2. **Enable Authentication**: Under "Build" > "Authentication", enable the **Email/Password** sign-in provider.
3. **Enable Firestore**: Under "Build" > "Firestore Database", create a database (Start in test mode).
4. **Add Android App to Firebase**:
   - Register a new Android App with the package name: `com.example.localservices`.
   - Download the `google-services.json` file.
   - Place `google-services.json` inside `android/app/`.
5. **(Optional) Add iOS App to Firebase**: Include the `GoogleService-Info.plist` inside `ios/Runner/`.

### 3. Firestore Rules (Example for Production)
```text
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null; // Only authenticated users
    }
  }
}
```

### 4. Running the App in Android Studio
1. Open Android Studio.
2. Click **Open** and select the `LOCAL_SERVICE_APP` directory.
3. Wait for Android Studio to index your project and run `flutter pub get` visually.
4. Open the **Device Manager** and launch an Android Emulator (or connect a physical device via USB/Wi-Fi).
5. Open `lib/main.dart` and hit the **Run 'main.dart'** button (green play icon on the top toolbar).

---

## Dummy Data (Optional Setup)
Since there are no initial providers or services, you can manually add this sample schema to your Firestore via the Firebase Console:

### Collection: `services`
Document ID: Auto-generated
- `name`: "Electrician"
- `iconCode`: "electrical_services"

### Collection: `providers`
Document ID: Auto-generated
- `name`: "John Doe"
- `email`: "john@example.com"
- `profession`: "Electrician"
- `rating`: 4.8
- `lat`: 37.4219983
- `lng`: -122.084

### Collection: `users`
Your app automatically handles users upon registration. Wait to fill this collection via the App's built-in registration flow.
