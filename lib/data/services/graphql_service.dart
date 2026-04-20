// lib/core/config/graphql_config.dart





import 'package:graphql_flutter/graphql_flutter.dart';
import '../../core/config/app_config.dart';

/// Service de configuration du client GraphQL.
/// Le token Bearer est injecté dynamiquement via [AuthLink].
class GraphQLService {
  GraphQLService._();

  /// Crée un [GraphQLClient] authentifié avec le [token] fourni.
  /// Si [token] est null, la requête est envoyée sans authentification.
  static GraphQLClient createClient({String? token}) {
    final httpLink = HttpLink(AppConfig.graphqlEndpoint);

    final authLink = AuthLink(
      getToken: () => token != null ? 'Bearer $token' : null,
    );

    final link = token != null ? authLink.concat(httpLink) : httpLink;

    return GraphQLClient(
      cache: GraphQLCache(store: InMemoryStore()),
      link: link,
    );
  }

  // ── Mutations ──────────────────────────────────────────────────────────────

  static const String loginMutation = r'''
    mutation Login($email: String!, $password: String!) {
      login(email: $email, password: $password) {
        token
        user {
          id
          name
          email
        }
      }
    }
  ''';

  static const String registerMutation = r'''
    mutation Register($name: String!, $email: String!, $password: String!) {
      register(name: $name, email: $email, password: $password) {
        token
        user {
          id
          name
          email
        }
      }
    }
  ''';

  // ── Queries ────────────────────────────────────────────────────────────────

  static const String meQuery = r'''
    query Me {
      me {
        id
        name
        email
      }
    }
  ''';
}
