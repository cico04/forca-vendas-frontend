import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/cliente.dart';

class ClienteService {
  final String baseUrl = "http://10.0.2.2:8082";

  Future<List<Cliente>> listarClientes(String token) async {
    final response = await http.get(
      Uri.parse("$baseUrl/cliente"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => Cliente.fromJson(e)).toList();
    } else {
      throw Exception("Erro ao buscar clientes");
    }
  }
}
