import 'dart:convert';
import 'package:http/http.dart' as http;



// Fonction pour la connexion
Future<void> loginUser(String username, String password) async {
  final url = Uri.parse('http://10.0.2.2:8081/api/auth/login');

  try {
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode({
        'username': username,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      // Ici, tu recevras probablement un Token JWT
      print('Login Success: ${response.body}');
      // TODO: Sauvegarder le token et naviguer vers l'accueil
    } else {
      print('Login Failed: ${response.statusCode}');
    }
  } catch (e) {
    print('Connection Error: $e');
  }
}


Future<void> createUser(String email, String password, String phone, String username, String name) async {
  // 10.0.2.2 est l'adresse pour accéder au localhost de ton PC depuis l'émulateur Android
  final url = Uri.parse('http://10.0.2.2:8081/api/auth/register');

  try {
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode({
        'username': username,
        'email': email,
        'phone': phone,
        'password': password,
        'name': name,
      }),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      print('Success: ${response.body}');
    } else {
      print('Server Error: ${response.statusCode} - ${response.body}');
    }
  } catch (e) {
    print('Connection Error: $e');
  }
}