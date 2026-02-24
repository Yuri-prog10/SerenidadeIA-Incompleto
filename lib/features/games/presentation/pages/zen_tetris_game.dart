/// ZEN TETRIS - JOGO REAL E RELAXANTE
/// Tetris completo e funcional com:
/// - Mecânicas originais do Tetris
/// - Modo ZEN sem pressão de tempo
/// - Cores suaves e relaxantes
/// - Pontuação e níveis
/// - Controles touch e teclado

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serenidadeia/core/theme/theme.dart';
import 'package:serenidadeia/core/constants/constants.dart';

// Tetromino shapes (7 peças clássicas)
enum TetrominoType { I, O, T, S, Z, J, L }

class Tetromino {
  final TetrominoType type;
  final List<List<int>> shape;
  final Color color;
  int x;
  int y;
  int rotation;

  Tetromino({
    required this.type,
    required this.shape,
    required this.color,
    this.x = 3,
    this.y = 0,
    this.rotation = 0,
  });

  List<List<int>> get currentShape {
    List<List<int>> rotated =
        List.generate(shape.length, (i) => List.from(shape[i]));

    for (int i = 0; i < rotation; i++) {
      rotated = _rotateMatrix(rotated);
    }

    return rotated;
  }

  List<List<int>> _rotateMatrix(List<List<int>> matrix) {
    int n = matrix.length;
    List<List<int>> rotated = List.generate(n, (i) => List.filled(n, 0));

    for (int i = 0; i < n; i++) {
      for (int j = 0; j < n; j++) {
        rotated[j][n - 1 - i] = matrix[i][j];
      }
    }

    return rotated;
  }

  Tetromino copyWith({int? x, int? y, int? rotation}) {
    return Tetromino(
      type: type,
      shape: shape,
      color: color,
      x: x ?? this.x,
      y: y ?? this.y,
      rotation: rotation ?? this.rotation,
    );
  }

  static Tetromino random() {
    final types = TetrominoType.values;
    final type = types[Random().nextInt(types.length)];

    switch (type) {
      case TetrominoType.I:
        return Tetromino(
          type: type,
          shape: [
            [0, 0, 0, 0],
            [1, 1, 1, 1],
            [0, 0, 0, 0],
            [0, 0, 0, 0],
          ],
          color: const Color(0xFF9EC8D8),
        );
      case TetrominoType.O:
        return Tetromino(
          type: type,
          shape: [
            [1, 1],
            [1, 1],
          ],
          color: const Color(0xFFFFD6A5),
        );
      case TetrominoType.T:
        return Tetromino(
          type: type,
          shape: [
            [0, 1, 0],
            [1, 1, 1],
            [0, 0, 0],
          ],
          color: const Color(0xFFB8A3D4),
        );
      case TetrominoType.S:
        return Tetromino(
          type: type,
          shape: [
            [0, 1, 1],
            [1, 1, 0],
            [0, 0, 0],
          ],
          color: const Color(0xFFA8D5BA),
        );
      case TetrominoType.Z:
        return Tetromino(
          type: type,
          shape: [
            [1, 1, 0],
            [0, 1, 1],
            [0, 0, 0],
          ],
          color: const Color(0xFFFFADAD),
        );
      case TetrominoType.J:
        return Tetromino(
          type: type,
          shape: [
            [1, 0, 0],
            [1, 1, 1],
            [0, 0, 0],
          ],
          color: const Color(0xFF89CFF0),
        );
      case TetrominoType.L:
        return Tetromino(
          type: type,
          shape: [
            [0, 0, 1],
            [1, 1, 1],
            [0, 0, 0],
          ],
          color: const Color(0xFFFFB6C1),
        );
    }
  }
}

class ZenTetrisGame extends ConsumerStatefulWidget {
  const ZenTetrisGame({Key? key}) : super(key: key);

  @override
  ConsumerState<ZenTetrisGame> createState() => _ZenTetrisGameState();
}

class _ZenTetrisGameState extends ConsumerState<ZenTetrisGame> {
  static const int boardWidth = 10;
  static const int boardHeight = 20;

  late List<List<Color?>> board;
  Tetromino? currentPiece;
  Tetromino? nextPiece;

  int score = 0;
  int lines = 0;
  int level = 1;
  bool isPlaying = false;
  bool isPaused = false;
  bool gameOver = false;

  Timer? gameTimer;
  int dropSpeed = 1000; // milliseconds

  @override
  void initState() {
    super.initState();
    _initBoard();
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    super.dispose();
  }

  void _initBoard() {
    board = List.generate(
      boardHeight,
      (i) => List.filled(boardWidth, null),
    );
  }

  void _startGame() {
    setState(() {
      _initBoard();
      score = 0;
      lines = 0;
      level = 1;
      dropSpeed = 1000;
      isPlaying = true;
      isPaused = false;
      gameOver = false;
      currentPiece = Tetromino.random();
      nextPiece = Tetromino.random();
    });

    _startGameLoop();
  }

  void _startGameLoop() {
    gameTimer?.cancel();
    gameTimer = Timer.periodic(Duration(milliseconds: dropSpeed), (timer) {
      if (!isPaused && !gameOver) {
        _moveDown();
      }
    });
  }

