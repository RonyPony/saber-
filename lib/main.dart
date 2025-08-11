import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/categoria_provider.dart';
import 'routes/app_routes.dart';

void main() {
  runApp(const SaberMasApp());
}

class SaberMasApp extends StatelessWidget {
  const SaberMasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CategoriaProvider()),
      ],
      child: MaterialApp(
        title: 'SaberMas',
        debugShowCheckedModeBanner: false,
                       theme: ThemeData(
                 colorScheme: ColorScheme.fromSeed(
                   seedColor: const Color.fromARGB(255, 33, 37, 56),
                   brightness: Brightness.dark,
                 ),
                 useMaterial3: true,
                 fontFamily: 'Roboto',
                 scaffoldBackgroundColor: const Color(0xFF121212),
                 appBarTheme: const AppBarTheme(
                   elevation: 0,
                   centerTitle: true,
                   backgroundColor: Color(0xFF1F1F1F),
                   foregroundColor: Colors.white,
                 ),
                 elevatedButtonTheme: ElevatedButtonThemeData(
                   style: ElevatedButton.styleFrom(
                     elevation: 2,
                     shape: RoundedRectangleBorder(
                       borderRadius: BorderRadius.circular(12),
                     ),
                     backgroundColor: const Color.fromARGB(255, 2, 29, 150),
                     foregroundColor: Colors.white,
                   ),
                 ),
                 inputDecorationTheme: InputDecorationTheme(
                   border: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(12),
                     borderSide: const BorderSide(color: Color(0xFF444444)),
                   ),
                   enabledBorder: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(12),
                     borderSide: const BorderSide(color: Color(0xFF444444)),
                   ),
                   focusedBorder: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(12),
                     borderSide: const BorderSide(color: Color(0xFF667eea)),
                   ),
                   filled: true,
                   fillColor: const Color(0xFF2A2A2A),
                   labelStyle: const TextStyle(color: Colors.grey),
                   hintStyle: const TextStyle(color: Colors.grey),
                 ),
                 cardTheme: const CardTheme(
                   color: Color(0xFF1F1F1F),
                   elevation: 4,
                 ),
                 textTheme: const TextTheme(
                   bodyLarge: TextStyle(color: Colors.white),
                   bodyMedium: TextStyle(color: Colors.white),
                   titleLarge: TextStyle(color: Colors.white),
                   titleMedium: TextStyle(color: Colors.white),
                 ),
               ),
        initialRoute: AppRoutes.login,
        onGenerateRoute: AppRoutes.generateRoute,
        onUnknownRoute: AppRoutes.onUnknownRoute,
      ),
    );
  }
}
