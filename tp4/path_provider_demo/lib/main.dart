import 'package:flutter/material.dart';
import 'file_storage_demo.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Path Provider Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: FileStorageDemo(),
    );
  }
}
