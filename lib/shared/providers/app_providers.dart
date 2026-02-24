import 'package:flutter_riverpod/flutter_riverpod.dart';

final userNameProvider = StateProvider<String>((ref) {
  return 'João';
});

final currentMoodProvider = StateProvider<String?>((ref) {
  return null;
});

final themeModeProvider = StateProvider<ThemeMode>((ref) {
  return ThemeMode.light;
});

final isPremiumProvider = StateProvider<bool>((ref) {
  return false;
});

final isAuthenticatedProvider = StateProvider<bool>((ref) {
  return true;
});

final apiDataProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  await Future.delayed(const Duration(seconds: 1));
  return {
    'message': 'Dados da API',
    'status': 'success',
  };
});

enum ThemeMode {
  light('Claro'),
  dark('Escuro'),
  system('Sistema');

  final String label;
  const ThemeMode(this.label);
}
