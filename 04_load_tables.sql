USE ems_project;

-- Confirm target tables are empty before running this script.
USE ems_project;

-- Load Demographic
INSERT INTO Demographic (
    age_cat,
    race_ethnicity,
    female
)
SELECT DISTINCT
    age_cat,
    race_ethnicity,
    female
FROM stg_ems_trauma;

-- Load Incident
INSERT INTO Incident (
    dispatch_complaint,
    incident_location_type,
    ruca_cat
)
SELECT DISTINCT
    dispatch_complaint,
    incident_location_type,
    ruca_cat
FROM stg_ems_trauma;

-- Load Injury
INSERT INTO Injury (
    injury_mech,
    injury_cause
)
SELECT DISTINCT
    injury_mech,
    injury_cause
FROM stg_ems_trauma;

-- Load Physiology
INSERT INTO Physiology (
    sbp90,
    hr_sbp,
    rr10,
    rr29,
    oxy90,
    gcsm6,
    gcst13,
    triage_red_criteria
)
SELECT DISTINCT
    sbp90,
    hr_sbp,
    rr10,
    rr29,
    oxy90,
    gcsm6,
    gcst13,
    triage_red_criteria
FROM stg_ems_trauma;

-- Load Transport
INSERT INTO Transport (
    transport_from_scene,
    transport_mode,
    transport_dest_type,
    ift,
    ift_dest_type
)
SELECT DISTINCT
    transport_from_scene,
    transport_mode,
    transport_dest_type,
    ift,
    ift_dest_type
FROM stg_ems_trauma;

-- Load EMS_Encounter
INSERT INTO EMS_Encounter (
    deid_num,
    incident_year,
    weekend,
    time_of_day,
    als,
    response_mode,
    d1,
    d30,
    d365,
    demographic_id,
    incident_id,
    injury_id,
    physiology_id,
    transport_id
)
SELECT
    s.deid_num,
    s.incident_year,
    s.weekend,
    s.time_of_day,
    s.als,
    s.response_mode,
    s.d1,
    s.d30,
    s.d365,
    d.demographic_id,
    i.incident_id,
    inj.injury_id,
    p.physiology_id,
    t.transport_id
FROM stg_ems_trauma s

JOIN Demographic d
    ON s.age_cat <=> d.age_cat
   AND s.race_ethnicity <=> d.race_ethnicity
   AND s.female <=> d.female

JOIN Incident i
    ON s.dispatch_complaint <=> i.dispatch_complaint
   AND s.incident_location_type <=> i.incident_location_type
   AND s.ruca_cat <=> i.ruca_cat

JOIN Injury inj
    ON s.injury_mech <=> inj.injury_mech
   AND s.injury_cause <=> inj.injury_cause

JOIN Physiology p
    ON s.sbp90 <=> p.sbp90
   AND s.hr_sbp <=> p.hr_sbp
   AND s.rr10 <=> p.rr10
   AND s.rr29 <=> p.rr29
   AND s.oxy90 <=> p.oxy90
   AND s.gcsm6 <=> p.gcsm6
   AND s.gcst13 <=> p.gcst13
   AND s.triage_red_criteria <=> p.triage_red_criteria

JOIN Transport t
    ON s.transport_from_scene <=> t.transport_from_scene
   AND s.transport_mode <=> t.transport_mode
   AND s.transport_dest_type <=> t.transport_dest_type
   AND s.ift <=> t.ift
   AND s.ift_dest_type <=> t.ift_dest_type;

-- Verification: encounter count should equal 851740.
SELECT COUNT(*) AS loaded_encounters FROM EMS_Encounter;
SELECT COUNT(*) AS staging_encounters FROM stg_ems_trauma;

SELECT 'Demographic' AS table_name, COUNT(*) AS total_rows FROM Demographic
UNION ALL
SELECT 'Incident', COUNT(*) FROM Incident
UNION ALL
SELECT 'Injury', COUNT(*) FROM Injury
UNION ALL
SELECT 'Physiology', COUNT(*) FROM Physiology
UNION ALL
SELECT 'Transport', COUNT(*) FROM Transport
UNION ALL
SELECT 'EMS_Encounter', COUNT(*) FROM EMS_Encounter;
