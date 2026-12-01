/// Pure calculation + validation logic for WattWise (no Flutter imports,
/// so it is easy to unit test).
class Calculator {
  const Calculator._();

  /// Energy (kWh) = (Watts x Hours per day x Days) / 1000
  static double energyKwh({
    required double watts,
    required double hoursPerDay,
    required double days,
  }) =>
      (watts * hoursPerDay * days) / 1000;

  /// Cost = Energy (kWh) x Price per kWh
  static double cost({required double kwh, required double pricePerKwh}) =>
      kwh * pricePerKwh;

  /// Parses user text into a number. Accepts "0,20" as well as "0.20".
  static double? parse(String? input) {
    if (input == null) return null;
    return double.tryParse(input.trim().replaceAll(',', '.'));
  }

  /// Returns an error message, or null when the value is valid.
  /// Rules from the proposal: not empty, numeric, positive.
  /// [max] optionally caps the value (e.g. 24 hours in a day).
  static String? validatePositive(
    String? input, {
    required String label,
    double? max,
  }) {
    if (input == null || input.trim().isEmpty) {
      return '$label is required';
    }
    final value = parse(input);
    if (value == null || value.isNaN || value.isInfinite) {
      return '$label must be a number';
    }
    if (value <= 0) {
      return '$label must be greater than 0';
    }
    if (max != null && value > max) {
      return '$label cannot exceed ${max.toStringAsFixed(0)}';
    }
    return null;
  }
}
