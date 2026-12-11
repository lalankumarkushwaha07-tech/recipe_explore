import 'package:flutter/material.dart';

import 'screens/main_shell.dart';

// Personalization: change this colour to your own theme colour.
const Color kAppSeedColor = Color(0xFFE65100);

void main() {
  runApp(const RecipeExplorerApp());
}

class RecipeExplorerApp extends StatelessWidget {
  const RecipeExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Personalization: this title is used by the app switcher.
      // The launcher label is set in android/app/src/main/AndroidManifest.xml
      // (android:label).
      title: 'Recipe Explorer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: kAppSeedColor),
      ),
      home: const MainShell(),
    );
  }
}
