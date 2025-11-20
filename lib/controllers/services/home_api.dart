import 'dart:convert';
import 'package:http/http.dart' as http;

class HomeApi {
  static const String baseUrl = "https://g.tenor.com/v1";
  static const String apiKey = "LIVDSRZULELA";

  // 🔥 Trending API
  static Future<Map<String, dynamic>> trending({
    int limit = 20,
    String pos = "",
  }) async {
    final url = Uri.parse(
        "$baseUrl/trending?key=$apiKey&limit=$limit&pos=$pos"
    );

    print("TRENDING URL: $url");

    final response = await http.get(url);
    return jsonDecode(response.body);
  }

  // 🔍 Search API
  static Future<Map<String, dynamic>> search(
      String query, {
        int limit = 20,
        String pos = "",
      }) async {
    final q = Uri.encodeComponent(query);

    final url = Uri.parse(
        "$baseUrl/search?q=$q&key=$apiKey&limit=$limit&pos=$pos"
    );

    print("SEARCH URL: $url");

    final response = await http.get(url);
    return jsonDecode(response.body);
  }
}
