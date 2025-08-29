import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_market_app/my_admin_splash_view.dart';
import 'package:my_market_app/my_custom_sensitive_data.dart';
import 'package:my_market_app/my_custom_simple_bloc_observer.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  await Supabase.initialize(url: kProjectUrL, anonKey: kAnonKey);
  Bloc.observer = MyCustomSimpLeBLocObserver();
  runApp(
    // DevicePreview(
    //   enabled: true,
    //   builder: (context) => const MyMarketAdminAPP(),
    // ),
    const MyMarketAdminAPP(),
  );
}

class MyMarketAdminAPP extends StatelessWidget {
  const MyMarketAdminAPP({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.lumanosimoTextTheme().apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
        brightness: Brightness.dark,
      ),
      home: const MyCustomAdminSpLashView(),
    );
  }
}
// Admin EmaiL => admintest2025@gmail.com
// Admin Password => SS0123456