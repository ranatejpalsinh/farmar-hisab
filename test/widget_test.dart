import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:farmar_hisab/app.dart';
import 'package:farmar_hisab/core/constants/app_constants.dart';
import 'package:farmar_hisab/core/storage/secure_storage_service.dart';
import 'package:farmar_hisab/features/auth/domain/entities/user.dart';
import 'package:farmar_hisab/features/auth/domain/repositories/auth_repository.dart';
import 'package:farmar_hisab/features/auth/presentation/providers/auth_providers.dart';
import 'package:farmar_hisab/features/auth/data/models/auth_user_response_model.dart';
import 'package:farmar_hisab/features/auth/data/models/send_otp_response_model.dart';
import 'package:farmar_hisab/features/auth/data/models/user_model.dart';
import 'package:farmar_hisab/features/auth/data/models/verify_otp_response_model.dart';

/// Fake auth repository for widget tests.
class FakeAuthRepository implements AuthRepository {
  @override
  Future<SendOtpResponseModel> sendOtp(String mobile) async {
    return SendOtpResponseModel(
      mobile: mobile,
      expiresInSeconds: 60,
    );
  }

  @override
  Future<VerifyOtpResponseModel> verifyOtp({
    required String mobile,
    required String otp,
  }) async {
    return VerifyOtpResponseModel(
      token: 'fake-token',
      tokenType: 'Bearer',
      isNewUser: false,
      user: UserModel(
        id: 1,
        name: 'Test User',
        mobile: mobile,
        state: 'Gujarat',
        city: 'Rajkot',
        pincode: '360001',
      ),
    );
  }

  @override
  Future<AuthUserResponseModel> completeProfile({
    required String name,
    required String state,
    required String city,
    required String pincode,
  }) async {
    return AuthUserResponseModel(
      token: 'fake-token',
      tokenType: 'Bearer',
      isNewUser: false,
      user: UserModel(
        id: 1,
        name: name,
        mobile: '9876543210',
        state: state,
        city: city,
        pincode: pincode,
      ),
    );
  }

  @override
  Future<User> getCurrentUser() async {
    return const User(
      id: 1,
      name: 'Test User',
      mobile: '9876543210',
      state: 'Gujarat',
      city: 'Rajkot',
      pincode: '360001',
    );
  }

  @override
  Future<void> logout() async {}

  @override
  Future<User?> restoreSession() async => null;

  @override
  Future<String?> getSignupPendingMobile() async => null;
}

/// In-memory secure storage for widget tests.
class FakeSecureStorageService extends SecureStorageService {
  FakeSecureStorageService() : super(const FlutterSecureStorage());
}

void main() {
  testWidgets('App builds and shows login after splash', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
          secureStorageProvider.overrideWith(
            (ref) => FakeSecureStorageService(),
          ),
        ],
        child: const FarmarHisabApp(),
      ),
    );

    expect(find.text(AppConstants.appName), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
  });
}
