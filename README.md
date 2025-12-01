# GET-POST-PUT-DELETE in One Project (CRUD)
A complete Flutter application demonstrating **REST API** integration using:
- `http` package
- Clean folder structure
- Model + Service + UI
- GET, POST, PUT, DELETE
- JSON REST API (`jsonplaceholder.typicode.com`)

This project is perfect for learning **API + Model + UI** in a single, easy-to-understand structure.

## Features
**GET Users** - Fetch the list of users from API and display them in a ListView.
**POST (Create User)** - Add a new user using a form.
**PUT (Update User)** - Edit an existing user.
**DELETE User** - Remove a user from the list using API.

## Folder Structure
```sh
   lib/
    ├── models/ → Converts JSON ↔ Dart objects
    │     └── user_model.dart
    ├── services/ → Contains API call logic
    │     └── api_service.dart
    ├── screens/ → UI screens
    │     ├── home_screen.dart
    │     ├── add_user_screen.dart
    │     └── edit_user_screen.dart
    └── main.dart → App entry point
```

## Technologies Used
- Flutter (UI development)
- Dart (Programming language)
- HTTP package for REST API

