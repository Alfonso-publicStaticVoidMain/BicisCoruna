import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
    final String rootUrl = "https://acoruna.publicbikesystem.net/customer/gbfs/v2/gl/";

    static final ApiClient _instance = ApiClient._();

    factory ApiClient() => _instance;

    ApiClient._();

    /// Makes a GET request to [rootUrl]'s [endpoint]. If an error status code is given on the response, an [Exception]
    /// is thrown containing that code as its message. Otherwise, decodes the response into a json.
    Future<Map<String, dynamic>> getJson(String endpoint) async {
        final response = await http.get(Uri.parse("$rootUrl$endpoint"));
        if (response.statusCode != 200) throw Exception("HTTP ${response.statusCode}");
        return json.decode(response.body) as Map<String, dynamic>;
    }
}
