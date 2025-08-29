import 'package:flutter/material.dart';
import 'package:my_market_app/Admin/Auth/View/my_admin_login_view.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_method.dart';

class MyCustomAdminSpLashView extends StatefulWidget {
  const MyCustomAdminSpLashView({super.key});

  @override
  State<MyCustomAdminSpLashView> createState() => _MyCustomSpLashViewState();
}

class _MyCustomSpLashViewState extends State<MyCustomAdminSpLashView>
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
        padding: const EdgeInsets.symmetric(horizontal: 35),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Container(
                height: 250,
                width: 250,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                  image: DecorationImage(
                    image: AssetImage("Images/Market.jpg"),
                    fit: BoxFit.fill,
                  ),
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
      if (!mounted) return;
      myCustomNavigationMethod(context, const MyCustomAdminLoginView());
    });
  }
}
