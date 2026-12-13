-- CyberThreat Analytics
-- Database and external table creation
-- Dataset: UNSW-NB15

CREATE DATABASE IF NOT EXISTS cyberthreat;

USE cyberthreat;

CREATE EXTERNAL TABLE IF NOT EXISTS unsw_train (
    id INT, dur DOUBLE, proto STRING, service STRING, state STRING,
    spkts INT, dpkts INT, sbytes BIGINT, dbytes BIGINT, rate DOUBLE,
    sttl INT, dttl INT, sload DOUBLE, dload DOUBLE, sloss INT, dloss INT,
    sinpkt DOUBLE, dinpkt DOUBLE, sjit DOUBLE, djit DOUBLE,
    swin INT, stcpb BIGINT, dtcpb BIGINT, dwin INT,
    tcprtt DOUBLE, synack DOUBLE, ackdat DOUBLE, smean INT, dmean INT,
    trans_depth INT, response_body_len BIGINT, ct_srv_src INT,
    ct_state_ttl INT, ct_dst_ltm INT, ct_src_dport_ltm INT,
    ct_dst_sport_ltm INT, ct_dst_src_ltm INT, is_ftp_login INT,
    ct_ftp_cmd INT, ct_flw_http_mthd INT, ct_src_ltm INT, ct_srv_dst INT,
    is_sm_ips_ports INT, attack_cat STRING, label INT
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '/data/cyberthreat/train'
TBLPROPERTIES ('skip.header.line.count'='1');

SHOW TABLES;

-- Verify the number of records
SELECT COUNT(*) FROM unsw_train;
