import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_client.dart';

class HttpApiClient implements ApiClient {
    final String rootUrl;

    HttpApiClient({
        this.rootUrl = "https://acoruna.publicbikesystem.net/customer/gbfs/v2/gl/",
    });

    @override
    Future<Map<String, dynamic>> getJson(
        String endpoint,
        {Duration duration = const Duration(seconds: 10)}
    ) async {
        final response = await http
            .get(Uri.parse("$rootUrl$endpoint"))
            .timeout(duration);

        if (response.statusCode != 200) throw Exception("HTTP ${response.statusCode}");

        return json.decode(response.body) as Map<String, dynamic>;
    }
}
