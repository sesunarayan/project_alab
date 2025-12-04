import 'package:flutter/material.dart';
import 'routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Hiring Task App',
        theme: ThemeData(
         scaffoldBackgroundColor: Colors.white,
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white
          ),
      useMaterial3: true),
        initialRoute: '/login',
        routes: appRoutes,
      debugShowCheckedModeBanner: false,
    );
  }
}
