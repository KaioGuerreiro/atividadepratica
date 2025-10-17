import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/livro.dart';

/// Função para popular o banco de dados com livros de exemplo
Future<void> adicionarLivrosExemplo() async {
  final livrosBox = Hive.box<Livro>('livros');
  
  // Se já houver livros, não adiciona exemplos
  if (livrosBox.isNotEmpty) {
    return;
  }
  
  // Lista de livros de exemplo
  final livrosExemplo = [
    Livro(
      titulo: 'Clean Code',
      autor: 'Robert C. Martin',
      editora: 'Prentice Hall',
      anoPublicacao: 2008,
      isbn: '978-0132350884',
      descricao: 'Um guia sobre como escrever código limpo e manutenível.',
    ),
    Livro(
      titulo: 'O Senhor dos Anéis',
      autor: 'J.R.R. Tolkien',
      editora: 'HarperCollins',
      anoPublicacao: 1954,
      isbn: '978-0544003415',
      descricao: 'Uma épica trilogia de fantasia sobre a jornada para destruir o Um Anel.',
    ),
    Livro(
      titulo: 'Flutter na Prática',
      autor: 'Frank Zammetti',
      editora: 'Apress',
      anoPublicacao: 2019,
      isbn: '978-1484249710',
      descricao: 'Guia prático para desenvolvimento de aplicativos com Flutter.',
    ),
    Livro(
      titulo: '1984',
      autor: 'George Orwell',
      editora: 'Companhia das Letras',
      anoPublicacao: 1949,
      isbn: '978-8535914849',
      descricao: 'Distopia clássica sobre vigilância e totalitarismo.',
    ),
    Livro(
      titulo: 'Design Patterns',
      autor: 'Gang of Four',
      editora: 'Addison-Wesley',
      anoPublicacao: 1994,
      isbn: '978-0201633610',
      descricao: 'Padrões de projeto reutilizáveis em programação orientada a objetos.',
    ),
  ];
  
  // Adiciona os livros de exemplo ao banco
  for (var livro in livrosExemplo) {
    await livrosBox.add(livro);
  }
  
  debugPrint('✅ ${livrosExemplo.length} livros de exemplo adicionados!');
}

/// Função para limpar todos os livros do banco
Future<void> limparTodosLivros() async {
  final livrosBox = Hive.box<Livro>('livros');
  await livrosBox.clear();
  debugPrint('🗑️ Todos os livros foram removidos!');
}
