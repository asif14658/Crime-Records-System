
-- 1. PoliceStations Table
CREATE TABLE PoliceStations (
    StationID INT PRIMARY KEY,
    Name VARCHAR(100),
    City VARCHAR(50)
);
INSERT INTO PoliceStations VALUES
(1, 'Central Station', 'Mumbai'),
(2, 'Bandra Station', 'Mumbai'),
(3, 'MG Road Station', 'Pune');

-- 2. Criminals Table
CREATE TABLE Criminals (
    CriminalID INT PRIMARY KEY,
    Name VARCHAR(100),
    ArrestStatus VARCHAR(20)
);
INSERT INTO Criminals VALUES
(1, 'Rahul Sharma', 'Arrested'),
(2, 'Imran Khan', 'Not Arrested'),
(3, 'Ravi Rao', 'Arrested');

-- 3. Cases Table
CREATE TABLE Cases (
    CaseID INT PRIMARY KEY,
    CrimeType VARCHAR(100),
    CrimeDate DATE
);
INSERT INTO Cases VALUES
(1, 'Theft', '2023-07-10'),
(2, 'Assault', '2024-02-14'),
(3, 'Robbery', '2025-01-01');

-- 4. Victims Table
CREATE TABLE Victims (
    VictimID INT PRIMARY KEY,
    Name VARCHAR(100),
    Address TEXT
);
INSERT INTO Victims VALUES
(1, 'Sita Rani', 'Bandra East, Mumbai'),
(2, 'Ravi Kapoor', 'Pune City'),
(3, 'Anjali Mehta', 'Thane West');

-- 5. FIRs Table
CREATE TABLE FIRs (
    FIRID INT PRIMARY KEY,
    CaseID INT,
    FIRDate DATE
);
INSERT INTO FIRs VALUES
(1, 1, '2023-07-11'),
(2, 2, '2024-02-15'),
(3, 3, '2025-01-02');

-- 6. Officers Table
CREATE TABLE Officers (
    OfficerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Rank VARCHAR(50)
);
INSERT INTO Officers VALUES
(1, 'Ajay Verma', 'Inspector'),
(2, 'Neha Iyer', 'Sub-Inspector'),
(3, 'Rajesh Malhotra', 'Constable');

-- 7. CaseAssignments Table
CREATE TABLE CaseAssignments (
    CaseID INT,
    OfficerID INT,
    AssignmentDate DATE
);
INSERT INTO CaseAssignments VALUES
(1, 1, '2023-07-16'),
(2, 2, '2024-02-21'),
(3, 3, '2025-01-06');

-- 8. CourtDetails Table
CREATE TABLE CourtDetails (
    CaseID INT PRIMARY KEY,
    HearingDate DATE,
    Verdict VARCHAR(100)
);
INSERT INTO CourtDetails VALUES
(1, '2023-08-20', 'Guilty'),
(2, '2024-03-15', 'Pending'),
(3, '2025-02-10', 'Acquitted');
