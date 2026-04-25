-- =====================================
-- AADHAAR DATABASE 
-- =====================================

CREATE DATABASE IF NOT EXISTS AadhaarDB;
USE AadhaarDB;

-- =====================================
-- 1. MAIN CITIZEN TABLE (SURROGATE KEY)
-- =====================================
CREATE TABLE CITIZEN (
    AadhaarID CHAR(12) PRIMARY KEY,  -- Surrogate Key (12-digit UID)
    FullName VARCHAR(100),
    DOB DATE,
    Gender ENUM('M','F','O'),
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================
-- 2. ADDRESS TABLE (NORMALIZED - 3NF)
-- =====================================
CREATE TABLE ADDRESS (
    AddressID INT PRIMARY KEY AUTO_INCREMENT,
    AadhaarID CHAR(12),
    HouseNo VARCHAR(50),
    Street VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50),
    Pincode VARCHAR(10),

    FOREIGN KEY (AadhaarID) REFERENCES CITIZEN(AadhaarID)
);

-- =====================================
-- 3. CONTACT TABLE (SEPARATE ENTITY)
-- =====================================
CREATE TABLE CONTACT (
    ContactID INT PRIMARY KEY AUTO_INCREMENT,
    AadhaarID CHAR(12),
    Phone VARCHAR(15),
    Email VARCHAR(100),

    FOREIGN KEY (AadhaarID) REFERENCES CITIZEN(AadhaarID)
);

-- =====================================
-- 4. BIOMETRIC TABLE (SIMULATION)
-- =====================================
-- In real Aadhaar: stored in specialized systems
CREATE TABLE BIOMETRIC (
    BiometricID INT PRIMARY KEY AUTO_INCREMENT,
    AadhaarID CHAR(12),
    FingerprintHash VARCHAR(255),
    IrisHash VARCHAR(255),
    LastUpdated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (AadhaarID) REFERENCES CITIZEN(AadhaarID)
);

-- =====================================
-- 5. SAMPLE DATA
-- =====================================
INSERT INTO CITIZEN VALUES
('123456789012', 'Aryaman Kumar', '2002-04-02', 'M', NOW()),
('987654321098', 'Rahul Sharma', '1998-08-15', 'M', NOW());

INSERT INTO ADDRESS (AadhaarID, HouseNo, Street, City, State, Pincode)
VALUES
('123456789012', '101', 'MG Road', 'Mumbai', 'Maharashtra', '400001'),
('987654321098', '22B', 'Park Street', 'Delhi', 'Delhi', '110001');

INSERT INTO CONTACT (AadhaarID, Phone, Email)
VALUES
('123456789012', '9999999999', 'aryaman@email.com'),
('987654321098', '8888888888', 'rahul@email.com');

INSERT INTO BIOMETRIC (AadhaarID, FingerprintHash, IrisHash)
VALUES
('123456789012', 'fp_hash_abc123', 'iris_hash_xyz789'),
('987654321098', 'fp_hash_def456', 'iris_hash_pqr456');

-- =====================================
-- 6. SAMPLE QUERIES
-- =====================================

-- Get full citizen profile
SELECT 
    C.AadhaarID,
    C.FullName,
    C.DOB,
    A.City,
    A.State,
    CT.Phone,
    CT.Email
FROM CITIZEN C
JOIN ADDRESS A ON C.AadhaarID = A.AadhaarID
JOIN CONTACT CT ON C.AadhaarID = CT.AadhaarID;

-- Update contact (demonstrates normalization)
UPDATE CONTACT
SET Phone = '7777777777'
WHERE AadhaarID = '123456789012';

-- Get biometric info
SELECT AadhaarID, FingerprintHash, IrisHash
FROM BIOMETRIC;

