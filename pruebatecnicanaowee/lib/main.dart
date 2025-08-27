import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:redux/redux.dart';    

import '../models/app_state.dart';

import '../models/auth_state.dart';
import '../pages/home_page.dart';
import './pages/login_page.dart';
import './selectors/selectors.dart';
import './store/store.dart';
import './theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = await createStore();
  runApp(MyApp(store: store));
}

class MyApp extends StatelessWidget {
  final Store<AppState> store;
  const MyApp({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return StoreProvider<AppState>(
      store: store,
      child: StoreConnector<AppState, bool>(
        converter: (s) => selectIsDark(s.state),
        distinct: true,
        builder: (context, isDark) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Redux Login',
            theme: isDark ? darkTheme : lightTheme,
            home: const _Root(),
          );
        },
      ),
    );
  }
}

class _Root extends StatelessWidget {
  const _Root({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, AuthStatus>(
      converter: (s) => selectAuthStatus(s.state),
      distinct: true,
      builder: (context, status) {
        if (status == AuthStatus.authenticated) return const HomePage();
        return const LoginPage();
      },
    );
  }
}
