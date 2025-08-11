import '../models/pregunta_model.dart';
import 'api_service.dart';

class PreguntaService {
  static PreguntaModel? _preguntaActual;
  static bool _isLoading = false;

  // Obtener pregunta aleatoria por categoría
  static Future<PreguntaModel?> getPreguntaAleatoria(int categoriaId) async {
    _isLoading = true;
    try {
      final pregunta = await ApiService.getPreguntaAleatoria(categoriaId);
      if (pregunta != null) {
        _preguntaActual = pregunta;
      }
      return pregunta;
    } catch (e) {
      print('Error al obtener pregunta aleatoria: $e');
      return null;
    } finally {
      _isLoading = false;
    }
  }

  // Obtener pregunta actual en caché
  static PreguntaModel? get preguntaActual => _preguntaActual;

  // Verificar si está cargando
  static bool get isLoading => _isLoading;

  // Limpiar caché
  static void clearCache() {
    _preguntaActual = null;
  }

  // Verificar si la respuesta es correcta
  static bool verificarRespuesta(String respuestaSeleccionada) {
    if (_preguntaActual == null) return false;
    return respuestaSeleccionada == _preguntaActual!.respuestas.first.textoRespuesta;
  }
}
