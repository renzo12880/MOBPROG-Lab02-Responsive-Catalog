# TechStore Catalog

TechStore Catalog is a simple product catalog app made using Flutter and Dart for MOBPROG Laboratory Exercise 02. It shows eight technology products, such as laptops, smartphones, headphones, keyboards, mice, monitors, tablets, and smartwatches.

The app uses LayoutBuilder to change its layout depending on the screen size. If the screen width is below 600 pixels, the products are shown in a list. If the width is from 600 to 839 pixels, the products are shown in two columns. If the width is 840 pixels or higher, the products are shown in three columns.

Users can tap a product to see its image, name, category, price, and description. The app also has Light Mode and Dark Mode.

## Features

- Shows eight technology products.
- Changes the layout based on screen size.
- Uses ListView and GridView.
- Allows users to view product details.
- Allows users to switch between Light Mode and Dark Mode.
- Uses local images from the assets folder.
- Has reusable product widgets.

## Technologies Used

- Flutter
- Dart
- Material Design 3
- Visual Studio Code

## Project Structure


catalog_app/
├── assets/
│   └── images/
├── lib/
│   ├── data/
│   ├── models/
│   ├── screens/
│   ├── widgets/
│   └── main.dart
├── screenshots/
├── pubspec.yaml
└── README.md


## How to Run

1. Download or clone the repository.
2. Open the project folder in Visual Studio Code.
3. Open the terminal.
4. Type `flutter pub get`.
5. Type `flutter run`.

## Responsive Layout

| Screen Width | Layout |
|---|---|
| Below 600px | ListView |
| 600px–839px | 2-column GridView |
| 840px and above | 3-column GridView |

## Author

Lawrence Dado

National University Laguna  
Bachelor of Science in Information Technology