import 'package:flutter/material.dart';
import '../models/card_model.dart';
import '../database/database_helper.dart';

class CardProvider with ChangeNotifier {
  List<CardModel> _cards = [];
  List<CardModel> get cards => _cards;

  Future<void> loadCards() async {
    _cards = await DatabaseHelper().getCards();
    notifyListeners();
  }

  Future<void> addCard(CardModel card) async {
    await DatabaseHelper().insertCard(card);
    await loadCards();
  }

  // Add update, delete, and sync methods as needed
}
