# RU Eats 🍽️

**A SwiftUI iOS app that helps Rutgers students find food around the New Brunswick campus.**
Built solo in one weekend at **HackRU Fall 2025**.

![Swift](https://img.shields.io/badge/Swift-F05138?style=flat&logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-0D96F6?style=flat&logo=swift&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase_Auth-FFCA28?style=flat&logo=firebase&logoColor=black)
![Google Maps](https://img.shields.io/badge/Google_Maps_SDK-4285F4?style=flat&logo=googlemaps&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-000000?style=flat&logo=apple&logoColor=white)

<!-- SCREENSHOTS: run the app in the iOS Simulator, press Cmd+S on each tab,
     put the PNGs in a docs/ folder, then replace this comment with:
<p align="center">
  <img src="docs/login.png" width="200"/> <img src="docs/home.png" width="200"/>
  <img src="docs/explore.png" width="200"/> <img src="docs/profile.png" width="200"/>
</p>
-->

## The problem
Rutgers New Brunswick is spread across five campuses, and new students often don't know where to eat beyond the dining halls. RU Eats puts campus food spots on one map with a student-focused feed of popular places.

## Features
- **Account sign-in** with Firebase Authentication — email/password sign-up and sign-in, plus **Google Sign-In**
- **Explore** — an interactive Google Map centered on the New Brunswick campus (Google Maps SDK for iOS, bridged into SwiftUI with `UIViewControllerRepresentable`)
- **Discover** — "Trending Now" and "Most Loved by Students" sections for campus spots
- **Profile** — account details, help center, support links and log out
- Tab-based navigation (Home · Explore · Discover · Profile) built entirely in SwiftUI

## Tech stack
| Layer | Tools |
|---|---|
| Language / UI | Swift, SwiftUI |
| Auth | Firebase Authentication, Google Sign-In |
| Maps | Google Maps SDK for iOS |
| Concurrency | Swift `async/await` for auth calls |
| Packages | Swift Package Manager |

## How it's built
```
Hack RU/
├── Authentication/   # AuthenticationManager (Firebase + Google), sign-in & sign-up views
├── Home/             # Tab bar + home screen
├── OtherPages/       # Explore (map), Discover, Profile
└── Hack_RUApp.swift  # App entry point; configures Firebase and Google Maps
```
`AuthenticationManager` wraps Firebase Auth behind small `async` functions (`signIn`, `createUser`, `signInWithGoogle`, `signOut`) so the views stay free of SDK code.

## Run it locally
1. Clone the repo and open `Hack RU/Hack RU.xcodeproj` in Xcode 15+.
2. Create a Firebase project, enable Email/Password and Google sign-in, and drop your own `GoogleService-Info.plist` into `Hack RU/Hack RU/`.
3. Copy `Hack RU/Secrets.example.xcconfig` to `Hack RU/Secrets.xcconfig` and paste a Google Maps API key. Both files are git-ignored.
4. Build and run on an iOS Simulator.

## What I learned
- Integrating three Google/Firebase SDKs into one SwiftUI app under hackathon time pressure
- Bridging UIKit-based SDKs (Google Maps) into SwiftUI
- Keeping API keys out of source control with `.xcconfig` build settings

## What's next
- Pull live restaurant data (hours, ratings) from the Google Places API instead of sample lists
- Save favorite spots per user in Cloud Firestore
- Filter by campus (Busch, College Ave, Livingston, Cook/Douglass)

## Author
**Sai Nimish Bazar** — Rutgers University–New Brunswick
[LinkedIn](https://www.linkedin.com/in/sainimishbazar/) · [GitHub](https://github.com/SaiNimishBazar)

Licensed under the MIT License.
