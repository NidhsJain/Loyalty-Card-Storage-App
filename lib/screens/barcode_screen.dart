import 'package:flutter/material.dart';
import '../models/card_model.dart';
import '../services/encryption_service.dart';
import 'package:barcode_widget/barcode_widget.dart';

class BarcodeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final CardModel card = ModalRoute.of(context)!.settings.arguments as CardModel;
    final encryptionService = EncryptionService();
    final decryptedNumber = encryptionService.decrypt(card.cardNumber);
    return Scaffold(
      backgroundColor: Color(0xFFF7F7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Color(0xFF3A3DFF)),
        title: Text('Barcode', style: TextStyle(color: Color(0xFF3A3DFF), fontWeight: FontWeight.bold)),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                card.cardName,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Color(0xFF3A3DFF)),
              ),
              SizedBox(height: 24),
              BarcodeWidget(
                barcode: Barcode.code128(),
                data: card.barcode.isNotEmpty ? card.barcode : decryptedNumber,
                width: 260,
                height: 100,
                drawText: false,
              ),
              SizedBox(height: 24),
              Text(
                card.barcode.isNotEmpty ? card.barcode : decryptedNumber,
                style: TextStyle(fontSize: 20, letterSpacing: 2, color: Colors.black87),
              ),
              SizedBox(height: 32),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF3A3DFF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  minimumSize: Size(double.infinity, 48),
                ),
                onPressed: () => Navigator.pop(context),
                child: Text('Done', style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
