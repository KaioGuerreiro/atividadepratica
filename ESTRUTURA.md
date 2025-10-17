# 📂 Estrutura Completa do Projeto

## 🌳 Árvore de Diretórios

```
atividadepratica/
│
├── 📄 pubspec.yaml                    # Configuração de dependências do Flutter
├── 📄 pubspec.lock                    # Lock de versões das dependências
├── 📄 analysis_options.yaml           # Regras de linting do Dart
├── 📄 .gitignore                      # Arquivos ignorados pelo Git
├── 📄 executar.bat                    # Script para executar o app (Windows)
│
├── 📚 Documentação
│   ├── README.md                      # Documentação principal
│   ├── INSTRUCOES.md                  # Instruções detalhadas de execução
│   ├── RESUMO_ATIVIDADE.md            # Resumo completo da atividade
│   ├── GUIA_TESTES.md                 # Guia de testes do aplicativo
│   ├── ESTRUTURA.md                   # Este arquivo
│   └── Atividade Prática (...).pdf    # Enunciado original
│
├── 📱 lib/                            # Código-fonte do aplicativo
│   │
│   ├── 📄 main.dart                   # Arquivo principal (inicializa Hive e app)
│   │
│   ├── 📁 models/                     # Modelos de dados
│   │   ├── livro.dart                 # Classe Livro com anotações Hive
│   │   └── livro.g.dart               # TypeAdapter gerado pelo Hive
│   │
│   ├── 📁 screens/                    # Telas do aplicativo
│   │   ├── lista_livros_screen.dart   # Tela de listagem (CRUD Read)
│   │   └── cadastro_livro_screen.dart # Tela de cadastro/edição (Create/Update)
│   │
│   └── 📁 utils/                      # Utilitários
│       └── dados_exemplo.dart         # Funções para popular/limpar dados
│
├── 🤖 android/                        # Configurações Android
│   ├── 📄 build.gradle                # Build script Android
│   ├── 📄 settings.gradle             # Settings Android
│   │
│   └── 📁 app/
│       ├── 📄 build.gradle            # Build config do app
│       │
│       └── 📁 src/main/
│           ├── 📄 AndroidManifest.xml # Manifest do Android
│           │
│           └── 📁 kotlin/com/example/cadastro_livros/
│               └── MainActivity.kt     # Activity principal
│
├── 🍎 ios/                            # Configurações iOS
│   └── 📁 Runner/
│       ├── AppDelegate.swift          # Delegate do app iOS
│       └── Info.plist                 # Configurações do app iOS
│
└── 🌐 web/                            # Configurações Web
    ├── index.html                     # HTML principal
    └── manifest.json                  # PWA manifest
```

---

## 📝 Descrição dos Arquivos Principais

### 🔧 Configuração

#### `pubspec.yaml`
- Gerenciador de dependências do Flutter
- Define versões de pacotes (Hive, build_runner, etc.)
- Configura assets e recursos do app

#### `analysis_options.yaml`
- Regras de linting do Dart
- Boas práticas de código
- Warnings e erros configurados

#### `.gitignore`
- Arquivos a serem ignorados pelo Git
- Build outputs, arquivos gerados, cache, etc.

---

### 📱 Código Fonte (lib/)

#### `main.dart` - Entry Point
```dart
✅ Inicializa Hive
✅ Registra TypeAdapter do Livro
✅ Abre Box de livros
✅ Configura MaterialApp
✅ Define tema e rota inicial
```

#### `models/livro.dart` - Modelo de Dados
```dart
✅ Define classe Livro
✅ Anotações @HiveType e @HiveField
✅ Campos: título, autor, editora, ano, ISBN, descrição
✅ Extends HiveObject para funcionalidades extras
```

#### `models/livro.g.dart` - Gerado Automaticamente
```dart
✅ TypeAdapter para serialização Hive
✅ Métodos read() e write()
✅ Gerado por: flutter pub run build_runner build
⚠️ NÃO EDITAR MANUALMENTE
```

#### `screens/lista_livros_screen.dart` - Tela Principal
```dart
✅ StatefulWidget
✅ ValueListenableBuilder para UI reativa
✅ ListView.builder para lista de livros
✅ FloatingActionButton para adicionar
✅ PopupMenu para editar/excluir
✅ Dialog de confirmação para exclusão
```

#### `screens/cadastro_livro_screen.dart` - Tela de Cadastro
```dart
✅ StatefulWidget
✅ Form com GlobalKey<FormState>
✅ TextFormField para cada campo
✅ Validações customizadas
✅ Modo criar ou editar (baseado em parâmetro)
✅ TextEditingControllers gerenciados
```

#### `utils/dados_exemplo.dart` - Utilitários
```dart
✅ adicionarLivrosExemplo() - Popula banco com dados
✅ limparTodosLivros() - Limpa todos os dados
✅ Útil para testes e demonstrações
```

---

### 🤖 Android

#### `android/app/src/main/AndroidManifest.xml`
```xml
✅ Configuração de permissões
✅ Nome do aplicativo
✅ Intent filters
✅ Activity principal
```

#### `android/app/build.gradle`
```gradle
✅ Configurações de build Android
✅ SDK versions (min, target, compile)
✅ Application ID
✅ Version code e name
```

