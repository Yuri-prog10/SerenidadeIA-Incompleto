## ✨ GUIA DE BOAS PRÁTICAS - SerenidadeIA

### 🎯 Princípios Fundamentais

Este projeto segue estes princípios ao pé da letra:

1. **DRY** (Don't Repeat Yourself) - Reutilizar código
2. **SOLID** - Arquitetura sólida e testável
3. **Clean Code** - Código legível e bem organizado
4. **Single Responsibility** - Uma classe/função = uma responsabilidade
5. **Open/Closed** - Aberto para extensão, fechado para modificação

---

## 🎨 BOAS PRÁTICAS DE DESIGN

### ✅ USE SEMPRE AS CONSTANTES

❌ **NÃO FAÇA:**
```dart
Container(
  padding: EdgeInsets.all(16),
  margin: EdgeInsets.symmetric(horizontal: 24),
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(16),
    color: Color(0xFFB8A3D4),
    boxShadow: [BoxShadow(blurRadius: 8)],
  ),
)
```

✅ **FAÇA:**
```dart
Container(
  padding: const EdgeInsets.all(AppConstants.paddingMedium),
  margin: EdgeInsets.symmetric(
    horizontal: AppConstants.paddingLarge,
  ),
  decoration: BoxDecoration(
    borderRadius: AppTheme.radiusMedium,
    color: AppColors.lavandaPrimary,
    boxShadow: AppTheme.defaultShadow,
  ),
)
```

**Benefícios:**
- Fácil manutenção (mudar em um lugar = mudar em todo app)
- Consistência visual
- Sem magic numbers

---

### ✅ USE SEMPRE APP STRINGS

❌ **NÃO FAÇA:**
```dart
Text('Qual seu humor agora?')
Text('Bom dia')
Text('Salvar')
```

✅ **FAÇA:**
```dart
Text(AppStrings.homeMoodTrackerTitle)
Text(AppStrings.homeGreetingMorning)
Text(AppStrings.buttonSave)
```

**Benefícios:**
- Localização futura (múltiplos idiomas)
- Gerenciamento centralizado
- Fácil encontrar textos no projeto

---

### ✅ USE TYPOGRAFIA DO TEMA

❌ **NÃO FAÇA:**
```dart
Text(
  'Seu título',
  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
)
```

✅ **FAÇA:**
```dart
Text(
  'Seu título',
  style: Theme.of(context).textTheme.headlineLarge,
)
```

**Benefícios:**
- Consistência tipográfica
- Fácil trocar fontes globalmente
- Tema escuro/claro automático

---

## 📦 BOAS PRÁTICAS DE CÓDIGO

### ✅ ESTRUTURA DE FEATURES

Cada feature deve ser independente:

```dart
// ❌ NÃO FAÇA (Importação cruzada entre features)
import 'package:serenidadeIA/features/chat/chat_page.dart';

class HomePage {
  // Não faça!
}
```

```dart
// ✅ FAÇA (Apenas use providers ou navegação)
class HomePage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Usar GoRouter para navegar
    context.go('/chat');
    
    // Ou usar Riverpod providers
    final isPremium = ref.watch(isPremiumProvider);
  }
}
```

### ✅ USE EXTENSIONS PARA DRY CODE

❌ **NÃO FAÇA:**
```dart
String greeting;
final hour = DateTime.now().hour;
if (hour >= 5 && hour < 12) {
  greeting = 'Bom dia';
} else if (hour >= 12 && hour < 18) {
  greeting = 'Boa tarde';
} else {
  greeting = 'Boa noite';
}
```

✅ **FAÇA:**
```dart
final greeting = DateTime.now().getGreeting(); // Extension!
```

### ✅ RIVERPOD - PADRÃO CORRETO

❌ **NÃO FAÇA:**
```dart
// Widget que cria seu próprio state
class MoodSelector extends StatefulWidget {
  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  String selectedMood = '';
  
  @override
  Widget build(BuildContext context) {
    // ...
  }
}
```

✅ **FAÇA:**
```dart
// Usar Riverpod (state externo e reutilizável)
class MoodSelector extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedMood = ref.watch(currentMoodProvider);
    
    return GestureDetector(
      onTap: () {
        ref.read(currentMoodProvider.notifier).state = 'happy';
      },
      child: Text('$selectedMood'),
    );
  }
}
```

### ✅ COMMENTS COM PROPÓSITO

❌ **NÃO FAÇA:**
```dart
// Adiciona padding
Container(
  padding: EdgeInsets.all(16),
```

✅ **FAÇA:**
```dart
// Padding é usado para criar espaço interno e melhorar a leitura
// usando o padrão de 16.0 (medium padding do design system)
Container(
  padding: const EdgeInsets.all(AppConstants.paddingMedium),
```

Ou comments que explicam **por quê**, não **o quê**:

```dart
// Usar opacity 0.2 ao invés de cor translúcida direto
// para manter a cor exata e apenas variar a transparência
color: AppColors.lavandaPrimary.withOpacity(0.2),
```

---

## 🏗️ ARQUITETURA - BOAS PRÁTICAS

### ✅ CLEAN ARCHITECTURE LAYERS

```
Features
├── Presentation (UI Layer)
│   ├── Pages          (Telas completas)
│   └── Widgets        (Componentes reutilizáveis)
├── Domain (Business Logic)
│   ├── Entities       (Modelos de domínio)
│   └── Repositories   (Interfaces)
└── Data (Infrastructure)
    ├── DataSources    (APIs, local storage)
    └── Repositories   (Implementação)
```

### ✅ DEPENDENCY INJECTION

❌ **NÃO FAÇA:**
```dart
// Criar dependências diretamente
class ChatPage {
  late OpenAIService service = OpenAIService(); // ❌ Hard-coded!
}
```

✅ **FAÇA:**
```dart
// Injetar via provider
final openAIServiceProvider = Provider<OpenAIService>((ref) {
  return OpenAIService();
});

class ChatPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.watch(openAIServiceProvider);
  }
}
```

---

## 🎯 PERFORMANCE - BOAS PRÁTICAS

### ✅ USE const QUANDO POSSÍVEL

❌ **NÃO FAÇA:**
```dart
Widget build(BuildContext context) {
  return Padding(
    padding: EdgeInsets.all(16),
    child: Text('Hello'),
  );
}
```

✅ **FAÇA:**
```dart
Widget build(BuildContext context) {
  return const Padding(
    padding: EdgeInsets.all(16),
    child: Text('Hello'),
  );
}
```

### ✅ EVITE REBUILDS DESNECESSÁRIOS

❌ **NÃO FAÇA:**
```dart
Widget build(BuildContext context) {
  final name = ref.watch(userNameProvider); // Sempre assiste
  
  return Column(
    children: [
      Text(name),
      // 100 outros widgets
    ],
  );
}
```

✅ **FAÇA:**
```dart
Widget build(BuildContext context) {
  return Column(
    children: [
      _UserNameDisplay(), // Separar em widget pequeno
      // 100 outros widgets
    ],
  );
}

class _UserNameDisplay extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(userNameProvider);
    return Text(name);
  }
}
```

---

## 🧪 TESTING - BOAS PRÁTICAS

### ✅ ORGANIZE TESTES

```dart
// Cada feature tem testes
features/
├── home/
│   ├── presentation/
│   │   ├── pages/
│   │   │   ├── home_page.dart
│   │   │   └── home_page_test.dart ← Test co-located
│   │   └── widgets/
│   │       ├── mood_tracker.dart
│   │       └── mood_tracker_test.dart
```

### ✅ TESTE PROVIDERS

```dart
test('userNameProvider retorna nome correto', () {
  final container = ProviderContainer();
  final name = container.read(userNameProvider);
  
  expect(name, 'João');
});
```

---

## 📱 RESPONSIVENESS - BOAS PRÁTICAS

### ✅ USE MEDIAQUERY PARA LAYOUTS

❌ **NÃO FAÇA:**
```dart
// Hard-coded para mobile
return Row(
  children: [
    Expanded(flex: 1, child: Widget1()),
    Expanded(flex: 1, child: Widget2()),
  ],
);
```

✅ **FAÇA:**
```dart
final isMobile = MediaQuery.of(context).size.width < 
                  AppConstants.mobileMaxWidth;

return isMobile 
  ? Column(
      children: [Widget1(), Widget2()],
    )
  : Row(
      children: [
        Expanded(flex: 1, child: Widget1()),
        Expanded(flex: 1, child: Widget2()),
      ],
    );
```

---

## 🎬 ANIMAÇÕES - BOAS PRÁTICAS

### ✅ USE flutter_animate PARA MICRO-INTERAÇÕES

❌ **NÃO FAÇA:**
```dart
// AnimationController com muita boilerplate
class MyWidget extends StatefulWidget {
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(begin: 0.0, end: 1.0).animate(_controller),
      child: Text('Hello'),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

✅ **FAÇA:**
```dart
// flutter_animate - limpo e simples
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text('Hello')
        .animate()
        .scale(duration: const Duration(milliseconds: 300));
  }
}
```

---

## 🔒 SECURITY - BOAS PRÁTICAS

### ✅ NUNCA HARDCODE SECRETS

❌ **NÃO FAÇA:**
```dart
const String apiKey = 'sk-1234567890abcdef';
```

✅ **FAÇA:**
```dart
// Usar .env file (future implementation)
// Ou variáveis de ambiente
final apiKey = String.fromEnvironment('OPENAI_API_KEY');
```

### ✅ VALIDE INPUTS

❌ **NÃO FAÇA:**
```dart
String email = emailField.text;
if (email.contains('@')) {
  // Enviar
}
```

✅ **FAÇA:**
```dart
String email = emailField.text;
if (email.isValidEmail()) { // Use extension
  // Enviar
}
```

---

## 📝 GIT - BOAS PRÁTICAS

### ✅ COMMITS SIGNIFICATIVOS

❌ **NÃO FAÇA:**
```bash
git commit -m "Fix stuff"
git commit -m "Update"
```

✅ **FAÇA:**
```bash
git commit -m "feat: add mood tracker to home page"
git commit -m "fix: daily phrase card animation timing"
git commit -m "refactor: extract mood tracker to separate widget"
```

### ✅ BRANCHES

```bash
# Criar branch para cada feature/fix
git checkout -b feat/home-page-mood-tracker
git checkout -b fix/animation-delay
```

---

## 🚀 DEPLOYMENT - BOAS PRÁTICAS

### ✅ VERSIONING SEMÂNTICO

```yaml
# pubspec.yaml
version: 1.0.0+1

