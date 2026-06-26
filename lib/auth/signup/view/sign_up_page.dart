import 'dart:io';

import 'package:app_ui/app_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_instagram_clone/auth/auth.dart';
import 'package:flutter_instagram_clone/auth/signup/widgets/sign_up_button.dart';
import 'package:flutter_instagram_clone/auth/signup/widgets/widgets.dart';
import 'package:instagram_blocks_ui/instagram_blocks_ui.dart';
import 'package:notifications_repository/notifications_repository.dart';
import 'package:user_repository/user_repository.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(
        userRepository: context.read<UserRepository>(),
        notificationsRepository: context.read<NotificationsRepository>(),
      ),
      child: const SignUpview(),
    );
  }
}

class SignUpview extends StatefulWidget {
  const SignUpview({super.key});

  @override
  State<SignUpview> createState() => _SignUpviewState();
}

class _SignUpviewState extends State<SignUpview> {
  File? _avatarFile;
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      releaseFocus: true,
      resizeToAvoidBottomInset: true,
      body: AppConstrainedScrollView(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xlg),
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.xxxlg + AppSpacing.xlg),
            const AppLogo(
              fit: BoxFit.fitHeight,
            ),
            Expanded(
              child: Column(
                children: [
                  Align(
                    child: AvatarImagePicker(
                      onUpload: (_, avatarFile) {
                        setState(() => _avatarFile = avatarFile);
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  const SignUpForm(),
                  const SizedBox(height: AppSpacing.xlg),
                  SignUpButton(
                    avatarFile: _avatarFile,
                  ),
                ],
              ),
            ),
            // Login in accouunt button
            const SignInIntoAccountButton(),
          ],
        ),
      ),
    );
  }
}
