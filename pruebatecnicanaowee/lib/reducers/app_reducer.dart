import '../models/app_state.dart';
import '../reducers/auth_reducer.dart';
import '../reducers/theme_reducer.dart';

AppState appReducer(AppState state, dynamic action) => AppState(
      auth: authReducer(state.auth, action),
      isDark: themeReducer(state.isDark, action),
    );
