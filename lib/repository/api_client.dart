abstract class ApiClient {
    Future<Map<String, dynamic>> getJson(String endpoint, {Duration duration});
}

