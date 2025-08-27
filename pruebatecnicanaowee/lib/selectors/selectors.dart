import '../models/app_state.dart';
import '../models/auth_state.dart';

AuthStatus selectAuthStatus(AppState s) => s.auth.status;
String? selectEmail(AppState s) => s.auth.email;
bool selectIsDark(AppState s) => s.isDark;
