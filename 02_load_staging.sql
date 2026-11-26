use ems_project;

-- Verify local file loading is enabled
SHOW VARIABLES LIKE 'local_infile';
-- Enable local file imports
-- Enable local_infile only in a trusted local environment if required.

-- Load trauma data from CSV into the staging table
LOAD DATA LOCAL INFILE 'ems_trauma_v1_clean.csv'
INTO TABLE stg_ems_trauma
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    deid_num,
    incident_year,
    age_cat,
    @female,
    race_ethnicity,
    @weekend,
    time_of_day,
    dispatch_complaint,
    @als,
    response_mode,
    incident_location_type,
    ruca_cat,
    injury_mech,
    injury_cause,
    @sbp90,
    @hr_sbp,
    @rr10,
    @rr29,
    @oxy90,
    @gcsm6,
    @gcst13,
    triage_red_criteria,
    @transport_from_scene,
    transport_mode,
    transport_dest_type,
    @ift,
    ift_dest_type,
    @d1,
    @d30,
    @d365
)

-- Convert blank values to NULL during data load
SET
    female = NULLIF(@female, ''),
    weekend = NULLIF(@weekend, ''),
    als = NULLIF(@als, ''),
    sbp90 = NULLIF(@sbp90, ''),
    hr_sbp = NULLIF(@hr_sbp, ''),
    rr10 = NULLIF(@rr10, ''),
    rr29 = NULLIF(@rr29, ''),
    oxy90 = NULLIF(@oxy90, ''),
    gcsm6 = NULLIF(@gcsm6, ''),
    gcst13 = NULLIF(@gcst13, ''),
    transport_from_scene = NULLIF(@transport_from_scene, ''),
    ift = NULLIF(@ift, ''),
    d1 = NULLIF(@d1, ''),
    d30 = NULLIF(@d30, ''),
    d365 = NULLIF(@d365, '');
    
    -- Verify records were loaded successfull
    select count(*) from stg_ems_trauma;