import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import '../actions/auth_actions.dart';
import '../actions/theme_actions.dart';
import '../models/app_state.dart';
import '../selectors/selectors.dart';
import '../widgets/gap.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, _HomeVm>(
      converter: (store) => _HomeVm(
        email: selectEmail(store.state),
        isDark: selectIsDark(store.state),
        onLogout: () => store.dispatch(const Logout()),
        onToggleTheme: () => store.dispatch(const ToggleTheme()),
      ),
      distinct: true,
      builder: (context, vm) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Inicio'),
            actions: [
              IconButton(
                tooltip: vm.isDark ? 'Tema claro' : 'Tema oscuro',
                icon: Icon(vm.isDark ? Icons.dark_mode : Icons.light_mode),
                onPressed: vm.onToggleTheme,
              ),
            ],
          ),
          body: Center(
            child: Card(
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('¡Bienvenido!', style: Theme.of(context).textTheme.headlineMedium),
                    const Gap(6),
                    Text(vm.email ?? '-', style: Theme.of(context).textTheme.titleMedium),
                    const Gap(16),
                    FilledButton.icon(
                      onPressed: vm.onLogout,
                      icon: const Icon(Icons.logout),
                      label: const Text('Cerrar sesión'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _HomeVm {
  final String? email;
  final bool isDark;
  final VoidCallback onLogout;
  final VoidCallback onToggleTheme;
  _HomeVm({
    required this.email,
    required this.isDark,
    required this.onLogout,
    required this.onToggleTheme,
  });

  @override
  bool operator ==(Object other) =>
      other is _HomeVm &&
      other.email == email &&
      other.isDark == isDark;

  @override
  int get hashCode => Object.hash(email, isDark);
}
