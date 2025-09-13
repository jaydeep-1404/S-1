# 🚀 Flutter
A modern Flutter-based mobile application utilizing the latest mobile development technologies and tools for building responsive cross-platform applications.

## 📋 Prerequisites
- Flutter SDK (^3.29.2)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- Android SDK / Xcode (for iOS development)


## 🛠️ Android build --release

1. **Run flavors in release mode**
    - Customer:
      ```bash
      flutter run --flavor customer -t lib/main_customer.dart --release
      ```
    - Agent:
      ```bash
      flutter run --flavor agent -t lib/main_agent.dart --release
      ```

2. **Run flavors in debug mode**
   - Customer:
     ```bash
     flutter run --flavor customer -t lib/main_customer.dart
     ```
   - Agent:
     ```bash
     flutter run --flavor agent -t lib/main_agent.dart
     ```

3. **Build release APKs**
    - Customer:
      ```bash
      flutter build apk --flavor customer -t lib/main_customer.dart --release --no-tree-shake-icons
      ```
    - Agent:
      ```bash
      flutter build apk --flavor agent -t lib/main_agent.dart --release --no-tree-shake-icons
      ```



## 🛠️ Android build --appBundle

1. **Build release appBundles**
    - Customer:
      ```bash
      flutter build appbundle --flavor customer -t lib/main_customer.dart --release --no-tree-shake-icons
      ```
    - Agent:
      ```bash
      flutter build appbundle --flavor agent -t lib/main_agent.dart --release --no-tree-shake-icons
      ```
