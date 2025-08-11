# Flujo de Preguntas - SaberMas

## Descripción General

Este documento describe el nuevo flujo implementado para conectar la pantalla de categorías con la pantalla de preguntas, utilizando un endpoint que obtiene preguntas aleatorias por categoría.

## Arquitectura Implementada

### 1. Modelos de Datos

#### `PreguntaModel`
- **Archivo**: `lib/models/pregunta_model.dart`
- **Propósito**: Representa una pregunta con todas sus opciones y respuesta correcta
- **Campos principales**:
  - `id`: Identificador único de la pregunta
  - `texto`: Texto de la pregunta
  - `imagenBase64`: Imagen de la pregunta en formato base64
  - `opciones`: Lista de opciones de respuesta
  - `respuestaCorrecta`: Índice de la respuesta correcta
  - `categoriaId`: ID de la categoría a la que pertenece
  - `explicacion`: Explicación de la respuesta correcta
  - `activa`: Estado de la pregunta

### 2. Servicios

#### `PreguntaService`
- **Archivo**: `lib/services/pregunta_service.dart`
- **Propósito**: Maneja la lógica de negocio para las preguntas
- **Funcionalidades**:
  - Obtener pregunta aleatoria por categoría
  - Caché de pregunta actual
  - Verificación de respuestas correctas

#### `CacheService`
- **Archivo**: `lib/services/cache_service.dart`
- **Propósito**: Maneja el almacenamiento local de datos
- **Funcionalidades**:
  - Guardar/obtener categoría seleccionada
  - Guardar/obtener pregunta actual
  - Limpieza de caché

### 3. Providers

#### `CategoriaProvider`
- **Archivo**: `lib/providers/categoria_provider.dart`
- **Propósito**: Maneja el estado global de las categorías
- **Funcionalidades**:
  - Estado de categorías cargadas
  - Categoría seleccionada actualmente
  - Integración con caché local
  - Manejo de errores y estado de carga

### 4. Pantallas Modificadas

#### `CategoryScreen`
- **Archivo**: `lib/screens/category_screen.dart`
- **Cambios implementados**:
  - Integración con `CategoriaProvider`
  - Selección y almacenamiento en caché de categoría
  - Navegación a pantalla de preguntas con ID de categoría

#### `QuestionScreen`
- **Archivo**: `lib/screens/question_screen.dart`
- **Cambios implementados**:
  - Carga dinámica de preguntas desde API
  - Manejo de estado de carga y errores
  - Verificación de respuestas usando el modelo de datos
  - Integración con `CategoriaProvider`

## Flujo de Navegación

### 1. Selección de Categoría
1. Usuario ve lista de categorías disponibles
2. Al tocar una categoría:
   - Se selecciona en el `CategoriaProvider`
   - Se guarda en caché local
   - Se navega a `QuestionScreen`

### 2. Carga de Pregunta
1. `QuestionScreen` se inicializa
2. Obtiene el ID de categoría del provider
3. Llama al endpoint `/api/Preguntas/aleatoria/{categoriaId}`
4. Muestra la pregunta con opciones dinámicas

### 3. Respuesta del Usuario
1. Usuario selecciona una opción
2. Se verifica si es correcta usando `PreguntaModel`
3. Se muestra feedback visual
4. Después de 3 segundos, se oculta el feedback

## Endpoints Utilizados

### Obtener Pregunta Aleatoria
- **URL**: `GET /api/Preguntas/aleatoria/{categoriaId}`
- **Parámetros**: `categoriaId` (ID de la categoría)
- **Respuesta**: Objeto `PreguntaModel` con pregunta aleatoria

## Manejo de Errores

### Categorías
- Error al cargar: Muestra mensaje con botón de reintento
- Sin categorías: Mensaje informativo
- Estado de carga: Indicador de progreso

### Preguntas
- Error al cargar: Mensaje con botón de reintento
- Sin categoría seleccionada: Mensaje de error
- Sin pregunta disponible: Mensaje informativo

## Caché y Persistencia

### Datos Almacenados
- **Categoría seleccionada**: Se mantiene entre navegaciones
- **Pregunta actual**: Se almacena temporalmente en memoria

### Limpieza de Caché
- Al cerrar sesión
- Al cambiar de categoría
- Manualmente desde el provider

## Dependencias Agregadas

- `shared_preferences: ^2.2.2` - Para almacenamiento local
- `provider: ^6.1.1` - Ya incluido, para manejo de estado

## Consideraciones Técnicas

### Rendimiento
- Caché local para reducir llamadas al API
- Lazy loading de preguntas
- Manejo eficiente de estado

### Seguridad
- Validación de datos del API
- Manejo seguro de errores
- No exposición de información sensible

### Usabilidad
- Feedback visual inmediato
- Estados de carga claros
- Manejo de errores amigable

## Próximos Pasos Sugeridos

1. **Implementar sistema de puntuación**
2. **Agregar historial de preguntas respondidas**
3. **Implementar modo offline**
4. **Agregar animaciones de transición**
5. **Implementar sistema de vidas/corazones**
