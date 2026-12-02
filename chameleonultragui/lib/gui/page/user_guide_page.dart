import 'package:flutter/material.dart';

class UserGuidePage extends StatefulWidget {
  const UserGuidePage({super.key});

  @override
  UserGuidePageState createState() => UserGuidePageState();
}

class UserGuidePageState extends State<UserGuidePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Guide'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back',
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Center(
        child: Text(
          'User Guide',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}