  bool _isValidPosition(Tetromino piece) {
    final shape = piece.currentShape;

    for (int i = 0; i < shape.length; i++) {
      for (int j = 0; j < shape[i].length; j++) {
        if (shape[i][j] == 1) {
          int boardX = piece.x + j;
          int boardY = piece.y + i;

          // Check bounds
          if (boardX < 0 || boardX >= boardWidth || boardY >= boardHeight) {
            return false;
          }

          // Check collision with existing blocks
          if (boardY >= 0 && board[boardY][boardX] != null) {
            return false;
          }
        }
      }
    }

    return true;
  }

  void _moveDown() {
    if (currentPiece == null) return;

    final newPiece = currentPiece!.copyWith(y: currentPiece!.y + 1);

    if (_isValidPosition(newPiece)) {
      setState(() {
        currentPiece = newPiece;
      });
    } else {
      _lockPiece();
      _checkLines();
      _spawnNewPiece();
    }
  }

  void _moveLeft() {
    if (currentPiece == null || isPaused) return;

    final newPiece = currentPiece!.copyWith(x: currentPiece!.x - 1);

    if (_isValidPosition(newPiece)) {
      setState(() {
        currentPiece = newPiece;
      });
    }
  }

  void _moveRight() {
    if (currentPiece == null || isPaused) return;

    final newPiece = currentPiece!.copyWith(x: currentPiece!.x + 1);

    if (_isValidPosition(newPiece)) {
      setState(() {
        currentPiece = newPiece;
      });
    }
  }

  void _rotate() {
    if (currentPiece == null || isPaused) return;

    final newPiece = currentPiece!.copyWith(
      rotation: (currentPiece!.rotation + 1) % 4,
    );

    if (_isValidPosition(newPiece)) {
      setState(() {
        currentPiece = newPiece;
      });
    }
  }

  void _hardDrop() {
    if (currentPiece == null || isPaused) return;

    while (_isValidPosition(currentPiece!.copyWith(y: currentPiece!.y + 1))) {
      currentPiece = currentPiece!.copyWith(y: currentPiece!.y + 1);
    }

    _lockPiece();
    _checkLines();
    _spawnNewPiece();
  }

  void _lockPiece() {
    if (currentPiece == null) return;

    final shape = currentPiece!.currentShape;

    for (int i = 0; i < shape.length; i++) {
      for (int j = 0; j < shape[i].length; j++) {
        if (shape[i][j] == 1) {
          int boardY = currentPiece!.y + i;
          int boardX = currentPiece!.x + j;

          if (boardY >= 0 &&
              boardY < boardHeight &&
              boardX >= 0 &&
              boardX < boardWidth) {
            board[boardY][boardX] = currentPiece!.color;
          }
        }
      }
    }
  }

  void _checkLines() {
    int linesCleared = 0;

    for (int i = boardHeight - 1; i >= 0; i--) {
      if (board[i].every((cell) => cell != null)) {
        board.removeAt(i);
        board.insert(0, List.filled(boardWidth, null));
        linesCleared++;
        i++; // Check this row again
      }
    }

    if (linesCleared > 0) {
      setState(() {
        lines += linesCleared;
        score += linesCleared * 100 * level;

        // Level up every 10 lines
        if (lines ~/ 10 > level - 1) {
          level++;
          dropSpeed = max(100, dropSpeed - 100);
          _startGameLoop();
        }
      });
    }
  }

  void _spawnNewPiece() {
    setState(() {
      currentPiece = nextPiece;
      nextPiece = Tetromino.random();
    });

    if (!_isValidPosition(currentPiece!)) {
      _endGame();
    }
  }

  void _endGame() {
    gameTimer?.cancel();
    setState(() {
      gameOver = true;
      isPlaying = false;
    });

    _showGameOverDialog();
  }

