# Janseva Connect

**One app to discover, check and apply for government schemes, in English and Kannada.**

Many citizens miss the benefits meant for them because schemes are spread across many websites, mostly in English, with confusing eligibility rules. Janseva Connect brings central and state schemes into one simple Flutter app. Users search, check their eligibility, read the documents and steps needed, and then apply on the official website.

**Live demo:** https://janseva-connect.web.app
**Demo video:** _add your link here_

> The scheme details in this project are sample data for learning and demonstration. Always confirm details on the official website before applying.

## Features

- **Login and sign-up** with Firebase Authentication (email and password)
- **Search and categories**: farmers, students, women, health, housing and jobs
- **Voice search** in English and Kannada
- **State-wise schemes**: central schemes plus the schemes of the state the user picks (Karnataka included)
- **Eligibility checker**: answer a few questions, including state-specific ones, to see matching schemes
- **Helper chatbot**: ask in plain words ("loan to start a business", "how to apply for PM-KISAN") and get schemes, steps and documents
- **Saved schemes** stored per user in the cloud
- **Share a scheme** through WhatsApp or copy the text
- **Closing-soon badges** for schemes with a last date
- **English and Kannada** for the whole app and for scheme content
- **Dark mode**
- **Admin panel** to add, edit and delete schemes (and their Kannada text) without redeploying the app

## Tech stack

| Area | Technology |
|------|------------|
| App | Flutter and Dart (Material 3) |
| Authentication | Firebase Authentication |
| Database | Cloud Firestore |
| Web hosting | Firebase Hosting |
| Packages | `firebase_core`, `firebase_auth`, `cloud_firestore`, `url_launcher`, `speech_to_text`, `shared_preferences`, `connectivity_plus`, `flutter_localizations` |
| Tools | VS Code, Android Studio (Android SDK and APK builds), Git |

## How it works

1. The user signs up or logs in.
2. They choose a language and a state.
3. They search (typing or voice), use the helper, or run the eligibility checker.
4. They open a scheme to see benefits, eligibility, documents and steps.
5. They apply on the official website.

Admins (listed in an `admins` collection in Firestore) can manage schemes from the **Profile** tab. Firestore security rules allow everyone to read schemes, but only admins to change them. Each user can read and write only their own saved list and chosen state. The rules are in [`firestore.rules`](firestore.rules).

## Project structure

```
lib/
  data/        scheme data, Kannada text, state data, Firestore stores
  l10n/        English and Kannada text
  models/      Scheme model
  screens/     Home, Check, Helper, Saved, Profile, Admin, login and more
  services/    auth, admin check, eligibility rules, helper logic, theme
  theme/       light and dark themes
  widgets/     voice button, share sheet, deadline badge
  main.dart
```

## Getting started

**Prerequisites:** Flutter SDK, a Firebase account, and Android Studio if you want to build an APK.

```bash
git clone https://github.com/ashwini42k5>/janseva-connect.git
cd janseva-connect
flutter pub get
flutter run -d chrome
```

By default the app uses the Firebase project it was configured with. To run it with **your own Firebase backend**:

1. Create a Firebase project and turn on **Authentication → Email/Password** and **Cloud Firestore**.
2. Install the tools and connect the app:
   ```bash
   npm install -g firebase-tools
   firebase login
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
3. Publish the rules from `firestore.rules` in **Firestore → Rules**.
4. Create an `admins` collection in Firestore with one document whose ID is your user ID (from Authentication → Users) and any field, for example `role: admin`.
5. Run the app, open **Profile → Admin panel**, and tap **Upload sample schemes** once to load the built-in data.

## Build

```bash
flutter build apk --release      # Android APK
flutter build web --release      # Web build
firebase deploy --only hosting   # Deploy the web build
```

For Android, the app needs the `INTERNET` and `RECORD_AUDIO` permissions in `AndroidManifest.xml`, and `minSdk` 23 or higher.

## Limitations

- Needs an internet connection.
- Scheme data is entered manually and must be kept up to date.
- Eligibility results are indicative only.
- The helper chatbot matches keywords in the app's scheme data. It is not a generative AI model.
- Voice input depends on the device and browser, and Kannada voice needs Kannada speech support.
- There is no native iOS app yet. iPhone users can use the web version.

## Future scope

- Schemes for more states
- Generative AI helper using Firebase AI Logic with App Check
- Notifications for new schemes and deadlines
- Offline mode and Play Store release
- Document checklist and an analytics dashboard

# contact
- Ashwini.N
- Email - ashwinin42k5@gmail.com 

Final-year Information Science and Engineering, SSIT Tumakuru.
