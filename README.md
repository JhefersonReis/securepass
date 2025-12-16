# SecurePass

SecurePass is a secure and modern password manager application built with Flutter. It allows users to safely store, organize, and manage their sensitive credentials with biometric protection and secure encryption.

## Features

- **Secure Storage**: Uses `flutter_secure_storage` to encrypt and store sensitive data like passwords and usernames securely on the device.
- **Biometric Authentication**: Protects your vault with biometric locking (Fingerprint, Face ID) using `local_auth`.
- **Password Organization**: Organize passwords into custom groups (e.g., Social, Work, Personal) for easy access.
- **Data Import & Export**:
  - **Import**: Easily import passwords from CSV files.
  - **Export**: Backup your data by exporting your vault to a CSV file securely.
- **Theme Support**: Fully customizable UI with Light and Dark mode support.
- **Modern UI/UX**: Clean, responsive, and intuitive design built with Flutter.

## Architecture & Project Structure

The project follows a **Clean Architecture** approach combined with **GetX** for state management, dependency injection, and routing. The code is organized by features to ensure scalability and maintainability.

### Folder Structure (`lib/src`)

- **`core/`**: Contains shared resources used across the application.
  - `constants/`: Global constants.
  - `services/`: Global services like `AuthService`, `CsvService`, `ThemeService`.
  - `theme/`: App theme definitions.
- **`pages/`**: Contains the main feature modules of the application.
  - **`vault/`**: Logic for the password vault.
    - `data/`:
      - `models/`: Data models (e.g., `PasswordItem`, `PasswordGroup`).
      - `repositories/`: Data access layer (e.g., `VaultRepository`).
    - `presentation/`:
      - `controllers/`: State management logic (e.g., `VaultController`).
      - `views/`: UI screens.
      - `widgets/`: Reusable widgets specific to the feature.
    - `bindings/`: Dependency injection setup for the module.
  - **`home/`**: Main dashboard/home screen logic.
  - **`settings/`**: Application settings and configuration.

### State Management

- **GetX**: Used for reactive state management, route management, and dependency injection. Controllers are separated from the UI to keep the code clean and testable.

## Packages Used

Key dependencies used in this project:

- **[get](https://pub.dev/packages/get)**: High-performance state management, dependency injection, and route management.
- **[flutter_secure_storage](https://pub.dev/packages/flutter_secure_storage)**: Secure storage for sensitive data (Keychain on iOS, Keystore on Android).
- **[local_auth](https://pub.dev/packages/local_auth)**: For biometric authentication methods (fingerprint, face, iris).
- **[csv](https://pub.dev/packages/csv)**: For parsing and generating CSV files (import/export features).
- **[share_plus](https://pub.dev/packages/share_plus)**: To share exported files.
- **[file_picker](https://pub.dev/packages/file_picker)**: To select files for importing data.
- **[get_storage](https://pub.dev/packages/get_storage)**: For lightweight synchronous key-value storage (e.g., app settings).
- **[uuid](https://pub.dev/packages/uuid)**: For generating unique identifiers for storage items.

## Getting Started

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the app**:
   ```bash
   flutter run
   ```
