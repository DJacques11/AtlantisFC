-- Task 1: Create the club dataset
CREATE SCHEMA IF NOT EXISTS atlanticfc_club;

SELECT COUNT(*) AS table_count
FROM atlanticfc_club.INFORMATION_SCHEMA.TABLES;

-- Task 2: Create the injuries table
CREATE OR REPLACE TABLE atlanticfc_club.injuries (
    injury_id INT64 NOT NULL,
    player_id INT64 NOT NULL,
    injury_date DATE NOT NULL,
    diagnosis STRING NOT NULL,
    days_out INT64 NOT NULL
);

SELECT column_name, data_type, is_nullable
FROM atlanticfc_club.INFORMATION_SCHEMA.COLUMNS
WHERE table_name = 'injuries'
ORDER BY ordinal_position;

-- Task 3: Copy the squad from the export
CREATE OR REPLACE TABLE atlanticfc_club.players AS
SELECT player_id, name, position, nationality, contract_end
FROM atlanticfc.squad_import;

SELECT *
FROM atlanticfc_club.players
ORDER BY player_id;

-- Task 4: Add a column for the body part
ALTER TABLE atlanticfc_club.injuries
ADD COLUMN body_part STRING;

SELECT column_name, data_type, is_nullable
FROM atlanticfc_club.INFORMATION_SCHEMA.COLUMNS
WHERE table_name = 'injuries'
ORDER BY ordinal_position;

-- Task 5: Partition and cluster the contracts
CREATE OR REPLACE TABLE atlanticfc_club.contracts
PARTITION BY contract_end
CLUSTER BY position
AS SELECT player_id, name, position, contract_end
FROM atlanticfc_club.players;

SELECT column_name, is_partitioning_column, clustering_ordinal_position
FROM atlanticfc_club.INFORMATION_SCHEMA.COLUMNS
WHERE table_name = 'contracts'
ORDER BY ordinal_position;

-- Task 6: Declare the primary key of the players
CREATE OR REPLACE TABLE atlanticfc_club.players (
    player_id INT64 NOT NULL,
    name STRING NOT NULL,
    position STRING NOT NULL,
    nationality STRING NOT NULL,
    contract_end DATE NOT NULL,
    -- player_id identifies each player: declare it as the key of the table, not checked by BigQuery
    PRIMARY KEY (player_id) NOT ENFORCED
)
AS SELECT player_id, name, position, nationality, contract_end
FROM atlanticfc_club.players;

SELECT constraint_name, constraint_type, enforced
FROM atlanticfc_club.INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE table_name = 'players';

-- Task 7: Load the injuries with their keys
CREATE OR REPLACE TABLE atlanticfc_club.injuries (
    injury_id INT64 NOT NULL,
    player_id INT64 NOT NULL,
    injury_date DATE NOT NULL,
    diagnosis STRING NOT NULL,
    days_out INT64 NOT NULL,
    body_part STRING,
    PRIMARY KEY (injury_id) NOT ENFORCED,
    FOREIGN KEY (player_id) REFERENCES atlanticfc_club.players(player_id) NOT ENFORCED
)
AS SELECT * FROM UNNEST([
    STRUCT(1 AS injury_id, 3 AS player_id, DATE '2024-09-14' AS injury_date, 'Hamstring strain' AS diagnosis, 21 AS days_out, 'Thigh' AS body_part),
    STRUCT(2, 8, DATE '2024-10-26', 'Ankle sprain', 14, 'Ankle'),
    STRUCT(3, 6, DATE '2024-12-07', 'Knee ligament tear', 60, 'Knee'),
    STRUCT(4, 1, DATE '2025-01-18', 'Calf strain', 10, 'Calf'),
    STRUCT(5, 11, DATE '2025-03-01', 'Concussion', 7, 'Head'),
    STRUCT(6, 3, DATE '2025-04-12', 'Hamstring strain', 28, 'Thigh')
]);

SELECT table_name, constraint_name, constraint_type
FROM atlanticfc_club.INFORMATION_SCHEMA.TABLE_CONSTRAINTS
ORDER BY table_name, constraint_name;







