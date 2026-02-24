## 🔍 QUICK REFERENCE - SerenidadeIA

### 🎨 CORES
```dart
// Primárias
AppColors.lavandaPrimary       // #B8A3D4
AppColors.lavandaDark          // #9A7FB8
AppColors.lavandaLight         // #E8DDF5
AppColors.lavandaExtraLight    // #F5F1FC

// Secundárias
AppColors.mentaGreen           // #A8D5BA
AppColors.mentaGreenDark       // #7CB9A0
AppColors.mentaGreenLight      // #E0F4E8

// Terciárias
AppColors.bluSerene            // #9EC8D8
AppColors.bluSereneDark        // #6BA5C4
AppColors.bluSereneLight       // #D4E8F0

// Neutras
AppColors.whiteOffWhite        // #FBFAF7
AppColors.greyDark             // #333333
AppColors.greyMedium           // #999999
AppColors.greyLight            // #E0E0E0
```

---

### 📏 SPACING & PADDING
```dart
AppConstants.paddingXSmall     // 4.0
AppConstants.paddingSmall      // 8.0
AppConstants.paddingMedium     // 16.0 (PADRÃO)
AppConstants.paddingLarge      // 24.0
AppConstants.paddingXLarge     // 32.0
```

---

### 📐 BORDER RADIUS
```dart
AppTheme.radiusSmall          // BorderRadius.circular(8)
AppTheme.radiusMedium         // BorderRadius.circular(16) (PADRÃO PARA CARDS)
AppTheme.radiusLarge          // BorderRadius.circular(24)
AppTheme.radiusExtraLarge     // BorderRadius.circular(32)
```

---

### 🎬 ANIMAÇÕES
```dart
AppConstants.animationFastDuration      // 150ms
AppConstants.animationNormalDuration    // 300ms (PADRÃO)
AppConstants.animationSlowDuration      // 600ms
AppConstants.animationExtraSlowDuration // 1s
```

---

### 🎭 SOMBRAS
```dart
AppTheme.shadowExtraLight     // Muy suave (cards leves)
AppTheme.shadowLight          // Suave (cards padrão)
AppTheme.shadowMedium         // Média (overlays, modals)
AppTheme.defaultShadow        // Lista padrão [shadowLight]
```

---

### 📝 TIPOGRAFIA
```dart
// Display (grandes títulos)
Theme.of(context).textTheme.displayLarge;      // 32px, bold
Theme.of(context).textTheme.displayMedium;     // 28px, bold
Theme.of(context).textTheme.displaySmall;      // 24px, bold

// Headlines
Theme.of(context).textTheme.headlineLarge;     // 24px, semibold
Theme.of(context).textTheme.headlineMedium;    // 20px, semibold
Theme.of(context).textTheme.headlineSmall;     // 18px, semibold

// Body (textos principais)
Theme.of(context).textTheme.bodyLarge;         // 16px, regular
Theme.of(context).textTheme.bodyMedium;        // 14px, regular
Theme.of(context).textTheme.bodySmall;         // 12px, regular

// Labels
Theme.of(context).textTheme.labelLarge;        // 14px, semibold
```

---

### 🔌 RIVERPOD USAGE

#### Ler um provider
```dart
final value = ref.watch(userNameProvider);
```

#### Atualizar um StateProvider
```dart
ref.read(userNameProvider.notifier).state = 'Novo Nome';
```

#### Watch async data
```dart
ref.watch(apiDataProvider).when(
  data: (data) => Text('${data}'),
  loading: () => CircularProgressIndicator(),
  error: (err, stack) => Text('Erro: $err'),
);
```

---

### 📍 STRINGS LOCALIZADAS

```dart
// Navigation
AppStrings.navHome              // 'Início'
AppStrings.navActivities        // 'Atividades'
AppStrings.navChat              // 'Mentor IA'
AppStrings.navProfile           // 'Perfil'

// Home
AppStrings.homeGreetingMorning  // 'Bom dia'
AppStrings.homeMoodTrackerTitle // 'Como você está se sentindo?'
AppStrings.homeDailyPhrase      // 'Frase do Dia'
```

---

### 🧭 NAVEGAÇÃO (ETAPA 2+)

