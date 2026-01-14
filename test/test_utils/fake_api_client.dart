import 'dart:convert';

import 'package:biciscoruna/repository/api_client.dart';

class FakeApiClient extends ApiClient {

    Map<String, Map<String, dynamic>> endpointMapper;

    FakeApiClient(this.endpointMapper);

    @override
    Future<Map<String, dynamic>> getJson(
        String endpoint,
        {Duration duration = const Duration(seconds: 1)}
    ) async => endpointMapper[endpoint]!;

}
