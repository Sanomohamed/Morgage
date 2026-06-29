import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../business/mortgage_calculator.dart';
import '../models/mortgage_models.dart';

class MortgagePage extends StatefulWidget {
  const MortgagePage({super.key});

  @override
  State<MortgagePage> createState() => _MortgagePageState();
}

class _MortgagePageState extends State<MortgagePage> {
  final _formKey = GlobalKey<FormState>();
  final _principalController = TextEditingController(text: '250000');
  final _rateController = TextEditingController(text: '4.5');
  final _termController = TextEditingController(text: '30');
  PaymentFrequency _frequency = PaymentFrequency.monthly;
  MortgageResult _result = MortgageResult.zero();

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    _termController.dispose();
    super.dispose();
  }

  void _calculate() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final input = MortgageInput(
      principal: double.parse(_principalController.text),
      annualInterestRate: double.parse(_rateController.text),
      termYears: int.parse(_termController.text),
      paymentFrequency: _frequency,
    );

    setState(() {
      _result = MortgageCalculator.calculate(input);
    });
  }

  String _formatCurrency(double value) {
    return value.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: const Text('Mortgage Load Calculator'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Estimate your payment with a clean calculator designed for web.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 24),
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            _buildNumberField(
                              controller: _principalController,
                              label: 'Loan Amount',
                              suffix: 'USD',
                            ),
                            const SizedBox(height: 16),
                            _buildNumberField(
                              controller: _rateController,
                              label: 'Annual Interest Rate',
                              suffix: '%',
                            ),
                            const SizedBox(height: 16),
                            _buildNumberField(
                              controller: _termController,
                              label: 'Loan Term (years)',
                            ),
                            const SizedBox(height: 16),
                            _buildFrequencyDropdown(),
                            const SizedBox(height: 24),
                            FilledButton.tonal(
                              onPressed: _calculate,
                              child: const Padding(
                                padding: EdgeInsets.symmetric(vertical: 14),
                                child: Text('Calculate Payment'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildResultPanel(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNumberField({
    required TextEditingController controller,
    required String label,
    String? suffix,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
      decoration: InputDecoration(
        labelText: label,
        suffixText: suffix,
        border: const OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Enter a valid number';
        }
        final parsed = double.tryParse(value);
        if (parsed == null || parsed <= 0) {
          return 'Enter a positive value';
        }
        return null;
      },
    );
  }

  Widget _buildFrequencyDropdown() {
    return DropdownButtonFormField<PaymentFrequency>(
      initialValue: _frequency,
      decoration: const InputDecoration(
        labelText: 'Payment Frequency',
        border: OutlineInputBorder(),
      ),
      items: PaymentFrequency.values
          .map(
            (frequency) => DropdownMenuItem(
              value: frequency,
              child: Text(frequency.label),
            ),
          )
          .toList(),
      onChanged: (value) {
        if (value == null) return;
        setState(() {
          _frequency = value;
        });
      },
    );
  }

  Widget _buildResultPanel(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Result', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            _buildResultRow('Payment frequency', _result.paymentFrequencyLabel),
            const Divider(height: 32),
            _buildResultRow('Periodic payment', '\$${_formatCurrency(_result.periodicPayment)}'),
            const SizedBox(height: 12),
            _buildResultRow('Total payment', '\$${_formatCurrency(_result.totalPayment)}'),
            const SizedBox(height: 12),
            _buildResultRow('Total interest', '\$${_formatCurrency(_result.totalInterest)}'),
          ],
        ),
      ),
    );
  }

  Widget _buildResultRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
      ],
    );
  }
}
