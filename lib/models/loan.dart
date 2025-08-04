class Loan {
  final String id;
  final String type; // e.g. Home, Car, Personal
  final String lender;
  final double principal;
  final double interestRate;
  final int tenureMonths;
  final DateTime startDate;
  final DateTime dueDate;
  final double emi;
  final double paidAmount;

  Loan({
    required this.id,
    required this.type,
    required this.lender,
    required this.principal,
    required this.interestRate,
    required this.tenureMonths,
    required this.startDate,
    required this.dueDate,
    required this.emi,
    required this.paidAmount,
  });
}
