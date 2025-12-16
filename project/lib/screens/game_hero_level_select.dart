import 'package:flutter/material.dart';
import '../services/game_service.dart';
import '../main.dart';
import 'games/dirty_beach_game.dart';
import 'games/forest_game.dart';
import 'games/eco_city_game.dart';
import 'games/clean_ocean_game.dart';

class GameHeroLevelSelect extends StatefulWidget {
  const GameHeroLevelSelect({super.key});

  @override
  State<GameHeroLevelSelect> createState() => _GameHeroLevelSelectState();
}

class _GameHeroLevelSelectState extends State<GameHeroLevelSelect> {
  final gameService = GameService();
  late Future<List<Map<String, dynamic>>> _progressFuture;

  @override
  void initState() {
    super.initState();
    _progressFuture =
        gameService.getAllGameProgress(GameService.heroGame);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('بطل البيئة'),
          backgroundColor: Colors.blue.shade600,
          foregroundColor: Colors.white,
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.blue.shade300,
                Colors.blue.shade100,
                Colors.white,
              ],
            ),
          ),
          child: SafeArea(
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: _progressFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final progress = snapshot.data ?? [];
                final progressMap = {
                  for (var p in progress) p['level']: p
                };

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        color: Colors.blue.shade50,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Icon(
                                Icons.public,
                                size: 60,
                                color: Colors.blue.shade700,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'سافر عبر الأنظمة البيئية',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue.shade800,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'حل الأزمات البيئية في 4 مراحل مختلفة',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade600,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildLevelCard(
                        context: context,
                        level: 1,
                        title: 'المرحلة 1: الشاطئ الملوث',
                        description: 'نظف الشاطئ من النفايات البلاستيكية',
                        icon: Icons.beach_access,
                        color: Colors.teal,
                        isCompleted: progressMap[1]?['completed'] ?? false,
                        score: progressMap[1]?['score'] ?? 0,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const DirtyBeachGame(),
                            ),
                          ).then((_) {
                            setState(() {
                              _progressFuture = gameService
                                  .getAllGameProgress(GameService.heroGame);
                            });
                          });
                        },
                      ),
                      _buildLevelCard(
                        context: context,
                        level: 2,
                        title: 'المرحلة 2: الغابة المتدهورة',
                        description: 'زراعة الأشجار واستعادة التنوع البيولوجي',
                        icon: Icons.forest,
                        color: Colors.green,
                        isCompleted: progressMap[2]?['completed'] ?? false,
                        score: progressMap[2]?['score'] ?? 0,
                        isLocked: !(progressMap[1]?['completed'] ?? false),
                        onTap: () {
                          if (progressMap[1]?['completed'] ?? false) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ForestGame(),
                              ),
                            ).then((_) {
                              setState(() {
                                _progressFuture = gameService
                                    .getAllGameProgress(GameService.heroGame);
                              });
                            });
                          }
                        },
                      ),
                      _buildLevelCard(
                        context: context,
                        level: 3,
                        title: 'المرحلة 3: المدينة الإيكولوجية',
                        description: 'استخدم الطاقة الشمسية وأعد تدوير النفايات',
                        icon: Icons.location_city,
                        color: Colors.orange,
                        isCompleted: progressMap[3]?['completed'] ?? false,
                        score: progressMap[3]?['score'] ?? 0,
                        isLocked: !(progressMap[2]?['completed'] ?? false),
                        onTap: () {
                          if (progressMap[2]?['completed'] ?? false) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const EcoCityGame(),
                              ),
                            ).then((_) {
                              setState(() {
                                _progressFuture = gameService
                                    .getAllGameProgress(GameService.heroGame);
                              });
                            });
                          }
                        },
                      ),
                      _buildLevelCard(
                        context: context,
                        level: 4,
                        title: 'المرحلة 4: البحار والمحيطات النظيفة',
                        description: 'حماية الحياة البحرية والمرجان',
                        icon: Icons.waves,
                        color: Colors.blue,
                        isCompleted: progressMap[4]?['completed'] ?? false,
                        score: progressMap[4]?['score'] ?? 0,
                        isLocked: !(progressMap[3]?['completed'] ?? false),
                        onTap: () {
                          if (progressMap[3]?['completed'] ?? false) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const CleanOceanGame(),
                              ),
                            ).then((_) {
                              setState(() {
                                _progressFuture = gameService
                                    .getAllGameProgress(GameService.heroGame);
                              });
                            });
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLevelCard({
    required BuildContext context,
    required int level,
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required bool isCompleted,
    required int score,
    required VoidCallback onTap,
    bool isLocked = false,
  }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: isLocked ? null : onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isLocked
                  ? [Colors.grey.shade300, Colors.grey.shade400]
                  : [color.withOpacity(0.7), color],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  size: 40,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                    if (isCompleted)
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.check_circle,
                              color: Colors.white,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'مكتملة - $score نقطة',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              if (isLocked)
                const Icon(
                  Icons.lock,
                  color: Colors.white,
                  size: 28,
                )
              else
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 20,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
