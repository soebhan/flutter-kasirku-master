import 'package:kasirku/providers/cart_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kasirku/themes.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart'; // Untuk memakai kIsWeb
//import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';


import 'pages/login.dart';

void main() {
   WidgetsFlutterBinding.ensureInitialized();

  // Jika dijalankan di browser (Web), gunakan databaseFactoryFfiWeb
  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }
  
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MainApp(),
      
    ),
    
  );

  
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppThemes.light,
      home: LoginPage(),
    );
  }

  }

