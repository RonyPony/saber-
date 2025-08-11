import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/categoria_model.dart';

class CacheService {
  static const String _categoriaSeleccionadaKey = 'categoria_seleccionada';
  static const String _preguntaActualKey = 'pregunta_actual';

  // Guardar categoría seleccionada
  static Future<void> guardarCategoriaSeleccionada(CategoriaModel categoria) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final categoriaJson = jsonEncode(categoria.toJson());
      await prefs.setString(_categoriaSeleccionadaKey, categoriaJson);
    } catch (e) {
      print('Error al guardar categoría en caché: $e');
    }
  }

  // Obtener categoría seleccionada
  static Future<CategoriaModel?> obtenerCategoriaSeleccionada() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final categoriaJson = prefs.getString(_categoriaSeleccionadaKey);
      if (categoriaJson != null) {
        final categoriaMap = jsonDecode(categoriaJson) as Map<String, dynamic>;
        return CategoriaModel.fromJson(categoriaMap);
      }
      return null;
    } catch (e) {
      print('Error al obtener categoría del caché: $e');
      return null;
    }
  }

  // Limpiar categoría seleccionada
  static Future<void> limpiarCategoriaSeleccionada() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_categoriaSeleccionadaKey);
    } catch (e) {
      print('Error al limpiar categoría del caché: $e');
    }
  }

  // Guardar pregunta actual
  static Future<void> guardarPreguntaActual(Map<String, dynamic> pregunta) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final preguntaJson = jsonEncode(pregunta);
      await prefs.setString(_preguntaActualKey, preguntaJson);
    } catch (e) {
      print('Error al guardar pregunta en caché: $e');
    }
  }

  // Obtener pregunta actual
  static Future<Map<String, dynamic>?> obtenerPreguntaActual() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final preguntaJson = prefs.getString(_preguntaActualKey);
      if (preguntaJson != null) {
        return jsonDecode(preguntaJson) as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      print('Error al obtener pregunta del caché: $e');
      return null;
    }
  }

  // Limpiar pregunta actual
  static Future<void> limpiarPreguntaActual() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_preguntaActualKey);
    } catch (e) {
      print('Error al limpiar pregunta del caché: $e');
    }
  }

  // Limpiar todo el caché
  static Future<void> limpiarCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
    } catch (e) {
      print('Error al limpiar caché: $e');
    }
  }
}
