-- tests/test_summary.sql
-- 1. grain: must be zero rows
SELECT 
  team_id, 
  player_id 
FROM v_player_team
GROUP BY 1, 2 HAVING count(*) > 1;

-- 2. known answer: both diffs must be empty
WITH expected(team_id, team_name, player_id, player_name, average_points) AS (
  VALUES (1, 'Lakers', 1, 'LeBron James', 27.5),
         (1, 'Lakers', 2, 'Anthony Davis', 26.8),
         (2, 'Celtics', 3, 'Jayson Tatum', 24.9),
         (2, 'Celtics', 4, 'Jaylen Brown', 23.1)
)

SELECT * FROM expected
EXCEPT
SELECT * FROM v_player_team
UNION ALL
(
  SELECT * FROM v_player_team 
  EXCEPT 
  SELECT * FROM expected
);