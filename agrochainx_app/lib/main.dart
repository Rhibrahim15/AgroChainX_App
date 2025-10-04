import 'package:flutter/material.dart';
import 'package:agrochainx_app/screens/splash_screen.dart'; // Make sure this path is correct

void main() {
  runApp(const AgroChainXApp());
}

// Changed to StatelessWidget as dynamic locale changing is no longer needed.
// This widget simply sets up the MaterialApp with the basic configuration.
class AgroChainXApp extends StatelessWidget {
  const AgroChainXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AgroChainX', // Hardcoded app title (previously S.of(context).appTitle)
      theme: ThemeData(
        // Define your app's theme here. Example:
        primarySwatch: Colors.blue, 
        // You would typically define your fonts, colors, text themes here.
      ),
      // All localization delegates and supportedLocales are removed.
      home: const SplashScreen(), // Your app starts with SplashScreen
    );
  }
}