import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Yahan apni Supabase API keys daalo
  await Supabase.initialize(
    url: 'https://epbeuchufxpmszxiykpk.supabase.co',  // <-- /rest/v1/ HATA DO
    anonKey: 'sb_publishable_g88NhsV3zOVOBq_I4JeuGQ_cdjq_TyM', 
  );
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Delivery App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const LoginScreen(),
    );
  }
}