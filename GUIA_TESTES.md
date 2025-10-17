# 🧪 Guia de Testes - Cadastro de Livros

## 📱 Como Testar o Aplicativo

### 1️⃣ Configuração Inicial

#### Opção A: Emulador Android
```bash
# Iniciar emulador Android Studio
# Ou verificar dispositivos disponíveis:
flutter devices
```

#### Opção B: Dispositivo Físico
- Habilitar modo desenvolvedor no Android
- Conectar via USB
- Executar: `flutter devices` para confirmar

#### Opção C: Chrome (Web)
```bash
flutter run -d chrome
```

### 2️⃣ Executar o Aplicativo

```bash
# Método rápido
flutter run

# Ou usar o script
executar.bat
```

---

## ✅ Casos de Teste

### Teste 1: Adicionar Livro
**Objetivo**: Verificar cadastro de novo livro

**Passos**:
1. Abrir o aplicativo
2. Clicar no botão flutuante (+)
3. Preencher todos os campos obrigatórios:
   - Título: "Clean Code"
   - Autor: "Robert C. Martin"
   - Editora: "Prentice Hall"
   - Ano: 2008
4. Clicar em "Salvar Livro"

**Resultado Esperado**:
- ✅ SnackBar: "Livro cadastrado com sucesso!"
- ✅ Retorna para tela de listagem
- ✅ Livro aparece na lista

---

### Teste 2: Validação de Campos
**Objetivo**: Verificar validações do formulário

**Passos**:
1. Clicar no botão (+)
2. Tentar salvar sem preencher nada
3. Observar mensagens de erro

**Resultado Esperado**:
- ✅ Campos obrigatórios mostram erro em vermelho
- ✅ "Por favor, informe o título"
- ✅ "Por favor, informe o autor"
- ✅ "Por favor, informe a editora"
- ✅ "Por favor, informe o ano de publicação"

---

### Teste 3: Validação de Ano
**Objetivo**: Verificar validação do campo ano

**Passos**:
1. Preencher formulário
2. No campo Ano, digitar: "2050"
3. Tentar salvar

**Resultado Esperado**:
- ✅ Mensagem: "Por favor, informe um ano entre 1000 e 2025"

**Teste adicional**:
- Digitar letras: "abc" → "Por favor, informe um ano válido"
- Digitar "999" → "Por favor, informe um ano entre 1000 e 2025"

---

### Teste 4: Listar Livros
**Objetivo**: Verificar listagem funcional

**Passos**:
1. Adicionar 3-5 livros diferentes
2. Voltar para tela principal

**Resultado Esperado**:
- ✅ Todos os livros aparecem em cards
- ✅ Cada card mostra: avatar, título, autor, editora, ano
- ✅ ISBN aparece se foi preenchido
- ✅ Scroll funciona se houver muitos livros

---

### Teste 5: Editar Livro
**Objetivo**: Verificar edição de livro existente

**Passos**:
1. Na lista, clicar nos 3 pontos (⋮) de um livro
2. Selecionar "Editar"
3. Modificar o título
4. Clicar em "Atualizar Livro"

**Resultado Esperado**:
- ✅ SnackBar: "Livro atualizado com sucesso!"
- ✅ Título atualizado na lista
- ✅ Demais campos mantidos

---

### Teste 6: Excluir Livro
**Objetivo**: Verificar exclusão com confirmação

**Passos**:
1. Clicar nos 3 pontos (⋮) de um livro
2. Selecionar "Excluir"
3. Verificar dialog de confirmação
4. Clicar em "Excluir"

**Resultado Esperado**:
- ✅ Dialog: "Deseja realmente excluir este livro?"
- ✅ Botões: "Cancelar" e "Excluir"
- ✅ Ao confirmar: SnackBar "Livro excluído com sucesso!"
- ✅ Livro removido da lista

**Teste adicional**:
- Clicar em "Cancelar" → Livro permanece na lista

---

### Teste 7: Persistência de Dados
**Objetivo**: Verificar que dados persistem

**Passos**:
1. Adicionar 2-3 livros
2. Fechar o aplicativo completamente
3. Reabrir o aplicativo

**Resultado Esperado**:
- ✅ Todos os livros cadastrados ainda aparecem
- ✅ Dados não foram perdidos

---

### Teste 8: Tela Vazia
**Objetivo**: Verificar comportamento sem dados

**Passos**:
1. Excluir todos os livros
2. Observar tela principal

**Resultado Esperado**:
- ✅ Ícone de livro grande (cinza)
- ✅ Texto: "Nenhum livro cadastrado"
- ✅ Texto: "Clique no botão + para adicionar"

---

### Teste 9: Campos Opcionais
**Objetivo**: Verificar que ISBN e Descrição são opcionais

**Passos**:
1. Adicionar livro preenchendo apenas campos obrigatórios
2. Deixar ISBN e Descrição vazios
3. Salvar

**Resultado Esperado**:
- ✅ Livro salvo com sucesso
- ✅ ISBN não aparece na listagem

**Teste adicional**:
- Adicionar livro com ISBN → ISBN aparece na lista

