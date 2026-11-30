# AUREVO Flutter

Flutter Android music discovery starter. UI is monochrome; only the bottom navigation uses Liquid Glass styling.

## Included
- Firebase initialization from the supplied Firebase Android project config
- Firebase Email/Password registration, login, password reset, and logout
- Realtime Database user profile record on registration
- YouTube Data API v3 video search and metadata (does not extract audio)
- LRCLIB public lyrics search (no API key required)
- Welcome, Home, Search, Library, Profile, Lyrics, and Now Playing screens
- In-app Dynamic Island-style expandable player pill (UI demo only)
- GitHub Actions APK workflow

## Important setup
1. The Firebase Android package name is `com.aurevo.app`, matching the supplied `google-services.json`.
2. In Firebase Console, enable **Authentication → Email/Password**.
3. Ensure Realtime Database is created and its rules permit authenticated users to write/read only their own `/users/{uid}` record. Do not use open public write rules.
4. The YouTube API key supplied in chat is already inserted in `lib/config/youtube_config.dart`. Because it has been shared in chat and is embedded in the APK, rotate it in Google Cloud Console before public release, then replace the value. Restrict it to YouTube Data API v3 and set quotas. A key embedded in an APK can be extracted.
5. LRCLIB is a public lyrics API and does not require an API key. Requests identify AUREVO via User-Agent and should respect its rate limits.

## Build in GitHub
1. Create a repository and upload all project files to its root.
2. Open **Actions** and run **Build AUREVO Android APK**.
3. Download `aurevo-release-apk` from the workflow run's Artifacts section.

## Build locally
```bash
flutter create --platforms=android --org com.aurevo --project-name app .
flutter pub get
flutter run
flutter build apk --release
```

## Limitations
- Google Sign-In is not implemented in this starter; email/password auth is functional after enabling it in Firebase.
- YouTube API is used for search and metadata. Selected videos open in the official YouTube app/browser. This app does not extract YouTube audio or implement YouTube background playback.
- LRCLIB lyrics availability depends on its catalog and rate limits. Some tracks may have no match.
- Dynamic Island pill is an in-app UI component, not an Android OS overlay or native media notification.
- Full background audio playback needs a separate lawful audio source and Android media-session implementation.
