-- CyberThreat Analytics
-- Exploratory analysis using HiveQL
-- Dataset: UNSW-NB15

USE cyberthreat;

-- Total records
SELECT COUNT(*) AS TOTAL_ENREGISTREMENTS
FROM unsw_train;

-- Normal traffic vs cyberattacks
SELECT
    CASE WHEN label = 0 THEN 'Trafic Normal'
         ELSE 'Cyberattaque' END AS TYPE_TRAFIC,
    COUNT(*) AS NOMBRE,
    ROUND(COUNT(*) * 100.0 / 175341, 2) AS POURCENTAGE
FROM unsw_train
GROUP BY label;

-- Attacks by category
SELECT
    attack_cat AS CATEGORIE_ATTAQUE,
    COUNT(*) AS NOMBRE_ATTAQUES
FROM unsw_train
WHERE label = 1
GROUP BY attack_cat
ORDER BY NOMBRE_ATTAQUES DESC;

-- Connections by protocol
SELECT
    proto AS PROTOCOLE,
    COUNT(*) AS NOMBRE_CONNEXIONS
FROM unsw_train
GROUP BY proto
ORDER BY NOMBRE_CONNEXIONS DESC
LIMIT 10;

-- Attacks by service
SELECT
    service AS SERVICE,
    COUNT(*) AS NOMBRE_ATTAQUES
FROM unsw_train
WHERE label = 1
GROUP BY service
ORDER BY NOMBRE_ATTAQUES DESC
LIMIT 10;

-- Attacks by category and connection state
SELECT
    attack_cat AS CATEGORIE_ATTAQUE,
    state AS ETAT_CONNEXION,
    COUNT(*) AS NOMBRE
FROM unsw_train
WHERE label = 1
GROUP BY attack_cat, state
ORDER BY NOMBRE DESC
LIMIT 20;
