## 📦 DEPENDÊNCIAS - JUSTIFICATIVA E USO

### Core Packages

#### `flutter_riverpod: ^2.4.0`
**Propósito**: State Management
- Gerenciamento de estado reativo e type-safe
- Code generation para melhor performance
- Ideal para aplicações médias/grandes
- **Uso no projeto**: Gerenciar estado do usuário, tema, subscription status

#### `riverpod_annotation: ^2.3.0` + `riverpod_generator: ^2.3.0`
**Propósito**: Code Generation
- Anotações para gerar providers automaticamente
- Reduz boilerplate code
- Improve type safety
- **Uso**: @riverpod annotations

---

### Navigation

#### `go_router: ^12.0.0`
**Propósito**: Modern Routing
- Navegação type-safe
- Deep linking nativo
- Named routes
- Suporta web, mobile, desktop
- **Uso no projeto**: Navegar entre home, activities, chat, profile

---

### Design & UI

#### `google_fonts: ^6.1.0`
**Propósito**: Tipografia Customizada
- Integração easy com Google Fonts
- Suporta Poppins e Nunito (fonts do projeto)
- Cache automático
- **Uso**: Tipografia em todo o app

#### `flutter_animate: ^4.2.0`
**Propósito**: Micro-interações e Animações
- Chainable animations
- Built-in easing curves
- Perfeito para Calm Tech aesthetic
- **Uso**: 
  - Daily Phrase Card aparecer suavemente
  - Mood Tracker emojis com feedback
  - Transições entre abas
  - Chat bubble animations

---

### Utilities

#### `intl: ^0.19.0`
**Propósito**: Internacionalização e Formatting
- Formatação de datas (pt_BR)
- Formatação de números/moedas
- Plural handling
- **Uso**: Datas no histórico, saudação por hora

#### `dio: ^5.4.0`
**Propósito**: HTTP Client
- Interceptors (para autenticação, logging)
- Timeout handling
- Request/Response formatting
- Melhor que http package padrão
- **Uso**: Chamadas à OpenAI API, backend personalizado

#### `shared_preferences: ^2.2.0`
**Propósito**: Local Storage (Chave-Valor)
- Salvar preferências do usuário (tema, nome)
- Rápido e simples
- **Uso**: Preferências de tema, último mood selecionado

#### `hive: ^2.2.3` + `hive_flutter: ^1.1.0`
**Propósito**: Local Database
- NoSQL database nativo para Flutter
- Fast & lightweight
- Suporta encriptação
- **Uso Futuro**: Armazenar histórico de chats, journal entries

---

### Build & Code Generation

#### `build_runner: ^2.4.0`
**Propósito**: Code Generation Runtime
- Executa build_runner para gerar código
- Necessário para Riverpod + Hive + Freezed
- **Uso**: `flutter pub run build_runner build`

#### `hive_generator: ^2.0.0`
**Propósito**: Gerar código para Hive models
- Serialization/Deserialization automática
- **Uso Futuro**: Quando implementar Hive

---

### Development

#### `flutter_lints: ^3.0.0`
**Propósito**: Linting
- Recomendações de boas práticas Flutter
- Análise automática de código
- **Uso**: `dart analyze`

---

## 🔄 Dependências Futuras (Não incluídas ainda)

### Para ETAPA 3+

```yaml
# Validação de formulários
form_validation: ^2.0.0

# Freezed - para models imutáveis
freezed: ^2.4.0
freezed_annotation: ^2.4.0

# Autenticação Firebase (opcional)
firebase_auth: ^4.0.0
firebase_core: ^2.0.0

# Cloud Firestore (opcional)
cloud_firestore: ^4.0.0

# Conexão OpenAI
openai: ^2.0.0

# Local Notifications
flutter_local_notifications: ^14.0.0
```

---

## 📊 Resumo de Dependências Atuais

| Categoria | Pacotes | Versão |
|-----------|---------|--------|
| State Management | flutter_riverpod + riverpod_annotation + riverpod_generator | ^2.3-2.4 |
| Navigation | go_router | ^12.0 |
| Design | google_fonts, flutter_animate | ^6.1, ^4.2 |
| Utilities | intl, dio, shared_preferences, hive | Variadas |
| Build | build_runner, flutter_lints | Variadas |

---

## ✅ Por que essas escolhas?

1. **Riverpod** ao invés de Provider/GetX:
   - Type-safe (melhor para projetos grandes)
   - Code generation (menos boilerplate)
   - Testável e escalável

2. **GoRouter** ao invés de Navigator 2.0:
   - Mais simples e moderno
   - Deep linking nativo
   - Melhor DX (Developer Experience)

3. **Google Fonts** ao invés de assets customizados:
   - Atualização automática
   - Melhor performance (cache)
   - Menos upload de assets

4. **flutter_animate** ao invés de AnimationController:
   - Syntax mais limpo e intuitivo
   - Chainable (ótimo para micro-interações)
   - Perfeito para Calm Tech aesthetic

5. **Dio** ao invés de http:
   - Interceptors (essencial para API calls)
   - Melhor timeout handling
   - Request/Response logging

6. **Hive** (preparação para ETAPA 3+):
   - Mais rápido que SharedPreferences
   - Suporta tipos complexos
   - Encriptação nativa

---

**Todas as dependências foram selecionadas pensando em: Performance, Escalabilidade, DX e Manutenibilidade**
