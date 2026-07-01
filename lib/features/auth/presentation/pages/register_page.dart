import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iqra_equestrian_schools/app/router/route_names.dart';
import 'package:iqra_equestrian_schools/core/theme/app_colors.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_button.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_snackbar.dart';
import 'package:iqra_equestrian_schools/core/widgets/app_text_field.dart';
import 'package:iqra_equestrian_schools/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:iqra_equestrian_schools/features/auth/presentation/widgets/auth_card.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.unauthenticated &&
            state.message != null) {
          AppSnackBar.success(context, state.message!);
          context.go(RouteNames.login);
        }

        if (state.status == AuthStatus.failure && state.message != null) {
          AppSnackBar.error(context, state.message!);
        }
      },
      child: AuthCard(
        title: 'إنشاء حساب',
        subtitle: 'أنشئ حسابك أولا ثم سجل الدخول لإرسال طلب الانضمام.',
        child: Form(
          key: _formKey,
          child: BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) {
              final isLoading = state.status == AuthStatus.loading;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppTextField(
                    controller: _usernameController,
                    label: 'اسم المستخدم',
                    validator: _requiredValidator,
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _passwordController,
                    label: 'كلمة المرور',
                    obscureText: _obscurePassword,
                    validator: _requiredValidator,
                    suffixIcon: IconButton(
                      tooltip: _obscurePassword
                          ? 'إظهار كلمة المرور'
                          : 'إخفاء كلمة المرور',
                      onPressed: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_rounded
                            : Icons.visibility_off_rounded,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _confirmPasswordController,
                    label: 'تأكيد كلمة المرور',
                    obscureText: _obscureConfirmPassword,
                    validator: _confirmPasswordValidator,
                    suffixIcon: IconButton(
                      tooltip: _obscureConfirmPassword
                          ? 'إظهار كلمة المرور'
                          : 'إخفاء كلمة المرور',
                      onPressed: () {
                        setState(
                          () => _obscureConfirmPassword =
                              !_obscureConfirmPassword,
                        );
                      },
                      icon: Icon(
                        _obscureConfirmPassword
                            ? Icons.visibility_rounded
                            : Icons.visibility_off_rounded,
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  AppButton(
                    label: 'إنشاء حساب',
                    icon: Icons.person_add_alt_1_rounded,
                    isLoading: isLoading,
                    onPressed: _submit,
                  ),
                  const SizedBox(height: 18),
                  TextButton(
                    onPressed: isLoading
                        ? null
                        : () => context.go(RouteNames.login),
                    child: const Text(
                      'لدي حساب بالفعل، تسجيل الدخول',
                      style: TextStyle(
                        color: AppColors.primaryBlue,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'هذا الحقل مطلوب';
    }
    return null;
  }

  String? _confirmPasswordValidator(String? value) {
    final requiredMessage = _requiredValidator(value);
    if (requiredMessage != null) return requiredMessage;
    if (value != _passwordController.text) {
      return 'كلمتا المرور غير متطابقتين';
    }
    return null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().register(
      username: _usernameController.text.trim(),
      password: _passwordController.text,
    );
  }
}
