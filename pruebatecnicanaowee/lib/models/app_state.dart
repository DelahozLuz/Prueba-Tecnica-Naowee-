import 'package:equatable/equatable.dart';
import 'auth_state.dart';

class AppState extends Equatable {
  final AuthState auth;
  final bool isDark;

  const AppState({required this.auth, this.isDark = false});

  factory AppState.initial() => const AppState(auth: AuthState(), isDark: false);

  AppState copyWith({AuthState? auth, bool? isDark}) =>
      AppState(auth: auth ?? this.auth, isDark: isDark ?? this.isDark);

  Map<String, dynamic> toJson() => {
        'auth': auth.toJson(),
        'isDark': isDark,
      };

  factory AppState.fromJson(Map<String, dynamic>? json) {
    if (json == null) return AppState.initial();
    return AppState(
      auth: AuthState.fromJson(json['auth'] as Map<String, dynamic>?),
      isDark: (json['isDark'] as bool?) ?? false,
    );
  }

  @override
  List<Object?> get props => [auth, isDark];
}
