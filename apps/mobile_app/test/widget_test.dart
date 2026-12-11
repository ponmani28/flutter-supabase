import 'package:flutter_test/flutter_test.dart';

import 'package:supabase_app/routes/app_routes.dart';

void main() {
  test('app routes are defined', () {
    expect(Routes.splash, '/splash');
    expect(Routes.login, '/login');
    expect(Routes.signup, '/signup');
    expect(Routes.home, '/home');
  });
}
