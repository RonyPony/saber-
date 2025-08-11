import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/category_card.dart';
import '../routes/app_routes.dart';
import '../services/categoria_service.dart';
import '../models/categoria_model.dart';
import '../providers/categoria_provider.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  @override
  void initState() {
    super.initState();
    _loadCategorias();
    _inicializarProvider();
  }

  Future<void> _inicializarProvider() async {
    final provider = context.read<CategoriaProvider>();
    await provider.inicializar();
  }

  Future<void> _loadCategorias() async {
    final provider = context.read<CategoriaProvider>();
    
    try {
      provider.setLoading(true);
      provider.setError(null);

      final categorias = await CategoriaService.getCategorias();
      provider.setCategorias(categorias);
    } catch (e) {
      provider.setError('Error al cargar categorías: $e');
    } finally {
      provider.setLoading(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final vGap = size.height * 0.028;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.06,
            vertical: size.height * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: size.height * 0.01),
              Text(
                'Selecciona una categoria',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: size.shortestSide * 0.075,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: size.height * 0.03),
              
              // Contenido dinámico
              Expanded(
                child: Consumer<CategoriaProvider>(
                  builder: (context, provider, child) {
                    return _buildContent(provider, size, vGap);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(CategoriaProvider provider, Size size, double vGap) {
    if (provider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
        ),
      );
    }

    if (provider.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              provider.error!,
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadCategorias,
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    if (provider.categorias.isEmpty) {
      return const Center(
        child: Text(
          'No hay categorías disponibles',
          style: TextStyle(color: Colors.white),
        ),
      );
    }

    // Lista de categorías dinámicas
    return ListView.builder(
      itemCount: provider.categorias.length,
      itemBuilder: (context, index) {
        final categoria = provider.categorias[index];
        return Padding(
          padding: EdgeInsets.only(bottom: index < provider.categorias.length - 1 ? vGap : 0),
          child: CategoryCard(
            title: categoria.nombre.toUpperCase(),
            image: _getImageFromBase64(categoria.imagenBase64),
            onTap: () async {
              // Seleccionar la categoría en el provider
              await provider.seleccionarCategoria(categoria);
              // Navegar a la pantalla de preguntas
              if (mounted) {
                Navigator.pushNamed(
                  context, 
                  AppRoutes.question,
                  arguments: categoria.id,
                );
              }
            },
          ),
        );
      },
    );
  }

  // Convierte una cadena base64 a una imagen y la retorna como ImageProvider.
  // Si la cadena está vacía o hay un error, retorna una imagen por defecto.
  ImageProvider _getImageFromBase64(String base64) {
    if (base64.isEmpty) {
      return const AssetImage('assets/arte.png');
    }
    try {
      final bytes = base64Decode(base64.replaceAll("data:image/png;base64,", ""));
      return MemoryImage(bytes);
    } catch (e) {
      // Si ocurre un error al decodificar, retorna una imagen por defecto
      return const AssetImage('assets/arte.png');
    }
  }
}
