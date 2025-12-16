import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import '../../services/game_service.dart';

class CleanOceanGame extends StatefulWidget {
  const CleanOceanGame({super.key});

  @override
  State<CleanOceanGame> createState() => _CleanOceanGameState();
}

class _CleanOceanGameState extends State<CleanOceanGame> {
  final gameService = GameService();
  late Timer _timer;
  int _timeLeft = 90;
  int _score = 0;
  int _marineLifeRescued = 0;
  int _marineLifeTarget = 10;
  int _coralReefs = 0;
  int _coralTarget = 5;
  bool _gameOver = false;
  late List<MarineLife> _marineLife;
  late List<Coral> _corals;

  @override
  void initState() {
    super.initState();
    _initializeGame();
    _startTimer();
  }

  void _initializeGame() {
    _marineLife = [
      MarineLife(
        id: 1,
        emoji: '🐠',
        name: 'سمكة',
        position: Offset(50, 100),
      ),
      MarineLife(
        id: 2,
        emoji: '🐙',
        name: 'أخطبوط',
        position: Offset(150, 150),
      ),
      MarineLife(
        id: 3,
        emoji: '🐢',
        name: 'سلحفاة',
        position: Offset(250, 120),
      ),
      MarineLife(
        id: 4,
        emoji: '🦈',
        name: 'قرش',
        position: Offset(100, 250),
      ),
      MarineLife(
        id: 5,
        emoji: '🦑',
        name: 'حبار',
        position: Offset(200, 280),
      ),
      MarineLife(
        id: 6,
        emoji: '🐚',
        name: 'محار',
        position: Offset(300, 200),
      ),
      MarineLife(
        id: 7,
        emoji: '🦐',
        name: 'جمبري',
        position: Offset(80, 320),
      ),
      MarineLife(
        id: 8,
        emoji: '🦞',
        name: 'كركند',
        position: Offset(220, 350),
      ),
      MarineLife(
        id: 9,
        emoji: '🐬',
        name: 'دلفين',
        position: Offset(150, 400),
      ),
      MarineLife(
        id: 10,
        emoji: '🦭',
        name: 'فقمة',
        position: Offset(280, 360),
      ),
    ];

    _corals = [
      Coral(id: 1, position: Offset(50, 450), restored: false),
      Coral(id: 2, position: Offset(150, 420), restored: false),
      Coral(id: 3, position: Offset(250, 450), restored: false),
      Coral(id: 4, position: Offset(100, 480), restored: false),
      Coral(id: 5, position: Offset(230, 480), restored: false),
    ];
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

  void _rescueMarineLife(int id) {
    final life = _marineLife.firstWhere((m) => m.id == id);
    if (!life.rescued) {
      setState(() {
        life.rescued = true;
        _marineLifeRescued++;
        _score += 15;
      });

      if (_marineLifeRescued >= _marineLifeTarget &&
          _coralReefs >= _coralTarget) {
        _endGame(won: true);
      }
    }
  }

  void _restoreCoral(int id) {
    final coral = _corals.firstWhere((c) => c.id == id);
    if (!coral.restored) {
      setState(() {
        coral.restored = true;
        _coralReefs++;
        _score += 20;
      });

      if (_marineLifeRescued >= _marineLifeTarget &&
          _coralReefs >= _coralTarget) {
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
        level: 4,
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
              const Icon(Icons.celebration, color: Colors.blue),
              const SizedBox(width: 8),
              const Text('برافو!'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('لقد حمت المحيطات والحياة البحرية!'),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Text(
                      '${_score + (_timeLeft * 2)}',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade700,
                      ),
                    ),
                    Text(
                      'نقطة',
                      style: TextStyle(color: Colors.blue.shade600),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Column(
                children: [
                  Text(
                    'أنقذت: $_marineLifeRescued كائن بحري',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'استعدت: $_coralReefs شعاب مرجانية',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'المحيطات حية! حمايتها يعني حماية كوكبنا. شكراً على التزامك بحماية البيئة البحرية!',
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
                backgroundColor: Colors.blue,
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
              const Text(
                'لم تستطع إنقاذ جميع الكائنات البحرية في الوقت المحدد.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'أنقذت: $_marineLifeRescued / $_marineLifeTarget',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'استعدت: $_coralReefs / $_coralTarget شعاب',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade700,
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
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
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
          title: const Text('المرحلة 4: البحار النظيفة'),
          backgroundColor: Colors.blue.shade700,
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
                Colors.cyan.shade100,
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.blue.shade50,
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
                            title: 'الكائنات',
                            value: '$_marineLifeRescued/$_marineLifeTarget',
                            unit: 'منقوذة',
                            icon: Icons.favorite,
                            color: Colors.red,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'الشعاب المرجانية: $_coralReefs / $_coralTarget',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade700,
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
                      color: Colors.cyan.shade50,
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
                                Colors.cyan.shade200,
                              ],
                            ),
                          ),
                          child: Center(
                            child: Text(
                              '🌊 المحيط الأزرق 🌊',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue.shade800,
                              ),
                            ),
                          ),
                        ),
                        ..._marineLife.map((life) {
                          return Positioned(
                            left: life.position.dx,
                            top: life.position.dy,
                            child: GestureDetector(
                              onTap: () {
                                _rescueMarineLife(life.id);
                              },
                              child: Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: life.rescued
                                      ? Colors.green.shade400
                                      : Colors.blue.shade200,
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
                                    _rescueMarineLife(life.id);
                                  },
                                  borderRadius: BorderRadius.circular(8),
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Text(
                                        life.emoji,
                                        style: const TextStyle(
                                            fontSize: 32),
                                      ),
                                      if (life.rescued)
                                        const Icon(
                                          Icons.check_circle,
                                          color: Colors.white,
                                          size: 24,
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                        ..._corals.map((coral) {
                          return Positioned(
                            left: coral.position.dx,
                            top: coral.position.dy,
                            child: GestureDetector(
                              onTap: () {
                                _restoreCoral(coral.id);
                              },
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: coral.restored
                                      ? Colors.orange.shade600
                                      : Colors.grey.shade400,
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
                                    _restoreCoral(coral.id);
                                  },
                                  borderRadius: BorderRadius.circular(8),
                                  child: Center(
                                    child: Text(
                                      coral.restored ? '🪸' : '⚫',
                                      style: const TextStyle(
                                          fontSize: 28),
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
                  color: Colors.blue.shade50,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'التعليمات:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '• اضغط على الكائنات البحرية لإنقاذها\n• استعد الشعاب المرجانية (رمادي → برتقالي)\n• أنقذ 10 كائنات واستعد 5 شعاب\n• الكائن = 15 نقطة | الشعاب = 20 نقطة',
                        style: TextStyle(fontSize: 12),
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
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          unit,
          style: const TextStyle(fontSize: 10),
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

class MarineLife {
  final int id;
  final String emoji;
  final String name;
  final Offset position;
  bool rescued;

  MarineLife({
    required this.id,
    required this.emoji,
    required this.name,
    required this.position,
    this.rescued = false,
  });
}

class Coral {
  final int id;
  final Offset position;
  bool restored;

  Coral({
    required this.id,
    required this.position,
    required this.restored,
  });
}
