import 'package:flutter/material.dart';
import 'package:iqra_equestrian_schools/core/theme/app_colors.dart';
import 'package:iqra_equestrian_schools/core/theme/app_text_styles.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_loading.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/entities/horse.dart';

class HorsesListCard extends StatelessWidget {
  const HorsesListCard({
    super.key,
    required this.horses,
    required this.isLoading,
  });

  final List<Horse> horses;
  final bool isLoading;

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
          const Text('خيول المركز', style: AppTextStyles.titleMedium),
          const SizedBox(height: 16),
          if (isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 18),
              child: AppLoading(),
            )
          else if (horses.isEmpty)
            const Text('لا توجد خيول لعرضها حاليا', style: AppTextStyles.body)
          else
            ...horses.map(
              (horse) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue.withValues(alpha: .12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.pets_rounded,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            horse.name,
                            style: const TextStyle(
                              color: AppColors.navy,
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                            ),
                          ),
                          if (horse.responsibleUserName != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              'المسؤول: ${horse.responsibleUserName}',
                              style: AppTextStyles.body,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
