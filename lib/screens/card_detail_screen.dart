import 'package:flutter/material.dart';
import '../models/card_model.dart';
import '../services/encryption_service.dart';

class CardDetailScreen extends StatelessWidget {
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
        title: Text(card.cardName, style: TextStyle(color: Color(0xFF3A3DFF), fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: [Color(0xFF3A3DFF), Color(0xFF8F5CFF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.credit_card, color: Colors.white, size: 32),
                  SizedBox(height: 8),
                  Text(card.cardName, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                  SizedBox(height: 4),
                  Text('**** **** ${decryptedNumber.substring(decryptedNumber.length - 4)}', style: TextStyle(color: Colors.white70, fontSize: 18, letterSpacing: 2)),
                  SizedBox(height: 8),
                  Text('Expiry: ${card.expiryDate.toLocal().toString().split(' ')[0]}', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF3A3DFF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  minimumSize: Size(double.infinity, 48),
                ),
                onPressed: () => Navigator.pushNamed(context, '/barcode', arguments: card),
                child: Text('View Barcode', style: TextStyle(fontSize: 18)),
              ),
            ),
            SizedBox(height: 32),
            Text('Recent Activity', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text('No recent activity.', style: TextStyle(color: Colors.grey[600])),
            ),
            SizedBox(height: 24),
            Text('Exclusive Offers', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text('No offers available.', style: TextStyle(color: Colors.grey[600])),
            ),
          ],
        ),
      ),
    );
  }
}
