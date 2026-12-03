-- migrate:up
CREATE OR REPLACE VIEW v_player_team AS
SELECT
    t.team_id,
    t.team_name,
    p.player_id,
    p.player_name,
    p.average_points
FROM dim_team AS t
LEFT JOIN dim_player AS p ON p.player_id = ANY(t.players);
-- SELECT
--   t.team_id,
--   t.team_name,
--   p.player_id,
--   p.player_name
-- FROM dim_team t
-- CROSS JOIN LATERAL unnest(t.players) AS u(player_id)
-- JOIN dim_player p ON p.player_id = u.player_id;

-- migrate:down
DROP VIEW v_player_team;
