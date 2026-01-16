import 'package:biciscoruna/repository/api_client.dart';

class FailedApiClient extends ApiClient {
    final String message;

    FailedApiClient(this.message);

    @override
    Future<Map<String, dynamic>> getJson(String endpoint, {Duration duration = const Duration(seconds: 1)}) async =>
        throw Exception(message);

}
