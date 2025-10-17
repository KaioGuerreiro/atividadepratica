import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/livro.dart';
import 'cadastro_livro_screen.dart';

class ListaLivrosScreen extends StatefulWidget {
  const ListaLivrosScreen({super.key});

  @override
  State<ListaLivrosScreen> createState() => _ListaLivrosScreenState();
}

class _ListaLivrosScreenState extends State<ListaLivrosScreen> {
  late Box<Livro> livrosBox;

  @override
  void initState() {
    super.initState();
    livrosBox = Hive.box<Livro>('livros');
  }

  void _navegarParaCadastro({Livro? livro, int? index}) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CadastroLivroScreen(
          livro: livro,
          index: index,
        ),
      ),
    );
  }

  void _excluirLivro(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar Exclusão'),
        content: const Text('Deseja realmente excluir este livro?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              livrosBox.deleteAt(index);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Livro excluído com sucesso!')),
              );
            },
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Livros'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ValueListenableBuilder(
        valueListenable: livrosBox.listenable(),
        builder: (context, Box<Livro> box, _) {
          if (box.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.book, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Nenhum livro cadastrado',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Clique no botão + para adicionar',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context, index) {
              final livro = box.getAt(index);
              if (livro == null) return const SizedBox.shrink();

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                elevation: 2,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    child: Text(
                      livro.titulo[0].toUpperCase(),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text(
                    livro.titulo,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text('Autor: ${livro.autor}'),
                      Text('Editora: ${livro.editora}'),
                      Text('Ano: ${livro.anoPublicacao}'),
                      if (livro.isbn != null && livro.isbn!.isNotEmpty)
                        Text('ISBN: ${livro.isbn}'),
                    ],
                  ),
                  isThreeLine: true,
                  trailing: PopupMenuButton(
                    icon: const Icon(Icons.more_vert),
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'editar',
                        child: Row(
                          children: [
                            Icon(Icons.edit, size: 20),
                            SizedBox(width: 8),
                            Text('Editar'),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'excluir',
                        child: Row(
                          children: [
                            Icon(Icons.delete, size: 20, color: Colors.red),
                            SizedBox(width: 8),
                            Text('Excluir', style: TextStyle(color: Colors.red)),
                          ],
                        ),
                      ),
                    ],
                    onSelected: (value) {
                      if (value == 'editar') {
                        _navegarParaCadastro(livro: livro, index: index);
                      } else if (value == 'excluir') {
                        _excluirLivro(index);
                      }
                    },
                  ),
                  onTap: () => _navegarParaCadastro(livro: livro, index: index),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navegarParaCadastro(),
        tooltip: 'Adicionar Livro',
        child: const Icon(Icons.add),
      ),
    );
  }
}