```dart
// Navegar para home
context.go('/');

// Navegar para activities
context.go('/activities');

// Navegar para chat (com parâmetros)
context.go('/chat?isPremium=true');
```

---

### 💾 LOCAL STORAGE

```dart
// SharedPreferences (chave-valor)
SharedPreferences prefs = await SharedPreferences.getInstance();
prefs.setString('userName', 'João');
String? userName = prefs.getString('userName');
```

---

### 🌐 HTTP REQUESTS (Dio)

```dart
final dio = Dio();

try {
  final response = await dio.get('/api/endpoint');
  print(response.data);
} catch (e) {
  print('Erro: $e');
}
```

---

### 🎯 CONSTANTES ÚTEIS

```dart
AppConstants.appBarHeight        // 56.0
AppConstants.bottomNavBarHeight  // 80.0
AppConstants.mobileMaxWidth      // 600.0
AppConstants.tabletMaxWidth      // 1200.0
AppConstants.httpTimeout         // 30 segundos
AppConstants.maxRetryAttempts    // 3
```

---

### 🔧 EXTENSÕES ÚTEIS

```dart
// DateTime
DateTime.now().getGreeting()           // "Bom dia"
DateTime.now().isToday                 // true/false
DateTime.now().toFormattedString()     // "14 de janeiro de 2024"

// String
"hello".capitalize()                   // "Hello"
"email@test.com".isValidEmail()        // true/false
"hello world  ".trimExtra()            // "hello world"

// List
[1, 2, 3].isNotEmpty                   // true
[].firstOrNull                         // null

// Number
300.ms                                 // Duration(milliseconds: 300)
5.seconds                              // Duration(seconds: 5)
3.14.toPrecision(1)                    // 3.1
```

---

### 📂 IMPORTAÇÕES COMUNS

```dart
// Theme
import 'package:serenidadeIA/core/theme/theme.dart';

// Constants
import 'package:serenidadeIA/core/constants/constants.dart';

// Extensions
import 'package:serenidadeIA/core/extensions/extensions.dart';

// Providers
import 'package:serenidadeIA/shared/providers/app_providers.dart';
```

---

### 🎨 CONSTRUINDO UM CARD BONITO

```dart
Card(
  shape: RoundedRectangleBorder(
    borderRadius: AppTheme.radiusMedium,
  ),
  color: AppColors.whitePure,
  child: Container(
    padding: const EdgeInsets.all(AppConstants.paddingMedium),
    decoration: BoxDecoration(
      color: AppColors.whitePure,
      borderRadius: AppTheme.radiusMedium,
      boxShadow: AppTheme.defaultShadow,
    ),
    child: Text(
      'Seu conteúdo',
      style: Theme.of(context).textTheme.bodyLarge,
    ),
  ),
)
```

---

### 🔘 BOTÃO PADRÃO

```dart
ElevatedButton(
  onPressed: () {},
  child: Text('Clique aqui'),
)
// Já estilizado com AppTheme!
```

---

### 📱 LAYOUT RESPONSIVO (Futuro)

```dart
final isMobile = MediaQuery.of(context).size.width < AppConstants.mobileMaxWidth;

if (isMobile) {
  // Layout mobile
} else {
  // Layout tablet/desktop
}
```

---

### 🐛 DEBUG

```dart
// Print com context
print('Valor: $valor');

// Flutter DevTools
flutter pub global activate devtools
devtools

// Análise de código
dart analyze

// Formatar código
dart format lib/
```

---

### 🚀 COMMAND CHEAT SHEET

```bash
# Obter dependências
flutter pub get

# Gerar código (Riverpod, Hive, etc)
flutter pub run build_runner build

# Build release
flutter build apk --release  # Android
flutter build ipa           # iOS
flutter build web           # Web

# Lint
dart analyze

# Format
dart format lib/

# Rodar em device específico
flutter run -d <device-id>

# Clean project
flutter clean
```

---

## 🎯 LEMBRETE

**Sempre use AppConstants, AppColors e AppTheme ao invés de hardcoded values!**

Isso garante consistência, manutenibilidade e facilita futuras mudanças de design.

---

**Última atualização**: January 11, 2026
