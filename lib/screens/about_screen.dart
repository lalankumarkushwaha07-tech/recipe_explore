import 'package:flutter/material.dart';

/// About screen: your name, student ID and photo (as in the Name Card app).
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  // Personalization: replace these with your own details.
  static const String studentName = 'Your Name';
  static const String studentId = '00000000';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipOval(
                child: Image.asset(
                  'assets/images/profile.jpg',
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 120,
                      height: 120,
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.person, size: 60),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Text(
                studentName,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text('Student ID: $studentId'),
              const SizedBox(height: 24),
              const Text(
                'Recipe Explorer browses, searches and saves recipes '
                'from TheMealDB.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
