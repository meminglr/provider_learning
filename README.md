# Provider Learning Project

This project is a simple example application demonstrating how to implement **State Management** concepts in Flutter using the **Provider** package.

## 📱 About the Project

The application involves managing a numerical value shared between two screens. Thanks to the `provider` package, changes made on one screen (increasing/decreasing the number) are instantly reflected on the other screen, and the widget tree is updated efficiently.

## ✨ Features

- **Centralized State Management:** State is managed from a single location using `ChangeNotifier` and `Provider`.
- **Instant Updates:** The UI updates automatically when the number value changes, thanks to the `Consumer` widget.
- **Multi-Screen Support:**
  - **Main Screen (FirstScreen):** Displays the current number and navigates to the edit screen.
  - **Edit Screen (SecondScreen):** Used to increase or decrease the number.

## 🛠️ Technologies Used

- [Flutter](https://flutter.dev/) - UI Framework
- [Dart](https://dart.dev/) - Programming Language
- [Provider](https://pub.dev/packages/provider) - State Management Solution

## 📂 Project Structure

- `main.dart`: The entry point of the application. `MultiProvider` and `ChangeNotifierProvider` setup happens here.
- `provider_class.dart`: Contains the `NumberProviderModel` class where the state is held and logical operations (increase/decrease) are performed.
- `first_screen.dart`: The main screen that displays the number and provides navigation to the second screen.
- `second_screen.dart`: The second screen used to modify (increase/decrease) the number.

## 🚀 Setup and Run

Follow these steps to run the project in your local environment:

1. **Clone the Project:**
   ```bash
   git clone <repo-url>
   cd provider_learning
   ```

2. **Install Dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the App:**
   ```bash
   flutter run
   ```

## 📝 Code Example

State management in `provider_class.dart` is handled as follows:

```dart
class NumberProviderModel extends ChangeNotifier {
  int number = 0;

  void incareseNumber(int incraseValue) {
    number = number + incraseValue;
    notifyListeners(); // Notify listeners to update the UI
  }
  // ...
}
```
