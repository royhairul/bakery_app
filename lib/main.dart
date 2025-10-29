import 'package:flutter/material.dart';
import 'package:bakery_app/src/app/app.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart'; // <- import plugin

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Supabase
  await Supabase.initialize(
    url: 'https://slvpskvdhiuelrwacaup.supabase.co',
    anonKey:
        'sb_publishable_Ltjh7MoJkcueOd1C1ctvUg_um0yOhqX', // ganti dengan key asli
  );

  // Inisialisasi SharedPreferences sebelum runApp
  final prefs = await SharedPreferences.getInstance();
  // Contoh menyimpan data awal jika ingin
  await prefs.setString('welcome', 'Selamat datang di Bakery App!');
  runApp(const MyApp());
}
