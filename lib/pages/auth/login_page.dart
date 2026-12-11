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
import 'forgot_password_page.dart';
import 'register_page.dart';

/// "Login to your account" screen.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  static const String routeName = '/login';

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pushReplacementNamed(EventsHomePage.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final strings = state.strings;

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
                    const SizedBox(height: 50),
                    Text(
                      strings['loginTitle'],
                      style: AppTextStyles.headingStyle(context),
                    ),
                    const SizedBox(height: 22),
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
                    const SizedBox(height: AppMetrics.fieldGap + 1),
                    AppTextField(
                      controller: _password,
                      hint: strings['passwordHint'],
                      prefixIcon: Icons.lock_outline_rounded,
                      obscure: true,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                      validator: (value) {
                        if ((value ?? '').isEmpty) return strings['requiredField'];
                        if ((value ?? '').length < 6) {
                          return strings['passwordShort'];
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 13),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: GestureDetector(
                        onTap: () => Navigator.of(context)
                            .pushNamed(ForgotPasswordPage.routeName),
                        child: Text(
                          strings['forgetPassword'],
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
                    ),
                    const SizedBox(height: 50),
                    PrimaryButton(
                      label: strings['login'],
                      onPressed: _submit,
                    ),
                    const SizedBox(height: 53),
                    Center(
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            '${strings['noAccount']} ',
                            style: TextStyle(
                              fontFamily: AppTextStyles.fontFamily,
                              fontSize: 13,
                              color: AppPalette.of(context).textSecondary,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Navigator.of(context)
                                .pushNamed(RegisterPage.routeName),
                            child: Text(
                              strings['signup'],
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
                      label: strings['loginWithGoogle'],
                      onPressed: () => _showGoogleNote(context),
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

  void _showGoogleNote(BuildContext context) {
    final strings = AppScope.of(context).strings;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(strings['googleSoon'])),
    );
  }
}
