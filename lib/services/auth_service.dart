import '../contracts/auth_contract.dart';
import '../models/user_model.dart';
import '../models/auth_response_model.dart';
import 'api_service.dart';

class AuthService implements AuthContract {
  static UserModel? _currentUser;
  static String? _currentToken;

  @override
  Future<UserModel?> signIn(String email, String password) async {
    try {
      final authResponse = await ApiService.login(email, password);
      
      if (authResponse != null) {
        // Guardar el token
        _currentToken = authResponse.token;
        
        // Crear UserModel desde la respuesta del API
        final user = UserModel(
          id: authResponse.usuario.id.toString(),
          email: authResponse.usuario.correoElectronico,
          name: authResponse.usuario.correoElectronico.split('@')[0], // Usar parte del email como nombre
          createdAt: authResponse.usuario.fechaCreacion,
          updatedAt: authResponse.usuario.fechaCreacion,
        );
        
        _currentUser = user;
        return user;
      }
      return null;
    } catch (e) {
      print('Error en signIn: $e');
      throw Exception('Error al iniciar sesión: $e');
    }
  }

  @override
  Future<UserModel?> signUp(String email, String password, String name) async {
    try {
      // Para el registro, usamos el campo name como numeroTelefonico temporalmente
      // En una implementación real, deberías tener campos separados
      final usuario = await ApiService.registro(email, name, password);
      
      if (usuario != null) {
        final user = UserModel(
          id: usuario.id.toString(),
          email: usuario.correoElectronico,
          name: usuario.correoElectronico.split('@')[0],
          createdAt: usuario.fechaCreacion,
          updatedAt: usuario.fechaCreacion,
        );
        
        _currentUser = user;
        return user;
      }
      return null;
    } catch (e) {
      print('Error en signUp: $e');
      throw Exception('Error al registrar usuario: $e');
    }
  }

  @override
  Future<void> signOut() async {
    _currentUser = null;
    _currentToken = null;
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    return _currentUser;
  }

  @override
  Future<bool> isAuthenticated() async {
    return _currentUser != null && _currentToken != null;
  }

  // Getters para el token
  static String? get currentToken => _currentToken;
  
  static void clearToken() {
    _currentToken = null;
  }
}
