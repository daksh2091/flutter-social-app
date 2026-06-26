import 'package:app_ui/app_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_instagram_clone/app/app.dart';
import 'package:flutter_instagram_clone/auth/login/login.dart';
import 'package:user_repository/user_repository.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(
        userRepository: context.read<UserRepository>(),
      ),
      child: const LoginView(),
    );
  }
}

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      releaseFocus: true,
      resizeToAvoidBottomInset: true,
      body: AppConstrainedScrollView(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xlg),
        child: Column(
          children: [
            const Gap.v(AppSpacing.xxxlg + AppSpacing.xxxlg),
            // App logo
            const AppLogo(
              height: AppSpacing.xxxlg,
              fit: BoxFit.fitWidth,
              width: double.infinity,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Login Form
                  const LoginForm(),
                  const Padding(
                    padding: EdgeInsets.only(
                      bottom: AppSpacing.md,
                      top: AppSpacing.xs,
                    ),
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: ForgotPasswordButton(),
                    ),
                  ),
                  // Sign in button
                  const Align(child: SignInButton()),
                  // Divider
                  Row(
                    children: <Widget>[
                      const Expanded(
                        child: AppDivider(
                          endIndent: AppSpacing.sm,
                          indent: AppSpacing.md,
                          height: 36,
                        ),
                      ),
                      Text(
                        'OR',
                        style: context.titleMedium,
                      ),
                      const Expanded(
                        child: AppDivider(
                          indent: AppSpacing.sm,
                          endIndent: AppSpacing.md,
                          height: 36,
                        ),
                      ),
                    ],
                  ),
                  Align(
                    child: AuthProviderSignInButton(
                      provider: AuthProvider.google,
                      onPressed: () =>
                          context.read<LoginCubit>().loginWithGoogle(),
                    ),
                  ),
                  Align(
                    child: AuthProviderSignInButton(
                      provider: AuthProvider.github,
                      onPressed: () =>
                          context.read<LoginCubit>().loginWithGithub(),
                    ),
                  ),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        // context.read<UserRepository>().logOut();
                        openSnackbar(
                          const SnackbarMessage.success(
                            title: 'Successfully opened snackbar!',
                          ),
                          clearIfQueue: true,
                        );
                      },
                      child: const Text('Show Snackbar'),
                    ),
                  ),
                  const Center(
                    child: ElevatedButton(
                      onPressed: closeSnackbars,
                      child: Text('Close All Snackbar'),
                    ),
                  ),
                ],
              ),
            ),
            const SignUpNewAccountButton(),
          ],
        ),
      ),
    );
  }
}
