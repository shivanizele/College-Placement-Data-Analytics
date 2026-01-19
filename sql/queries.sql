
CREATE TABLE placements (
    StudentID INT,
    Branch VARCHAR(50),
    Skill VARCHAR(50),
    Internship VARCHAR(10),
    Company VARCHAR(50),
    Package FLOAT
);

SELECT Branch, COUNT(*) AS PlacedStudents
FROM placements
WHERE Package > 0
GROUP BY Branch;

SELECT Skill, AVG(Package) AS AvgPackage
FROM placements
GROUP BY Skill;

SELECT Internship, AVG(Package) AS AvgPackage
FROM placements
GROUP BY Internship;
