import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/route_paths.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/primary_button.dart';
import '../providers/auth_providers.dart';
import '../providers/auth_state.dart';
import '../widgets/otp_input_field.dart';

/// OTP verification screen with 6-box input and resend timer.
class OtpScreen extends ConsumerStatefulWidget {
  const OtpScreen({
    super.key,
    required this.mobile,
    this.expiresInSeconds = 60,
  });

  final String mobile;
  final int expiresInSeconds;

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  final _otpInputKey = GlobalKey<OtpInputFieldState>();
  String _otp = '';
  int _secondsRemaining = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer(widget.expiresInSeconds);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer(int seconds) {
    _timer?.cancel();
    setState(() => _secondsRemaining = seconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining <= 1) {
        timer.cancel();
        setState(() => _secondsRemaining = 0);
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  String get _formattedTimer {
    final minutes = (_secondsRemaining ~/ 60).toString().padLeft(1, '0');
    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  Future<void> _onVerify() async {
    final validationError = Validators.validateOtp(_otp);
    if (validationError != null) {
      SnackbarUtils.showError(context, validationError);
      return;
    }

    try {
      await ref.read(authNotifierProvider.notifier).verifyOtp(
            mobile: widget.mobile,
            otp: _otp,
          );
    } catch (error) {
      if (!mounted) return;
      SnackbarUtils.showApiError(context, error);
      ref.read(authNotifierProvider.notifier).clearError();
      _otpInputKey.currentState?.clear();
    }
  }

  Future<void> _onResend() async {
    if (_secondsRemaining > 0) return;

    try {
      final expiresInSeconds =
          await ref.read(authNotifierProvider.notifier).resendOtp(widget.mobile);
      if (!mounted) return;
      SnackbarUtils.showSuccess(context, 'OTP sent successfully.');
      _otpInputKey.currentState?.clear();
      setState(() => _otp = '');
      _startTimer(expiresInSeconds);
    } catch (error) {
      if (!mounted) return;
      SnackbarUtils.showApiError(context, error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);
    final isLoading = authState.isLoading;

    ref.listen<AuthState>(authNotifierProvider, (previous, next) {
      next.whenOrNull(
        authenticated: (_) => context.go(RoutePaths.dashboard),
        signupPending: (_) => context.go(RoutePaths.register),
      );
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Verify OTP')),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Enter OTP',
                    style: context.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'We sent a code to +91 ${widget.mobile}',
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurface.withValues(
                        alpha: 0.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  OtpInputField(
                    key: _otpInputKey,
                    enabled: !isLoading,
                    onChanged: (value) => setState(() => _otp = value),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  PrimaryButton(
                    label: 'Verify OTP',
                    isLoading: isLoading,
                    onPressed: isLoading ? null : _onVerify,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextButton(
                    onPressed:
                        _secondsRemaining > 0 || isLoading ? null : _onResend,
                    child: Text(
                      _secondsRemaining > 0
                          ? 'Resend in $_formattedTimer'
                          : 'Resend OTP',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
