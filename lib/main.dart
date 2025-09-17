import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // necessário para async
  await Supabase.initialize(
    url: 'https://tmmitcgiikblvmdoxord.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRtbWl0Y2dpaWtibHZtZG94b3JkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQ2MDYwNDksImV4cCI6MjA3MDE4MjA0OX0.3de_hKIpUCQl72fapVvhiIwDdwEW0Pmf-kKuR2SRQCk',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gerenciador de Contatos',
      initialRoute: '/',
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
