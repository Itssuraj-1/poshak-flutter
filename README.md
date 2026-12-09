# Poshak: Online Clothing Store (Flutter Frontend)

A static Flutter frontend for **Poshak**, an online clothing store for customers in Nepal. It is built from the provided UI/UX design as a team project during our Flutter internship.

## Team and Modules

| Member  | Module                                                                   |
|---------|--------------------------------------------------------------------------|
| Suraj   | 
| Biplov  | 
| Piyush  | 
| Suyog   | 
| Smarika | 

## Getting Started

### Requirements
- Flutter SDK
- VS Code or Android Studio
- Android emulator or Chrome

### Run the project
```bash
git clone https://github.com/Itssuraj-1/poshak-flutter.git
cd poshak-flutter
flutter pub get
flutter run
```

## Project Structure

```
lib/
├── main.dart
├── core/                  # Shared by everyone
│   ├── theme/             # app_colors.dart, app_theme.dart
│   ├── widgets/           # custom_button.dart, custom_text_field.dart
│   └── models/
└── features/
    ├── user/              # Suraj
    ├── product/           # Biplov
    ├── cart/              # Piyush
    ├── wishlist/          # Suyog
    └── order/             # Smarika
```

## Team Rules

1. **Never push directly to `main`.** Work on your own branch:
   `feature/user-module`, `feature/product-module`, `feature/cart-module`,
   `feature/wishlist-module`, `feature/order-module`.
2. Keep your code inside your own folder: `lib/features/<your_module>/`.
3. Use the shared `AppColors`, `CustomButton` and `CustomTextField` from `core/`.
4. Do not edit `core/` or `main.dart` without telling Suraj.
5. Merge into `main` through a **Pull Request** on GitHub.

## Daily Workflow

```bash
git checkout main
git pull origin main
git checkout feature/<your-module>
git merge main

# ...write code...

git add .
git commit -m "Describe what you did"
git push
```

## Status

Static UI only. There is no backend, and all data is dummy data
