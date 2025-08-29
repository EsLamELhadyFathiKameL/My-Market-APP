import 'package:flutter/material.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_method.dart';
import 'package:my_market_app/Views/Auth/Ui/my_login_view.dart';
import 'package:my_market_app/Views/Nav_Bar/Ui/my_main_home_view.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MyCustomSpLashView extends StatefulWidget {
  const MyCustomSpLashView({super.key});

  @override
  State<MyCustomSpLashView> createState() => _MyCustomSpLashViewState();
}

class _MyCustomSpLashViewState extends State<MyCustomSpLashView>
    with SingleTickerProviderStateMixin {
  late AnimationController animationControLLer;
  late Animation<Offset> textSLidingAnimation;
  @override
  void initState() {
    super.initState();
    myCustomTextSLidingAnimationMethod();
    myCustomNavigationToNextViewMethod();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 200,
              width: 200,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                image: DecorationImage(
                  image: AssetImage("Images/Market.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),
            SlideTransition(
              position: textSLidingAnimation,
              child: const Text(
                "WeLcome To Our Market",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void myCustomTextSLidingAnimationMethod() {
    animationControLLer = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    textSLidingAnimation = Tween<Offset>(
      begin: const Offset(0, 10),
      end: Offset.zero,
    ).animate(animationControLLer);
    animationControLLer.forward();
  }

  void myCustomNavigationToNextViewMethod() {
    Future.delayed(const Duration(seconds: 3), () {
      SupabaseClient cLient = Supabase.instance.client;
      if (!mounted) return;
      if (cLient.auth.currentUser == null) {
        myCustomNavigationMethod(context, const MyCustomLoginView());
      } else {
        myCustomNavigationMethod(context, const MyCustomMainHomeView());
      }
    });
  }
}
