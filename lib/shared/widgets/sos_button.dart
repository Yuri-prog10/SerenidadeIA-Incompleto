import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';

class SOSButton extends StatelessWidget {
  const SOSButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF6B6B).withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: FloatingActionButton.large(
        onPressed: () => _showSOSSheet(context),
        backgroundColor: const Color(0xFFFF6B6B),
        child: const Icon(Icons.emergency, size: 36, color: Colors.white),
      ),
    )
        .animate(onPlay: (controller) => controller.repeat())
        .shimmer(duration: 2000.ms, color: Colors.white.withOpacity(0.3));
  }

  void _showSOSSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const SOSSheet(),
    );
  }
}

class SOSSheet extends StatelessWidget {
  const SOSSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.greyLight,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.all(AppConstants.paddingLarge),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF6B6B),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.emergency,
                    color: Colors.white,
                    size: 40,
                  ),
                ).animate().scale(duration: 400.ms, curve: Curves.elasticOut),
                const SizedBox(height: AppConstants.paddingMedium),
                Text(
                  'Estou aqui por você',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: AppConstants.paddingSmall),
                Text(
                  'Escolha uma técnica para se acalmar agora',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.greyMedium,
                      ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          // Tools list
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              children: [
                _buildSOSTool(
                  context,
                  icon: Icons.air,
                  title: 'Respiração de Emergência',
                  description: '4-7-8: Acalme em 2 minutos',
                  color: AppColors.bluSerene,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EmergencyBreathingPage(),
                    ),
                  ),
                ),
                _buildSOSTool(
                  context,
                  icon: Icons.spa,
                  title: 'Técnica 5-4-3-2-1',
                  description: 'Grounding para ansiedade',
                  color: AppColors.lavandaPrimary,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const GroundingTechniquePage(),
                    ),
                  ),
                ),
                _buildSOSTool(
                  context,
                  icon: Icons.music_note,
                  title: 'Sons Calmantes',
                  description: 'Áudio relaxante imediato',
                  color: AppColors.mentaGreen,
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Sons calmantes em breve!')),
                    );
                  },
                ),
                _buildSOSTool(
                  context,
                  icon: Icons.message,
                  title: 'Mensagens Positivas',
                  description: 'Afirmações reconfortantes',
                  color: const Color(0xFFFFB6C1),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PositiveMessagesPage(),
                    ),
                  ),
                ),

                const SizedBox(height: AppConstants.paddingLarge),

                // Emergency contacts
                Container(
                  padding: const EdgeInsets.all(AppConstants.paddingLarge),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF3CD),
                    borderRadius: AppTheme.radiusMedium,
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.warning_amber,
                        color: Color(0xFFFF8C00),
                        size: 32,
                      ),
                      const SizedBox(height: AppConstants.paddingSmall),
                      Text(
                        'Se você estiver em crise',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      const SizedBox(height: AppConstants.paddingSmall),
                      Text(
                        'CVV: 188 (24h)\nSAMU: 192\nBombeiros: 193',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSOSTool(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppTheme.radiusMedium,
          border: Border.all(color: color.withOpacity(0.3), width: 2),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: AppConstants.paddingMedium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.greyMedium,
                        ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: color),
          ],
        ),
      ),
    );
  }
}

// Emergency Breathing Page
class EmergencyBreathingPage extends StatefulWidget {
  const EmergencyBreathingPage({Key? key}) : super(key: key);

  @override
  State<EmergencyBreathingPage> createState() => _EmergencyBreathingPageState();
}

class _EmergencyBreathingPageState extends State<EmergencyBreathingPage> {
  int _currentPhase = 0; // 0: inhale, 1: hold, 2: exhale
  final List<String> _phases = ['Inspire (4s)', 'Segure (7s)', 'Expire (8s)'];
  final List<int> _durations = [4, 7, 8];
  int _countdown = 4;
  bool _isActive = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startBreathing() {
    setState(() {
      _isActive = true;
      _currentPhase = 0;
      _countdown = _durations[0];
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _countdown--;
        if (_countdown == 0) {
          _currentPhase = (_currentPhase + 1) % 3;
          _countdown = _durations[_currentPhase];
        }
      });
    });
  }

  void _stopBreathing() {
    _timer?.cancel();
    setState(() {
      _isActive = false;
      _currentPhase = 0;
      _countdown = _durations[0];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Respiração de Emergência'),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.bluSerene.withOpacity(0.1),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Breathing circle
                AnimatedContainer(
                  duration: Duration(seconds: _durations[_currentPhase]),
                  width: _isActive && _currentPhase == 0 ? 200 : 120,
                  height: _isActive && _currentPhase == 0 ? 200 : 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.bluSerene.withOpacity(0.3),
                  ),
                  child: Center(
                    child: Text(
                      _countdown.toString(),
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.bluSerene,
                          ),
                    ),
                  ),
                ),

                const SizedBox(height: AppConstants.paddingXLarge),

                Text(
                  _phases[_currentPhase],
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),

                const SizedBox(height: AppConstants.paddingXLarge),

                ElevatedButton.icon(
                  onPressed: _isActive ? _stopBreathing : _startBreathing,
                  icon: Icon(_isActive ? Icons.stop : Icons.play_arrow),
                  label: Text(_isActive ? 'Parar' : 'Iniciar'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.paddingXLarge,
                      vertical: AppConstants.paddingMedium,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Grounding Technique Page
class GroundingTechniquePage extends StatelessWidget {
  const GroundingTechniquePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Técnica 5-4-3-2-1'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        children: [
          _buildStep(context, '5', 'Veja 5 coisas', Icons.visibility,
              AppColors.lavandaPrimary),
          _buildStep(context, '4', 'Toque 4 coisas', Icons.touch_app,
              AppColors.mentaGreen),
          _buildStep(
              context, '3', 'Ouça 3 sons', Icons.hearing, AppColors.bluSerene),
          _buildStep(context, '2', 'Cheire 2 aromas', Icons.air,
              const Color(0xFFFFB6C1)),
          _buildStep(context, '1', 'Saboreie 1 gosto', Icons.restaurant,
              const Color(0xFFF7DC6F)),
        ],
      ),
    );
  }

  Widget _buildStep(BuildContext context, String number, String text,
      IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppTheme.radiusMedium,
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppConstants.paddingMedium),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          Icon(icon, color: color, size: 32),
        ],
      ),
    );
  }
}

// Positive Messages Page
class PositiveMessagesPage extends StatelessWidget {
  const PositiveMessagesPage({Key? key}) : super(key: key);

  final List<String> _messages = const [
    'Você é mais forte do que pensa',
    'Isso também vai passar',
    'Você está fazendo o seu melhor',
    'É normal sentir-se assim',
    'Você não está sozinho',
    'Cada dia é uma nova chance',
    'Você merece paz e felicidade',
    'Respire. Você consegue',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mensagens Positivas'),
        centerTitle: true,
      ),
      body: PageView.builder(
        itemCount: _messages.length,
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.all(AppConstants.paddingXLarge),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.favorite,
                    size: 80,
                    color: AppColors.lavandaPrimary,
                  )
                      .animate(onPlay: (controller) => controller.repeat())
                      .shimmer(duration: 2000.ms),
                  const SizedBox(height: AppConstants.paddingXLarge),
                  Text(
                    _messages[index],
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          height: 1.5,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppConstants.paddingXLarge),
                  Text(
                    'Deslize para ver mais →',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.greyMedium,
                        ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
