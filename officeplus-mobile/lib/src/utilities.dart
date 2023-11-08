class Utilities {
  static double? parseDouble(dynamic value) {
    if (value is double) {
      return value;
    }

    if (value == null) {
      return null;
    }

    if (value is int) {
      return value.toDouble();
    }

    return double.tryParse(value);
  }
}