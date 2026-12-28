import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fittrack/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:fittrack/features/auth/presentation/pages/login_page.dart';
import 'package:fittrack/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:fittrack/main.dart';

void main() {
  // Retire l'écran puis laisse finir ses animations, sinon un minuteur reste actif
  Future<void> fermer(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 2));
  }

  Future<void> attendre(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
  }

  testWidgets('Au premier lancement, la présentation mène à la connexion',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(FitTrackApp(authRepository: MockAuthRepository()));
    await attendre(tester);
    expect(find.byType(OnboardingPage), findsOneWidget);

    await tester.tap(find.text('Suivant'));
    await attendre(tester);
    await tester.tap(find.text('Suivant'));
    await attendre(tester);
    await tester.tap(find.text("C'est parti !"));
    await attendre(tester);

    expect(find.byType(LoginPage), findsOneWidget);
    await fermer(tester);
  });

  testWidgets('Ensuite, l\'application ouvre directement la connexion',
      (tester) async {
    SharedPreferences.setMockInitialValues({'has_seen_onboarding': true});
    await tester.pumpWidget(FitTrackApp(authRepository: MockAuthRepository()));
    await attendre(tester);

    expect(find.byType(OnboardingPage), findsNothing);
    expect(find.byType(LoginPage), findsOneWidget);
    await fermer(tester);
  });
}
