# E-Commerce Graduation Project — Flutter

The mobile application component of my Computer Systems Engineering graduation project at Arab American University (AAUP).

The broader project explored e-commerce experiences with 3D product visualization and virtual reality. This repository contains the published Flutter application source for its mobile shopping and account-management experience.

**Related repository:** [E-Commerce Graduation Project — ASP.NET Core](https://github.com/engbaraakhamaysa/ecommerce-aspnet)

## Features Represented in the Source

- Onboarding, registration, login, email verification, and password reset flows.
- Google sign-in and Firebase Authentication integration.
- User profile and account-management logic backed by Firebase.
- Product browsing, store, categories, product-details, reviews, and wishlist screens.
- Shopping cart, checkout, and order screens.
- Reusable widgets, themed UI, and GetX-based navigation and state management.
- Firebase Firestore user records and Firebase Storage image upload logic.

The presence of shop screens does not imply that every commerce flow is connected to a live backend.

## Tech Stack

Flutter, Dart, GetX, GetStorage, Firebase Core, Firebase Authentication, Cloud Firestore, Firebase Storage, Google Sign-In, and HTTP utilities.

## Source Structure

~~~text
├── main.dart
├── app.dart
├── navigation_menu.dart
├── common/              # Shared styles and reusable widgets
├── data/repositories/   # Authentication and user repositories
├── features/
│   ├── authentication/
│   ├── personalization/
│   └── shop/
└── utils/               # Constants, styling, storage, and networking helpers
~~~

## Architecture

~~~mermaid
flowchart TD
    UI[Flutter screens and widgets] --> G[GetX controllers and navigation]
    G --> R[Data repositories]
    R --> F[Firebase services]
    G --> H[HTTP utility]
~~~

## Setup and Project Status

This repository is a source-code snapshot rather than a complete runnable Flutter package: it does not include a `pubspec.yaml` or the standard platform project directories.

To run the application locally, the complete original Flutter project configuration, assets, dependencies, and appropriate development Firebase configuration are needed. The entry point initializes Firebase and GetStorage.

The related ASP.NET Core repository is another component of the graduation project. This snapshot includes Firebase-backed account logic and HTTP utilities; a complete integration with the ASP.NET application, and the full 3D/VR implementation, are not demonstrated by the published files.

## My Contribution

I worked on this Flutter application as an additional contribution alongside my primary server-side development work in the graduation project.
