USE ems_project;

-- Remove existing target tables to allow a clean rebuild
DROP TABLE IF EXISTS EMS_Encounter;
DROP TABLE IF EXISTS Transport;
DROP TABLE IF EXISTS Physiology;
DROP TABLE IF EXISTS Injury;
DROP TABLE IF EXISTS Incident;
DROP TABLE IF EXISTS Demographic;

-- Create demographic dimension table
CREATE TABLE Demographic (
    demographic_id INT AUTO_INCREMENT PRIMARY KEY,
    age_cat VARCHAR(10),
    race_ethnicity VARCHAR(100),
    female TINYINT
);

-- Create incident dimension table
CREATE TABLE Incident (
    incident_id INT AUTO_INCREMENT PRIMARY KEY,
    dispatch_complaint VARCHAR(50),
    incident_location_type VARCHAR(50),
    ruca_cat VARCHAR(20)
);

-- Create injury dimension table
CREATE TABLE Injury (
    injury_id INT AUTO_INCREMENT PRIMARY KEY,
    injury_mech VARCHAR(20),
    injury_cause VARCHAR(30)
);

-- Create physiology dimension table
CREATE TABLE Physiology (
    physiology_id INT AUTO_INCREMENT PRIMARY KEY,
    sbp90 TINYINT,
    hr_sbp TINYINT,
    rr10 TINYINT,
    rr29 TINYINT,
    oxy90 TINYINT,
    gcsm6 TINYINT,
    gcst13 TINYINT,
    triage_red_criteria VARCHAR(10)
);

-- Create transport dimension table
CREATE TABLE Transport (
    transport_id INT AUTO_INCREMENT PRIMARY KEY,
    transport_from_scene TINYINT,
    transport_mode VARCHAR(20),
    transport_dest_type VARCHAR(30),
    ift TINYINT,
    ift_dest_type VARCHAR(30)
);

-- Create fact table with foreign key relationships to all dimensions
CREATE TABLE EMS_Encounter (
    deid_num CHAR(6) PRIMARY KEY,
    incident_year CHAR(4),
    weekend TINYINT,
    time_of_day VARCHAR(20),
    als TINYINT,
    response_mode VARCHAR(20),
    d1 TINYINT,
    d30 TINYINT,
    d365 TINYINT,

    demographic_id INT,
    incident_id INT,
    injury_id INT,
    physiology_id INT,
    transport_id INT,

    CONSTRAINT fk_demographic
        FOREIGN KEY (demographic_id)
        REFERENCES Demographic(demographic_id),

    CONSTRAINT fk_incident
        FOREIGN KEY (incident_id)
        REFERENCES Incident(incident_id),

    CONSTRAINT fk_injury
        FOREIGN KEY (injury_id)
        REFERENCES Injury(injury_id),

    CONSTRAINT fk_physiology
        FOREIGN KEY (physiology_id)
        REFERENCES Physiology(physiology_id),

    CONSTRAINT fk_transport
        FOREIGN KEY (transport_id)
        REFERENCES Transport(transport_id)
);

-- Verify target tables were created successfully
SHOW TABLES;