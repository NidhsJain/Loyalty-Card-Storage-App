import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/card_provider.dart';
import '../models/card_model.dart';
import '../services/encryption_service.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class AddCardScreen extends StatefulWidget {
  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _barcodeController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  bool _scanning = false;

  void _onBarcodeScanned(String code) {
    setState(() {
      _barcodeController.text = code;
      _scanning = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final encryptionService = EncryptionService();
    return Scaffold(
      backgroundColor: Color(0xFFF7F7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text('Add New Card', style: TextStyle(color: Color(0xFF3A3DFF), fontWeight: FontWeight.bold)),
        iconTheme: IconThemeData(color: Color(0xFF3A3DFF)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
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
                  Text('CARD NAME', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey[700])),
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(hintText: 'e.g. Starbucks'),
                    validator: (value) => value!.isEmpty ? 'Enter card name' : null,
                  ),
                  SizedBox(height: 16),
                  Text('CARD NUMBER', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey[700])),
                  TextFormField(
                    controller: _numberController,
                    decoration: InputDecoration(hintText: 'e.g. 1234 5678'),
                    validator: (value) => value!.isEmpty ? 'Enter card number' : null,
                  ),
                  SizedBox(height: 16),
                  Text('EXPIRY DATE', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey[700])),
                  TextFormField(
                    controller: _expiryController,
                    decoration: InputDecoration(hintText: 'YYYY-MM-DD'),
                  ),
                  SizedBox(height: 16),
                  Text('BARCODE NUMBER', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey[700])),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _barcodeController,
                          decoration: InputDecoration(hintText: 'Scan or enter'),
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.qr_code_scanner, color: Color(0xFF3A3DFF)),
                        onPressed: () {
                          setState(() {
                            _scanning = true;
                          });
                        },
                      ),
                    ],
                  ),
                  if (_scanning)
                    Container(
                      height: 200,
                      margin: EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xFF3A3DFF)),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: MobileScanner(
                        onDetect: (capture) {
                          final barcode = capture.barcodes.first;
                          if (barcode.rawValue != null) {
                            _onBarcodeScanned(barcode.rawValue!);
                          }
                        },
                      ),
                    ),
                  SizedBox(height: 24),
                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        backgroundColor: Color(0xFF3A3DFF),
                      ),
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          final encryptedNumber = encryptionService.encrypt(_numberController.text);
                          final card = CardModel(
                            cardName: _nameController.text,
                            cardNumber: encryptedNumber,
                            expiryDate: _expiryController.text.isNotEmpty ? DateTime.parse(_expiryController.text) : DateTime.now(),
                            barcode: _barcodeController.text,
                            imagePath: null,
                          );
                          await Provider.of<CardProvider>(context, listen: false).addCard(card);
                          Navigator.pop(context);
                        }
                      },
                      child: Text('Save Card', style: TextStyle(fontSize: 18)),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Your card data is encrypted and stored securely. You can scan or enter the barcode manually.',
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xFF3A3DFF),
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.add_card), label: 'Add'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
        currentIndex: 1,
        onTap: (i) {
          if (i == 0) Navigator.pushNamed(context, '/home');
          if (i == 2) Navigator.pushNamed(context, '/settings');
        },
      ),
    );
  }
}
