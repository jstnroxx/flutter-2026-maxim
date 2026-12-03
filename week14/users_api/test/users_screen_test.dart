// ignore_for_file: depend_on_referenced_packages

import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:users_api/core/fakes/fake_user_repository.dart';
import 'package:users_api/features/users/users_screen.dart';
import 'package:users_api/features/users/users_model.dart';
import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:users_api/features/settings/settings_model.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  testWidgets('shows the offline view and Retry', (WidgetTester tester) async {
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();

    final prefs = SharedPreferencesAsync();

    final UsersModel model = UsersModel(FakeUserRepository(fail: true));
    final loadFuture = model.load();
    await tester.pump(const Duration(seconds: 2));
    await loadFuture;

    await tester.pumpWidget(
      MaterialApp(
        home: MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: model),
            ChangeNotifierProvider(
              create: (_) => SettingsModel(
                prefs,
                dark: false,
                city: null,
              ),
            ),
          ],
          child: const UsersScreen(),
        ),
      ),
    );

    expect(find.text('No connection.'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
  });
}