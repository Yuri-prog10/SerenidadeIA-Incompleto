# 🧘 SerenidadeIA - Premium Mental Health App

Uma aplicação Flutter minimalista e visualmente deslumbrante focada em ansiedade, com um diferencial de Chatbot com IA (persona de psicólogo).

## 📱 Estrutura do Projeto

```
lib/
├── main.dart                          # Ponto de entrada da aplicação
│
├── core/                              # Camada de infraestrutura e configuração
│   ├── theme/
│   │   ├── app_colors.dart           # Paleta de cores "Calm Tech"
│   │   ├── app_theme.dart            # Configuração completa do ThemeData
│   │   └── theme.dart                # Barrel export
│   │
│   ├── router/
│   │   ├── app_router.dart           # Configuração de rotas (GoRouter)
│   │   └── router.dart               # Barrel export
│   │
│   ├── constants/
│   │   ├── app_constants.dart        # Constantes globais (padding, animações)
│   │   ├── app_strings.dart          # Textos localizados
│   │   └── constants.dart            # Barrel export
│   │
│   └── extensions/
│       └── extensions.dart           # Extensões para tipos padrão
│
├── features/                          # Funcionalidades principais (Feature-First)
│   │
│   ├── home/                         # Feature: Página Inicial
│   │   ├── presentation/
│   │   │   ├── pages/
│   │   │   │   └── home_page.dart
│   │   │   └── widgets/
│   │   │       ├── mood_tracker.dart
│   │   │       └── daily_phrase_card.dart
│   │   ├── domain/                  # (Para futuro: UseCases, Entities)
│   │   └── data/                    # (Para futuro: Repositories, DataSources)
│   │
│   ├── activities/                  # Feature: Atividades/Ferramentas
│   │   ├── presentation/
│   │   │   ├── pages/
│   │   │   │   └── activities_page.dart
│   │   │   └── widgets/
│   │   │       ├── breathing_exercise.dart
│   │   │       ├── journaling_tool.dart
│   │   │       └── nature_sounds.dart
│   │   ├── domain/
│   │   └── data/
│   │
│   ├── chat/                        # Feature: Chat com IA (PREMIUM)
│   │   ├── presentation/
│   │   │   ├── pages/
│   │   │   │   └── chat_page.dart
│   │   │   └── widgets/
│   │   │       ├── chat_bubble.dart
│   │   │       └── paywall.dart
│   │   ├── domain/
│   │   └── data/
│   │
│   └── profile/                     # Feature: Perfil e Configurações
│       ├── presentation/
│       │   ├── pages/
│       │   │   └── profile_page.dart
│       │   └── widgets/
│       │       └── settings_tile.dart
│       ├── domain/
│       └── data/
│
├── shared/                           # Componentes e utilitários compartilhados
│   ├── widgets/
│   │   ├── app_scaffold.dart        # Scaffold base com BottomNavBar
│   │   ├── custom_app_bar.dart
│   │   └── glassmorphic_card.dart
│   │
│   └── providers/
│       ├── auth_provider.dart       # Riverpod providers
│       └── theme_provider.dart
│
└── assets/
    └── fonts/                        # Fontes customizadas (Poppins, Nunito)
```

## 🎨 Design System

### Paleta de Cores "Calm Tech"
- **Lavanda Suave** (#B8A3D4) - Primária, relaxante
- **Verde Menta** (#A8D5BA) - Secundária, sucesso
- **Azul Sereno** (#9EC8D8) - Terciária, calmante
- **Branco Off-white** (#FBFAF7) - Fundo, não berrante

### Tipografia
- **Poppins** (Primária) - Moderna, arredondada, amigável
- **Nunito** (Secundária) - Alternativa, também arredondada

### Componentes UI
- BorderRadius generoso (8, 16, 24, 32)
- Soft shadows com blurRadius baixo
- Glassmorphism sutil em overlays
- Animações suaves (flutter_animate)

## 📚 Dependências Principais

```yaml
flutter_riverpod: ^2.4.0          # State Management
go_router: ^12.0.0                # Navegação
google_fonts: ^6.1.0              # Tipografia
flutter_animate: ^4.2.0           # Micro-interações
dio: ^5.4.0                       # HTTP Client
hive: ^2.2.3                      # Local Storage
```

## 🚀 Etapas de Desenvolvimento

### ✅ ETAPA 1: ESTRUTURA E CONFIGURAÇÃO (CONCLUÍDA)
- [x] Estrutura de pastas (Clean Architecture + Feature-First)
- [x] pubspec.yaml com todas as dependências
- [x] AppColors com paleta "Calm Tech"
- [x] AppTheme com ThemeData completo
- [x] AppConstants e AppStrings
- [x] Extensions utilitárias
- [x] main.dart inicial

### ⏳ ETAPA 2: TELA PRINCIPAL E NAVEGAÇÃO
- [ ] GoRouter configurado
- [ ] ScaffoldWithNavBar (Scaffold base com BottomNavBar)
- [ ] Home Page bonita com Mood Tracker
- [ ] Daily Phrase Card com design inspirador

### ⏳ ETAPA 3: FEATURES SECUNDÁRIAS
- [ ] Activities Page (Ferramentas)
- [ ] Breathing Exercise com animação
- [ ] Journaling Tool
- [ ] Nature Sounds Player

### ⏳ ETAPA 4: CHAT COM IA (JÓIA DA COROA)
- [ ] Chat Page interface
- [ ] Paywall para FREE users
- [ ] Chat liberado para PREMIUM
- [ ] Integração com OpenAI API

### ⏳ ETAPA 5: PERFIL E AUTENTICAÇÃO
- [ ] Profile Page
- [ ] Settings
- [ ] Tema escuro/claro
- [ ] Autenticação Firebase (opcional)

---

## 📝 Notas de Desenvolvimento

### Design Decisions
1. **Feature-First Architecture**: Cada feature é independente e auto-contida
2. **Riverpod com Code Generation**: Para melhor type safety e performance
3. **GoRouter**: Navegação moderna e type-safe
4. **Clean Architecture**: Separação clara entre Presentation, Domain e Data
5. **Calm Tech Aesthetic**: Cores pastéis, sem alertas visuais berrantes

### Boas Práticas
- Comentários explicam decisões de design, não apenas código óbvio
- Barrel exports para simplificar imports
- Extensions para reutilização de código
- Constantes centralizadas

---

**Desenvolvido com ❤️ como um projeto de saúde mental premium**
