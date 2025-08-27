class LoginRequest {
  final String email;
  final String password;
  const LoginRequest(this.email, this.password);
}

class LoginSuccess {
  final String email;
  const LoginSuccess(this.email);
}

class LoginFailure {
  final String message;
  const LoginFailure(this.message);
}

class Logout {
  const Logout();
}