---

### Teste 10: Navegação
**Objetivo**: Verificar fluxo de navegação

**Passos**:
1. Tela principal → Clicar (+)
2. Tela de cadastro → Preencher formulário
3. Salvar → Retorna para lista
4. Lista → Clicar em um livro
5. Tela de edição → Clicar botão voltar (←)

**Resultado Esperado**:
- ✅ Navegação fluida entre telas
- ✅ Botão voltar funciona em todas as telas
- ✅ Dados persistem durante navegação

---

## 🎯 Checklist de Funcionalidades

### CRUD
- [ ] ✅ **Create**: Adicionar novo livro
- [ ] ✅ **Read**: Listar todos os livros
- [ ] ✅ **Update**: Editar livro existente
- [ ] ✅ **Delete**: Remover livro

### Validações
- [ ] ✅ Campos obrigatórios validados
- [ ] ✅ Ano entre 1000 e ano atual
- [ ] ✅ Ano deve ser numérico
- [ ] ✅ Campos opcionais funcionam

### Interface
- [ ] ✅ FloatingActionButton presente
- [ ] ✅ Cards informativos na lista
- [ ] ✅ PopupMenu com opções
- [ ] ✅ Diálogo de confirmação
- [ ] ✅ SnackBars de feedback
- [ ] ✅ Tela vazia com mensagem

### Persistência
- [ ] ✅ Dados salvos no Hive
- [ ] ✅ Dados persistem após fechar app
- [ ] ✅ Atualização reativa da UI

---

## 🐛 Testes de Erro

### Teste A: Formulário Vazio
```
Ação: Clicar em "Salvar" sem preencher nada
Esperado: Todos os campos obrigatórios mostram erro
```

### Teste B: Ano Inválido
```
Ação: Digitar ano futuro (ex: 2030)
Esperado: Erro de validação
```

### Teste C: Cancelar Exclusão
```
Ação: Iniciar exclusão mas clicar em "Cancelar"
Esperado: Livro permanece na lista
```

### Teste D: Voltar Durante Cadastro
```
Ação: Iniciar cadastro, preencher campos e clicar voltar
Esperado: Dados não são salvos, retorna para lista
```

---

## 📊 Dados de Teste Sugeridos

### Livro 1
- **Título**: Clean Code
- **Autor**: Robert C. Martin
- **Editora**: Prentice Hall
- **Ano**: 2008
- **ISBN**: 978-0132350884

### Livro 2
- **Título**: O Senhor dos Anéis
- **Autor**: J.R.R. Tolkien
- **Editora**: HarperCollins
- **Ano**: 1954
- **ISBN**: 978-0544003415

### Livro 3
- **Título**: 1984
- **Autor**: George Orwell
- **Editora**: Companhia das Letras
- **Ano**: 1949

### Livro 4
- **Título**: Harry Potter e a Pedra Filosofal
- **Autor**: J.K. Rowling
- **Editora**: Rocco
- **Ano**: 1997
- **ISBN**: 978-8532530802

### Livro 5
- **Título**: Dom Casmurro
- **Autor**: Machado de Assis
- **Editora**: Garnier
- **Ano**: 1899

---

## 🔍 Comandos Úteis para Debug

### Ver logs do aplicativo
```bash
flutter logs
```

### Executar em modo verbose
```bash
flutter run -v
```

### Ver banco de dados Hive
O Hive armazena dados em:
- **Android**: `/data/data/com.example.cadastro_livros/`
- **iOS**: `~/Library/Developer/CoreSimulator/Devices/[UUID]/`

### Limpar dados
```bash
# Desinstalar e reinstalar
flutter clean
flutter pub get
flutter run
```

---

## ✨ Recursos para Testar

### Hot Reload (Durante Execução)
- Pressione `r` no terminal para recarregar código
- Mudanças aparecem instantaneamente no app

### Hot Restart
- Pressione `R` para reiniciar completamente

### DevTools
```bash
flutter pub global activate devtools
flutter pub global run devtools
```

---

## 📝 Relatório de Teste

Após executar os testes, preencher:

```
[ ] Teste 1: Adicionar Livro - ✅ Passou / ❌ Falhou
[ ] Teste 2: Validação de Campos - ✅ Passou / ❌ Falhou
[ ] Teste 3: Validação de Ano - ✅ Passou / ❌ Falhou
[ ] Teste 4: Listar Livros - ✅ Passou / ❌ Falhou
[ ] Teste 5: Editar Livro - ✅ Passou / ❌ Falhou
[ ] Teste 6: Excluir Livro - ✅ Passou / ❌ Falhou
[ ] Teste 7: Persistência - ✅ Passou / ❌ Falhou
[ ] Teste 8: Tela Vazia - ✅ Passou / ❌ Falhou
[ ] Teste 9: Campos Opcionais - ✅ Passou / ❌ Falhou
[ ] Teste 10: Navegação - ✅ Passou / ❌ Falhou
```

**Resultado Final**: ___/10 testes passaram

---

**Boa testagem! 🚀**
