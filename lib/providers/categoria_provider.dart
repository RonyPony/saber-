import 'package:flutter/foundation.dart';
import '../models/categoria_model.dart';
import '../services/cache_service.dart';

class CategoriaProvider extends ChangeNotifier {
  CategoriaModel? _categoriaSeleccionada;
  List<CategoriaModel> _categorias = [];
  bool _isLoading = false;
  String? _error;

  // Getters
  CategoriaModel? get categoriaSeleccionada => _categoriaSeleccionada;
  List<CategoriaModel> get categorias => _categorias;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Inicializar provider
  Future<void> inicializar() async {
    await _cargarCategoriaDelCache();
  }

  // Cargar categoría del caché
  Future<void> _cargarCategoriaDelCache() async {
    try {
      final categoria = await CacheService.obtenerCategoriaSeleccionada();
      if (categoria != null) {
        _categoriaSeleccionada = categoria;
        notifyListeners();
      }
    } catch (e) {
      print('Error al cargar categoría del caché: $e');
    }
  }

  // Seleccionar categoría
  Future<void> seleccionarCategoria(CategoriaModel categoria) async {
    _categoriaSeleccionada = categoria;
    // Guardar en caché
    await CacheService.guardarCategoriaSeleccionada(categoria);
    notifyListeners();
  }

  // Limpiar categoría seleccionada
  Future<void> limpiarCategoriaSeleccionada() async {
    _categoriaSeleccionada = null;
    // Limpiar del caché
    await CacheService.limpiarCategoriaSeleccionada();
    notifyListeners();
  }

  // Establecer categorías
  void setCategorias(List<CategoriaModel> categorias) {
    _categorias = categorias;
    notifyListeners();
  }

  // Establecer estado de carga
  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Establecer error
  void setError(String? error) {
    _error = error;
    notifyListeners();
  }

  // Obtener categoría por ID
  CategoriaModel? getCategoriaById(int id) {
    try {
      return _categorias.firstWhere((categoria) => categoria.id == id);
    } catch (e) {
      return null;
    }
  }

  // Verificar si una categoría está seleccionada
  bool isCategoriaSeleccionada(int id) {
    return _categoriaSeleccionada?.id == id;
  }

  // Obtener ID de la categoría seleccionada
  int? get categoriaSeleccionadaId => _categoriaSeleccionada?.id;
}
