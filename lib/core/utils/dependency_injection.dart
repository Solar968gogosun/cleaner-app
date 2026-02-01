import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../network/dio_client.dart';
import '../network/network_service.dart';
import '../utils/logger.dart';
import '../utils/validators.dart';
import 'error/app_error_handler.dart';
import 'network/dio_client.dart';
import 'network/network_service.dart';

final GetIt sl = GetIt.instance;

class DependencyInjection {
  static Future<void> setup() async {
    sl.allowReassignment = true;

    await _registerCore();
    await _registerNetwork();
    await _registerRepositories();
    await _registerProviders();

    Logger.d('DependencyInjection setup completed');
  }

  static Future<void> _registerCore() async {
    final prefs = await SharedPreferences.getInstance();
    sl.registerLazySingleton<SharedPreferences>(() => prefs);
  }

  static Future<void> _registerNetwork() async {
    final dioClient = DioClient();
    sl.registerLazySingleton<DioClient>(() => dioClient);
    sl.registerLazySingleton<NetworkService>(() => NetworkService(dioClient));
  }

  static Future<void> _registerRepositories() async {
    // TODO: Register repositories after they are created
  }

  static Future<void> _registerProviders() async {
    // Providers are registered in main.dart with ChangeNotifierProvider
  }
}

class ServiceLocator {
  static T get<T extends Object>() {
    try {
      return sl<T>();
    } catch (e) {
      Logger.e('ServiceLocator.get<$T> error: $e');
      throw Exception('Service ${T.toString()} not found');
    }
  }

  static Future<T> getAsync<T extends Object>() async {
    try {
      if (sl.isRegistered<T>()) {
        return sl<T>();
      }
      return await sl.getAsync<T>();
    } catch (e) {
      Logger.e('ServiceLocator.getAsync<$T> error: $e');
      throw Exception('Service ${T.toString()} not found');
    }
  }

  static void register<T extends Object>(T instance) {
    if (!sl.isRegistered<T>()) {
      sl.registerSingleton<T>(instance);
      Logger.d('Registered: $T');
    }
  }

  static void registerLazy<T extends Object>(T Function() factory) {
    if (!sl.isRegistered<T>()) {
      sl.registerLazySingleton<T>(factory);
      Logger.d('Registered lazy: $T');
    }
  }

  static void unregister<T extends Object>() {
    if (sl.isRegistered<T>()) {
      sl.unregister<T>();
      Logger.d('Unregistered: $T');
    }
  }
}
