import 'package:flutter/material.dart';
import 'theme/galeria_colors.dart';
import 'features/admin_shell.dart';

void main() {
  runApp(const GaleriaApp());
}

class GaleriaApp extends StatelessWidget {
  const GaleriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GALERIA Coffee Shop - Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: GaleriaColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: GaleriaColors.primary,
          primary: GaleriaColors.primary,
        ),
        fontFamily: 'Sans',
      ),
      home: const AdminShell(),
    );
  }
}