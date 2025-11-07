
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String base = String.fromEnvironment('SERVIX_API_BASE', defaultValue: 'http://localhost:4000/api/v1');

  static Future<(int, Map<String, dynamic>?)> signin(String email, String password) async {
    final res = await http.post(Uri.parse('$base/auth/signin'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}));
    return (res.statusCode, res.body.isNotEmpty ? jsonDecode(res.body) as Map<String, dynamic> : null);
  }

  static Future<(int, Map<String, dynamic>?)> signup(Map<String, dynamic> payload) async {
    final res = await http.post(Uri.parse('$base/auth/signup'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(payload));
    return (res.statusCode, res.body.isNotEmpty ? jsonDecode(res.body) as Map<String, dynamic> : null);
  }

  static Future<(int, Map<String, dynamic>?)> walletBalance(String token) async {
    final res = await http.get(Uri.parse('$base/wallet/balance'),
        headers: {'Content-Type': 'application/json', 'Authorization': 'Bearer $token'});
    return (res.statusCode, res.body.isNotEmpty ? jsonDecode(res.body) as Map<String, dynamic> : null);
  }
}
