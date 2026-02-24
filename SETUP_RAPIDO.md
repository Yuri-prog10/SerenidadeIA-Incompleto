# 🚀 SETUP RÁPIDO - SerenidadeIA

## Pré-requisitos

Antes de começar, certifique-se de ter:
- **Flutter** 3.13.0 ou superior (verificar com `flutter --version`)
- **Dart** 3.0.0 ou superior
- Um IDE (VS Code, Android Studio ou IntelliJ)

## 1️⃣ Instalação Inicial

```bash
# Navegue até a pasta do projeto
cd "c:\Users\User\Downloads\havaianas2\App Ansiedade\serenidadeIA"

# Obtenha as dependências
flutter pub get

# (Opcional) Execute build_runner para gerar arquivos
flutter pub run build_runner build
```

## 2️⃣ Estrutura de Desenvolvimento

O projeto usa:
- **Riverpod** para State Management
- **GoRouter** para Navegação (a ser implementado na ETAPA 2)
- **Google Fonts** (Poppins e Nunito)
- **Flutter Animate** para micro-interações

## 3️⃣ Rodando a Aplicação

```bash
# Para desenvolvimento
flutter run

# Para iOS (macOS)
flutter run -d macos

# Para Android
flutter run -d android

# Com modo release
flutter run --release
```

## 4️⃣ Lint & Análise

```bash
# Verificar problemas de código
dart analyze

# Formatar código
dart format lib/

# Fix automático de issues
dart fix --apply
```

## 📁 Estrutura Atual (ETAPA 1)

```
✅ core/
   ├── theme/    (AppColors, AppTheme)
   ├── router/   (a ser implementado)
   ├── constants/  (AppConstants, AppStrings)
   └── extensions/  (Extensões úteis)

✅ features/
   ├── home/
   ├── activities/
   ├── chat/
   └── profile/

✅ shared/
   └── providers/  (Riverpod Providers)

⏳ assets/
   └── fonts/  (Poppins, Nunito - adicionar manualmente)
```

## 🎨 Paleta de Cores Atual

- **Primária**: Lavanda (#B8A3D4)
- **Secundária**: Verde Menta (#A8D5BA)
- **Terciária**: Azul Sereno (#9EC8D8)
- **Fundo**: Branco Off-white (#FBFAF7)

## 🔄 Geração de Código (para ETAPA 2+)

Quando adicionar arquivos com anotações Riverpod/Freezed:

```bash
# Modo watch (regenera automaticamente ao salvar)
flutter pub run build_runner watch

# Build único
flutter pub run build_runner build --delete-conflicting-outputs
```

## 📱 Testando em Diferentes Dispositivos

```bash
# Listar dispositivos disponíveis
flutter devices

# Rodar em um dispositivo específico
flutter run -d <device-id>

# Emulador web (rápido para testes)
flutter run -d web-javascript
```

## 🐛 Troubleshooting

### "flutter: command not found"
- Adicione Flutter ao PATH do seu sistema
- Verifique com `flutter doctor`

### Erro: "pub get failed"
```bash
# Limpe cache e tente novamente
flutter clean
flutter pub get
```

### Erro ao gerar código (build_runner)
```bash
# Remova arquivos gerados antigos
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

### App não inicia
- Verifique se Flutter está atualizado: `flutter upgrade`
- Rode o doctor: `flutter doctor` e siga as recomendações

## 📚 Próximas Tarefas (ETAPA 2)

1. Implementar GoRouter em `lib/core/router/app_router.dart`
2. Criar ScaffoldWithNavBar em `lib/shared/widgets/app_scaffold.dart`
3. Desenvolver Home Page com Mood Tracker
4. Implementar Daily Phrase Card
5. Setup de micro-interações com flutter_animate

---

**Desenvolvido com ❤️ por um Engenheiro de Software Sênior Flutter/Dart**
