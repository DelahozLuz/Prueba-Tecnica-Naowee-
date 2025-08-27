import 'package:flutter_test/flutter_test.dart';

import 'package:pruebatecnicanaowee/actions/auth_actions.dart';
import 'package:pruebatecnicanaowee/models/auth_state.dart';
import 'package:pruebatecnicanaowee/reducers/auth_reducer.dart';

void main() {
  test('LoginRequest cambia a loading', () {
    const state = AuthState();
    final newState = authReducer(state, LoginRequest('a@a.com', '123456'));
    expect(newState.status, AuthStatus.loading);
  });

  test('LoginSuccess autentica y guarda email', () {
    const state = AuthState(status: AuthStatus.loading);
    final newState = authReducer(state, const LoginSuccess('test@redux.com'));
    expect(newState.status, AuthStatus.authenticated);
    expect(newState.email, 'test@redux.com');
  });

  test('LoginFailure pasa a error', () {
    const state = AuthState(status: AuthStatus.loading);
    final newState = authReducer(state, const LoginFailure('X'));
    expect(newState.status, AuthStatus.error);
  });

  test('Logout vuelve a unauthenticated', () {
    const state = AuthState(status: AuthStatus.authenticated, email: 'x@y.com');
    final newState = authReducer(state, const Logout());
    expect(newState.status, AuthStatus.unauthenticated);
    expect(newState.email, null);
  });
}
