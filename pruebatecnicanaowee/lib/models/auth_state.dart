import 'package:equatable/equatable.dart';

enum AuthStatus { unauthenticated, loading, authenticated, error }

class AuthState extends Equatable {
  final AuthStatus status;
  final String? email;
  final String? error;

  const AuthState({
    this.status = AuthStatus.unauthenticated,
    this.email,
    this.error,
  });

  AuthState copyWith({
    AuthStatus? status,
    String? email,
    String? error,
  }) => AuthState(
        status: status ?? this.status,
        email: email ?? this.email,
        error: error,
      );

  Map<String, dynamic> toJson() => {
        'status': status.name,
        'email': email,
      };

  factory AuthState.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const AuthState();
    final statusName = (json['status'] as String?) ?? 'unauthenticated';
    final status = AuthStatus.values.firstWhere(
      (e) => e.name == statusName,
      orElse: () => AuthStatus.unauthenticated,
    );
    return AuthState(status: status, email: json['email'] as String?);
  }

  @override
  List<Object?> get props => [status, email, error];
}
