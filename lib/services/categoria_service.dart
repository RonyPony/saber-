import '../models/categoria_model.dart';
import 'api_service.dart';

class CategoriaService {
  static List<CategoriaModel> _categorias = [];
  static bool _isLoading = false;

  // Obtener todas las categorías
  static Future<List<CategoriaModel>> getCategorias() async {
    if (_categorias.isNotEmpty) {
      return _categorias;
    }

    _isLoading = true;
    try {
      _categorias = await ApiService.getCategorias();
      return _categorias;
    } catch (e) {
      print('Error al obtener categorías: $e');
      return [];
    } finally {
      _isLoading = false;
    }
  }

  // Obtener categoría por ID
  static CategoriaModel? getCategoriaById(int id) {
    try {
      return _categorias.firstWhere((categoria) => categoria.id == id);
    } catch (e) {
      return null;
    }
  }

  // Obtener categorías activas
  static List<CategoriaModel> getCategoriasActivas() {
    return _categorias.where((categoria) => categoria.activa).toList();
  }

  // Refrescar categorías desde el API
  static Future<List<CategoriaModel>> refreshCategorias() async {
    _categorias.clear();
    return await getCategorias();
  }

  // Verificar si está cargando
  static bool get isLoading => _isLoading;

  // Limpiar caché
  static void clearCache() {
    _categorias.clear();
  }
}
