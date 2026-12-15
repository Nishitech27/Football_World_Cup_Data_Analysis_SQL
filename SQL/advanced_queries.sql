-- ==========================================================
-- SQL Project - Football World Cup Data Analysis
-- Day 4 - Advanced SQL Analysis
-- ==========================================================

-- ----------------------------------------------------------
-- Query 1: Top Teams by Total Goals
-- ----------------------------------------------------------

WITH team_goals AS
(
    SELECT
        home_team_id AS team_id,
        home_score AS goals
    FROM matches

    UNION ALL

    SELECT
        away_team_id,
        away_score
    FROM matches
)

SELECT
    t.team_name,
    SUM(goals) AS total_goals
FROM team_goals tg
JOIN teams t
ON tg.team_id = t.team_id
GROUP BY t.team_name
ORDER BY total_goals DESC
LIMIT 5;

-- ----------------------------------------------------------
-- Query 2: Team Ranking by Goal Difference
-- ----------------------------------------------------------

WITH goal_difference AS
(
    SELECT
        team_name,
        SUM(goals_for) goals_for,
        SUM(goals_against) goals_against,
        SUM(goals_for-goals_against) goal_difference
    FROM
    (
        SELECT
            t.team_name,
            m.home_score goals_for,
            m.away_score goals_against
        FROM matches m
        JOIN teams t
        ON m.home_team_id=t.team_id

        UNION ALL

        SELECT
            t.team_name,
            m.away_score,
            m.home_score
        FROM matches m
        JOIN teams t
        ON m.away_team_id=t.team_id
    ) x
    GROUP BY team_name
)

SELECT
    team_name,
    goal_difference,
    RANK() OVER(ORDER BY goal_difference DESC) AS team_rank
FROM goal_difference;

-- ----------------------------------------------------------
-- Query 3: Date-wise Goals and Running Total Goals
-- ----------------------------------------------------------

SELECT
    player_name,
    club_team,
    market_value_eur,
    DENSE_RANK() OVER(ORDER BY market_value_eur DESC) AS market_value_rank
FROM squads_and_players;

WITH ranked_players AS
(
SELECT
    player_name,
    position,
    market_value_eur,
    ROW_NUMBER() OVER
    (
        PARTITION BY position
        ORDER BY market_value_eur DESC
    ) rn
FROM squads_and_players
)

SELECT *
FROM ranked_players
WHERE rn=1;

SELECT
    date,
    SUM(home_score+away_score) daily_goals,
    SUM(SUM(home_score+away_score))
    OVER
    (
        ORDER BY date
    ) running_total_goals
FROM matches
GROUP BY date
ORDER BY date;

-- ----------------------------------------------------------
-- Query 4: Players with their Position and their Market Value
-- ----------------------------------------------------------

WITH ranked_players AS
(
SELECT
    player_name,
    position,
    market_value_eur,
    ROW_NUMBER() OVER
    (
        PARTITION BY position
        ORDER BY market_value_eur DESC
    ) rn
FROM squads_and_players
)

SELECT
    player_name,
    position,
    market_value_eur
FROM ranked_players
WHERE rn<=3;

-- ----------------------------------------------------------
-- Query 5: Confederation and their Average Squad Value 
-- ----------------------------------------------------------

WITH squad_value AS
(
SELECT
    team_id,
    SUM(market_value_eur) squad_value
FROM squads_and_players
GROUP BY team_id
)

SELECT
    t.confederation,
    ROUND(AVG(sv.squad_value),0) average_squad_value
FROM squad_value sv
JOIN teams t
ON sv.team_id=t.team_id
GROUP BY t.confederation
ORDER BY average_squad_value DESC;

-- ----------------------------------------------------------
-- Query 6: Teams with their Average Possession and Ranking
-- ----------------------------------------------------------

SELECT
    t.team_name,
    ROUND(AVG(possession_pct),2) average_possession,
    RANK() OVER
    (
        ORDER BY AVG(possession_pct) DESC
    ) possession_rank
FROM match_team_stats mts
JOIN teams t
ON mts.team_id=t.team_id
GROUP BY t.team_name;

-- ----------------------------------------------------------
-- Query 7: Player Names and their Starting Total Minutes
-- ----------------------------------------------------------

WITH player_minutes AS
(
SELECT
    player_id,
    SUM(minutes_played) total_minutes
FROM match_lineups
GROUP BY player_id
)

SELECT
    s.player_name,
    pm.total_minutes
FROM player_minutes pm
JOIN squads_and_players s
ON pm.player_id=s.player_id
ORDER BY total_minutes DESC
LIMIT 10;

-- ----------------------------------------------------------
-- Query 8: Teams with their Shooting Accuracy
-- ----------------------------------------------------------

SELECT
    t.team_name,
    ROUND(
        AVG(
            shots_on_target*100.0/NULLIF(total_shots,0)
        ),2
    ) shot_accuracy
FROM match_team_stats mts
JOIN teams t
ON mts.team_id=t.team_id
GROUP BY t.team_name
ORDER BY shot_accuracy DESC;

-- ----------------------------------------------------------
-- Query 9: TOTAL
-- ----------------------------------------------------------

SELECT
    (SELECT COUNT(*) FROM teams) AS total_teams,
    (SELECT COUNT(*) FROM squads_and_players) AS total_players,
    (SELECT COUNT(*) FROM matches) AS total_matches,
    (SELECT SUM(home_score + away_score) FROM matches) AS total_goals,
    (SELECT COUNT(*) FROM venues) AS total_venues;

-- ----------------------------------------------------------
-- Query 9: Statistics
-- ----------------------------------------------------------

SELECT
ROUND(AVG(home_score+away_score),2) avg_goals_per_match,
MAX(home_score+away_score) highest_scoring_match,
MIN(home_score+away_score) lowest_scoring_match,
SUM(home_score+away_score) total_goals
FROM matches;