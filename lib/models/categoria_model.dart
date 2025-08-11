class CategoriaModel {
  final int id;
  final String nombre;
  final String imagenBase64;
  final DateTime fechaCreacion;
  final bool activa;

  CategoriaModel({
    required this.id,
    required this.nombre,
    required this.imagenBase64,
    required this.fechaCreacion,
    required this.activa,
  });

  factory CategoriaModel.fromJson(Map<String, dynamic> json) {
    return CategoriaModel(
      id: json['id'] ?? 0,
      nombre: json['nombre'] ?? '',
      imagenBase64: json['imagenBase64'] ?? '',
      fechaCreacion: DateTime.tryParse(json['fechaCreacion'] ?? '') ?? DateTime.now(),
      activa: json['activa'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'imagenBase64': imagenBase64,
      'fechaCreacion': fechaCreacion.toIso8601String(),
      'activa': activa,
    };
  }
}
