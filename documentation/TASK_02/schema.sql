-- ==========================================
-- UNIVERSITY LIBRARY MANAGEMENT DATABASE SYSTEM
-- ==========================================
CREATE DATABASE IF NOT EXISTS University_Library;
USE University_Library;

-- ==========================================
-- 1. MEMBER TABLE
-- ==========================================
CREATE TABLE Member (
    Member_ID         INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name         VARCHAR(100) NOT NULL,
    Email             VARCHAR(100) NOT NULL UNIQUE,
    Phone_Number      VARCHAR(20),
    Membership_Type   ENUM('Faculty','Student') NOT NULL,
    Registration_Date DATE NOT NULL,
    Status            ENUM('Active','Inactive','Suspended') NOT NULL DEFAULT 'Active'
    
    CHECK (CHAR_LENGTH(TRIM(Full_Name)) > 0)
);

-- ==========================================
-- 2. BORROWING TABLE
-- ==========================================
CREATE TABLE Borrowing (
    Borrowing_ID INT AUTO_INCREMENT PRIMARY KEY,
    Issue_Date   DATE NOT NULL,
    Due_Date     DATE NOT NULL,
    Return_Date  DATE NULL,
    Member_ID    INT NOT NULL,
    Book_ID      INT NOT NULL,

    FOREIGN KEY (Member_ID) REFERENCES Member(Member_ID),
    FOREIGN KEY (Book_ID)   REFERENCES Book(Book_ID),
    CHECK (Due_Date >= Issue_Date),
    CHECK (Return_Date IS NULL OR Return_Date >= Issue_Date)
);


-- ==========================================
-- 3. FINE TABLE (WEAK ENTITY)
-- ==========================================
CREATE TABLE Fine (
    Fine_ID         INT AUTO_INCREMENT PRIMARY KEY,
    Borrowing_ID    INT NOT NULL,
    Fine_Amount     DECIMAL(8,2) NOT NULL DEFAULT 0.00,
    Payment_Date    DATE NULL,
    Payment_Status  ENUM('Paid','Unpaid') NOT NULL DEFAULT 'Unpaid',
    Overdue_Days    INT NOT NULL DEFAULT 0,
    Daily_Fine_Rate DECIMAL(6,2) NOT NULL DEFAULT 0.00,

    FOREIGN KEY (Borrowing_ID) REFERENCES Borrowing(Borrowing_ID)
    CHECK (Fine_Amount >= 0),
    CHECK (Overdue_Days >= 0),
    CHECK (Daily_Fine_Rate >= 0),
    CHECK (
        (Payment_Status = 'Paid' AND Payment_Date IS NOT NULL) 
        OR 
        (Payment_Status = 'Unpaid' AND Payment_Date IS NULL) )
    
);


-- ==========================================
-- SAMPLE DATA INSERTION
-- ==========================================

INSERT INTO Member (Full_Name, Email, Phone_Number, Membership_Type, Registration_Date, Status) VALUES
('Omar Al-Farsi','omar.alfarsi@iub.edu.bd','01711000001','Student','2025-01-15','Active'),
('Sophie Gomez','sophie.gomez@iub.edu.bd','01711000002','Student','2025-02-10','Active'),
('Dante Al-Rashid','dante.alrashid@iub.edu.bd','01711000003','Faculty','2024-08-20','Active'),
('Elena Rossi','elena.rossi@iub.edu.bd','01711000004','Student','2025-03-05','Active'),
('Alex Volov','alex.volov@iub.edu.bd','01711000005','Faculty','2023-11-12','Active'),
('Arsh Al-Mansour','arsh.almansour@iub.edu.bd','01711000006','Student','2025-06-01','Active'),
('Lloyd Frontera','lloyd.frontera@iub.edu.bd','01711000007','Student','2025-07-18','Inactive'),
('Eli King','eli.king@iub.edu.bd','01711000008','Student','2026-01-09','Suspended');

INSERT INTO Borrowing (Issue_Date, Due_Date, Return_Date, Member_ID, Book_ID) VALUES
('2026-09-01','2026-09-15','2026-09-14',1,1),
('2026-09-03','2026-09-17','2026-09-24',2,2),
('2026-09-10','2026-09-24','2026-10-04',3,3),
('2026-09-15','2026-09-29','2026-10-02',4,4),
('2026-10-01','2026-10-15',NULL,5,5),
('2026-10-05','2026-10-19','2026-10-21',6,6),
('2026-10-10','2026-10-24',NULL,7,7),
('2026-10-20','2026-11-03',NULL,1,2);

INSERT INTO Fine (Borrowing_ID, Fine_Amount, Payment_Date, Payment_Status, Overdue_Days, Daily_Fine_Rate) VALUES
(2,70.00,'2026-09-25','Paid',7,10.00),
(3,100.00,'2026-10-05','Paid',10,10.00),
(4,30.00,NULL,'Unpaid',3,10.00),
(5,210.00,NULL,'Unpaid',21,10.00),
(6,20.00,'2026-10-22','Paid',2,10.00),
(7,120.00,NULL,'Unpaid',12,10.00),
(8,20.00,NULL,'Unpaid',2,10.00);
