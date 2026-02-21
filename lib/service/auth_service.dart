import 'package:http/http.dart' as http;
import 'dart:convert';

class AuthService {
  final String baseUrl = 'https://68e5aaee21dd31f22cc27858.mockapi.io/users';

  // LOGIN
  Future<bool> login(String username, String password) async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final List users = json.decode(response.body);

        final user = users.firstWhere(
          (u) =>
              u['username'].toString().trim().toLowerCase() ==
                  username.trim().toLowerCase() &&
              u['password'].toString().trim() ==
                  password.trim(),
          orElse: () => null,
        );

        return user != null;
      }
    } catch (e) {
      print("Login error: $e");
    }

    return false;
  }

  // REGISTER
  Future<bool> register(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'username': username.trim(),
          'password': password.trim(),
        }),
      );

      return response.statusCode == 201;
    } catch (e) {
      print("Register error: $e");
      return false;
    }
  }
}