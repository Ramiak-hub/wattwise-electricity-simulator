import 'calculator.dart';

/// Data passed from Page 1 to Page 2 (like employee.dart in the week 7 app).
class Appliance {
  final String name;
  final double watts;
  final double hoursPerDay;
  final double days;
  final double pricePerKwh;

  const Appliance({
    required this.name,
    required this.watts,
    required this.hoursPerDay,
    required this.days,
    required this.pricePerKwh,
  });

  double get energyKwh =>
      Calculator.energyKwh(watts: watts, hoursPerDay: hoursPerDay, days: days);

  double get cost => Calculator.cost(kwh: energyKwh, pricePerKwh: pricePerKwh);
}
