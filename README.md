# Blue Recipe Explorer

Name: Malla Rejina
Student ID: 2025991039

Blue Recipe Explorer is a Flutter app for browsing meal categories and recipes, searching TheMealDB, saving favorites, and viewing a random meal.

A Flutter recipe discovery app built to follow the four supplied reference screenshots. It includes category browsing, recipe details, search, and a favorites list.
Screenshots
Home


Recipe details

Ingredients and instructions

Favorites

Features
- Blue app bar and pale background inspired by the reference design.
- Home screen with a two-column recipe-category grid.
- Category results screen.
- Search by recipe name, category, or cuisine.
- Recipe details with image, cuisine/category tags, ingredients, and instructions.
- Add/remove favorites with a heart button.
- Favorites list with thumbnail images.
- Shuffle and About actions on the Home screen.
Requirements
- Flutter SDK (stable channel; Dart 3.3 or later)
- Android Studio or Visual Studio Code
- Android emulator or an Android device
Run the app
1. Install Flutter and verify the installation:
   flutter doctor
2. Extract this project ZIP and open the blue_recipe_explorer_flutter folder in Android Studio or VS Code.
3. From the project root, download dependencies:
   flutter pub get
4. Start an Android emulator or connect your phone with USB debugging enabled.
5. Run the app:
   flutter run
6. To create an Android APK:
   flutter build apk --release
   The APK will be generated at build/app/outputs/flutter-apk/app-release.apk.
Project structure
blue_recipe_explorer_flutter/
├── assets/
│   └── screenshots/
├── lib/
│   ├── data/
│   │   └── sample_recipes.dart
│   ├── models/
│   │   └── recipe.dart
│   ├── screens/
│   │   ├── favorites_screen.dart
│   │   ├── home_screen.dart
│   │   ├── recipe_detail_screen.dart
│   │   └── search_screen.dart
│   ├── widgets/
│   │   ├── category_card.dart
│   │   ├── recipe_card.dart
│   │   └── remote_food_image.dart
│   └── main.dart
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
Notes
- Recipe content is sample data stored in lib/data/sample_recipes.dart. Edit that file to add or change recipes.
- Food photos are loaded from remote image URLs, so an internet connection is needed to display them. A fallback icon appears if an image cannot load.
- Favorites are held in memory while the app is running. They are reset when the app is fully restarted; persistent storage can be added later.
- The video button opens its recipe video search link in the device's external browser.
- The reference screenshots are included in assets/screenshots/ for comparison and GitHub README display.
Customization
To change the blue theme, edit the color values in lib/main.dart. To update recipe information, edit lib/data/sample_recipes.dart.