BEGIN;

INSERT INTO dim_team VALUES (1, 'Lakers');

DO $$
BEGIN
  BEGIN
    INSERT INTO dim_team VALUES (1, 'Celtics');
    RAISE EXCEPTION 'FAIL: duplicate team_id was accepted';
  EXCEPTION WHEN unique_violation THEN
    NULL;  -- expected, constraint works
  END;
END $$;

ROLLBACK;
