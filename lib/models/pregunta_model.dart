
class PreguntaModel {
  final int id;
  final String texto;
  final String imagenBase64;
  final List<dynamic> respuestas;
  final int categoriaId;
  final String explicacion;
  final bool activa;

  PreguntaModel({
    required this.id,
    required this.texto,
    required this.imagenBase64,
    required this.respuestas,
    required this.categoriaId,
    required this.explicacion,
    required this.activa,
  });

  factory PreguntaModel.fromJson(Map<String, dynamic> json) {
    return PreguntaModel(
      id: json['id'] ?? 0,
      texto: json['textoPregunta'] ?? '',
      imagenBase64: '',
      respuestas: json['respuestas'].map((respuesta) => Respuestas.fromJson(respuesta)).toList(),
      categoriaId: json['categoriaId'] ?? 0,
      explicacion: json['explicacion'] ?? '',
      activa: json['activa'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'texto': texto,
      'imagenBase64': imagenBase64,
      'respuestas': respuestas,
      'categoriaId': categoriaId,
      'explicacion': explicacion,
      'activa': activa,
    };
  }

  
}

class Respuestas {
    final int id;
    final String textoRespuesta;
    final bool esCorrecta;

    Respuestas({
      required this.id,
      required this.textoRespuesta,
      required this.esCorrecta,
    });

    factory Respuestas.fromJson(Map<String, dynamic> json) {
      return Respuestas(
        id: json['id'] ?? 0,
        textoRespuesta: json['textoRespuesta'] ?? '',
        esCorrecta: json['esCorrecta'] ?? false,
      );
    }
  }
