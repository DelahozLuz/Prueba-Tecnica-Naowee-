import 'package:redux/redux.dart';
import '../models/auth_state.dart';
import '../actions/auth_actions.dart';

final Reducer<AuthState> authReducer = combineReducers<AuthState>([
  TypedReducer<AuthState, LoginRequest>(_onLoginRequest),
  TypedReducer<AuthState, LoginSuccess>(_onLoginSuccess),
  TypedReducer<AuthState, LoginFailure>(_onLoginFailure),
  TypedReducer<AuthState, Logout>(_onLogout),
]);

AuthState _onLoginRequest(AuthState state, LoginRequest action) =>
    state.copyWith(status: AuthStatus.loading, error: null);

AuthState _onLoginSuccess(AuthState state, LoginSuccess action) =>
    AuthState(status: AuthStatus.authenticated, email: action.email);

AuthState _onLoginFailure(AuthState state, LoginFailure action) =>
    AuthState(status: AuthStatus.error, error: action.message);

AuthState _onLogout(AuthState state, Logout action) =>
    const AuthState(status: AuthStatus.unauthenticated);
