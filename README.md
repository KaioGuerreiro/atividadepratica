# Cadastro de Livros - Flutter com Hive

Aplicativo Flutter para cadastro de livros utilizando o banco de dados local Hive.

## 📚 Funcionalidades

- ✅ Adicionar novos livros
- ✅ Listar todos os livros cadastrados
- ✅ Editar informações dos livros
- ✅ Excluir livros
- ✅ Persistência de dados com Hive
- ✅ Interface moderna e intuitiva

## 📋 Campos do Cadastro

- **Título** (obrigatório)
- **Autor** (obrigatório)
- **Editora** (obrigatório)
- **Ano de Publicação** (obrigatório)
- **ISBN** (opcional)
- **Descrição** (opcional)

## 🚀 Como Executar

1. Certifique-se de ter o Flutter instalado
2. Clone o projeto e navegue até a pasta
3. Instale as dependências:
```bash
flutter pub get
```

4. Gere os arquivos do Hive:
```bash
flutter pub run build_runner build
```

5. Execute o aplicativo:
```bash
flutter run
```

## 🛠️ Tecnologias Utilizadas

- **Flutter** - Framework para desenvolvimento mobile
- **Hive** - Banco de dados NoSQL local
- **Material Design 3** - Design system

## 📦 Dependências

- `hive`: ^2.2.3
- `hive_flutter`: ^1.1.0
- `path_provider`: ^2.1.1
- `hive_generator`: ^2.0.1 (dev)
- `build_runner`: ^2.4.6 (dev)

## 📱 Estrutura do Projeto

```
lib/
├── models/
│   └── livro.dart          # Modelo de dados com TypeAdapter
├── screens/
│   ├── lista_livros_screen.dart    # Tela de listagem
│   └── cadastro_livro_screen.dart  # Tela de cadastro/edição
└── main.dart               # Arquivo principal
```

## 💡 Como Usar

1. **Adicionar um Livro**: Clique no botão flutuante (+) na tela principal
2. **Visualizar Detalhes**: Toque em um livro da lista
3. **Editar um Livro**: Toque nos três pontos (⋮) e selecione "Editar"
4. **Excluir um Livro**: Toque nos três pontos (⋮) e selecione "Excluir"

## 📄 Licença

Este projeto foi desenvolvido para fins educacionais.
