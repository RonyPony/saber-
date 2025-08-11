import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/auth_response_model.dart';
import '../models/categoria_model.dart';
import '../models/pregunta_model.dart';

class ApiService {
  static const String _baseUrl = 'http://216.172.100.195:8041/api';
  
  // Headers comunes
  static Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'accept': 'text/plain',
  };

  // Headers con token de autorización
  static Map<String, String> _authHeaders(String token) => {
    ..._headers,
    'Authorization': 'Bearer $token',
  };

  // Login
  static Future<AuthResponseModel?> login(String correoElectronico, String clave) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/Auth/login'),
        headers: _headers,
        body: jsonEncode({
          'correoElectronico': correoElectronico,
          'clave': clave,
        }),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        return AuthResponseModel.fromJson(jsonResponse);
      } else {
        print('Error en login: ${response.statusCode} - ${response.body}');
        return null;
      }
    } catch (e) {
      print('Excepción en login: $e');
      return null;
    }
  }

  // Registro
  static Future<UsuarioModel?> registro(String correoElectronico, String numeroTelefonico, String clave) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/Auth/registro'),
        headers: _headers,
        body: jsonEncode({
          'correoElectronico': correoElectronico,
          'numeroTelefonico': numeroTelefonico,
          'clave': clave,
        }),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        return UsuarioModel.fromJson(jsonResponse);
      } else {
        print('Error en registro: ${response.statusCode} - ${response.body}');
        return null;
      }
    } catch (e) {
      print('Excepción en registro: $e');
      return null;
    }
  }

  // Obtener categorías
  static Future<List<CategoriaModel>> getCategorias() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/Categorias'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonResponse = jsonDecode(response.body);
        return jsonResponse
            .map((json) => CategoriaModel.fromJson(json))
            .where((categoria) => categoria.activa) // Solo categorías activas
            .toList();
      } else {
        print('Error al obtener categorías: ${response.statusCode} - ${response.body}');
        return [];
      }
    } catch (e) {
      print('Excepción al obtener categorías: $e');
      return [];
    }
  }

  // Obtener pregunta aleatoria por categoría
  static Future<PreguntaModel?> getPreguntaAleatoria(int categoriaId) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/Preguntas/aleatoria/$categoriaId'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        return PreguntaModel.fromJson(jsonResponse);
      } else {
        print('Error al obtener pregunta aleatoria: ${response.statusCode} - ${response.body}');
        return null;
      }
    } catch (e) {
      print('Excepción al obtener pregunta aleatoria: $e');
      return null;
    }
  }
}
