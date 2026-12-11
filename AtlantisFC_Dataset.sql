-- ============================================================
-- AtlanticFC: starting data for BigQuery
-- M05 / D04 - Data Definition & Access
--
-- How to use: paste this whole script into a BigQuery query tab
-- and click Run. It creates the dataset `atlanticfc` and one
-- table, squad_import: the 14 players of the first team, as the
-- league registration system exports them.
-- You can run it again at any time. It rebuilds the table.
--
-- The script uses CREATE TABLE AS SELECT only (no INSERT), so it
-- also works in the BigQuery sandbox. The exercises themselves
-- use INSERT and UPDATE, which need billing enabled.
-- ============================================================

CREATE SCHEMA IF NOT EXISTS atlanticfc;

-- 14 players of the first team, season 2024-2025
CREATE OR REPLACE TABLE atlanticfc.squad_import AS
SELECT *
FROM UNNEST(ARRAY<STRUCT<
  player_id INT64,
  name STRING,
  position STRING,
  jersey_number INT64,
  nationality STRING,
  date_of_birth DATE,
  contract_start DATE,
  contract_end DATE,
  registration_batch STRING
>>[
  (1, 'Marcus Silva', 'Forward', 9, 'Brazilian', DATE '1995-03-15', DATE '2022-07-01', DATE '2026-06-30', 'LEAGUE-2024-07'),
  (2, 'James Robertson', 'Midfielder', 8, 'Scottish', DATE '1998-06-22', DATE '2023-01-15', DATE '2027-01-14', 'LEAGUE-2024-07'),
  (3, 'Lucas Hoffmann', 'Defender', 4, 'German', DATE '1997-11-08', DATE '2021-08-01', DATE '2025-07-31', 'LEAGUE-2024-07'),
  (4, 'David Mensah', 'Forward', 11, 'Ghanaian', DATE '2000-02-19', DATE '2023-07-01', DATE '2026-06-30', 'LEAGUE-2024-07'),
  (5, 'Alessandro Romani', 'Goalkeeper', 1, 'Italian', DATE '1993-09-27', DATE '2020-07-01', DATE '2025-06-30', 'LEAGUE-2024-07'),
  (6, 'Pierre Dubois', 'Midfielder', 6, 'French', DATE '1999-05-14', DATE '2022-07-01', DATE '2026-06-30', 'LEAGUE-2024-07'),
  (7, 'Carlos Navarro', 'Defender', 3, 'Spanish', DATE '1996-12-03', DATE '2023-07-01', DATE '2027-06-30', 'LEAGUE-2024-07'),
  (8, 'Andre Santos', 'Forward', 7, 'Portuguese', DATE '2001-04-11', DATE '2024-01-01', DATE '2028-12-31', 'LEAGUE-2024-07'),
  (9, 'Thomas Andersen', 'Midfielder', 10, 'Danish', DATE '1994-08-25', DATE '2021-07-01', DATE '2025-06-30', 'LEAGUE-2024-07'),
  (10, 'Viktor Petrov', 'Defender', 5, 'Bulgarian', DATE '1997-01-30', DATE '2022-07-01', DATE '2026-06-30', 'LEAGUE-2024-07'),
  (11, 'Miguel Torres', 'Defender', 2, 'Spanish', DATE '1999-07-18', DATE '2024-07-01', DATE '2028-06-30', 'LEAGUE-2024-07'),
  (12, 'Kenji Tanaka', 'Midfielder', 14, 'Japanese', DATE '2000-09-12', DATE '2023-08-01', DATE '2027-07-31', 'LEAGUE-2024-07'),
  (13, "Liam O'Brien", 'Forward', 17, 'Irish', DATE '1998-11-03', DATE '2024-01-15', DATE '2027-01-14', 'LEAGUE-2024-07'),
  (14, 'Omar Benali', 'Defender', 15, 'Moroccan', DATE '2001-03-28', DATE '2024-07-01', DATE '2028-06-30', 'LEAGUE-2024-07')
]);

-- Check: 14 players
SELECT COUNT(*) AS players
FROM atlanticfc.squad_import;
