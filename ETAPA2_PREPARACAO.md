## 📌 INSTRUÇÕES PARA ETAPA 2 - Tela Principal e Navegação

**Data Planejada**: Próximo passo após ETAPA 1
**Duração Estimada**: 2-3 sessões
**Complexidade**: Média

---

## 🎯 OBJETIVOS DA ETAPA 2

1. ✅ Implementar GoRouter completo
2. ✅ Criar ScaffoldWithNavBar (base com BottomNavBar)
3. ✅ Desenvolver Home Page com design bonito
4. ✅ Implementar Mood Tracker com emojis animados
5. ✅ Criar Daily Phrase Card inspiradora
6. ✅ Adicionar atalho para Breathing Exercise

---

## 📋 TAREFAS DETALHADAS

### TAREFA 1: GoRouter Setup
**Arquivo**: `lib/core/router/app_router.dart`

```dart
// Estrutura esperada:
final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const ScaffoldWithNavBar(child: HomePage()),
      routes: [
        GoRoute(path: 'activities', builder: ...),
        GoRoute(path: 'chat', builder: ...),
        GoRoute(path: 'profile', builder: ...),
      ],
    ),
  ],
);
```

**Checklist**:
- [ ] GoRouter com 4 rotas (home, activities, chat, profile)
- [ ] StatefulShellRoute para manter estado ao trocar aba
- [ ] Animação ao trocar de aba (slideTransition)
- [ ] Barrel export em `lib/core/router/router.dart`

---

### TAREFA 2: ScaffoldWithNavBar
**Arquivo**: `lib/shared/widgets/app_scaffold.dart`

```dart
class ScaffoldWithNavBar extends StatelessWidget {
  final Widget child;
  
  const ScaffoldWithNavBar({required this.child});

  @override
  Widget build(BuildContext context) {
    // Scaffold com BottomNavigationBar
    // Deve manter estado ao trocar aba
    // Icons animados ao selecionar
  }
}
```

**Design Esperado**:
- BottomNavigationBar com 4 ícones (Home, Activities, Chat, Profile)
- Cores: inativo = greyMedium, ativo = lavandaPrimary
- Animação suave ao trocar
- Sem elevação excessiva (seguir AppTheme)

**Checklist**:
- [ ] 4 ícones com labels corretos
- [ ] Cores aplicadas do AppColors
- [ ] Animação ao selecionar (flutter_animate)
- [ ] Estado mantido ao navegar
- [ ] Responsivo (bottom padding safe area)

---

### TAREFA 3: Home Page
**Arquivo**: `lib/features/home/presentation/pages/home_page.dart`

```dart
class HomePage extends ConsumerWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Layout:
    // 1. Header com saudação dinâmica
    // 2. Mood Tracker section
    // 3. Daily Phrase Card
    // 4. Breathing Exercise CTA
  }
}
```

**Layout Esperado** (top to bottom):
```
┌─────────────────────────┐
│ Bom dia, João! 👋      │
├─────────────────────────┤
│ Como você está?         │
│ [😢] [😟] [😐] [🙂] [😊]│  ← Mood Tracker
├─────────────────────────┤
│ ✨ Frase do Dia         │
│                         │
│ "A calma é um sinal..." │  ← Daily Phrase Card
├─────────────────────────┤
│ [Respiração Guiada →]   │  ← CTA Button
└─────────────────────────┘
```

**Checklist**:
- [ ] Saudação dinâmica (getGreeting() do DateTime extension)
- [ ] Mood Tracker renderizado
- [ ] Daily Phrase Card renderizado
- [ ] Breathing Exercise CTA funcional
- [ ] Padding e spacing corretos
- [ ] Usando AppConstants para espaçamento
- [ ] SafeArea para devices com notch

---

### TAREFA 4: Mood Tracker Widget
**Arquivo**: `lib/features/home/presentation/widgets/mood_tracker.dart`

```dart
class MoodTracker extends ConsumerWidget {
  const MoodTracker({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 5 emojis animados + seleção + feedback
  }
}
```

**Design Esperado**:
- 5 emojis: 😢 😟 😐 🙂 😊
- Labels: Muito Mal, Mal, Neutro, Bem, Muito Bem
- Seleção visual (scale up + cor de fundo)
- Animação ao selecionar (flutter_animate)
- Salvar seleção em Riverpod provider

**Interatividade**:
```
[😢]  [😟]  [😐]  [🙂]  [😊]
                 ↓
             [😐 Selecionado]  ← Scale 1.2, fundo lavandaLight
```

**Checklist**:
- [ ] 5 botões com emojis
- [ ] Labels em pt_BR (AppStrings)
- [ ] Seleção visual clara
- [ ] Animação suave (flutter_animate)
- [ ] Salva em currentMoodProvider
- [ ] Card container com estilo bonito

---

### TAREFA 5: Daily Phrase Card
**Arquivo**: `lib/features/home/presentation/widgets/daily_phrase_card.dart`

```dart
class DailyPhraseCard extends StatelessWidget {
  const DailyPhraseCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Card com frase inspiradora + animação de entrada
  }
}
```

**Design Esperado**:
- Card com glassmorphism sutil (Background blur + opacity)
- Gradiente suave (lavandaLight → mentaGreenLight)
- Ícone ✨ no topo
- Frase em destaque (bodyLarge bold)
- Animação ao aparecer (fade + slide up)
- Padding generoso

