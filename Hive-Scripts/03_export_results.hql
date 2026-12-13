-- CyberThreat Analytics
-- Export analytical results for Power BI

USE cyberthreat;

-- Traffic distribution
INSERT OVERWRITE LOCAL DIRECTORY
'/home/hadoop/CyberThreat-Analytics/Exports/traffic_data'
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
SELECT
    'SAFA SMATI',
    CASE WHEN label = 0 THEN 'Normal' ELSE 'Attaque' END,
    COUNT(*),
    ROUND(COUNT(*) * 100.0 / 175341, 2)
FROM unsw_train
GROUP BY label;

-- Attacks by category
INSERT OVERWRITE LOCAL DIRECTORY
'/home/hadoop/CyberThreat-Analytics/Exports/categories_data'
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
SELECT 'SAFA SMATI', attack_cat, COUNT(*)
FROM unsw_train
WHERE label = 1
GROUP BY attack_cat;

-- Connections by protocol
INSERT OVERWRITE LOCAL DIRECTORY
'/home/hadoop/CyberThreat-Analytics/Exports/protocoles_data'
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
SELECT 'SAFA SMATI', proto, COUNT(*)
FROM unsw_train
GROUP BY proto
ORDER BY COUNT(*) DESC
LIMIT 10;

-- Attacks by service
INSERT OVERWRITE LOCAL DIRECTORY
'/home/hadoop/CyberThreat-Analytics/Exports/services_data'
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
SELECT 'SAFA SMATI', service, COUNT(*)
FROM unsw_train
WHERE label = 1
GROUP BY service
ORDER BY COUNT(*) DESC
LIMIT 10;

-- Attacks by connection state
INSERT OVERWRITE LOCAL DIRECTORY
'/home/hadoop/CyberThreat-Analytics/Exports/etats_data'
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
SELECT 'SAFA SMATI', attack_cat, state, COUNT(*)
FROM unsw_train
WHERE label = 1
GROUP BY attack_cat, state
ORDER BY COUNT(*) DESC
LIMIT 20;
