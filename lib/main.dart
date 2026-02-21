import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_recompensas/home_screen.dart';
import 'package:app_recompensas/screens/login_screen.dart';
import 'package:app_recompensas/services/auth_service.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AuthService(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthService>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Força de Vendas',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: auth.isAuthenticated
          ? const HomeScreen()
          : const LoginScreen(),
    );
  }
}
