/*
  # Create game progress tracking table

  1. New Tables
    - `game_progress`
      - `id` (uuid, primary key)
      - `user_id` (uuid, references user_profiles)
      - `game_id` (text, game identifier)
      - `level` (integer, current level)
      - `score` (integer, score for this level)
      - `completed` (boolean, level completion status)
      - `created_at` (timestamptz)
      - `updated_at` (timestamptz)

  2. Security
    - Enable RLS on `game_progress` table
    - Add policy for users to read their own progress
    - Add policy for users to insert their own progress
    - Add policy for users to update their own progress
*/

CREATE TABLE IF NOT EXISTS game_progress (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES user_profiles(id) ON DELETE CASCADE,
  game_id text NOT NULL,
  level integer NOT NULL,
  score integer DEFAULT 0,
  completed boolean DEFAULT false,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE game_progress ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can read own game progress"
  ON game_progress FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own game progress"
  ON game_progress FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own game progress"
  ON game_progress FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);