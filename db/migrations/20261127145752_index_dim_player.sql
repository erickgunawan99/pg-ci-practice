-- migrate:up
CREATE UNIQUE INDEX idx_player_id 
ON dim_player (player_id);

-- migrate:down
DROP INDEX idx_player_id;

