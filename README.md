# Poshak: Online Clothing Store (Flutter Frontend)

A static Flutter frontend for **Poshak**, an online clothing store for customers in Nepal. It is built from the provided UI/UX design as a team project during our Flutter internship at Code IT.

The app covers the full shopping journey (browse, wishlist, cart, checkout, payment, order tracking) and an admin panel for managing the store. All data is dummy data, since there is no backend.

## Team and Modules

| Member  | Modules                                                                    |
|---------|----------------------------------------------------------------------------|
| Suraj   | 5.1 User (login, register, profile) and 5.8 Notification                   |
| Biplov  | 5.2 Product (home, shop, product details)                                  |
| Piyush  | 5.3 Cart and 5.7 Admin                                                     |
| Suyog   | 5.4 Wishlist                                                               |
| Smarika | 5.5 Order and 5.6 Payment                                                  |

## Features

**Customer side**
- Login, registration and forgot password
- Profile and personal information, with links to orders and wishlist
- Home page with promo banner, categories and trending products
- Product details with size, color and quantity selection
- Wishlist that stays in sync with the product hearts
- Cart with quantity update, item removal, coupon code and order summary
- Checkout with shipping address, payment (eSewa, Khalti, Fonepay, Cash on Delivery)
- Order history with status filters, order details, tracking and cancellation
- Notifications (orders, payments, offers) with unread badge on the bell icon

**Admin side**
- Admin login and registration
- Dashboard with sales overview
- Manage products, categories, stock, customers, orders, coupons and payments
- Sales and order reports, and settings

## Screenshots

### Customer

| Login | Home | Product Details |
|:---:|:---:|:---:|
| <img src="docs/screenshots/login.png" width="220"> | <img src="docs/screenshots/home.png" width="220"> | <img src="docs/screenshots/product-details.png" width="220"> |

| Cart | Checkout | Payment |
|:---:|:---:|:---:|
| <img src="docs/screenshots/cart.png" width="220"> | <img src="docs/screenshots/checkout.png" width="220"> | <img src="docs/screenshots/payment.png" width="220"> |

| Notifications |
|:---:|
| <img src="docs/screenshots/notifications.png" width="220"> |

### Admin

| Admin Dashboard | Admin Panel |
|:---:|:---:|
| <img src="docs/screenshots/admin-dashboard.png" width="220"> | <img src="docs/screenshots/admin-panel.png" width="220"> |

## Tech Stack

- Flutter and Dart
- GetX for state management and navigation
- `material_ui` for UI components

## Getting Started

### Requirements
- Flutter SDK
- VS Code or Android Studio
- Android emulator, Chrome, or a physical device

### Run the project
```bash
git clone https://github.com/Itssuraj-1/poshak-flutter.git
cd poshak-flutter
flutter pub get
flutter run
```

### Admin access
Open the app, then tap **Login as Admin** on the Login screen. Ask the team for the demo admin credentials.

## Project Structure

```
lib/
├── main.dart
├── core/                  # Shared by everyone
│   ├── theme/             # app_colors.dart, app_theme.dart
│   └── widgets/           # custom_button.dart, custom_text_field.dart
└── features/
    ├── user/              # Suraj: login, register, forgot password, profile
    │   └── screens/order/ # Smarika: checkout, payment, order history, tracking
    ├── notification/      # Suraj: notification screen and shared bell
    ├── products/          # Biplov: home, shop, product details
    ├── cart/              # Piyush: cart
    ├── admin/             # Piyush: admin panel
    ├── wishlist/          # Suyog: wishlist
    └── bindings/          # GetX bindings
```

## Team Rules

1. **Never push directly to `main`.** Work on your own branch and merge through a **Pull Request** on GitHub.
2. Keep your code inside your own feature folder: `lib/features/<your_module>/`.
3. Use the shared `AppColors`, `CustomButton` and `CustomTextField` from `core/`.
4. Do not edit `core/` or `main.dart` without telling the team.
5. Use this import in every new file, not `flutter/material.dart`:
   ```dart
   import 'package:material_ui/material_ui.dart';
   ```
6. To show the notification bell with its unread badge in a header, use the shared widget:
   ```dart
   const NotificationBell(),
   ```

## Daily Workflow

```bash
git checkout main
git pull origin main
git checkout feature/<your-branch>
git merge main
flutter pub get

# ...write code...

git add lib
git commit -m "Describe what you did"
git push
```

Use `git add lib`, not `git add .`, so auto-generated platform files (`linux/`, `macos/`, `windows/`) stay out of your commits.

## Status

Static UI only. There is no backend, and all data is dummy data.