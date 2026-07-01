import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iqra_equestrian_schools/core/theme/app_colors.dart';
import 'package:iqra_equestrian_schools/core/theme/app_text_styles.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_loading.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_shell.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_sidebar.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_snackbar.dart';
import 'package:iqra_equestrian_schools/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/presentation/cubit/beneficiary_cubit.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/presentation/widgets/center_selector_card.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/presentation/widgets/horses_list_card.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/presentation/widgets/pending_join_card.dart';

class BeneficiaryHomePage extends StatelessWidget {
  const BeneficiaryHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShell(
      sidebar: AppSidebar(
        title: 'المستفيد',
        items: [
          AppSidebarItem(
            label: 'الرئيسية',
            icon: Icons.home_rounded,
            isActive: true,
            onTap: () {},
          ),
          AppSidebarItem(
            label: 'تسجيل الخروج',
            icon: Icons.logout_rounded,
            onTap: () => context.read<AuthCubit>().logout(),
          ),
        ],
      ),
      child: BlocConsumer<BeneficiaryCubit, BeneficiaryState>(
        listener: (context, state) {
          if (state.status == BeneficiaryStatus.failure &&
              state.message != null) {
            AppSnackBar.error(context, state.message!);
          }

          if (state.status == BeneficiaryStatus.joinRequestSuccess &&
              state.message != null) {
            AppSnackBar.success(context, state.message!);
          }
        },
        builder: (context, state) {
          if (state.status == BeneficiaryStatus.loadingCenters) {
            return const SizedBox(height: 420, child: AppLoading());
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _HeaderCard(),
              const SizedBox(height: 22),
              if (state.status == BeneficiaryStatus.joinRequestSuccess &&
                  state.selectedCenter != null)
                PendingJoinCard(center: state.selectedCenter!)
              else ...[
                CenterSelectorCard(
                  centers: state.centers,
                  selectedCenter: state.selectedCenter,
                  isSubmitting:
                      state.status == BeneficiaryStatus.submittingJoinRequest,
                  onCenterChanged: (center) {
                    if (center != null) {
                      context.read<BeneficiaryCubit>().selectCenter(center);
                    }
                  },
                  onSubmit: () {
                    context.read<BeneficiaryCubit>().requestToJoin();
                  },
                ),
                if (state.selectedCenter != null) ...[
                  const SizedBox(height: 18),
                  HorsesListCard(
                    horses: state.horses,
                    isLoading: state.status == BeneficiaryStatus.loadingHorses,
                  ),
                ],
              ],
            ],
          );
        },
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('الصفحة الرئيسية للمستفيد', style: AppTextStyles.titleLarge),
          SizedBox(height: 10),
          Text(
            'اختر المركز المناسب ثم أرسل طلب الانضمام للمراجعة من قبل الإدارة.',
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }
}
