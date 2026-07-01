import 'package:flutter/material.dart';
import 'package:iqra_equestrian_schools/core/theme/app_colors.dart';
import 'package:iqra_equestrian_schools/core/theme/app_text_styles.dart';

class EmployeeDashboardCard extends StatelessWidget {
  const EmployeeDashboardCard({super.key, required this.username});

  final String username;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('مرحبا بك، $username', style: AppTextStyles.titleLarge),
          const SizedBox(height: 10),
          const Text(
            'يمكنك الوصول إلى المهام اليومية وتقييم الخيول من هنا.',
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }
}
