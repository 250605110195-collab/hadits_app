import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Kita akan membuat file-file ini di langkah berikutnya
import 'screens/home_screen.dart';
import 'screens/list_screen.dart';
import 'screens/detail_screen.dart';

void main() {
  runApp(const HaditsApp());
}

class HaditsApp extends StatelessWidget {
  const HaditsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Hadits',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA), // Warna background modern
        textTheme: GoogleFonts.nunitoTextTheme(
          Theme.of(context).textTheme, // Menggunakan font modern Nunito
        ),
      ),
      // Sistem Navigasi/Routing sesuai syarat UTS
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/list': (context) => const ListScreen(),
        // Detail screen biasanya di-push dengan data, tapi kita siapkan rutenya di sini
      },
    );
  }
}