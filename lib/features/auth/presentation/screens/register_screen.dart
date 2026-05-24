import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/route_paths.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../providers/auth_providers.dart';
import '../providers/auth_state.dart';

/// Registration screen for new users to complete their profile.
class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _stateController = TextEditingController();
  final _cityController = TextEditingController();
  final _pincodeController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _stateController.dispose();
    _cityController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    if (_formKey.currentState?.validate() ?? false) {
      try {
        await ref.read(authNotifierProvider.notifier).completeProfile(
              name: _nameController.text.trim(),
              stateValue: _stateController.text.trim(),
              city: _cityController.text.trim(),
              pincode: _pincodeController.text.trim(),
            );
      } catch (error) {
        if (!mounted) return;
        SnackbarUtils.showApiError(context, error);
        ref.read(authNotifierProvider.notifier).clearError();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);
    final isLoading = authState.isLoading;
    final mobile = authState.signupMobile ?? '';

    ref.listen<AuthState>(authNotifierProvider, (previous, next) {
      next.whenOrNull(
        authenticated: (_) => context.go(RoutePaths.dashboard),
      );
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Complete Profile')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.horizontalPadding(context),
              vertical: AppSpacing.lg,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: Responsive.contentMaxWidth(context),
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Create your profile',
                      style: context.textTheme.headlineSmall,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      mobile.isNotEmpty
                          ? 'Complete registration for +91 $mobile'
                          : 'Tell us a bit about yourself to get started.',
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.onSurface.withValues(
                          alpha: 0.6,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    CustomTextField(
                      label: 'Full Name',
                      hint: 'Enter your name',
                      controller: _nameController,
                      textInputAction: TextInputAction.next,
                      prefixIcon: const Icon(Icons.person_outline),
                      enabled: !isLoading,
                      validator: (value) =>
                          Validators.validateRequired(value, 'Name'),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    CustomTextField(
                      label: 'State',
                      hint: 'Enter your state',
                      controller: _stateController,
                      textInputAction: TextInputAction.next,
                      prefixIcon: const Icon(Icons.map_outlined),
                      enabled: !isLoading,
                      validator: (value) =>
                          Validators.validateRequired(value, 'State'),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    CustomTextField(
                      label: 'City',
                      hint: 'Enter your city',
                      controller: _cityController,
                      textInputAction: TextInputAction.next,
                      prefixIcon: const Icon(Icons.location_city_outlined),
                      enabled: !isLoading,
                      validator: (value) =>
                          Validators.validateRequired(value, 'City'),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    CustomTextField(
                      label: 'Pincode',
                      hint: '123456',
                      controller: _pincodeController,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.done,
                      maxLength: 6,
                      prefixIcon: const Icon(Icons.pin_outlined),
                      enabled: !isLoading,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      validator: Validators.validatePincode,
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    PrimaryButton(
                      label: 'Complete Registration',
                      isLoading: isLoading,
                      onPressed: isLoading ? null : _onSubmit,
                    ),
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
