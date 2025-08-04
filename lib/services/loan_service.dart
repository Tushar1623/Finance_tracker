import '../models/loan.dart';
import 'package:flutter/foundation.dart';

class LoanService extends ChangeNotifier {
  final List<Loan> _loans = [];

  List<Loan> get loans => _loans;

  void addLoan(Loan loan) {
    _loans.add(loan);
    notifyListeners();
  }

  void editLoan(String id, Loan updatedLoan) {
    final index = _loans.indexWhere((l) => l.id == id);
    if (index != -1) {
      _loans[index] = updatedLoan;
      notifyListeners();
    }
  }

  void deleteLoan(String id) {
    _loans.removeWhere((l) => l.id == id);
    notifyListeners();
  }
}
