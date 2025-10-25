/// Conversion model that handles all unit conversions
/// Supports metric and imperial systems for distance and weight
library conversion;

/// Enum representing distance units
enum DistanceUnit {
  /// Metric unit: 1 kilometer = 1000 meters
  kilometer,

  /// Metric unit: 1 meter
  meter,

  /// Imperial unit: 1 mile ≈ 1.60934 kilometers
  mile,

  /// Imperial unit: 1 yard ≈ 0.9144 meters
  yard,

  /// Imperial unit: 1 foot ≈ 0.3048 meters
  foot,

  /// Imperial unit: 1 inch ≈ 0.0254 meters
  inch,
}

/// Enum representing weight units
enum WeightUnit {
  /// Metric unit: 1 kilogram = 1000 grams
  kilogram,

  /// Metric unit: 1 gram
  gram,

  /// Metric unit: 1 milligram = 0.001 gram
  milligram,

  /// Imperial unit: 1 pound ≈ 0.453592 kilogram
  pound,

  /// Imperial unit: 1 ounce ≈ 0.0283495 kilogram
  ounce,

  /// Imperial unit: 1 stone ≈ 6.35029 kilogram (14 pounds)
  stone,
}

/// Class responsible for distance conversions between metric and imperial units
class DistanceConverter {
  /// Converts distance from one unit to another
  ///
  /// Parameters:
  /// - [value]: The numerical value to convert
  /// - [fromUnit]: The unit to convert from
  /// - [toUnit]: The unit to convert to
  ///
  /// Returns: The converted value as a double
  static double convert(
    double value,
    DistanceUnit fromUnit,
    DistanceUnit toUnit,
  ) {
    // First convert to meters (base unit)
    final metersValue = _toMeters(value, fromUnit);

    // Then convert from meters to target unit
    return _fromMeters(metersValue, toUnit);
  }

  /// Converts a distance value to meters
  static double _toMeters(double value, DistanceUnit unit) {
    return switch (unit) {
      DistanceUnit.kilometer => value * 1000,
      DistanceUnit.meter => value,
      DistanceUnit.mile => value * 1609.34,
      DistanceUnit.yard => value * 0.9144,
      DistanceUnit.foot => value * 0.3048,
      DistanceUnit.inch => value * 0.0254,
    };
  }

  /// Converts a distance value from meters to the specified unit
  static double _fromMeters(double value, DistanceUnit unit) {
    return switch (unit) {
      DistanceUnit.kilometer => value / 1000,
      DistanceUnit.meter => value,
      DistanceUnit.mile => value / 1609.34,
      DistanceUnit.yard => value / 0.9144,
      DistanceUnit.foot => value / 0.3048,
      DistanceUnit.inch => value / 0.0254,
    };
  }

  /// Gets a user-friendly display name for a distance unit
  static String getUnitName(DistanceUnit unit) {
    return switch (unit) {
      DistanceUnit.kilometer => 'Kilometers (km)',
      DistanceUnit.meter => 'Meters (m)',
      DistanceUnit.mile => 'Miles (mi)',
      DistanceUnit.yard => 'Yards (yd)',
      DistanceUnit.foot => 'Feet (ft)',
      DistanceUnit.inch => 'Inches (in)',
    };
  }

  /// Gets a short abbreviation for a distance unit
  static String getUnitShortName(DistanceUnit unit) {
    return switch (unit) {
      DistanceUnit.kilometer => 'km',
      DistanceUnit.meter => 'm',
      DistanceUnit.mile => 'mi',
      DistanceUnit.yard => 'yd',
      DistanceUnit.foot => 'ft',
      DistanceUnit.inch => 'in',
    };
  }
}

/// Class responsible for weight conversions between metric and imperial units
class WeightConverter {
  /// Converts weight from one unit to another
  ///
  /// Parameters:
  /// - [value]: The numerical value to convert
  /// - [fromUnit]: The unit to convert from
  /// - [toUnit]: The unit to convert to
  ///
  /// Returns: The converted value as a double
  static double convert(double value, WeightUnit fromUnit, WeightUnit toUnit) {
    // First convert to grams (base unit)
    final gramsValue = _toGrams(value, fromUnit);

    // Then convert from grams to target unit
    return _fromGrams(gramsValue, toUnit);
  }

  /// Converts a weight value to grams
  static double _toGrams(double value, WeightUnit unit) {
    return switch (unit) {
      WeightUnit.kilogram => value * 1000,
      WeightUnit.gram => value,
      WeightUnit.milligram => value * 0.001,
      WeightUnit.pound => value * 453.592,
      WeightUnit.ounce => value * 28.3495,
      WeightUnit.stone => value * 6350.29,
    };
  }

  /// Converts a weight value from grams to the specified unit
  static double _fromGrams(double value, WeightUnit unit) {
    return switch (unit) {
      WeightUnit.kilogram => value / 1000,
      WeightUnit.gram => value,
      WeightUnit.milligram => value / 0.001,
      WeightUnit.pound => value / 453.592,
      WeightUnit.ounce => value / 28.3495,
      WeightUnit.stone => value / 6350.29,
    };
  }

  /// Gets a user-friendly display name for a weight unit
  static String getUnitName(WeightUnit unit) {
    return switch (unit) {
      WeightUnit.kilogram => 'Kilograms (kg)',
      WeightUnit.gram => 'Grams (g)',
      WeightUnit.milligram => 'Milligrams (mg)',
      WeightUnit.pound => 'Pounds (lb)',
      WeightUnit.ounce => 'Ounces (oz)',
      WeightUnit.stone => 'Stones (st)',
    };
  }

  /// Gets a short abbreviation for a weight unit
  static String getUnitShortName(WeightUnit unit) {
    return switch (unit) {
      WeightUnit.kilogram => 'kg',
      WeightUnit.gram => 'g',
      WeightUnit.milligram => 'mg',
      WeightUnit.pound => 'lb',
      WeightUnit.ounce => 'oz',
      WeightUnit.stone => 'st',
    };
  }
}

/// Extension on double to format numbers with appropriate decimal places
extension NumberFormatting on double {
  /// Formats a double value to a readable string with up to 4 decimal places
  /// Removes trailing zeros and unnecessary decimal points
  String toFormattedString() {
    // Round to 4 decimal places
    final rounded = (this * 10000).round() / 10000;

    // Convert to string
    String result = rounded.toString();

    // If the number ends with .0, remove the decimal part
    if (result.endsWith('.0')) {
      return result.replaceAll('.0', '');
    }

    return result;
  }
}
