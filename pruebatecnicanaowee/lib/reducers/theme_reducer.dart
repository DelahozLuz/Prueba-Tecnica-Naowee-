import '../actions/theme_actions.dart';

bool themeReducer(bool state, dynamic action) {
  if (action is ToggleTheme) return !state;
  return state;
}
