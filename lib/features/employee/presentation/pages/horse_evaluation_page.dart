import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iqra_equestrian_schools/app/router/route_names.dart';
import 'package:iqra_equestrian_schools/core/theme/app_colors.dart';
import 'package:iqra_equestrian_schools/core/theme/app_text_styles.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_button.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_shell.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_sidebar.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_snackbar.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_text_field.dart';
import 'package:iqra_equestrian_schools/features/auth/presentation/cubit/auth_cubit.dart';

class HorseEvaluationPage extends StatefulWidget {
  const HorseEvaluationPage({super.key});

  @override
  State<HorseEvaluationPage> createState() => _HorseEvaluationPageState();
}

class _HorseEvaluationPageState extends State<HorseEvaluationPage> {
  final _dateController = TextEditingController();
  String? _selectedHorse;
  final Map<String, String> _answers = {};

  static const _horses = ['أصلهان', 'برق', 'شام'];
  static const _options = ['ممتاز', 'جيد', 'سيء', 'توجد مشكلة'];
  static const _items = [
    'الوقوف طبيعي',
    'نشاط واستجابة',
    'الأكل طبيعي',
    'لا يوجد مغص',
    'العين/الأنف/الفم',
    'الجسم (جروح/تورم)',
    'الأرجل والحوافر',
    'التنظيف',
    'شرب الماء',
    'الروث والبول',
    'جاهزية للعمل',
    'نظافة الغرفة',
  ];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _dateController.text =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthCubit>().state.user;

    return AppShell(
      sidebar: AppSidebar(
        title: 'نادي الخيل',
        subtitle: user?.centerName,
        items: [
          AppSidebarItem(
            label: 'الرئيسية',
            icon: Icons.home_rounded,
            onTap: () => context.go(RouteNames.employee),
          ),
          AppSidebarItem(
            label: 'تقييم الخيول',
            icon: Icons.assignment_rounded,
            isActive: true,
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
          const _EvaluationHeader(),
          const SizedBox(height: 22),
          _EvaluationForm(
            selectedHorse: _selectedHorse,
            horses: _horses,
            dateController: _dateController,
            onHorseChanged: (value) => setState(() => _selectedHorse = value),
            answers: _answers,
            options: _options,
            items: _items,
            onAnswerChanged: (item, value) {
              setState(() => _answers[item] = value);
            },
            onSave: () {
              AppSnackBar.info(context, 'سيتم ربط حفظ التقييم لاحقا');
            },
          ),
        ],
      ),
    );
  }
}

class _EvaluationHeader extends StatelessWidget {
  const _EvaluationHeader();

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
          Text('تقييم الخيول', style: AppTextStyles.titleLarge),
          SizedBox(height: 10),
          Text(
            'تسجيل التقييم اليومي التفصيلي لحالة الخيل',
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }
}

class _EvaluationForm extends StatelessWidget {
  const _EvaluationForm({
    required this.selectedHorse,
    required this.horses,
    required this.dateController,
    required this.onHorseChanged,
    required this.answers,
    required this.options,
    required this.items,
    required this.onAnswerChanged,
    required this.onSave,
  });

  final String? selectedHorse;
  final List<String> horses;
  final TextEditingController dateController;
  final ValueChanged<String?> onHorseChanged;
  final Map<String, String> answers;
  final List<String> options;
  final List<String> items;
  final void Function(String item, String value) onAnswerChanged;
  final VoidCallback onSave;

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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('بيانات التقييم', style: AppTextStyles.titleMedium),
          const SizedBox(height: 18),
          DropdownButtonFormField<String>(
            initialValue: selectedHorse,
            decoration: const InputDecoration(labelText: 'اختر الحصان'),
            items: horses
                .map(
                  (horse) => DropdownMenuItem<String>(
                    value: horse,
                    child: Text(horse),
                  ),
                )
                .toList(),
            onChanged: onHorseChanged,
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: dateController,
            label: 'التاريخ',
            readOnly: true,
            suffixIcon: const Icon(Icons.calendar_today_rounded),
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                firstDate: DateTime(2020),
                lastDate: DateTime(2100),
                initialDate: DateTime.now(),
              );
              if (picked != null) {
                dateController.text =
                    '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
              }
            },
          ),
          const SizedBox(height: 24),
          ...items.map(
            (item) => _EvaluationItem(
              item: item,
              options: options,
              value: answers[item],
              onChanged: (value) {
                if (value != null) onAnswerChanged(item, value);
              },
            ),
          ),
          const SizedBox(height: 12),
          AppButton(
            label: 'حفظ التقييم',
            icon: Icons.save_rounded,
            onPressed: onSave,
          ),
        ],
      ),
    );
  }
}

class _EvaluationItem extends StatelessWidget {
  const _EvaluationItem({
    required this.item,
    required this.options,
    required this.value,
    required this.onChanged,
  });

  final String item;
  final List<String> options;
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
            item,
            style: const TextStyle(
              color: AppColors.navy,
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          RadioGroup<String>(
            groupValue: value,
            onChanged: onChanged,
            child: Wrap(
              spacing: 10,
              runSpacing: 2,
              children: options
                  .map(
                    (option) => SizedBox(
                      width: 150,
                      child: RadioListTile<String>(
                        value: option,
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        title: Text(
                          option,
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
