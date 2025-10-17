# 📚 Atividade Prática - Aplicativo Flutter de Cadastro de Livros com Hive

## ✅ Atividade Concluída!

Este projeto implementa um aplicativo completo de cadastro de livros utilizando Flutter e Hive como banco de dados local.

---

## 📋 Funcionalidades Implementadas

### ✔️ CRUD Completo
- **CREATE**: Adicionar novos livros com validação de campos
- **READ**: Listar todos os livros cadastrados com interface intuitiva
- **UPDATE**: Editar informações de livros existentes
- **DELETE**: Remover livros com confirmação

### ✔️ Persistência de Dados
- Utilização do **Hive** para armazenamento local
- Dados persistem entre execuções do aplicativo
- Implementação de TypeAdapter customizado

### ✔️ Interface do Usuário
- Material Design 3
- Tela de listagem com cards informativos
- Formulário de cadastro com validações
- Feedback visual (SnackBars)
- Diálogos de confirmação

---

## 🗂️ Estrutura do Projeto

```
lib/
├── models/
│   ├── livro.dart           # Modelo de dados com anotações Hive
│   └── livro.g.dart         # TypeAdapter gerado automaticamente
├── screens/
│   ├── lista_livros_screen.dart      # Tela principal (listagem)
│   └── cadastro_livro_screen.dart    # Tela de cadastro/edição
├── utils/
│   └── dados_exemplo.dart   # Funções auxiliares para dados de teste
└── main.dart                # Inicialização do app e Hive
```

---

## 📝 Campos do Cadastro de Livros

| Campo | Tipo | Obrigatório | Validação |
|-------|------|-------------|-----------|
| Título | String | ✅ Sim | Não pode estar vazio |
| Autor | String | ✅ Sim | Não pode estar vazio |
| Editora | String | ✅ Sim | Não pode estar vazio |
| Ano de Publicação | Int | ✅ Sim | Entre 1000 e ano atual |
| ISBN | String | ❌ Não | - |
| Descrição | String | ❌ Não | - |

---

## 🛠️ Tecnologias Utilizadas

### Framework e Linguagem
- **Flutter** 3.x
- **Dart** 3.x

### Pacotes Principais
```yaml
dependencies:
  hive: ^2.2.3              # Banco de dados NoSQL
  hive_flutter: ^1.1.0      # Integração Hive + Flutter
  path_provider: ^2.1.1     # Acesso a diretórios do sistema

dev_dependencies:
  hive_generator: ^2.0.1    # Gerador de código
  build_runner: ^2.4.6      # Runner para geração de código
```

---

## 🚀 Como Executar

### Método 1: Script Automático (Windows)
```bash
executar.bat
```

### Método 2: Comandos Manuais
```bash
# 1. Instalar dependências
flutter pub get

# 2. Gerar código do Hive
flutter pub run build_runner build --delete-conflicting-outputs

# 3. Executar
flutter run
```

---

## 💡 Destaques da Implementação

### 1. Modelo de Dados com Hive
```dart
@HiveType(typeId: 0)
class Livro extends HiveObject {
  @HiveField(0) String titulo;
  @HiveField(1) String autor;
  @HiveField(2) String editora;
  @HiveField(3) int anoPublicacao;
  @HiveField(4) String? isbn;
  @HiveField(5) String? descricao;
}
```

### 2. Inicialização do Hive
```dart
await Hive.initFlutter();
Hive.registerAdapter(LivroAdapter());
await Hive.openBox<Livro>('livros');
```

### 3. Listagem Reativa
```dart
ValueListenableBuilder(
  valueListenable: livrosBox.listenable(),
  builder: (context, Box<Livro> box, _) {
    // UI atualiza automaticamente quando dados mudam
  },
)
```

### 4. Operações CRUD
```dart
// Adicionar
livrosBox.add(livro);

// Listar
livrosBox.getAt(index);

// Atualizar
livrosBox.putAt(index, livro);

// Deletar
livrosBox.deleteAt(index);
```

---

## 📱 Funcionalidades da Interface

### Tela de Listagem
- Lista todos os livros cadastrados
- Exibe informações principais (título, autor, editora, ano)
- Menu de opções (editar/excluir) em cada item
- FloatingActionButton para adicionar novo livro
- Mensagem quando lista está vazia

### Tela de Cadastro/Edição
- Formulário com validações
- Campos obrigatórios marcados com *
- Validação de ano (entre 1000 e ano atual)
- Botão de salvar contextual (Salvar/Atualizar)
- Feedback de sucesso ao salvar

### Confirmação de Exclusão
- Dialog de confirmação antes de excluir
- Opções: Cancelar ou Excluir
- Feedback visual após exclusão

---

## 🎯 Conceitos Aplicados

1. **State Management**: StatefulWidget com setState
2. **Persistência**: Banco de dados local com Hive
3. **Navegação**: Navigator.push/pop
4. **Formulários**: Form + TextFormField + Validação
5. **Arquitetura**: Separação de responsabilidades (models/screens)
6. **Code Generation**: build_runner + hive_generator
7. **Reactive UI**: ValueListenableBuilder
8. **Material Design**: Seguindo guidelines do Material 3

---

## 📚 Arquivos de Apoio Criados

- `README.md` - Documentação geral do projeto
- `INSTRUCOES.md` - Instruções detalhadas de execução
- `executar.bat` - Script para executar automaticamente
- `RESUMO_ATIVIDADE.md` - Este arquivo (resumo completo)
- `.gitignore` - Arquivos a serem ignorados pelo Git
- `analysis_options.yaml` - Configurações de linting

---

## ✨ Recursos Extras Implementados

- Ícones representativos em cada tela
- Avatar com primeira letra do título
- Mensagem quando lista está vazia
- PopupMenu para ações do livro
- Campos opcionais (ISBN e Descrição)
- Capitalização automática de texto
- Validações robustas
- Feedback visual (SnackBars)
- Diálogos de confirmação

---

## 🎓 Conclusão

A atividade foi implementada com sucesso, contemplando:

✅ Criação de um aplicativo Flutter funcional  
✅ Integração com Hive para persistência local  
✅ CRUD completo de livros  
✅ Interface moderna e intuitiva  
✅ Validações e tratamento de erros  
✅ Código organizado e bem estruturado  
✅ Documentação completa  

O aplicativo está pronto para ser executado e testado! 🚀

---

**Desenvolvido para**: Atividade Prática de Desenvolvimento Mobile  
**Tecnologia**: Flutter + Hive  
**Data**: Outubro 2025
