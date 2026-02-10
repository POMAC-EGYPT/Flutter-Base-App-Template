import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr('home.title'))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          tr('home.subtitle'),
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
    );
  }
}
