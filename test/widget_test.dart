import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:farmar_hisab/app.dart';
import 'package:farmar_hisab/core/constants/app_constants.dart';
import 'package:farmar_hisab/core/storage/secure_storage_service.dart';

/// Test double that avoids platform secure storage calls.
class FakeSecureStorageService extends SecureStorageService {
  FakeSecureStorageService() : super(const FlutterSecureStorage());

  String? _accessToken;

  @override
  Future<void> saveAccessToken(String token) async {
    _accessToken = token;
  }

  @override
  Future<String?> getAccessToken() async => _accessToken;

  @override
  Future<void> deleteAccessToken() async {
    _accessToken = null;
  }

  @override
  Future<bool> hasAccessToken() async =>
      _accessToken != null && _accessToken!.isNotEmpty;
}

void main() {
  testWidgets('App builds successfully', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          secureStorageProvider.overrideWith(
            (ref) => FakeSecureStorageService(),
          ),
        ],
        child: const FarmarHisabApp(),
      ),
    );

    expect(find.text(AppConstants.appName), findsOneWidget);

    await tester.pump(AppConstants.splashDelay);
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
  });
}
