-- insert dim_team data
INSERT INTO dim_team (team_id, team_name, players) VALUES
(1, 'Lakers', ARRAY[1, 2]),
(2, 'Celtics', ARRAY[3, 4]);

-- insert dim_player data
INSERT INTO dim_player (player_id, player_name, average_points) VALUES
(1, 'LeBron James', 27.5),
(2, 'Anthony Davis', 26.8),
(3, 'Jayson Tatum', 24.9),
(4, 'Jaylen Brown', 23.1);
