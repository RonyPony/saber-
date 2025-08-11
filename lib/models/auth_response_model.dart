class AuthResponseModel {
  final String token;
  final UsuarioModel usuario;

  AuthResponseModel({
    required this.token,
    required this.usuario,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      token: json['token'] ?? '',
      usuario: UsuarioModel.fromJson(json['usuario'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'usuario': usuario.toJson(),
    };
  }
}

class UsuarioModel {
  final int id;
  final String correoElectronico;
  final String numeroTelefonico;
  final DateTime fechaCreacion;

  UsuarioModel({
    required this.id,
    required this.correoElectronico,
    required this.numeroTelefonico,
    required this.fechaCreacion,
  });

  factory UsuarioModel.fromJson(Map<String, dynamic> json) {
    return UsuarioModel(
      id: json['id'] ?? 0,
      correoElectronico: json['correoElectronico'] ?? '',
      numeroTelefonico: json['numeroTelefonico'] ?? '',
      fechaCreacion: DateTime.tryParse(json['fechaCreacion'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'correoElectronico': correoElectronico,
      'numeroTelefonico': numeroTelefonico,
      'fechaCreacion': fechaCreacion.toIso8601String(),
    };
  }
}
