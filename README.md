# Recipe Explorer

- **Student name:** Kushwaha Lalan kumar
- **Student ID:** 2024691272
- **App name:** Recipe Explorer
- **Flutter version:** paste the first line of `flutter --version` here

Recipe Explorer is a Flutter app that browses meal categories, searches
meals, shows full recipes and saves favorites on the device. The data comes
from [TheMealDB](https://www.themealdb.com/).

## Features

- Home: categories in a grid
- Meal list: meals in one category, with thumbnails
- Meal detail: image, category, area, ingredients with measures, instructions, favorite (heart) button
- Search: find meals by name, with a message when nothing matches
- Favorites: saved with `shared_preferences`, kept after the app is closed
- Bottom navigation: Home, Search, Favorites
- Loading indicator, readable error messages and a Retry button when there is no internet
- About screen with name, student ID and photo

## Optional extensions implemented

- None yet

## How to run

1. Install the Flutter SDK and start an Android or iOS emulator.
2. Clone this repository and open a terminal in the project folder.
3. Run:

   ```bash
   flutter pub get
   flutter run
   ```

The app needs internet access to load recipes.

## Screenshots

| Home | Meal detail | Favorites |
| --- | --- | --- |
| ![Home](docs/home.png) | ![Detail](docs/detail.png) | ![Favorites](docs/favorites.png) |

## Project structure

```
lib/
  main.dart
  models/        category.dart, meal.dart
  services/      meal_api.dart, favorites_storage.dart
  screens/       main_shell, home, meal_list, meal_detail, search, favorites, about
  widgets/       meal_card, category_card, recipe_image, state_views
test/
  meal_test.dart
```
