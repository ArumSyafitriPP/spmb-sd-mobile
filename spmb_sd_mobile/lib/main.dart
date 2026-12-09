import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'app/controllers/pendaftaran_controller.dart';

import 'modules/dashboard/dashboard_screen.dart';

void main() {
  // Controller digunakan bersama selama aplikasi berjalan
  Get.put(PendaftaranController(), permanent: true);

  runApp(const SPMBSDApp());
}

class SPMBSDApp extends StatelessWidget {
  const SPMBSDApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'SPMB SD Mobile',
      debugShowCheckedModeBanner: false,

      // Konfigurasi bahasa Indonesia
      locale: const Locale('id', 'ID'),
      supportedLocales: const [
        Locale('id', 'ID'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF648B7A),
        ),
        useMaterial3: true,
      ),

      // Sementara untuk menguji halaman pendaftaran
      home: const DashboardScreen(),

      // Setelah selesai pengujian,
      // kembalikan menjadi:
      // home: const HomeScreen(),
    );
  }
}
