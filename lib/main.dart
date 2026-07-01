import 'package:flutter/material.dart';
import 'package:iqra_equestrian_schools/app/app.dart';
import 'package:iqra_equestrian_schools/app/di/service_locator.dart';
import 'package:iqra_equestrian_schools/features/auth/presentation/cubit/auth_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  final authCubit = getIt<AuthCubit>();
  await authCubit.checkAuthStatus();
  runApp(IqraApp(authCubit: authCubit));
}
