import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iqra_equestrian_schools/app/di/service_locator.dart';
import 'package:iqra_equestrian_schools/app/router/route_names.dart';
import 'package:iqra_equestrian_schools/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:iqra_equestrian_schools/features/auth/presentation/pages/login_page.dart';
import 'package:iqra_equestrian_schools/features/auth/presentation/pages/register_page.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/presentation/cubit/beneficiary_cubit.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/presentation/pages/beneficiary_home_page.dart';
import 'package:iqra_equestrian_schools/features/employee/presentation/pages/employee_home_page.dart';
import 'package:iqra_equestrian_schools/features/employee/presentation/pages/horse_evaluation_page.dart';

class AppRouter {
  AppRouter(this._authCubit);

  final AuthCubit _authCubit;

  late final GoRouter router = GoRouter(
    initialLocation: RouteNames.login,
    refreshListenable: GoRouterRefreshStream(_authCubit.stream),
    redirect: (context, state) {
      final authState = _authCubit.state;
      final path = state.uri.path;
      final isAuthPage =
          path == RouteNames.login || path == RouteNames.register;

      if (authState.status == AuthStatus.initial ||
          authState.status == AuthStatus.loading) {
        return null;
      }

      if (authState.status != AuthStatus.authenticated) {
        return isAuthPage ? null : RouteNames.login;
      }

      final user = authState.user;
      final isBeneficiary = user?.isBeneficiary ?? false;
      final isEmployee = user?.isEmployee ?? false;

      if (isAuthPage) {
        if (isEmployee) return RouteNames.employee;
        return RouteNames.beneficiary;
      }

      if (isBeneficiary && path.startsWith('/employee')) {
        return RouteNames.beneficiary;
      }

      if (isEmployee && path.startsWith('/beneficiary')) {
        return RouteNames.employee;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: RouteNames.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: RouteNames.register,
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: RouteNames.beneficiary,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<BeneficiaryCubit>()..loadCenters(),
            child: const BeneficiaryHomePage(),
          );
        },
      ),
      GoRoute(
        path: RouteNames.employee,
        builder: (context, state) => const EmployeeHomePage(),
      ),
      GoRoute(
        path: RouteNames.horseEvaluation,
        builder: (context, state) => const HorseEvaluationPage(),
      ),
    ],
  );
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
