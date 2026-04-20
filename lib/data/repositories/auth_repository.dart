import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import '../../core/config/app_config.dart';
import '../models/auth_response_model.dart';
import '../models/user_model.dart';
import '../services/graphql_service.dart';

/// Repository d'authentification.
/// Gère login, register, logout et persistance du token.
class AuthRepository {
  AuthRepository({FlutterSecureStorage? storage})
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(encryptedSharedPreferences: true),
            );

  final FlutterSecureStorage _storage;

  // ── Login ──────────────────────────────────────────────────────────────────

  /// Envoie la mutation login et retourne un [AuthResponseModel].
  /// Lance une [Exception] en cas d'erreur réseau ou GraphQL.
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    final client = GraphQLService.createClient();

    final result = await client.mutate(
      MutationOptions(
        document: gql(GraphQLService.loginMutation),
        variables: {'email': email, 'password': password},
      ),
    );

    _handleErrors(result);

    final data = result.data!['login'] as Map<String, dynamic>;
    final response = AuthResponseModel.fromJson(data);
    await _persistSession(response);
    return response;
  }

  // ── Register ───────────────────────────────────────────────────────────────

  /// Envoie la mutation register et retourne un [AuthResponseModel].
  Future<AuthResponseModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final client = GraphQLService.createClient();

    final result = await client.mutate(
      MutationOptions(
        document: gql(GraphQLService.registerMutation),
        variables: {'name': name, 'email': email, 'password': password},
      ),
    );

    _handleErrors(result);

    final data = result.data!['register'] as Map<String, dynamic>;
    final response = AuthResponseModel.fromJson(data);
    await _persistSession(response);
    return response;
  }

  // ── Session ────────────────────────────────────────────────────────────────

  /// Stocke token, email et nom dans le stockage sécurisé.
  Future<void> _persistSession(AuthResponseModel response) async {
    await _storage.write(key: AppConfig.tokenKey, value: response.token);
    await _storage.write(
        key: AppConfig.userEmailKey, value: response.user.email);
    await _storage.write(key: AppConfig.userNameKey, value: response.user.name);
  }

  /// Récupère le token stocké. Retourne null si absent.
  Future<String?> getStoredToken() async {
    return _storage.read(key: AppConfig.tokenKey);
  }

  /// Reconstruit un [UserModel] partiel depuis le stockage local.
  Future<UserModel?> getStoredUser() async {
    final email = await _storage.read(key: AppConfig.userEmailKey);
    final name = await _storage.read(key: AppConfig.userNameKey);
    if (email == null) return null;
    return UserModel(id: '', name: name ?? '', email: email);
  }

  /// Supprime toutes les données de session.
  Future<void> logout() async {
    await _storage.delete(key: AppConfig.tokenKey);
    await _storage.delete(key: AppConfig.userEmailKey);
    await _storage.delete(key: AppConfig.userNameKey);
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  void _handleErrors(QueryResult result) {
    if (result.hasException) {
      final message = result.exception?.graphqlErrors.isNotEmpty == true
          ? result.exception!.graphqlErrors.first.message
          : result.exception?.linkException?.toString() ??
              'Erreur réseau inconnue.';
      throw Exception(message);
    }
    if (result.data == null) {
      throw Exception('Réponse vide du serveur.');
    }
  }
}
