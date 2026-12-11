import 'package:flutter/material.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_metrics.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/header_icon_button.dart';
import '../../core/widgets/primary_button.dart';
import 'login_page.dart';

/// "Forgot Password" screen: header, illustration, single action.
class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  static const String routeName = '/forgot';

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: AppMetrics.headerTopGap),
            SizedBox(
              height: AppMetrics.headerButtonSize,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Center(
                      child: Text(
                        strings['forgotTitle'],
                        style: AppTextStyles.appBarTitleStyle(context),
                      ),
                  ),
                  PositionedDirectional(
                    start: AppMetrics.pagePadding,
                    child: HeaderIconButton(
                      icon: Icons.chevron_left,
                      tooltip: 'Back',
                      onPressed: () {
                        if (Navigator.of(context).canPop()) {
                          Navigator.of(context).pop();
                        } else {
                          Navigator.of(context)
                              .pushReplacementNamed(LoginPage.routeName);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 45,
                  left: AppMetrics.pagePadding,
                  right: AppMetrics.pagePadding,
                ),
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Image.asset(
                      'assets/images/forgot_art.png',
                      height: 319,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppMetrics.pagePadding,
              ),
              child: PrimaryButton(
                label: strings['resetPassword'],
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(strings['resetSent'])),
                  );
                },
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
