import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/question_header.dart';
import '../widgets/question_image.dart';
import '../widgets/question_text.dart';
import '../widgets/answer_button.dart';
import '../widgets/result_feedback.dart';
import '../services/pregunta_service.dart';
import '../models/pregunta_model.dart';
import '../providers/categoria_provider.dart';
import 'dart:convert';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  bool _showFeedback = false;
  bool _isCorrectAnswer = false;
  bool _isLoading = true;
  String? _error;
  PreguntaModel? _pregunta;
  
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadPregunta();
    });
  }

  void _loadPregunta() {
    final provider = context.read<CategoriaProvider>();
    final categoriaId = provider.categoriaSeleccionadaId;
    
    if (categoriaId != null) {
      _cargarPreguntaAleatoria(categoriaId);
    } else {
      setState(() {
        _error = 'Error: No hay categoría seleccionada';
        _isLoading = false;
      });
    }
  }

  Future<void> _cargarPreguntaAleatoria(int categoriaId) async {
    try {
      setState(() {
        _isLoading = true;
        _error = null;
      });

      final pregunta = await PreguntaService.getPreguntaAleatoria(categoriaId);
      print(pregunta);
      
      if (pregunta != null) {
        setState(() {
          _pregunta = pregunta;
          _isLoading = false;
        });
      } else {
        setState(() {
          _error = 'No se pudo cargar la pregunta';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Error al cargar la pregunta: $e';
        _isLoading = false;
      });
    }
  }

  void _handleAnswerTap(String answer) {
    if (_pregunta == null) return;

    setState(() {
      _isCorrectAnswer = answer == _pregunta!.respuestas.first.textoRespuesta;
      _showFeedback = true;
    });

    // Ocultar el feedback después de 3 segundos
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _showFeedback = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final spacing = size.height * 0.02;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.06,
            vertical: size.height * 0.05,
          ),
          child: _buildContent(size, spacing),
        ),
      ),
    );
  }

  Widget _buildContent(Size size, double spacing) {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
        ),
      );
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _error!,
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final provider = context.read<CategoriaProvider>();
                final categoriaId = provider.categoriaSeleccionadaId;
                if (categoriaId != null) {
                  _cargarPreguntaAleatoria(categoriaId);
                }
              },
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    if (_pregunta == null) {
      return const Center(
        child: Text(
          'No hay pregunta disponible',
          style: TextStyle(color: Colors.white),
        ),
      );
    }

    if (_showFeedback) {
      return ResultFeedback(isCorrect: _isCorrectAnswer);
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Encabezado: número de pregunta + corazones + puntaje
          QuestionHeader(
            questionNumber: _pregunta!.id,
            hearts: 3,
            score: 2450,
          ),
          SizedBox(height: spacing + 50),
          // Imagen
          QuestionImage(
            image: _getImageFromBase64(_pregunta!.imagenBase64),
          ),
          SizedBox(height: spacing),
          // Texto de pregunta
          QuestionText(
            text: _pregunta!.texto,
          ),
          SizedBox(height: spacing),
          // Botones de respuesta
          ..._pregunta!.respuestas.asMap().entries.map((entry) {
            final index = entry.key;
            final respuesta = entry.value;
            return Padding(
              padding: EdgeInsets.only(bottom: spacing * 0.5),
              child: AnswerButton(
                label: respuesta.textoRespuesta,
                onTap: () => _handleAnswerTap(respuesta.textoRespuesta),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  // Convierte una cadena base64 a una imagen y la retorna como ImageProvider.
  // Si la cadena está vacía o hay un error, retorna una imagen por defecto.
  ImageProvider _getImageFromBase64(String base64) {
    if (base64.isEmpty) {
      return const AssetImage('assets/pisa.png');
    }
    try {
      final bytes = base64Decode(base64.replaceAll("data:image/png;base64,", ""));
      return MemoryImage(bytes);
    } catch (e) {
      // Si ocurre un error al decodificar, retorna una imagen por defecto
      return const AssetImage('assets/pisa.png');
    }
  }
}
