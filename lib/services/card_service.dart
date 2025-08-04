import 'package:flutter/material.dart';
import '../models/credit_card.dart';

class CardService extends ChangeNotifier {
  List<CreditCard> _cards = [];
  bool _isLoading = false;

  List<CreditCard> get cards => _cards;
  bool get isLoading => _isLoading;

  double get totalOutstanding {
    return _cards.fold(0, (sum, card) => sum + card.currentBalance);
  }

  double get totalAvailableCredit {
    return _cards.fold(0, (sum, card) => sum + card.availableCredit);
  }

  double get totalCreditLimit {
    return _cards.fold(0, (sum, card) => sum + card.creditLimit);
  }

  List<CreditCard> get cardsWithUpcomingDue {
    final now = DateTime.now();
    final thirtyDaysFromNow = now.add(const Duration(days: 30));
    return _cards.where((card) => 
      card.dueDate.isAfter(now) && card.dueDate.isBefore(thirtyDaysFromNow)
    ).toList();
  }

  void loadMockData() {
    // Start with empty data - no mock data loaded
    _cards = [];
    _isLoading = false;
    notifyListeners();
  }

  void addCard(CreditCard card) {
    _cards.add(card);
    notifyListeners();
  }

  void updateCard(CreditCard card) {
    final index = _cards.indexWhere((c) => c.id == card.id);
    if (index != -1) {
      _cards[index] = card;
      notifyListeners();
    }
  }

  void deleteCard(String cardId) {
    _cards.removeWhere((card) => card.id == cardId);
    notifyListeners();
  }

  CreditCard? getCardById(String cardId) {
    try {
      return _cards.firstWhere((card) => card.id == cardId);
    } catch (e) {
      return null;
    }
  }

  void updateCardBalance(String cardId, double newBalance) {
    final index = _cards.indexWhere((c) => c.id == cardId);
    if (index != -1) {
      _cards[index] = _cards[index].copyWith(currentBalance: newBalance);
      notifyListeners();
    }
  }
} 