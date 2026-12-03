-- migrate:up
CREATE TABLE IF NOT EXISTS dim_team (
    team_id int PRIMARY KEY,
    team_name text NOT NULL,
    players int [] NOT NULL DEFAULT '{}'
);

-- migrate:down
DROP TABLE dim_team;
