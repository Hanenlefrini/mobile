import 'package:flutter/material.dart';
import 'dart:async';
import '../../services/game_service.dart';
import '../../main.dart';

class DirtyBeachGame extends StatefulWidget {
  const DirtyBeachGame({super.key});

  @override
  State<DirtyBeachGame> createState() => _DirtyBeachGameState();
}

class _DirtyBeachGameState extends State<DirtyBeachGame> {
  final gameService = GameService();
  late Timer _timer;
  int _timeLeft = 60;
  int _score = 0;
  int _garbageCount = 15;
  bool _gameOver = false;
  late List<GarbageItem> _garbageItems;

  @override
  void initState() {
    super.initState();
    _initializeGame();
    _startTimer();
  }

  void _initializeGame() {
    _garbageItems = List.generate(
      _garbageCount,
      (index) => GarbageItem(
        id: index,
        position: Offset(
          (index % 5) * 80.0 + 20,
          (index ~/ 5) * 100.0 + 100,
        ),
        type: ['plastic', 'bottle', 'can', 'bag', 'fishing_net'][index % 5],
      ),
    );
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _timeLeft--;
          if (_timeLeft <= 0) {
            _endGame();
          }
        });
      }
    });
  }

  void _collectGarbage(int id) {
    setState(() {
      _garbageItems.removeWhere((item) => item.id == id);
      _score += 10;
    });

    if (_garbageItems.isEmpty) {
      _endGame(won: true);
    }
  }

  void _endGame({bool won = false}) {
    _timer.cancel();
    setState(() {
      _gameOver = true;
    });

    if (won) {
      gameService.saveGameProgress(
        gameId: 'environment_hero',
        level: 1,
        score: _score + (_timeLeft * 2),
        completed: true,
      );
      _showWinDialog();
    } else {
      _showLoseDialog();
    }
  }

  void _showWinDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.celebration, color: Colors.green),
              const SizedBox(width: 8),
              const Text('رائع!'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('لقد نظفت الشاطئ بنجاح!'),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Text(
                      '${_score + (_timeLeft * 2)}',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.green.shade700,
                      ),
                    ),
                    Text(
                      'نقطة',
                      style: TextStyle(color: Colors.green.shade600),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'تم التخلص من جميع النفايات البلاستيكية من الشاطئ. شاطئ نظيف يعني حياة بحرية صحية!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إغلاق'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              child: const Text('العودة'),
            ),
          ],
        ),
      ),
    );
  }

  void _showLoseDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.info, color: Colors.orange),
              const SizedBox(width: 8),
              const Text('انتهت اللعبة'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'لم تنجح في تنظيف جميع النفايات في الوقت المحدد.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'حصلت على: $_score نقطة',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade700,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'حاول مرة أخرى وكن أسرع!',
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              child: const Text('حاول مرة أخرى'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('المرحلة 1: تنظيف الشاطئ'),
          backgroundColor: Colors.teal.shade600,
          foregroundColor: Colors.white,
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.lightBlue.shade300,
                Colors.lightBlue.shade200,
                Colors.yellow.shade100,
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.teal.shade50,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatWidget(
                        title: 'الوقت',
                        value: '$_timeLeft',
                        unit: 'ثانية',
                        icon: Icons.timer,
                        color: _timeLeft < 10 ? Colors.red : Colors.green,
                      ),
                      _buildStatWidget(
                        title: 'النقاط',
                        value: '$_score',
                        unit: 'نقطة',
                        icon: Icons.star,
                        color: Colors.amber,
                      ),
                      _buildStatWidget(
                        title: 'النفايات',
                        value: '${_garbageItems.length}',
                        unit: 'متبقي',
                        icon: Icons.delete,
                        color: Colors.orange,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.blue.shade50,
                      border: Border.all(
                        color: Colors.blue.shade300,
                        width: 2,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.lightBlue.shade200,
                                Colors.yellow.shade200,
                              ],
                            ),
                          ),
                          child: Center(
                            child: Text(
                              '🏖️ الشاطئ 🏖️',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.green.shade700,
                              ),
                            ),
                          ),
                        ),
                        ..._garbageItems.map((item) {
                          final colors = {
                            'plastic': Colors.blue,
                            'bottle': Colors.green,
                            'can': Colors.red,
                            'bag': Colors.purple,
                            'fishing_net': Colors.brown,
                          };
                          final icons = {
                            'plastic': '🛍️',
                            'bottle': '🍾',
                            'can': '📦',
                            'bag': '👜',
                            'fishing_net': '🎣',
                          };
                          return Positioned(
                            left: item.position.dx,
                            top: item.position.dy,
                            child: GestureDetector(
                              onTap: () {
                                _collectGarbage(item.id);
                              },
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: colors[item.type],
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: 4,
                                      offset: const Offset(2, 2),
                                    ),
                                  ],
                                ),
                                child: InkWell(
                                  onTap: () {
                                    _collectGarbage(item.id);
                                  },
                                  borderRadius: BorderRadius.circular(8),
                                  child: Center(
                                    child: Text(
                                      icons[item.type] ?? '🗑️',
                                      style: const TextStyle(fontSize: 28),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.teal.shade50,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'التعليمات:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '• اضغط على كل نفاية لجمعها\n• اجمع جميع النفايات قبل انتهاء الوقت\n• كل نفاية = 10 نقاط\n• الوقت المتبقي يضاف للنقاط',
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatWidget({
    required String title,
    required String value,
    required String unit,
    required IconData icon,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          unit,
          style: const TextStyle(fontSize: 11),
        ),
        Text(
          title,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class GarbageItem {
  final int id;
  final Offset position;
  final String type;

  GarbageItem({
    required this.id,
    required this.position,
    required this.type,
  });
}
