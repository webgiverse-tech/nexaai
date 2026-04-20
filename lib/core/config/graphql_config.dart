// lib/core/config/graphql_config.dart
import 'package:graphql_flutter/graphql_flutter.dart';
import 'app_config.dart';

class GraphQLConfig {
  static GraphQLClient getClient({String? token}) {
    final httpLink = HttpLink(AppConfig.graphqlEndpoint);

    final authLink = AuthLink(
      getToken: () => token != null ? 'Bearer $token' : null,
    );

    final link = token != null ? authLink.concat(httpLink) : httpLink;

    return GraphQLClient(
      link: link,
      cache: GraphQLCache(store: InMemoryStore()),
    );
  }
}
