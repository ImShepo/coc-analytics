import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// Screens opened from a shared link can be the first route in the stack.
void popOrGoHome(BuildContext context) {
  final navigator = Navigator.of(context);
  if (navigator.canPop()) {
    navigator.pop();
    return;
  }
  context.go('/home');
}
