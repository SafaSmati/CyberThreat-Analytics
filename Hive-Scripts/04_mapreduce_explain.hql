-- CyberThreat Analytics
-- Query execution plan using MapReduce

USE cyberthreat;

-- Select MapReduce execution engine
SET hive.execution.engine=mr;

-- Display execution plan
EXPLAIN
SELECT
    attack_cat,
    COUNT(*) AS nombre_attaques
FROM unsw_train
WHERE label = 1
GROUP BY attack_cat;
