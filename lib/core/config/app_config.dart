import 'package:flutter/foundation.dart';

class AppConfig {
  AppConfig._();

  static const String tokenKey = 'nexaai_auth_token';
  static const String userEmailKey = 'nexaai_user_email';
  static const String userNameKey = 'nexaai_user_name';

  static String get graphqlEndpoint {
    const env = String.fromEnvironment('GRAPHQL_ENDPOINT', defaultValue: '');
    if (env.isNotEmpty) return env;

    if (kIsWeb) {
      return 'http://localhost:4000/graphql';
    }

    return 'http://10.0.2.2:4000/graphql';
  }
}
