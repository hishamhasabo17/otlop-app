# Otlop: Coffee & Desserts Ordering App (Flutter)

A mobile app for ordering coffee, cakes and donuts: browse categories and brands, view products, filter, add to cart and check out.

> **Note:** the Flutter app is my own work. It consumes a ready-made REST API from the Flutter course I was following, so the backend is not mine. This project was built as a practice project.

## Screenshots

| Home | Explore | Cart |
|---|---|---|
| <img src="screenshots/02-home.png" width="220"> | <img src="screenshots/05-explore.png" width="220"> | <img src="screenshots/06-cart.png" width="220"> |

| Category | Brand | Popular products |
|---|---|---|
| <img src="screenshots/08-category.png" width="220"> | <img src="screenshots/09-brand-starbucks.png" width="220"> | <img src="screenshots/03-home-popular.png" width="220"> |

| Login | Orders | Costa |
|---|---|---|
| <img src="screenshots/01-login.png" width="220"> | <img src="screenshots/07-orders.png" width="220"> | <img src="screenshots/10-brand-costa.png" width="220"> |

## Features

- Sign up and log in with full form validation
- Home screen with categories, brands and popular products
- Browse products by category and by brand
- Product cards with price and quick add-to-cart
- Shopping cart with quantity controls, delivery fee and order total
- Orders screen (sample data)
- Clear loading, success and error states for every request

## Tech stack

- **Flutter / Dart**
- **flutter_bloc (Cubit)** for state management
- **Dio** for HTTP, with a single configured client
- **REST API** for all product data
- **flutter_svg** for brand assets

## Architecture

The code is split into screens, cubits, models and data sources, so each feature owns its own Cubit and emits loading, success and error states. All HTTP calls go through one Dio client in `lib/api/api_client.dart`, which holds the single base URL.

## Getting started

```bash
flutter pub get
flutter run
```

The API base URL lives in `lib/api/api_client.dart`. To run the app against your own backend, change it there.
