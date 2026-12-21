# Best Form Validator showcase

Run the example from the repository root with Flutter installed.

```sh
cd example
flutter pub get
flutter run
```

## Try a validation case

1. Start with **Email Validation**. Enter `user@example.com` and press **VALIDATE CASE**. A success message appears.
2. Remove the domain. Editing clears the old success message. Press **VALIDATE CASE** again to see the validation error.
3. Use the language menu in the app bar and validate again to compare localized errors.
4. Switch to **Phone Validation**. The input resets when you change cases. Select a country before validating a number.

The case selector also offers URL, password, name, age, date and time validation. The age example uses a minimum age of 18.

The demo validates one field at a time. See [main.dart](lib/main.dart) for the validator selected by each case and the locale setup. Use sample data when trying the password field.

## Code Examples

### Basic Email Validation
```dart
String? error = Validators.validateEmail('user@example.com');
```

### Phone Validation with Country
```dart
String? error = Validators.validatePhone('+12025551234', 'US');
```

### Advanced Password Validation
```dart
String? error = Validators.validatePassword(
  'MyP@ssw0rd',
  checkLength: true,
  minLength: 8,
  checkNumberAndLetter: true,
  checkSpecialCharacter: true,
  checkLowerCase: true,
  checkUpperCase: true,
);
```

## Learn More

- [Package Documentation](https://pub.dev/packages/best_form_validator)
- [GitHub Repository](https://github.com/greelogix/best_form_validator)
