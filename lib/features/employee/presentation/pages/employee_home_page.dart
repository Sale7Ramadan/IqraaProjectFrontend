import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iqra_equestrian_schools/app/router/route_names.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_shell.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_sidebar.dart';
import 'package:iqra_equestrian_schools/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:iqra_equestrian_schools/features/employee/presentation/widgets/employee_dashboard_card.dart';
import 'package:iqra_equestrian_schools/features/employee/presentation/widgets/horse_evaluation_action_card.dart';

class EmployeeHomePage extends StatelessWidget {
  const EmployeeHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthCubit>().state.user;
    final username = user?.username ?? 'الموظف';
    final centerName = user?.centerName;

    return AppShell(
      sidebar: AppSidebar(
        title: 'نادي الخيل',
        subtitle: centerName,
        items: [
          AppSidebarItem(
            label: 'الرئيسية',
            icon: Icons.home_rounded,
            isActive: true,
            onTap: () => context.go(RouteNames.employee),
          ),
          AppSidebarItem(
            label: 'تقييم الخيول',
            icon: Icons.assignment_rounded,
            onTap: () => context.go(RouteNames.horseEvaluation),
          ),
          AppSidebarItem(
            label: 'تسجيل الخروج',
            icon: Icons.logout_rounded,
            onTap: () => context.read<AuthCubit>().logout(),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EmployeeDashboardCard(username: username),
          const SizedBox(height: 22),
          HorseEvaluationActionCard(
            onTap: () => context.go(RouteNames.horseEvaluation),
          ),
        ],
      ),
    );
  }
}
