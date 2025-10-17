import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/livro.dart';
import 'screens/lista_livros_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializar o Hive
  await Hive.initFlutter();
  
  // Registrar o adapter do Livro
  Hive.registerAdapter(LivroAdapter());
  
  // Abrir a box de livros
  await Hive.openBox<Livro>('livros');
  
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cadastro de Livros',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ListaLivrosScreen(),
    );
  }
}
