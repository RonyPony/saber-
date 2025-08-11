# SaberMas 📚

Una aplicación educativa moderna construida con Flutter que proporciona una plataforma de aprendizaje interactivo.

## 🚀 Características

- **Autenticación completa**: Sistema de login y registro de usuarios
- **Interfaz moderna**: Diseño Material Design 3 con gradientes atractivos
- **Arquitectura limpia**: Estructura organizada siguiendo principios SOLID
- **Gestión de estado**: Uso de Provider para manejo eficiente del estado
- **Validaciones robustas**: Formularios con validaciones en tiempo real
- **Navegación fluida**: Sistema de rutas bien estructurado

## 🏗️ Arquitectura del Proyecto

```
lib/
├── models/          # Modelos de datos
├── providers/       # Gestores de estado
├── contracts/       # Interfaces y contratos
├── services/        # Lógica de negocio
├── routes/          # Configuración de navegación
├── widgets/         # Componentes de UI
└── utils/           # Utilidades y helpers
```

## 🛠️ Tecnologías Utilizadas

- **Flutter**: Framework de desarrollo multiplataforma
- **Provider**: Gestión de estado
- **Material Design 3**: Sistema de diseño moderno
- **Dart**: Lenguaje de programación

## 📱 Pantallas Disponibles

1. **Login**: Autenticación de usuarios existentes
2. **Registro**: Creación de nuevas cuentas
3. **Home**: Pantalla principal con funcionalidades

## 🔧 Instalación y Configuración

### Prerrequisitos
- Flutter SDK (versión 3.6.0 o superior)
- Dart SDK
- Android Studio / Xcode (para desarrollo móvil)

### Pasos de instalación

1. **Clonar el repositorio**
   ```bash
   git clone <url-del-repositorio>
   cd sabermas
   ```

2. **Instalar dependencias**
   ```bash
   flutter pub get
   ```

3. **Ejecutar la aplicación**
   ```bash
   flutter run
   ```

## 📋 Funcionalidades de Desarrollo

### Usuario de Prueba
Para probar la aplicación, puedes usar:
- **Email**: cualquier email válido
- **Contraseña**: `123456`

### Estructura de Archivos Clave

- `lib/main.dart`: Punto de entrada de la aplicación
- `lib/routes/app_routes.dart`: Configuración de navegación
- `lib/providers/auth_provider.dart`: Gestión de autenticación
- `lib/services/auth_service.dart`: Lógica de autenticación
- `lib/widgets/`: Pantallas y componentes de UI

## 🎨 Personalización

### Colores Principales
- **Primario**: `#667eea` (Azul)
- **Secundario**: `#764ba2` (Púrpura)
- **Acentos**: Varios gradientes y colores complementarios

### Temas
La aplicación utiliza Material Design 3 con temas personalizados para:
- AppBar
- Botones
- Campos de entrada
- Colores generales

## 🚀 Próximas Funcionalidades

- [ ] Sistema de cursos
- [ ] Evaluaciones interactivas
- [ ] Seguimiento de progreso
- [ ] Sistema de notificaciones
- [ ] Modo offline
- [ ] Sincronización en la nube

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo `LICENSE` para más detalles.

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Por favor, lee las guías de contribución antes de enviar un pull request.

## 📞 Contacto

Para preguntas o soporte, por favor abre un issue en este repositorio.

---

**Desarrollado con ❤️ usando Flutter**
