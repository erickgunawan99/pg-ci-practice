-- migrate:up
CREATE TABLE IF NOT EXISTS dim_player (
    player_id int PRIMARY KEY,
    player_name text NOT NULL,
    average_points numeric NOT NULL DEFAULT 0.0
);

-- migrate:down
DROP TABLE dim_player;
