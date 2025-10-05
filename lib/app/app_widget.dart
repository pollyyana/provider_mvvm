import 'package:flutter/material.dart';

import 'presentation/views/user_page.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CRUD MVVM',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const UserPage(),
    );
  }
}
