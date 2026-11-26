-- Team report Q7.2, credited to Johanne Rigaud.
USE ems_project;
SELECT COUNT(*) AS total_encounters,
 SUM(d.demographic_id IS NULL) AS invalid_demographic,
 SUM(i.incident_id IS NULL) AS invalid_incident,
 SUM(inj.injury_id IS NULL) AS invalid_injury,
 SUM(p.physiology_id IS NULL) AS invalid_physiology,
 SUM(t.transport_id IS NULL) AS invalid_transport
FROM EMS_Encounter e
LEFT JOIN Demographic d ON e.demographic_id=d.demographic_id
LEFT JOIN Incident i ON e.incident_id=i.incident_id
LEFT JOIN Injury inj ON e.injury_id=inj.injury_id
LEFT JOIN Physiology p ON e.physiology_id=p.physiology_id
LEFT JOIN Transport t ON e.transport_id=t.transport_id;
