import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import '../actions/auth_actions.dart';
import '../models/app_state.dart';
import '../models/auth_state.dart';
import '../selectors/selectors.dart';
import '../widgets/gap.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, _LoginVm>(
      converter: (store) => _LoginVm(
        status: selectAuthStatus(store.state),
        error: store.state.auth.error,
        onLogin: (e, p) => store.dispatch(LoginRequest(e, p)),
      ),
      distinct: true,

   
      onDidChange: (prev, current) {
        if (current.status == AuthStatus.error && current.error != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(current.error!)),
          );
        }
      },

      builder: (context, vm) {
        final isLoading = vm.status == AuthStatus.loading;

        return Scaffold(
          appBar: AppBar(title: const Text('Login Naowee')),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                margin: const EdgeInsets.all(16),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      const Text(
                        'Ingrese sus credenciales',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      const Gap(16),
                      TextFormField(
                        controller: _emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: 'Correo',
                         
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) return 'Requerido';
                          final emailRx = RegExp(r'^[\w\.\-]+@[\w\.\-]+\.\w+$');
                          if (!emailRx.hasMatch(v.trim())) return 'Correo inválido';
                          return null;
                        },
                      ),
                      const Gap(12),
                      TextFormField(
                        controller: _passCtrl,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Contraseña',
                          
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Requerido';
                          if (v.length < 6) return 'Mínimo 6 caracteres';
                          return null;
                        },
                      ),
                      const Gap(18),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: isLoading
                              ? null
                              : () {
                                  if (_formKey.currentState!.validate()) {
                                    vm.onLogin(_emailCtrl.text, _passCtrl.text);
                                  }
                                },
                          icon: isLoading
                              ? const SizedBox(
                                  width: 18, height: 18,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Icon(Icons.login),
                          label: Text(isLoading ? 'Validando...' : 'Iniciar sesión'),
                        ),
                      ),
                      const Gap(8),
                     
                    ]),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _LoginVm {
  final AuthStatus status;
  final String? error;
  final void Function(String, String) onLogin;
  _LoginVm({required this.status, required this.error, required this.onLogin});

  @override
  bool operator ==(Object other) =>
      other is _LoginVm && other.status == status && other.error == error;

  @override
  int get hashCode => Object.hash(status, error);
}
