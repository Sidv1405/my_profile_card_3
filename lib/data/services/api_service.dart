import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl =
      "https://68d04071ec1a5ff33826dd96.mockapi.io/api/v1/users";

  Future<List<Map<String, dynamic>>> fetchUsers() async {
    int attempt = 0;
    while (true) {
      attempt++;
      try {
        final response = await http.get(Uri.parse(baseUrl));
        if (response.statusCode == 200) {
          return List<Map<String, dynamic>>.from(jsonDecode(response.body));
        } else {
          throw Exception("Error ${response.statusCode}");
        }
      } catch (e) {
        if (attempt >= 3) rethrow;
        await Future.delayed(Duration(seconds: 1));
      }
    }
  }

  Future<void> addUser(Map<String, dynamic> userJson) async {
    await http.post(Uri.parse(baseUrl), body: userJson);
  }

  Future<void> deleteUser(String id) async {
    await http.delete(Uri.parse('$baseUrl/$id'));
  }
}
