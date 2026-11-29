import 'dart:convert';
import 'package:http/http.dart' as http;

class HttpController {
  static const String baseUrl =
      'https://6b0c14f94c1437f1e514be7a.mockapi.io/users';

  static Future<List<dynamic>> getUsers() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Gagal Memuat Users');
    }
  }

  static Future<void> createUsers(String title, String description) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'title': title, 'description': description}),
    );
    if (response.statusCode != 201) {
      throw Exception('Gagal Membuat Data');
    }
  }

  static Future<void> updateUsers(
    String id,
    String title,
    String description,
  ) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'title': title, 'description': description}),
    );
    if (response.statusCode != 200) {
      throw Exception('Gagal Mengupdate Data');
    }
  }

  static Future<void> deleteUsers(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    if (response.statusCode != 200) {
      throw Exception('Gagal Menghapus Data');
    }
  }
}
