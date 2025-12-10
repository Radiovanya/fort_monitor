import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auto_route/auto_route.dart';
import 'package:fort_monitor/presentation/screens/auth/auth_screen.dart';

@RoutePage()
class AuthRouter extends ConsumerWidget {
  const AuthRouter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Всегда показываем экран авторизации без проверки состояния
    return const AuthScreen();
  }
}
