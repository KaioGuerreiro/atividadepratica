import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/livro.dart';

class CadastroLivroScreen extends StatefulWidget {
  final Livro? livro;
  final int? index;

  const CadastroLivroScreen({
    super.key,
    this.livro,
    this.index,
  });

  @override
  State<CadastroLivroScreen> createState() => _CadastroLivroScreenState();
}

class _CadastroLivroScreenState extends State<CadastroLivroScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _tituloController;
  late TextEditingController _autorController;
  late TextEditingController _editoraController;
  late TextEditingController _anoController;
  late TextEditingController _isbnController;
  late TextEditingController _descricaoController;

  bool get isEditando => widget.livro != null;

  @override
  void initState() {
    super.initState();
    _tituloController = TextEditingController(text: widget.livro?.titulo ?? '');
    _autorController = TextEditingController(text: widget.livro?.autor ?? '');
    _editoraController = TextEditingController(text: widget.livro?.editora ?? '');
    _anoController = TextEditingController(
      text: widget.livro?.anoPublicacao.toString() ?? '',
    );
    _isbnController = TextEditingController(text: widget.livro?.isbn ?? '');
    _descricaoController = TextEditingController(text: widget.livro?.descricao ?? '');
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _autorController.dispose();
    _editoraController.dispose();
    _anoController.dispose();
    _isbnController.dispose();
    _descricaoController.dispose();
    super.dispose();
  }

  void _salvarLivro() {
    if (_formKey.currentState!.validate()) {
      final livro = Livro(
        titulo: _tituloController.text,
        autor: _autorController.text,
        editora: _editoraController.text,
        anoPublicacao: int.parse(_anoController.text),
        isbn: _isbnController.text.isEmpty ? null : _isbnController.text,
        descricao: _descricaoController.text.isEmpty ? null : _descricaoController.text,
      );

      final livrosBox = Hive.box<Livro>('livros');

      if (isEditando) {
        livrosBox.putAt(widget.index!, livro);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Livro atualizado com sucesso!')),
        );
      } else {
        livrosBox.add(livro);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Livro cadastrado com sucesso!')),
        );
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditando ? 'Editar Livro' : 'Novo Livro'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _tituloController,
                decoration: const InputDecoration(
                  labelText: 'Título *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.book),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, informe o título';
                  }
                  return null;
                },
                textCapitalization: TextCapitalization.words,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _autorController,
                decoration: const InputDecoration(
                  labelText: 'Autor *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, informe o autor';
                  }
                  return null;
                },
                textCapitalization: TextCapitalization.words,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _editoraController,
                decoration: const InputDecoration(
                  labelText: 'Editora *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.business),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, informe a editora';
                  }
                  return null;
                },
                textCapitalization: TextCapitalization.words,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _anoController,
                decoration: const InputDecoration(
                  labelText: 'Ano de Publicação *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.calendar_today),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, informe o ano de publicação';
                  }
                  final ano = int.tryParse(value);
                  if (ano == null) {
                    return 'Por favor, informe um ano válido';
                  }
                  if (ano < 1000 || ano > DateTime.now().year) {
                    return 'Por favor, informe um ano entre 1000 e ${DateTime.now().year}';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _isbnController,
                decoration: const InputDecoration(
                  labelText: 'ISBN (opcional)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.qr_code),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descricaoController,
                decoration: const InputDecoration(
                  labelText: 'Descrição (opcional)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description),
                  alignLabelWithHint: true,
                ),
                maxLines: 4,
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _salvarLivro,
                icon: const Icon(Icons.save),
                label: Text(isEditando ? 'Atualizar Livro' : 'Salvar Livro'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
