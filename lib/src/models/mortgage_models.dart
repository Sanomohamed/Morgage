enum PaymentFrequency {
  monthly(label: 'Monthly', periodsPerYear: 12),
  biweekly(label: 'Biweekly', periodsPerYear: 26),
  weekly(label: 'Weekly', periodsPerYear: 52);

  const PaymentFrequency({required this.label, required this.periodsPerYear});

  final String label;
  final int periodsPerYear;
}

class MortgageInput {
  MortgageInput({
    required this.principal,
    required this.annualInterestRate,
    required this.termYears,
    this.paymentFrequency = PaymentFrequency.monthly,
  });

  final double principal;
  final double annualInterestRate;
  final int termYears;
  final PaymentFrequency paymentFrequency;
}

class MortgageResult {
  const MortgageResult({
    required this.periodicPayment,
    required this.totalPayment,
    required this.totalInterest,
    required this.paymentFrequencyLabel,
  });

  factory MortgageResult.zero() {
    return const MortgageResult(
      periodicPayment: 0,
      totalPayment: 0,
      totalInterest: 0,
      paymentFrequencyLabel: 'Monthly',
    );
  }

  final double periodicPayment;
  final double totalPayment;
  final double totalInterest;
  final String paymentFrequencyLabel;
}
