import 'package:flutter/material.dart';
import 'dart:async';
import '../../services/game_service.dart';

class EcoCityGame extends StatefulWidget {
  const EcoCityGame({super.key});

  @override
  State<EcoCityGame> createState() => _EcoCityGameState();
}

class _EcoCityGameState extends State<EcoCityGame> {
  final gameService = GameService();
  late Timer _timer;
  int _timeLeft = 120;
  int _score = 0;
  int _actionsCompleted = 0;
  int _actionsTarget = 12;
  bool _gameOver = false;
  late List<CityAction> _actions;

  @override
  void initState() {
    super.initState();
    _initializeGame();
    _startTimer();
  }

  void _initializeGame() {
    _actions = [
      CityAction(
        id: 1,
        title: 'تثبيت الألواح الشمسية',
        icon: '☀️',
        description: 'أضف طاقة متجددة',
        completed: false,
      ),
      CityAction(
        id: 2,
        title: 'تثبيت الألواح الشمسية',
        icon: '☀️',
        description: 'أضف طاقة متجددة',
        completed: false,
      ),
      CityAction(
        id: 3,
        title: 'تثبيت الألواح الشمسية',
        icon: '☀️',
        description: 'أضف طاقة متجددة',
        completed: false,
      ),
      CityAction(
        id: 4,
        title: 'صناديق إعادة التدوير',
        icon: '♻️',
        description: 'فرز النفايات',
        completed: false,
      ),
      CityAction(
        id: 5,
        title: 'صناديق إعادة التدوير',
        icon: '♻️',
        description: 'فرز النفايات',
        completed: false,
      ),
      CityAction(
        id: 6,
        title: 'صناديق إعادة التدوير',
        icon: '♻️',
        description: 'فرز النفايات',
        completed: false,
      ),
      CityAction(
        id: 7,
        title: 'شارع صديق للدراجات',
        icon: '🚴',
        description: 'نقل صديق للبيئة',
        completed: false,
      ),
      CityAction(
        id: 8,
        title: 'شارع صديق للدراجات',
        icon: '🚴',
        description: 'نقل صديق للبيئة',
        completed: false,
      ),
      CityAction(
        id: 9,
        title: 'حدائق حضرية',
        icon: '🌿',
        description: 'مساحات خضراء',
        completed: false,
      ),
      CityAction(
        id: 10,
        title: 'حدائق حضرية',
        icon: '🌿',
        description: 'مساحات خضراء',
        completed: false,
      ),
      CityAction(
        id: 11,
        title: 'نقل كهربائي عام',
        icon: '🚌',
        description: 'مواصلات خضراء',
        completed: false,
      ),
      CityAction(
        id: 12,
        title: 'معالجة مياه الصرف',
        icon: '💧',
        description: 'حفظ المياه',
        completed: false,
      ),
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

  void _completeAction(int id) {
    final action = _actions.firstWhere((a) => a.id == id);
    if (!action.completed) {
      setState(() {
        action.completed = true;
        _actionsCompleted++;
        _score += 20;
      });

      if (_actionsCompleted >= _actionsTarget) {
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
        level: 3,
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
              const Text('استثنائي!'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('لقد حولت المدينة إلى مدينة إيكولوجية!'),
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
                'المدن المستدامة هي المستقبل! الطاقة المتجددة، والنقل النظيف، والمساحات الخضراء - كل ذلك يساهم في عالم أفضل.',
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
              const Text(
                'لم تستطع إكمال جميع الإجراءات في الوقت المحدد.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'أكملت: $_actionsCompleted / $_actionsTarget إجراء',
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
          title: const Text('المرحلة 3: المدينة الإيكولوجية'),
          backgroundColor: Colors.orange.shade600,
          foregroundColor: Colors.white,
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.orange.shade100,
                Colors.yellow.shade50,
                Colors.white,
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.orange.shade50,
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
                            color:
                                _timeLeft < 20 ? Colors.red : Colors.green,
                          ),
                          _buildStatWidget(
                            title: 'النقاط',
                            value: '$_score',
                            unit: 'نقطة',
                            icon: Icons.star,
                            color: Colors.amber,
                          ),
                          _buildStatWidget(
                            title: 'الإجراءات',
                            value: '$_actionsCompleted/$_actionsTarget',
                            unit: 'مكتملة',
                            icon: Icons.location_city,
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
                          widthFactor: _actionsCompleted / _actionsTarget,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: _actions.length,
                    itemBuilder: (context, index) {
                      final action = _actions[index];
                      return GestureDetector(
                        onTap: () {
                          _completeAction(action.id);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: action.completed
                                  ? [
                                      Colors.green.shade400,
                                      Colors.green.shade600
                                    ]
                                  : [
                                      Colors.grey.shade200,
                                      Colors.grey.shade300
                                    ],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 6,
                                offset: const Offset(2, 4),
                              ),
                            ],
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      action.icon,
                                      style: const TextStyle(fontSize: 40),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      action.title,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: action.completed
                                            ? Colors.white
                                            : Colors.grey.shade700,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      action.description,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: action.completed
                                            ? Colors.white70
                                            : Colors.grey.shade600,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                              if (action.completed)
                                const Positioned(
                                  top: 8,
                                  right: 8,
                                  child: Icon(
                                    Icons.check_circle,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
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

class CityAction {
  final int id;
  final String title;
  final String icon;
  final String description;
  bool completed;

  CityAction({
    required this.id,
    required this.title,
    required this.icon,
    required this.description,
    required this.completed,
  });
}