# Major.Minor.Patch+BuildNumber
# 1.0.0 = Release 1.0.0
#       1 = Build number 1
```

### ✅ CHANGELOGS

```markdown
# CHANGELOG.md

## [1.0.0] - 2024-01-14
### Added
- Home page with mood tracker
- Daily phrase card
- Breathing exercise shortcut

### Fixed
- Animation delay on entry
```

---

## ✅ CHECKLIST PRÉ-COMMIT

Antes de fazer commit:

- [ ] Rodei `dart analyze` (sem warnings)
- [ ] Rodei `dart format lib/` (código formatado)
- [ ] Usei AppConstants (não hardcoded)
- [ ] Usei AppColors (não hardcoded)
- [ ] Usei AppStrings (não hardcoded)
- [ ] Usei Theme.of(context).textTheme (não TextStyle hardcoded)
- [ ] Usei const onde possível
- [ ] Comentei decisões de design
- [ ] Testei em device/emulator
- [ ] Sem warnings ou erros
- [ ] Commit message descritivo

---

## 📖 REFERÊNCIAS

- [Effective Dart](https://dart.dev/guides/language/effective-dart)
- [Flutter Best Practices](https://flutter.dev/docs/testing/best-practices)
- [Clean Code](https://en.wikipedia.org/wiki/Code_smell)

---

**Lembre-se**: Código é escrito uma vez, mas lido 100 vezes. Priorize legibilidade!

