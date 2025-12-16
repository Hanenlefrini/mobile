import 'package:flutter/material.dart';
import 'dart:async';
import '../../services/game_service.dart';

class ForestGame extends StatefulWidget {
  const ForestGame({super.key});

  @override
  State<ForestGame> createState() => _ForestGameState();
}

class _ForestGameState extends State<ForestGame> {
  final gameService = GameService();
  late Timer _timer;
  int _timeLeft = 90;
  int _score = 0;
  int _treesPlanted = 0;
  int _treesTarget = 20;
  bool _gameOver = false;
  late List<TreeSpot> _treeSpots;

  @override
  void initState() {
    super.initState();
    _initializeGame();
    _startTimer();
  }

  void _initializeGame() {
    _treeSpots = List.generate(
      20,
      (index) => TreeSpot(
        id: index,
        position: Offset(
          (index % 5) * 80.0 + 30,
          (index ~/ 5) * 100.0 + 80,
        ),
        hasTree: false,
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

  void _plantTree(int id) {
    final spot = _treeSpots.firstWhere((s) => s.id == id);
    if (!spot.hasTree) {
      setState(() {
        spot.hasTree = true;
        _treesPlanted++;
        _score += 15;
      });

      if (_treesPlanted >= _treesTarget) {
        _endGame(won: true);
      }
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
        level: 2,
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
              const Text('عظيم!'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('لقد زرعت $_treesPlanted شجرة بنجاح!'),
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
                'الأشجار تحارب تغير المناخ وتحمي التنوع البيولوجي. شكراً على حمايتك للغابات!',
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
                'لم تنجح في زراعة جميع الأشجار في الوقت المحدد.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'زرعت: $_treesPlanted / $_treesTarget شجرة',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'حصلت على: $_score نقطة',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'حاول مرة أخرى!',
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
          title: const Text('المرحلة 2: استعادة الغابة'),
          backgroundColor: Colors.green.shade700,
          foregroundColor: Colors.white,
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.brown.shade200,
                Colors.brown.shade100,
                Colors.green.shade50,
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.green.shade50,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatWidget(
                            title: 'الوقت',
                            value: '$_timeLeft',
                            unit: 'ثانية',
                            icon: Icons.timer,
                            color: _timeLeft < 15 ? Colors.red : Colors.green,
                          ),
                          _buildStatWidget(
                            title: 'النقاط',
                            value: '$_score',
                            unit: 'نقطة',
                            icon: Icons.star,
                            color: Colors.amber,
                          ),
                          _buildStatWidget(
                            title: 'الأشجار',
                            value: '$_treesPlanted/$_treesTarget',
                            unit: 'مزروعة',
                            icon: Icons.park,
                            color: Colors.green,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        height: 8,
                        decoration: BoxDecoration(
                          backgroundColor: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: FractionallySizedBox(
                          widthFactor: _treesPlanted / _treesTarget,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.brown.shade50,
                      border: Border.all(
                        color: Colors.brown.shade300,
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
                                Colors.brown.shade100,
                                Colors.green.shade100,
                              ],
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'الغابة المتدهورة',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.brown.shade600,
                              ),
                            ),
                          ),
                        ),
                        ..._treeSpots.map((spot) {
                          return Positioned(
                            left: spot.position.dx,
                            top: spot.position.dy,
                            child: GestureDetector(
                              onTap: () {
                                _plantTree(spot.id);
                              },
                              child: Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: spot.hasTree
                                      ? Colors.green.shade400
                                      : Colors.brown.shade200,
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
                                    _plantTree(spot.id);
                                  },
                                  borderRadius: BorderRadius.circular(8),
                                  child: Center(
                                    child: Text(
                                      spot.hasTree ? '🌳' : '🌱',
                                      style: const TextStyle(fontSize: 32),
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
                  color: Colors.green.shade50,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'التعليمات:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '• اضغط على البقع الفارغة لزراعة الأشجار\n• زرع 20 شجرة قبل انتهاء الوقت\n• كل شجرة = 15 نقطة\n• استعد الغابة للحياة البرية',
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
            fontSize: 18,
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

class TreeSpot {
  final int id;
  final Offset position;
  bool hasTree;

  TreeSpot({
    required this.id,
    required this.position,
    required this.hasTree,
  });
}
