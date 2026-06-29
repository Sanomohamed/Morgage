import 'dart:math' as math;

import '../models/mortgage_models.dart';

class MortgageCalculator {
  MortgageCalculator._();

  static MortgageResult calculate(MortgageInput input) {
    final principal = input.principal;
    final ratePerPeriod = input.annualInterestRate / 100 / input.paymentFrequency.periodsPerYear;
    final totalPeriods = input.termYears * input.paymentFrequency.periodsPerYear;

    if (principal <= 0 || ratePerPeriod <= 0 || totalPeriods <= 0) {
      return MortgageResult.zero();
    }

    final periodicPayment = principal * ratePerPeriod /
        (1 - (1 + ratePerPeriod).pow(-totalPeriods));
    final totalPayment = periodicPayment * totalPeriods;
    final totalInterest = totalPayment - principal;

    return MortgageResult(
      periodicPayment: periodicPayment,
      totalPayment: totalPayment,
      totalInterest: totalInterest,
      paymentFrequencyLabel: input.paymentFrequency.label,
    );
  }
}

extension _NumExtensions on num {
  double pow(num exponent) => math.pow(this, exponent).toDouble();
}