  void _togglePause() {
    setState(() {
      isPaused = !isPaused;
    });
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: AppTheme.radiusMedium),
        title: Row(
          children: [
            const Icon(Icons.spa, color: AppColors.lavandaPrimary),
            const SizedBox(width: 8),
            Text('Jogo Finalizado',
                style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Você manteve a calma e alcançou:',
                style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 16),
            _buildStatRow('Pontuação', score.toString()),
            _buildStatRow('Linhas', lines.toString()),
            _buildStatRow('Nível', level.toString()),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Sair'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _startGame();
            },
            child: const Text('Jogar Novamente'),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.lavandaPrimary)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🧩 Zen Tetris'),
        centerTitle: true,
        actions: [
          if (isPlaying)
            IconButton(
              onPressed: _togglePause,
              icon: Icon(isPaused ? Icons.play_arrow : Icons.pause),
            ),
        ],
      ),
      body: KeyboardListener(
        focusNode: FocusNode()..requestFocus(),
        onKeyEvent: (event) {
          if (event is KeyDownEvent) {
            switch (event.logicalKey) {
              case LogicalKeyboardKey.arrowLeft:
                _moveLeft();
                break;
              case LogicalKeyboardKey.arrowRight:
                _moveRight();
                break;
              case LogicalKeyboardKey.arrowDown:
                _moveDown();
                break;
              case LogicalKeyboardKey.arrowUp:
              case LogicalKeyboardKey.space:
                _rotate();
                break;
            }
          }
        },
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.lavandaLight.withOpacity(0.3),
                AppColors.bluSereneLight.withOpacity(0.3),
              ],
            ),
          ),
          child: SafeArea(
            child: !isPlaying && !gameOver
                ? _buildStartScreen()
                : _buildGameScreen(),
          ),
        ),
      ),
    );
  }

  Widget _buildStartScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.extension,
                  size: 100, color: AppColors.lavandaPrimary)
              .animate(onPlay: (controller) => controller.repeat())
              .shimmer(duration: 2000.ms),
          const SizedBox(height: 24),
          Text(
            'Zen Tetris',
            style: Theme.of(context)
                .textTheme
                .headlineLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 48),
            child: Text(
              'Tetris relaxante sem pressão de tempo.\nRespire, relaxe e jogue.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: _startGame,
            icon: const Icon(Icons.play_arrow, size: 32),
            label: const Text('Começar', style: TextStyle(fontSize: 20)),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              backgroundColor: AppColors.lavandaPrimary,
            ),
          ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
          const SizedBox(height: 24),
          const Text('🎮 Controles:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          const Text('← → Mover | ↑ Rotacionar | ↓ Descer'),
        ],
      ),
    );
  }

  Widget _buildGameScreen() {
    return Row(
      children: [
        const SizedBox(width: 16),
        // Side panel
        Expanded(
          flex: 2,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildInfoCard('Pontos', score.toString(), Icons.star),
              const SizedBox(height: 16),
              _buildInfoCard('Linhas', lines.toString(), Icons.horizontal_rule),
              const SizedBox(height: 16),
              _buildInfoCard('Nível', level.toString(), Icons.trending_up),
              const SizedBox(height: 24),
              if (nextPiece != null) _buildNextPiecePreview(),
            ],
          ),
        ),
        const SizedBox(width: 16),
        // Game board
        Expanded(
          flex: 3,
          child: AspectRatio(
            aspectRatio: boardWidth / boardHeight,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: AppTheme.radiusMedium,
                boxShadow: AppTheme.defaultShadow,
              ),
              child: _buildBoard(),
            ),
          ),
        ),
        const SizedBox(width: 16),
        // Controls
        Expanded(
          flex: 2,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildControlButton(Icons.rotate_right, _rotate),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildControlButton(Icons.arrow_back, _moveLeft),
                  const SizedBox(width: 8),
                  _buildControlButton(Icons.arrow_forward, _moveRight),
                ],
              ),
              const SizedBox(height: 16),
              _buildControlButton(Icons.arrow_downward, _hardDrop),
            ],
          ),
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  Widget _buildBoard() {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: boardWidth,
      ),
      itemCount: boardWidth * boardHeight,
      itemBuilder: (context, index) {
        int x = index % boardWidth;
        int y = index ~/ boardWidth;

        Color? cellColor = board[y][x];

        // Check if current piece occupies this cell
        if (currentPiece != null) {
          final shape = currentPiece!.currentShape;
          int pieceX = x - currentPiece!.x;
          int pieceY = y - currentPiece!.y;

          if (pieceY >= 0 &&
              pieceY < shape.length &&
              pieceX >= 0 &&
              pieceX < shape[pieceY].length &&
              shape[pieceY][pieceX] == 1) {
            cellColor = currentPiece!.color;
          }
        }

        return Container(
          margin: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            color: cellColor ?? Colors.grey[100],
            borderRadius: BorderRadius.circular(2),
            border: Border.all(
              color: cellColor != null
                  ? cellColor.withOpacity(0.5)
                  : Colors.grey[300]!,
              width: 0.5,
            ),
          ),
        );
      },
    );
  }

  Widget _buildNextPiecePreview() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppTheme.radiusMedium,
        boxShadow: AppTheme.defaultShadow,
      ),
      child: Column(
        children: [
          const Text('Próxima', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          SizedBox(
            width: 80,
            height: 80,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
              ),
              itemCount: 16,
              itemBuilder: (context, index) {
                int x = index % 4;
                int y = index ~/ 4;

                final shape = nextPiece!.currentShape;
                bool isFilled =
                    y < shape.length && x < shape[y].length && shape[y][x] == 1;

                return Container(
                  margin: const EdgeInsets.all(1),
                  decoration: BoxDecoration(
                    color: isFilled ? nextPiece!.color : Colors.grey[100],
                    borderRadius: BorderRadius.circular(2),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppTheme.radiusMedium,
        boxShadow: AppTheme.defaultShadow,
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.lavandaPrimary),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.lavandaPrimary),
          ),
          Text(label, style: TextStyle(color: AppColors.greyMedium)),
        ],
      ),
    );
  }

  Widget _buildControlButton(IconData icon, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lavandaPrimary,
        borderRadius: BorderRadius.circular(12),
        boxShadow: AppTheme.defaultShadow,
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        iconSize: 32,
        onPressed: onPressed,
      ),
    );
  }
}