**Visual**:
```
┌─────────────────────────┐
│        ✨               │
│                         │
│ "A calma é um sinal    │
│  de força e sabedoria."│
│                         │
│    — Desconhecido      │
└─────────────────────────┘
```

**Checklist**:
- [ ] Card com BorderRadius.circular(24)
- [ ] Glassmorphism background
- [ ] Texto alinhado ao centro
- [ ] Animação fade + slide ao aparecer
- [ ] Usar AppConstants.animationSlowDuration
- [ ] Fonte elegante (Poppins semibold)

---

### TAREFA 6: Riverpod Providers (Atualizar)
**Arquivo**: `lib/shared/providers/app_providers.dart`

Adicionar/Verificar:
```dart
// Já deve existir
final userNameProvider;
final currentMoodProvider;
final themeModeProvider;
final isPremiumProvider;
final isAuthenticatedProvider;
```

**Checklist**:
- [ ] currentMoodProvider funciona ao selecionar mood
- [ ] userNameProvider retorna nome dinâmico
- [ ] Providers podem ser lidos em widgets

---

## 🎨 DESIGN GUIDELINES ESPECÍFICOS

### Cores para Home
- Background: `AppColors.whiteOffWhite`
- Cards: `AppColors.whitePure` com `AppTheme.shadowLight`
- Mood selecionado: `AppColors.lavandaPrimary`
- Texto primário: `AppColors.greyDark`
- Texto secundário: `AppColors.greyMedium`

### Tipografia
- Saudação: `Theme.of(context).textTheme.headlineLarge`
- Labels: `Theme.of(context).textTheme.labelLarge`
- Frase: `Theme.of(context).textTheme.bodyLarge` + bold

### Espaçamento
- Top padding: `AppConstants.paddingLarge` (24.0)
- Entre sections: `AppConstants.paddingXLarge` (32.0)
- Card padding: `AppConstants.paddingMedium` (16.0)
- Bottom (safe area): `AppConstants.paddingLarge` (24.0)

### Animações
- Mood select: `flutter_animate` ScaleEffect + duration 200ms
- Daily phrase entrada: FadeEffect + SlideEffect, duration 600ms
- Button hover: ScaleEffect (1.02)

---

## 🧪 TESTES ESPERADOS

```dart
// Teste 1: Saudação dinâmica
expect(DateTime.parse('2024-01-14 10:00').getGreeting(), 'Bom dia');
expect(DateTime.parse('2024-01-14 15:00').getGreeting(), 'Boa tarde');
expect(DateTime.parse('2024-01-14 19:00').getGreeting(), 'Boa noite');

// Teste 2: Mood seleção
// Selecionar emoji → provider atualizado
// Verificar animação

// Teste 3: Navegação
// Trocar aba → Home mantém estado
// GoRouter roteamento correto
```

---

## 📱 RESPONSIVE DESIGN

Deve funcionar em:
- [ ] Mobile (375 width) - stack vertical
- [ ] Tablet (600+ width) - pode ter layout grid
- [ ] Desktop - seguir padrão mobile + max width

---

## 🚀 ORDEM DE IMPLEMENTAÇÃO RECOMENDADA

1. **GoRouter** (permite navigação para testar)
2. **ScaffoldWithNavBar** (estrutura base)
3. **Home Page** (layout principal)
4. **MoodTracker** (componente interativo)
5. **DailyPhraseCard** (componente visual)
6. **Animations** (polir micro-interações)

---

## ✅ DEFINIÇÃO DE PRONTO (Definition of Done)

A ETAPA 2 está completa quando:

- [ ] GoRouter configurado e funcionando
- [ ] ScaffoldWithNavBar renderiza com 4 abas
- [ ] Home Page mostra saudação dinâmica
- [ ] Mood Tracker é selecionável e animado
- [ ] Daily Phrase Card aparece com animação
- [ ] Breathing Exercise CTA navegável
- [ ] Todos os strings usam AppStrings
- [ ] Todas as cores usam AppColors
- [ ] Padding usa AppConstants
- [ ] BorderRadius usa AppTheme
- [ ] Sem hardcoded values
- [ ] Código comentado e bem estruturado
- [ ] App roda sem erros

---

## 📝 ARQUIVO A CRIAR/MODIFICAR

```
lib/
├── core/
│   └── router/
│       ├── app_router.dart ✍️ NOVO
│       └── router.dart ✍️ NOVO
│
├── features/
│   └── home/
│       └── presentation/
│           ├── pages/
│           │   └── home_page.dart ✍️ NOVO
│           └── widgets/
│               ├── mood_tracker.dart ✍️ NOVO
│               └── daily_phrase_card.dart ✍️ NOVO
│
└── shared/
    └── widgets/
        ├── app_scaffold.dart ✍️ NOVO
        └── (future: custom_app_bar.dart, glassmorphic_card.dart)

main.dart ✍️ MODIFICAR (integrar GoRouter)
```

---

## 🎯 QUANDO ESTIVER PRONTO

Chame pela **ETAPA 2 detalhada** mencionando:
- "Estou pronto para a ETAPA 2 - Tela Principal e Navegação"
- Qualquer dúvida específica sobre o design ou implementação

---

**Próxima ETAPA 2 estimada para**: Quando você confirmar estar pronto!

boa sorte! 🚀
