import '../main.dart';

class GameService {
  static const String heroGame = 'environment_hero';

  Future<void> saveGameProgress({
    required String gameId,
    required int level,
    required int score,
    required bool completed,
  }) async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return;

    try {
      final existing = await supabase
          .from('game_progress')
          .select()
          .eq('user_id', userId)
          .eq('game_id', gameId)
          .eq('level', level)
          .maybeSingle();

      if (existing != null) {
        await supabase
            .from('game_progress')
            .update({
              'score': score,
              'completed': completed,
              'updated_at': DateTime.now().toIso8601String(),
            })
            .eq('id', existing['id']);
      } else {
        await supabase.from('game_progress').insert({
          'user_id': userId,
          'game_id': gameId,
          'level': level,
          'score': score,
          'completed': completed,
        });
      }

      if (completed) {
        await _updateUserStats(userId, score);
      }
    } catch (e) {
      print('Error saving game progress: $e');
    }
  }

  Future<Map<String, dynamic>?> getGameProgress(String gameId, int level) async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return null;

    try {
      return await supabase
          .from('game_progress')
          .select()
          .eq('user_id', userId)
          .eq('game_id', gameId)
          .eq('level', level)
          .maybeSingle();
    } catch (e) {
      print('Error getting game progress: $e');
      return null;
    }
  }

  Future<List<Map<String, dynamic>>> getAllGameProgress(String gameId) async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return [];

    try {
      return await supabase
          .from('game_progress')
          .select()
          .eq('user_id', userId)
          .eq('game_id', gameId)
          .order('level', ascending: true);
    } catch (e) {
      print('Error getting all game progress: $e');
      return [];
    }
  }

  Future<void> _updateUserStats(String userId, int score) async {
    try {
      final profile = await supabase
          .from('user_profiles')
          .select('total_points, games_completed')
          .eq('id', userId)
          .maybeSingle();

      if (profile != null) {
        await supabase
            .from('user_profiles')
            .update({
              'total_points': (profile['total_points'] ?? 0) + score,
              'games_completed': (profile['games_completed'] ?? 0) + 1,
              'updated_at': DateTime.now().toIso8601String(),
            })
            .eq('id', userId);
      }
    } catch (e) {
      print('Error updating user stats: $e');
    }
  }
}
