import 'dart:async';
import 'package:redux/redux.dart';
import '../models/app_state.dart';
import '../actions/auth_actions.dart';

List<Middleware<AppState>> createAuthMiddleware() => [
      TypedMiddleware<AppState, LoginRequest>(_login),
    ];

Future<void> _login(
  Store<AppState> store,
  LoginRequest action,
  NextDispatcher next,
) async {
 
  next(action);


  await Future.delayed(const Duration(seconds: 2));

  final email = action.email.trim().toLowerCase();
  const validEmail = 'test@redux.com';
  const validPassword = '123456';

  if (email == validEmail && action.password == validPassword) {
    store.dispatch(LoginSuccess(email));
  } else {
    store.dispatch(const LoginFailure('Credenciales inválidas'));
  }
}
