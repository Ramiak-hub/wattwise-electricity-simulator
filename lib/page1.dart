import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'appliance.dart';
import 'calculator.dart';
import 'page2.dart';

/// Page 1: inputs. The arrow button validates and opens Page 2.
class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _wattsCtrl = TextEditingController();
  final _hoursCtrl = TextEditingController();
  final _daysCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();

  List<TextEditingController> get _all =>
      [_nameCtrl, _wattsCtrl, _hoursCtrl, _daysCtrl, _priceCtrl];

  @override
  void dispose() {
    for (final c in _all) {
      c.dispose();
    }
    super.dispose();
  }

  void _next() {
    if (!_formKey.currentState!.validate()) return;
    final appliance = Appliance(
      name: _nameCtrl.text.trim(),
      watts: Calculator.parse(_wattsCtrl.text)!,
      hoursPerDay: Calculator.parse(_hoursCtrl.text)!,
      days: Calculator.parse(_daysCtrl.text)!,
      pricePerKwh: Calculator.parse(_priceCtrl.text)!,
    );
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => Page2(appliance: appliance)),
    );
  }

  void _reset() {
    for (final c in _all) {
      c.clear();
    }
    _formKey.currentState!.reset();
  }

  Widget _numberField(
    TextEditingController controller,
    String label,
    String hint, {
    double? max,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: const OutlineInputBorder(),
        ),
        validator: (v) => Calculator.validatePositive(v, label: label, max: max),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('WattWise  ⚡  Page 1')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: TextFormField(
                      controller: _nameCtrl,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Appliance name',
                        hintText: 'e.g. Air Conditioner',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  _numberField(_wattsCtrl, 'Power (Watts)', 'e.g. 1500'),
                  _numberField(_hoursCtrl, 'Hours used per day', 'e.g. 5', max: 24),
                  _numberField(_daysCtrl, 'Number of days', 'e.g. 30', max: 366),
                  _numberField(_priceCtrl, 'Price per kWh', 'e.g. 0.20'),
                  const SizedBox(height: 4),
                  ElevatedButton(
                    onPressed: _next,
                    child: const Icon(Icons.chevron_right, size: 32),
                  ),
                  TextButton(onPressed: _reset, child: const Text('Reset')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
