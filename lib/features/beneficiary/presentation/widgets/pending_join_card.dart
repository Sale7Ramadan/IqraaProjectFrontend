import 'package:flutter/material.dart';
import 'package:iqra_equestrian_schools/core/theme/app_colors.dart';
import 'package:iqra_equestrian_schools/core/theme/app_text_styles.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/entities/center.dart'
    as beneficiary;

class PendingJoinCard extends StatelessWidget {
  const PendingJoinCard({super.key, required this.center});

  final beneficiary.Center center;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.success.withValues(alpha: .25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(
            Icons.hourglass_top_rounded,
            color: AppColors.success,
            size: 42,
          ),
          const SizedBox(height: 16),
          const Text(
            'لديك طلب انضمام معلق',
            textAlign: TextAlign.center,
            style: AppTextStyles.titleMedium,
          ),
          const SizedBox(height: 12),
          Text(
            'المركز الذي اخترته: ${center.name}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.navy,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'سيتم مراجعة الطلب من قبل مدير المركز أو المدير العام.',
            textAlign: TextAlign.center,
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }
}
