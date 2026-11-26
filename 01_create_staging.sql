-- Create project database
CREATE DATABASE ems_project;

-- Set active database
USE ems_project;

-- Remove existing staging table for a clean reload
DROP TABLE IF EXISTS stg_ems_trauma;

-- Create staging table to store raw EMS trauma data
CREATE TABLE stg_ems_trauma (
    deid_num CHAR(6),

    incident_year CHAR(4),
    weekend TINYINT,
    time_of_day VARCHAR(20),

    age_cat VARCHAR(10),
    female TINYINT,
    race_ethnicity VARCHAR(100),

    dispatch_complaint VARCHAR(50),
    incident_location_type VARCHAR(50),
    ruca_cat VARCHAR(20),
    injury_mech VARCHAR(20),
    injury_cause VARCHAR(30),

    als TINYINT,
    response_mode VARCHAR(20),

    sbp90 TINYINT,
    hr_sbp TINYINT,
    rr10 TINYINT,
    rr29 TINYINT,
    oxy90 TINYINT,
    gcsm6 TINYINT,
    gcst13 TINYINT,

    triage_red_criteria VARCHAR(10),

    transport_from_scene TINYINT,
    transport_mode VARCHAR(20),
    transport_dest_type VARCHAR(30),

    ift TINYINT,
    ift_dest_type VARCHAR(30),

    d1 TINYINT,
    d30 TINYINT,
    d365 TINYINT
);
