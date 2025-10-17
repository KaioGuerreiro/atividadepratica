# Instruções de Execução

## Pré-requisitos

1. **Flutter SDK** instalado e configurado
2. **Android Studio** ou **VS Code** com extensões Flutter
3. **Emulador Android** ou **dispositivo físico** conectado

## Passos para Executar

### Opção 1: Usando o script automático (Windows)

```bash
executar.bat
```

### Opção 2: Comandos manuais

1. **Instalar dependências:**
```bash
flutter pub get
```

2. **Gerar código do Hive:**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

3. **Executar o aplicativo:**
```bash
flutter run
```

### Opção 3: Apenas executar (se já configurado)

```bash
flutter run
```

## Verificar Dispositivos Disponíveis

```bash
flutter devices
```

## Executar em um dispositivo específico

```bash
flutter run -d <device_id>
```

## Modo Debug vs Release

- **Debug** (padrão):
```bash
flutter run
```

- **Release** (mais rápido):
```bash
flutter run --release
```

## Hot Reload durante execução

- Pressione `r` no terminal para fazer hot reload
- Pressione `R` para fazer hot restart
- Pressione `q` para sair

## Resolver problemas comuns

### Se o arquivo .g.dart não foi gerado:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Se houver problemas com dependências:
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Atualizar dependências:
```bash
flutter pub upgrade
```

## Estrutura de Arquivos Importante

```
lib/
├── models/
│   ├── livro.dart        # Modelo de dados
│   └── livro.g.dart      # Gerado automaticamente pelo Hive
├── screens/
│   ├── lista_livros_screen.dart
│   └── cadastro_livro_screen.dart
└── main.dart
```

## Banco de Dados

O Hive armazena os dados localmente no dispositivo. Os dados persistem entre execuções do app.

### Limpar dados do banco:
- Desinstale e reinstale o app
- Ou use o gerenciador de aplicativos do dispositivo para limpar dados

## Tecnologias

- **Flutter 3.x**
- **Dart 3.x**
- **Hive 2.2.3** - Banco de dados NoSQL local
- **Material Design 3**
