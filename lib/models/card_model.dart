class CardModel {
  final int? id;
  final String cardName;
  final String cardNumber;
  final DateTime expiryDate;
  final String barcode;
  final String? imagePath;

  CardModel({
    this.id,
    required this.cardName,
    required this.cardNumber,
    required this.expiryDate,
    required this.barcode,
    this.imagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'cardName': cardName,
      'cardNumber': cardNumber,
      'expiryDate': expiryDate.toIso8601String(),
      'barcode': barcode,
      'imagePath': imagePath,
    };
  }

  factory CardModel.fromMap(Map<String, dynamic> map) {
    return CardModel(
      id: map['id'],
      cardName: map['cardName'],
      cardNumber: map['cardNumber'],
      expiryDate: DateTime.parse(map['expiryDate']),
      barcode: map['barcode'],
      imagePath: map['imagePath'],
    );
  }
}
