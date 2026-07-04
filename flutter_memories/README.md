# NITW Internship Memories - Flutter Companion App

This directory contains the mobile, tablet, and web companion application for your **NITW Internship Memories**. Built using **Flutter** and **Dart**, this app features a responsive design (bottom navbar on mobile, side rail on web/desktops) and premium 3D effects.

---

## Features Showcase
1. **Interactive 3D Dashboard**: A custom-coded Matrix4 transform that tilts and angles on mouse hover or finger swipe.
2. **3D Stacked Card Swiper**: A custom swiper deck on the Ceremony Page with 3D translation offsets, scales, and opacity fading.
3. **3D Cylindrical Carousel**: A rotating cylinder wheel on the Friends Page displaying key lab, hostel, and canteen highlights.
4. **Pinch-to-Zoom Gallery**: Tap any nature grid memory to zoom in/out with standard pinch gesture controls using Flutter's interactive viewer.
5. **Fallback Safety Panels**: If local asset images are missing, the UI renders customized mesh gradients paired with thematic FontAwesome vector icons.

---

## Project Structure
```text
lib/
├── main.dart             # Responsive shells & navigation route setup
└── pages/
    ├── home_page.dart     # 3D Tilt dashboard, custom background particles
    ├── ceremony_page.dart # 3D stacked swiper stack & ceremony milestones
    ├── friends_page.dart  # 3D rotating cylinder wheel & 21 friends grid cards
    └── nature_page.dart   # Category filters, masonry columns, pinch-to-zoom modals
```

---

## Setup & Execution Guide

### 1. Install Flutter
If you don't have Flutter installed, follow the official installation instructions for your OS:
- [Flutter Installation Documentation](https://docs.flutter.dev/get-started/install)

Verify your environment is set up correctly:
```bash
flutter doctor
```

### 2. Add Your Real Memory Photos (Optional)
By default, the app handles offline photos by rendering premium glassmorphic gradients. To load your real photos:
1. Create a directory named `assets` inside the root of the project: `c:\NITW\flutter_memories\assets`.
2. Move your images into that folder and name them exactly as follows:
   - **Closing Ceremony**: `cermony1.jpg` to `cermony6.jpg`
   - **Friends**: `friends1.jpg` to `friends21.jpg`
   - **Nature**: `nature1.jpg` to `nature25.jpg`

*(Note: We already pre-declared this assets folder configuration in the `pubspec.yaml` manifest.)*

### 3. Fetch Packages
Navigate to the root directory and install dependencies:
```bash
cd c:\NITW\flutter_memories
flutter pub get
```

### 4. Run the Application
Run on your preferred screen or device target:

*   **Web (Google Chrome)**:
    ```bash
    flutter run -d chrome
    ```
*   **Android Device / Emulator**:
    ```bash
    flutter run -d android
    ```
*   **iOS Simulator**:
    ```bash
    flutter run -d ios
    ```
*   **All Active Devices**:
    ```bash
    flutter run -d all
    ```

---

## Building a Release Bundle

To compile the application into a standalone folder for deployment:

### Web App Deployment:
```bash
flutter build web --release
```
The compiled HTML/JS output will be generated inside `build/web/`, which can be served on any hosting platform.

### Android APK Build:
```bash
flutter build apk --split-per-abi
```
The installable APK will be exported inside `build/app/outputs/flutter-apk/`.
