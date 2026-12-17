import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/db/demo_data_service.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/app_validators.dart';
import '../../../../core/widgets/app_states.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/auth_user.dart';
import '../controllers/auth_session_controller.dart';
import '../widgets/auth_page_scaffold.dart';
import '../widgets/social_auth_buttons.dart';

/// Email + password sign-in. Social providers explain that they are not
/// connected; nothing reaches the network.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key, this.addingAccount = false});

  final bool addingAccount;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _passwordFocus = FocusNode();

  bool _obscure = true;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _passwordFocus.dispose();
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
          .signIn(email: _email.text, password: _password.text);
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
      setState(() => _error = 'Could not sign in just now. Please try again.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _fillDemo() {
    setState(() {
      _error = null;
      _email.text = DemoDataService.demoPeople.first.email;
      _password.text = DemoDataService.demoPassword;
    });
    FocusScope.of(context).unfocus();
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
    final demo = DemoDataService.demoPeople.first;

    return AuthPageScaffold(
      eyebrow: widget.addingAccount ? 'Another account' : 'Welcome back',
      title: widget.addingAccount ? 'Add an account' : 'Good to see you.',
      subtitle: widget.addingAccount
          ? 'Sign in to keep this account on your device switcher.'
          : 'Sign in to pick up your listings, favourites and chats.',
      onBack: widget.addingAccount ? _goBack : null,
      child: AutofillGroup(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextField(
                fieldKey: const Key('login-email'),
                controller: _email,
                label: 'Email',
                hint: 'you@example.com',
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                autocorrect: false,
                prefixIcon: const Icon(LucideIcons.mail),
                validator: AppValidators.email,
                onFieldSubmitted: (_) => _passwordFocus.requestFocus(),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                fieldKey: const Key('login-password'),
                controller: _password,
                label: 'Password',
                hint: 'Your password',
                obscureText: _obscure,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.password],
                autocorrect: false,
                focusNode: _passwordFocus,
                prefixIcon: const Icon(LucideIcons.lock),
                suffixIcon: IconButton(
                  onPressed: () => setState(() => _obscure = !_obscure),
                  tooltip: _obscure ? 'Show password' : 'Hide password',
                  icon: Icon(
                    _obscure ? LucideIcons.eye : LucideIcons.eyeOff,
                    size: 19,
                  ),
                ),
                validator: (value) => (value == null || value.isEmpty)
                    ? 'Please enter your password.'
                    : null,
                onFieldSubmitted: (_) => _submit(),
              ),
              if (_error != null) ...[
                const SizedBox(height: AppSpacing.lg),
                FormErrorBanner(
                  key: const Key('login-error'),
                  message: _error!,
                ),
              ],
              const SizedBox(height: AppSpacing.xl),
              FilledButton(
                key: const Key('login-submit'),
                onPressed: _busy ? null : _submit,
                child: _busy
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Sign in'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppNote(
                icon: LucideIcons.flaskConical,
                title: 'Just looking around?',
                message: '${demo.email}  ·  ${DemoDataService.demoPassword}',
                trailing: TextButton(
                  onPressed: _fillDemo,
                  child: const Text('Use'),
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
                    'New to Pawspot?',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.push(
                      widget.addingAccount ? '/signup?add=1' : '/signup',
                    ),
                    child: const Text('Create an account'),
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
