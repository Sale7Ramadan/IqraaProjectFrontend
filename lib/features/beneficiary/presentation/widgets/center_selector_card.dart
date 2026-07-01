import 'package:flutter/material.dart';
import 'package:iqra_equestrian_schools/core/theme/app_colors.dart';
import 'package:iqra_equestrian_schools/core/theme/app_text_styles.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_button.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_dropdown.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/entities/center.dart'
    as beneficiary;

class CenterSelectorCard extends StatelessWidget {
  const CenterSelectorCard({
    super.key,
    required this.centers,
    required this.selectedCenter,
    required this.onCenterChanged,
    required this.onSubmit,
    required this.isSubmitting,
  });

  final List<beneficiary.Center> centers;
  final beneficiary.Center? selectedCenter;
  final ValueChanged<beneficiary.Center?> onCenterChanged;
  final VoidCallback onSubmit;
  final bool isSubmitting;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('إرسال طلب انضمام', style: AppTextStyles.titleMedium),
          const SizedBox(height: 18),
          AppDropdown<beneficiary.Center>(
            label: 'اختر المركز',
            items: centers,
            value: selectedCenter,
            itemLabel: (center) => center.name,
            onChanged: onCenterChanged,
          ),
          if (selectedCenter != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    selectedCenter!.name,
                    style: const TextStyle(
                      color: AppColors.navy,
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'الموقع: ${selectedCenter!.location}',
                    style: AppTextStyles.body,
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 20),
          AppButton(
            label: 'إرسال الطلب',
            icon: Icons.send_rounded,
            isLoading: isSubmitting,
            onPressed: selectedCenter == null ? null : onSubmit,
          ),
        ],
      ),
    );
  }
}
