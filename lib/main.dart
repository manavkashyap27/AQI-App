import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/aqi_monitor_screen.dart';
import 'providers/cart_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<CartProvider>(
      create: (ctx) => CartProvider(),
      child: MaterialApp(
        title: 'AQI Monitor',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          scaffoldBackgroundColor: Colors.grey[50],
          useMaterial3: true,
        ),
        home: const AQIMonitorScreen(),
      ),
    );
  }
}