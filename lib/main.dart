import 'package:flutter/material.dart';
import 'package:simple_example_provider/app/app_module.dart';
import 'package:simple_example_provider/app/app_widget.dart';

void main() {
  runApp(
    const AppModule(
      child: AppWidget(),
    ),
  ); //isso e o child
}
