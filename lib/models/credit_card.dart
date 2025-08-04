class CreditCard {
  final String id;
  final String name;
  final String cardNumber;
  final double creditLimit;
  final double currentBalance;
  final DateTime dueDate;
  final String bankName;
  final String cardType;
  final String color;
  final DateTime expiryDate;
  final String cvv;

  CreditCard({
    required this.id,
    required this.name,
    required this.cardNumber,
    required this.creditLimit,
    required this.currentBalance,
    required this.dueDate,
    required this.bankName,
    required this.cardType,
    required this.color,
    required this.expiryDate,
    required this.cvv,
  });

  double get availableCredit => creditLimit - currentBalance;
  double get usagePercentage => (currentBalance / creditLimit) * 100;
  bool get isOverLimit => currentBalance > creditLimit;
  bool get isNearLimit => usagePercentage > 80;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'cardNumber': cardNumber,
      'creditLimit': creditLimit,
      'currentBalance': currentBalance,
      'dueDate': dueDate.toIso8601String(),
      'bankName': bankName,
      'cardType': cardType,
      'color': color,
      'expiryDate': expiryDate.toIso8601String(),
      'cvv': cvv,
    };
  }

  factory CreditCard.fromJson(Map<String, dynamic> json) {
    return CreditCard(
      id: json['id'],
      name: json['name'],
      cardNumber: json['cardNumber'],
      creditLimit: json['creditLimit'].toDouble(),
      currentBalance: json['currentBalance'].toDouble(),
      dueDate: DateTime.parse(json['dueDate']),
      bankName: json['bankName'],
      cardType: json['cardType'],
      color: json['color'],
      expiryDate: DateTime.parse(json['expiryDate']),
      cvv: json['cvv'],
    );
  }

  CreditCard copyWith({
    String? id,
    String? name,
    String? cardNumber,
    double? creditLimit,
    double? currentBalance,
    DateTime? dueDate,
    String? bankName,
    String? cardType,
    String? color,
    DateTime? expiryDate,
    String? cvv,
  }) {
    return CreditCard(
      id: id ?? this.id,
      name: name ?? this.name,
      cardNumber: cardNumber ?? this.cardNumber,
      creditLimit: creditLimit ?? this.creditLimit,
      currentBalance: currentBalance ?? this.currentBalance,
      dueDate: dueDate ?? this.dueDate,
      bankName: bankName ?? this.bankName,
      cardType: cardType ?? this.cardType,
      color: color ?? this.color,
      expiryDate: expiryDate ?? this.expiryDate,
      cvv: cvv ?? this.cvv,
    );
  }
} 