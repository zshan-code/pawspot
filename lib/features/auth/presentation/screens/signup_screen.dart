import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/app_validators.dart';
import '../../../../core/widgets/app_states.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/auth_user.dart';
import '../controllers/auth_session_controller.dart';
import '../widgets/auth_page_scaffold.dart';
import '../widgets/social_auth_buttons.dart';

/// Creates a local account. Passwords are hashed before they touch SQLite.
class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key, this.addingAccount = false});

  final bool addingAccount;

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  bool _obscure = true;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return;
    setState(() => _error = null);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    FocusScope.of(context).unfocus();
    setState(() => _busy = true);
    try {
      await ref
          .read(sessionControllerProvider.notifier)
          .signUp(
            SignUpRequest(
              name: _name.text,
              email: _email.text,
              phone: _phone.text,
              password: _password.text,
            ),
          );
      if (!mounted) return;
      setState(() => _busy = false);
      unawaited(HapticFeedback.selectionClick());
      TextInput.finishAutofillContext();
      if (widget.addingAccount) context.go('/chats');
    } on AuthFailure catch (failure) {
      if (!mounted) return;
      setState(() => _error = failure.message);
    } catch (_) {
      if (!mounted) return;
      setState(
        () => _error = 'Could not create your account. Please try again.',
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _goBack() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/profile');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AuthPageScaffold(
      eyebrow: widget.addingAccount ? 'Another account' : 'Join Pawspot',
      title: 'Nice to meet you.',
      subtitle: 'A few details, and you can post an animal, offer care, or send a message.',
      onBack: _goBack,
      child: AutofillGroup(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextField(
                fieldKey: const Key('signup-name'),
                controller: _name,
                label: 'Name',
                hint: 'Amara Khan',
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.name],
                validator: AppValidators.name,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                fieldKey: const Key('signup-email'),
                controller: _email,
                label: 'Email',
                hint: 'you@example.com',
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                autocorrect: false,
                validator: AppValidators.email,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                fieldKey: const Key('signup-phone'),
                controller: _phone,
                label: 'Phone',
                hint: '0300 1234567',
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.telephoneNumber],
                validator: AppValidators.phone,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                fieldKey: const Key('signup-password'),
                controller: _password,
                label: 'Password',
                hint: 'At least 8 characters',
                obscureText: _obscure,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.newPassword],
                autocorrect: false,
                helperText: 'Use at least one letter and one number.',
                validator: AppValidators.password,
                suffixIcon: IconButton(
                  onPressed: () => setState(() => _obscure = !_obscure),
                  tooltip: _obscure ? 'Show password' : 'Hide password',
                  icon: Icon(
                    _obscure ? LucideIcons.eye : LucideIcons.eyeOff,
                    size: 19,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                fieldKey: const Key('signup-confirm'),
                controller: _confirm,
                label: 'Confirm password',
                hint: 'Repeat your password',
                obscureText: _obscure,
                textInputAction: TextInputAction.done,
                autocorrect: false,
                validator: (value) =>
                    AppValidators.confirmPassword(value, _password.text),
                onFieldSubmitted: (_) => _submit(),
              ),
              if (_error != null) ...[
                const SizedBox(height: AppSpacing.lg),
                FormErrorBanner(
                  key: const Key('signup-error'),
                  message: _error!,
                ),
              ],
              const SizedBox(height: AppSpacing.xl),
              FilledButton(
                key: const Key('signup-submit'),
                onPressed: _busy ? null : _submit,
                child: _busy
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Create account'),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Your account lives on this phone. You can add another account '
                'later and switch between them from your profile.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              const AppRule(label: 'or'),
              const SizedBox(height: AppSpacing.lg),
              const SocialAuthButtons(),
              const SizedBox(height: AppSpacing.xl),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    'Already have an account?',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go(
                          widget.addingAccount ? '/login?add=1' : '/login',
                        );
                      }
                    },
                    child: const Text('Sign in'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
