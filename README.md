# Unit Converter - Flutter Application

## Overview

A professional-grade Flutter application that allows users to convert between metric and imperial units for both distance and weight measurements. The app features a clean, intuitive user interface with tab-based navigation for easy switching between conversion types.

### Features

- **Distance Conversions**: Convert between kilometers, meters, miles, yards, feet, and inches
- **Weight Conversions**: Convert between kilograms, grams, milligrams, pounds, ounces, and stones
- **Real-time Conversion**: Instant calculation as you type
- **Unit Swapping**: Quick swap button to reverse "from" and "to" units
- **Responsive Design**: Material Design 3 interface that adapts to different screen sizes
- **Input Validation**: Only accepts valid numeric input values

## Project Structure

```
lib/
├── main.dart              # Main application entry point and UI implementation
└── models/
    └── conversion.dart    # Conversion logic and data models
```

## Code Organization

### `lib/main.dart`
- **ConversionApp**: Root widget that sets up Material Design theme
- **ConversionPage**: Main page with tab-based navigation
- **_ConversionPageState**: Manages all conversion state and UI updates

### `lib/models/conversion.dart`
- **DistanceUnit**: Enum for distance measurements (metric and imperial)
- **WeightUnit**: Enum for weight measurements (metric and imperial)
- **DistanceConverter**: Static methods for distance unit conversions
- **WeightConverter**: Static methods for weight unit conversions
- **NumberFormatting**: Extension for formatting decimal numbers

## Key Conversion Factors

### Distance
- 1 km = 1000 m = 0.621371 miles
- 1 mile = 1609.34 m
- 1 yard = 0.9144 m
- 1 foot = 0.3048 m
- 1 inch = 0.0254 m

### Weight
- 1 kg = 1000 g = 2.20462 pounds
- 1 pound = 453.592 g
- 1 ounce = 28.3495 g
- 1 stone = 6.35029 kg (14 pounds)

## Installation & Setup

### Prerequisites
- Flutter SDK (version 3.9.2 or higher)
- Dart SDK (comes with Flutter)
- Android Studio, Xcode, or VS Code with Flutter extension
- Physical device or emulator/simulator

### Getting Started

1. **Clone the Repository**
   ```bash
   git clone https://github.com/yourusername/conversion_app.git
   cd conversion_app
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the Application**
   ```bash
   flutter run
   ```

4. **Build for Release**
   ```bash
   # Android
   flutter build apk

   # iOS
   flutter build ios

   # Web
   flutter build web
   ```

## Usage

1. **Select Conversion Type**: Use the tabs at the top to choose between Distance or Weight conversion
2. **Select Source Unit**: Choose the unit you're converting from using the first dropdown
3. **Enter Value**: Type the numerical value in the input field
4. **Select Target Unit**: Choose the unit you want to convert to using the second dropdown
5. **View Result**: The converted value displays automatically in the result box
6. **Swap Units**: Click the swap button to quickly reverse the conversion direction

## Code Examples

### Converting Distance
```dart
// Convert 5 kilometers to miles
double result = DistanceConverter.convert(
  5.0,
  DistanceUnit.kilometer,
  DistanceUnit.mile,
);
// Result: approximately 3.10686 miles
```

### Converting Weight
```dart
// Convert 70 kilograms to pounds
double result = WeightConverter.convert(
  70.0,
  WeightUnit.kilogram,
  WeightUnit.pound,
);
// Result: approximately 154.324 pounds
```

## Best Practices Implemented

### Dart/Flutter Conventions
- **Naming**: Follows Effective Dart naming conventions (camelCase for variables/functions, PascalCase for classes)
- **Comments**: Comprehensive documentation using Dart doc comments (///)
- **Type Safety**: Explicit type annotations throughout
- **State Management**: Uses StatefulWidget with proper lifecycle management
- **Widget Organization**: Logical separation of UI components into build methods
- **Input Validation**: Validates numeric input with null-safety

### Architecture Patterns
- **Separation of Concerns**: Conversion logic separated from UI
- **Enums**: Type-safe unit representation
- **Static Methods**: Converter classes use static methods for stateless operations
- **Extension Methods**: Number formatting via extension on double

### UI/UX Principles
- **Tab Navigation**: Organized tabs for different conversion types
- **Responsive Layout**: Uses SingleChildScrollView for overflow handling
- **Visual Feedback**: Result display with distinct styling
- **Accessibility**: Clear labels, icons, and high contrast colors
- **Consistency**: Material Design 3 throughout

## Testing

The application includes a widget test that verifies:
- App initializes correctly
- Navigation tabs are present
- UI responds to user interactions

Run tests with:
```bash
flutter test
```

## Dependencies

- **flutter**: Core Flutter framework
- **cupertino_icons**: iOS-style icons package

No external dependencies for conversion logic to maintain lightweight app size.

## Performance Considerations

- **Instant Calculations**: Conversion happens in real-time with minimal latency
- **Memory Efficient**: Stateless converter logic with no unnecessary allocations
- **Optimized Rebuilds**: Only rebuilds widgets that need updates
- **Efficient String Parsing**: Uses Dart's built-in double.tryParse() for safe parsing

## Browser and Device Support

- ✅ Android (API 16+)
- ✅ iOS (11.0+)
- ✅ Web (Chrome, Firefox, Safari)
- ✅ macOS
- ✅ Linux
- ✅ Windows

## Future Enhancements

- [ ] Temperature conversion (Celsius, Fahrenheit, Kelvin)
- [ ] Volume conversion (liters, gallons, cubic meters)
- [ ] Currency converter integration
- [ ] Conversion history
- [ ] Favorite conversions
- [ ] Dark mode support
- [ ] Multiple language support
- [ ] Offline data persistence

## Contributing

Contributions are welcome! Please follow these guidelines:
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Follow Dart code style guide
4. Commit your changes (`git commit -m 'Add AmazingFeature'`)
5. Push to the branch (`git push origin feature/AmazingFeature`)
6. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Author

Created as a Flutter conversion application assignment.

## References

- [Effective Dart](https://dart.dev/guides/language/effective-dart)
- [Flutter Documentation](https://flutter.dev/docs)
- [Material Design 3](https://m3.material.io/)
- [Dart Package Conventions](https://dart.dev/tools/pub/pubspec)

## Troubleshooting

### App won't build
- Run `flutter clean` then `flutter pub get`
- Ensure Flutter SDK is properly installed: `flutter doctor`

### Conversions seem inaccurate
- Check that you're using the correct source and target units
- Values are calculated to 4 decimal places and then formatted

### Performance issues
- Clear app cache: `flutter clean`
- Rebuild the app: `flutter run --release`

---

**Last Updated**: October 2025
**Flutter Version**: 3.9.2+
**Dart Version**: 3.9.2+
