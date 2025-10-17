import 'package:hive/hive.dart';

part 'livro.g.dart';

@HiveType(typeId: 0)
class Livro extends HiveObject {
  @HiveField(0)
  String titulo;

  @HiveField(1)
  String autor;

  @HiveField(2)
  String editora;

  @HiveField(3)
  int anoPublicacao;

  @HiveField(4)
  String? isbn;

  @HiveField(5)
  String? descricao;

  Livro({
    required this.titulo,
    required this.autor,
    required this.editora,
    required this.anoPublicacao,
    this.isbn,
    this.descricao,
  });

  @override
  String toString() {
    return 'Livro{titulo: $titulo, autor: $autor, editora: $editora, ano: $anoPublicacao}';
  }
}
