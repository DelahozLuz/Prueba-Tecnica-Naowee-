import 'package:flutter/foundation.dart';
import 'package:redux/redux.dart';
import 'package:redux_logging/redux_logging.dart';
import 'package:redux_persist/redux_persist.dart';
import 'package:redux_persist_flutter/redux_persist_flutter.dart';

import '../models/app_state.dart';
import '../reducers/app_reducer.dart';
import '../middleware/auth_middleware.dart';

Future<Store<AppState>> createStore() async {
  // Persistencia (opcional pero habilitada)
  final persistor = Persistor<AppState>(
    storage: FlutterStorage(), 
    serializer: JsonSerializer<AppState>(
      (json) => AppState.fromJson(json as Map<String, dynamic>?), 
    ),
    debug: kDebugMode,
  );

  final initial = await persistor.load();

  final middlewares = <Middleware<AppState>>[
    ...createAuthMiddleware(),
    LoggingMiddleware.printer(), 
    persistor.createMiddleware(),
  ];

  return Store<AppState>(
    appReducer,
    initialState: initial ?? AppState.initial(),
    middleware: middlewares,
  );
}
