import 'package:flutter/material.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_metrics.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/brand_logo.dart';
import '../../core/widgets/or_divider.dart';
import '../../core/widgets/primary_button.dart';
import '../events/events_home_page.dart';
import 'login_page.dart';

/// "Create your account" screen.
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  static const String routeName = '/register';

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pushReplacementNamed(EventsHomePage.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppMetrics.pagePadding,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: AppMetrics.headerTopGap),
                    const Center(child: BrandLogo()),
                    const SizedBox(height: 52),
                    Text(
                      strings['registerTitle'],
                      style: AppTextStyles.headingStyle(context),
                    ),
                    const SizedBox(height: 22),
                    AppTextField(
                      controller: _name,
                      hint: strings['nameHint'],
                      prefixIcon: Icons.person_outline_rounded,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.name],
                      validator: (value) => (value ?? '').trim().isEmpty
                          ? strings['requiredField']
                          : null,
                    ),
                    const SizedBox(height: AppMetrics.fieldGap),
                    AppTextField(
                      controller: _email,
                      hint: strings['emailHint'],
                      prefixIcon: Icons.mail_outline_rounded,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.email],
                      validator: (value) {
                        final text = value?.trim() ?? '';
                        if (text.isEmpty) return strings['requiredField'];
                        if (!text.contains('@') || !text.contains('.')) {
                          return strings['emailInvalid'];
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppMetrics.fieldGap),
                    AppTextField(
                      controller: _password,
                      hint: strings['passwordHint'],
                      prefixIcon: Icons.lock_outline_rounded,
                      obscure: true,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.newPassword],
                      validator: (value) {
                        if ((value ?? '').isEmpty) return strings['requiredField'];
                        if ((value ?? '').length < 6) {
                          return strings['passwordShort'];
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppMetrics.fieldGap),
                    AppTextField(
                      controller: _confirm,
                      hint: strings['confirmPasswordHint'],
                      prefixIcon: Icons.lock_outline_rounded,
                      obscure: true,
                      textInputAction: TextInputAction.done,
                      validator: (value) {
                        if ((value ?? '').isEmpty) return strings['requiredField'];
                        if (value != _password.text) {
                          return strings['passwordMismatch'];
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 49),
                    PrimaryButton(label: strings['signUp'], onPressed: _submit),
                    const SizedBox(height: 37),
                    Center(
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            '${strings['haveAccount']} ',
                            style: TextStyle(
                              fontFamily: AppTextStyles.fontFamily,
                              fontSize: 13,
                              color: AppPalette.of(context).textSecondary,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Navigator.of(context)
                                .pushReplacementNamed(LoginPage.routeName),
                            child: Text(
                              strings['login'],
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                decoration: TextDecoration.underline,
                                decorationColor:
                                    Theme.of(context).colorScheme.primary,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 37),
                    OrDivider(label: strings['or']),
                    const SizedBox(height: 27),
                    GoogleButton(
                      label: strings['signUpWithGoogle'],
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(strings['googleSoon'])),
                        );
                      },
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
