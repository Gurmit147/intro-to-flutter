import 'package:flutter/material.dart';
import 'pages/navigation.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Car App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Navigation(),
    );
  }
}