#### `android/app/src/main/kotlin/.../MainActivity.kt`
```kotlin
✅ Activity principal do Android
✅ Extends FlutterActivity
✅ Ponte entre Flutter e Android
```

---

### 🍎 iOS

#### `ios/Runner/AppDelegate.swift`
```swift
✅ Delegate principal do iOS
✅ Extends FlutterAppDelegate
✅ Registra plugins
```

#### `ios/Runner/Info.plist`
```xml
✅ Configurações do app iOS
✅ Display name
✅ Bundle identifier
✅ Orientações suportadas
```

---

### 🌐 Web

#### `web/index.html`
```html
✅ HTML base para versão web
✅ Service worker configuration
✅ Meta tags
```

#### `web/manifest.json`
```json
✅ PWA manifest
✅ Ícones e configurações
✅ Nome, descrição, theme color
```

---

## 🗄️ Dados Persistidos

### Hive Box: 'livros'
- **Tipo**: `Box<Livro>`
- **Localização**: 
  - Android: `/data/data/com.example.cadastro_livros/`
  - iOS: `~/Library/Containers/`
  - Web: IndexedDB
- **Persistência**: Automática após cada operação

### Estrutura de um Livro
```dart
{
  titulo: String,          // Obrigatório
  autor: String,           // Obrigatório
  editora: String,         // Obrigatório
  anoPublicacao: int,      // Obrigatório
  isbn: String?,           // Opcional
  descricao: String?,      // Opcional
}
```

---

## 🔄 Fluxo de Dados

### Adicionar Livro
```
Usuário → FloatingActionButton
       → CadastroLivroScreen
       → Preenche Form
       → Validações
       → livrosBox.add(livro)
       → Navigator.pop()
       → Lista atualiza automaticamente (ValueListenable)
```

### Editar Livro
```
Usuário → PopupMenu → Editar
       → CadastroLivroScreen (com livro existente)
       → Modifica dados
       → livrosBox.putAt(index, livro)
       → Lista atualiza automaticamente
```

### Excluir Livro
```
Usuário → PopupMenu → Excluir
       → AlertDialog (confirmação)
       → Confirma
       → livrosBox.deleteAt(index)
       → Lista atualiza automaticamente
```

### Listar Livros
```
ValueListenableBuilder escuta mudanças
       → livrosBox.listenable()
       → Quando box muda, rebuild automático
       → ListView.builder renderiza lista atualizada
```

---

## 📦 Dependências

### Runtime (dependencies)
| Pacote | Versão | Função |
|--------|--------|--------|
| flutter | sdk | Framework principal |
| cupertino_icons | ^1.0.2 | Ícones iOS style |
| hive | ^2.2.3 | Banco de dados NoSQL |
| hive_flutter | ^1.1.0 | Integração Hive + Flutter |
| path_provider | ^2.1.1 | Acesso a paths do sistema |

### Development (dev_dependencies)
| Pacote | Versão | Função |
|--------|--------|--------|
| flutter_test | sdk | Testes unitários |
| flutter_lints | ^2.0.0 | Regras de linting |
| hive_generator | ^2.0.1 | Gera TypeAdapters |
| build_runner | ^2.4.6 | Executa geradores |

---

## 🚀 Comandos de Build

### Gerar código Hive
```bash
flutter pub run build_runner build
# Gera: lib/models/livro.g.dart
```

### Gerar e limpar conflitos
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Watch mode (regenera automaticamente)
```bash
flutter pub run build_runner watch
```

---

## 📊 Métricas do Projeto

- **Linhas de código**: ~500 linhas (Dart)
- **Número de telas**: 2
- **Modelos de dados**: 1
- **Arquivos Dart**: 5
- **Dependências**: 5 (runtime) + 4 (dev)
- **Plataformas**: Android, iOS, Web

---

## 🎯 Padrões Utilizados

### Arquitetura
- **Padrão**: Simples (não MVC/MVVM por ser pequeno)
- **Organização**: Por features (models, screens, utils)

### State Management
- **StatefulWidget** com setState
- **ValueListenableBuilder** para Hive

### Navegação
- **Navigator.push/pop** (navegação imperativa)

### Banco de Dados
- **NoSQL** (Hive)
- **Key-Value Store**
- **TypeSafe** com TypeAdapter

---

## ✅ Checklist de Arquivos

### Código Fonte
- [x] main.dart
- [x] models/livro.dart
- [x] models/livro.g.dart
- [x] screens/lista_livros_screen.dart
- [x] screens/cadastro_livro_screen.dart
- [x] utils/dados_exemplo.dart

### Configuração
- [x] pubspec.yaml
- [x] analysis_options.yaml
- [x] .gitignore

### Android
- [x] AndroidManifest.xml
- [x] app/build.gradle
- [x] MainActivity.kt

### iOS
- [x] AppDelegate.swift
- [x] Info.plist

### Web
- [x] index.html
- [x] manifest.json

### Documentação
- [x] README.md
- [x] INSTRUCOES.md
- [x] RESUMO_ATIVIDADE.md
- [x] GUIA_TESTES.md
- [x] ESTRUTURA.md

### Scripts
- [x] executar.bat

---

**Projeto completo e pronto para uso! 🎉**
