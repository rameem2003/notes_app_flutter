# Notes App (Flutter)

A simple Flutter notes application using Firebase Firestore for storage, Provider for state management, and go_router for navigation.

## Features

- Create, read, update and delete notes (Firestore)
- Provider-based state management
- Declarative routing with go_router
- Firebase configured (firebase_options.dart)

## Prerequisites

- Flutter SDK (compatible with Dart SDK ^3.12)
- A Firebase project (options already included in firebase_options.dart). If you want to use your own Firebase project, run `flutterfire configure` and replace firebase_options.dart.

## Setup

1. Install dependencies:

   flutter pub get

2. Run the app on a device or web:

   flutter run

   For web: flutter run -d chrome

## Project structure

lib/
- main.dart              - App entry, initializes Firebase and Provider
- firebase_options.dart  - Generated Firebase configuration (FlutterFire)
- models/
  - note_model.dart      - Note data model
- providers/
  - note_provider.dart   - Application state (notes)
- router/
  - app_router.dart      - go_router configuration
- screens/
  - notes_screen.dart    - Notes list UI
  - add_edit_note_screen.dart - Create / edit note UI
- services/
  - firestore_service.dart - Firestore CRUD operations
- widgets/
  - note_card.dart       - Note list item widget

## Dependencies

- firebase_core
- cloud_firestore
- provider
- go_router
- cupertino_icons

## Notes

- Firebase configuration values are checked in. Remove or replace firebase_options.dart before publishing if you need private credentials.
