import 'package:flutter/material.dart';

import 'appliance.dart';

/// Page 2: shows the estimate. The back arrow returns to Page 1.
class Page2 extends StatelessWidget {
  final Appliance appliance;

  const Page2({super.key, required this.appliance});

  static String _n(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(fontSize: 22);
    final name = appliance.name.isEmpty ? 'Appliance' : appliance.name;

    return Scaffold(
      appBar: AppBar(
        title: const Text('WattWise  ⚡  Page 2'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black54, width: 1.5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(name, style: style.copyWith(fontWeight: FontWeight.bold)),
                    Text('Power: ${_n(appliance.watts)} W', style: style),
                    Text('Hours/day: ${_n(appliance.hoursPerDay)}', style: style),
                    Text('Days: ${_n(appliance.days)}', style: style),
                    Text('Rate: \$${_n(appliance.pricePerKwh)}/kWh', style: style),
                    Text(
                      'Energy: ${appliance.energyKwh.toStringAsFixed(2)} kWh',
                      style: style,
                    ),
                    Text(
                      'Estimated Cost: \$${appliance.cost.toStringAsFixed(2)}',
                      style: style,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Icon(Icons.chevron_left, size: 32),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
