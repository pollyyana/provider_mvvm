import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_example_provider/app/presentation/controller/user_controller.dart';

import 'data/repositories/user_repository.dart';

class AppModule extends StatelessWidget {
  final Widget child;

  const AppModule({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final dio = Dio();
    final userRepository = UserRepository(dio: dio);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => UserController(repository: userRepository),
        ),
      ],
      child: child,
    );
  }
}
