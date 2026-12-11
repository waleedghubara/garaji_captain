import 'package:flutter_test/flutter_test.dart';
import 'package:garaji_core/garaji_core.dart';

void main() {
  test('production captain environment defaults to the production API', () {
    final environment = AppEnvironment.fromDartDefine();

    expect(environment.env, Env.prod);
    expect(environment.app, AppKind.captain);
    expect(environment.useMock, isFalse);
  });
}
