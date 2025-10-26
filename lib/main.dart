import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/alloy_provider.dart';
import 'screens/alloy_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AlloyProvider()..loadAlloys(),
      child: MaterialApp(
        title: 'Material Alloy',
        theme: ThemeData(primarySwatch: Colors.blueGrey),
        home: const AlloyListScreen(),
      ),
    );
  }
}
