import 'package:flutter/cupertino.dart';

class AppAnimation {
  static Route animationModel1(Widget screen) {
    return PageRouteBuilder(
      pageBuilder: ((context, animation, secondaryAnimation) => screen),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
    );
  }

  static Route animationModle2(Widget screen) {
    return PageRouteBuilder(
      pageBuilder: ((context, animation, secondaryAnimation) => screen),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return CupertinoPageTransition(
          primaryRouteAnimation: animation,
          secondaryRouteAnimation: secondaryAnimation,
          linearTransition: true,
          child: child,
        );
      },
    );
  }
}
