#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

cd "$(dirname "$0")" || exit 1

$PSQL "BEGIN" -v ON_ERROR_STOP=1 \
  -c "CREATE TEMP TABLE import_games (
        year INT, round VARCHAR, winner VARCHAR, opponent VARCHAR,
        winner_goals INT, opponent_goals INT
      )" \
  -c "\copy import_games FROM 'games.csv' WITH (FORMAT csv, HEADER true)" \
  -c "INSERT INTO teams (name)
      SELECT winner FROM import_games
      UNION
      SELECT opponent FROM import_games
      ON CONFLICT (name) DO NOTHING" \
  -c "INSERT INTO games (year, round, winner_id, opponent_id, winner_goals, opponent_goals)
      SELECT i.year, i.round, w.team_id, o.team_id, i.winner_goals, i.opponent_goals
      FROM import_games AS i
      JOIN teams AS w ON w.name = i.winner
      JOIN teams AS o ON o.name = i.opponent
      WHERE NOT EXISTS (
        SELECT 1 FROM games AS g
        WHERE g.year = i.year AND g.round = i.round
          AND g.winner_id = w.team_id AND g.opponent_id = o.team_id
      )" \
  -c "COMMIT"
