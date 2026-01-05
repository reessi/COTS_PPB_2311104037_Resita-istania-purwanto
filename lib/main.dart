import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// PASTIKAN IMPORT DI BAWAH INI ADA DAN BENAR
import 'controllers/task_controller.dart'; 
import 'presentation/pages/dashboard_page.dart';
import 'design_system/styles.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TaskController()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'COTS App',
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const DashboardPage(), // Panggil DashboardPage di sini
    );
  }
}