import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

// ignore: non_constant_identifier_names
CustomTransitionPage AppTransitionPage(Widget child) {
  return CustomTransitionPage(
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: child,
      );
    },
    transitionDuration: const Duration(milliseconds: 500),
  );
}