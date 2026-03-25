import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/add_card_screen.dart';
import 'screens/card_detail_screen.dart';
import 'screens/barcode_screen.dart';
import 'screens/settings_screen.dart';
import 'providers/card_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CardProvider()),
      ],
      child: LoyaltyCardApp(),
    ),
  );
}

class LoyaltyCardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Loyalty Card Storage App',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/home': (context) => HomeScreen(),
        '/add': (context) => AddCardScreen(),
        '/detail': (context) => CardDetailScreen(),
        '/barcode': (context) => BarcodeScreen(),
        '/settings': (context) => SettingsScreen(),
      },
    );
  }
}
