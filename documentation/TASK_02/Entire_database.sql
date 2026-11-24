-- ========================================================
-- UNIVERSITY LIBRARY MANAGEMENT DATABASE SYSTEM
-- ========================================================

CREATE DATABASE IF NOT EXISTS University_Library;
USE University_Library;

-- ========================================================
-- SECTION 1: CREATE TABLES & TRIGGERS
-- ========================================================

-- 1. Publisher Table
CREATE TABLE Publisher (
  Publisher_ID INT PRIMARY KEY,
  Publisher_Name VARCHAR(100) NOT NULL,
  Address VARCHAR(200) DEFAULT NULL,
  Contact_Number VARCHAR(20) DEFAULT NULL,
  Website VARCHAR(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 2. Author Table
CREATE TABLE Author (
  Author_ID INT PRIMARY KEY,
  Full_Name VARCHAR(150) NOT NULL,
  Nationality VARCHAR(80) DEFAULT NULL,
  Date_of_Birth DATE DEFAULT NULL,
  Biography TEXT DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 3. Book Table
CREATE TABLE Book (
  Book_ID INT PRIMARY KEY,
  Title VARCHAR(200) NOT NULL,
  ISBN VARCHAR(20) NOT NULL UNIQUE,
  Publication_Year SMALLINT NOT NULL,
  Category VARCHAR(80),
  Edition VARCHAR(30),
  Availability_Status ENUM('Available', 'Borrowed', 'Reserved', 'Unavailable') NOT NULL DEFAULT 'Available',
  Publisher_ID INT NOT NULL,
  FOREIGN KEY (Publisher_ID) REFERENCES Publisher(Publisher_ID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 4. Member Table
CREATE TABLE Member (
  Member_ID INT PRIMARY KEY,
  Full_Name VARCHAR(100) NOT NULL,
  Email VARCHAR(100) NOT NULL UNIQUE,
  Phone_Number VARCHAR(20) DEFAULT NULL,
  Membership_Type ENUM('Faculty', 'Student') NOT NULL,
  Registration_Date DATE NOT NULL,
  Status ENUM('Active', 'Inactive', 'Suspended') NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 5. Borrowing Table
CREATE TABLE Borrowing (
  Borrowing_ID INT PRIMARY KEY,
  Issue_Date DATE NOT NULL,
  Due_Date DATE NOT NULL,
  Return_Date DATE DEFAULT NULL,
  Member_ID INT NOT NULL,
  Book_ID INT NOT NULL,
  FOREIGN KEY (Member_ID) REFERENCES Member(Member_ID),
  FOREIGN KEY (Book_ID) REFERENCES Book(Book_ID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 6. Fine Table
CREATE TABLE Fine (
  Fine_ID INT PRIMARY KEY,
  Borrowing_ID INT NOT NULL,
  Fine_Amount DECIMAL(8,2) NOT NULL DEFAULT 0.00,
  Payment_Date DATE DEFAULT NULL,
  Payment_Status ENUM('Paid', 'Unpaid') NOT NULL DEFAULT 'Unpaid',
  Overdue_Days INT NOT NULL DEFAULT 0,
  Daily_Fine_Rate DECIMAL(6,2) NOT NULL DEFAULT 0.00,
  FOREIGN KEY (Borrowing_ID) REFERENCES Borrowing(Borrowing_ID) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 7. Reservation Table
CREATE TABLE Reservation (
  Reservation_ID INT PRIMARY KEY,
  Member_ID INT NOT NULL,
  Book_ID INT NOT NULL,
  Reservation_Date DATE NOT NULL,
  Expiry_Date DATE NOT NULL,
  Reservation_Status ENUM('Waiting', 'Available', 'Cancelled', 'Expired') NOT NULL DEFAULT 'Waiting',
  FOREIGN KEY (Member_ID) REFERENCES Member(Member_ID),
  FOREIGN KEY (Book_ID) REFERENCES Book(Book_ID),
  CHECK (Expiry_Date >= Reservation_Date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 8. Reservation Log Table
CREATE TABLE Reservation_Log (
  Log_ID INT PRIMARY KEY,
  Reservation_ID INT DEFAULT NULL,
  Member_ID INT DEFAULT NULL,
  Book_ID INT DEFAULT NULL,
  Reservation_Date DATE DEFAULT NULL,
  Expiry_Date DATE DEFAULT NULL,
  Reservation_Status VARCHAR(20) DEFAULT NULL,
  Deleted_At DATETIME DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Database Triggers
-- --------------------------------------------------------

DELIMITER $$

CREATE TRIGGER `trg_check_book_availability` BEFORE INSERT ON `borrowing` FOR EACH ROW BEGIN
    DECLARE book_status VARCHAR(20);
    SELECT Availability_Status INTO book_status
    FROM Book
    WHERE Book_ID = NEW.Book_ID;
    IF book_status IS NULL OR book_status <> 'Available' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Borrowing denied: the book is not available.';
    END IF;
END$$

CREATE TRIGGER `trg_recalculate_fine_amount` BEFORE UPDATE ON `fine` FOR EACH ROW BEGIN
    SET NEW.Fine_Amount = NEW.Overdue_Days * NEW.Daily_Fine_Rate;
END$$

CREATE TRIGGER `trg_log_deleted_reservation` AFTER DELETE ON `reservation` FOR EACH ROW INSERT INTO Reservation_Log
    (Reservation_ID, Member_ID, Book_ID, Reservation_Date,
     Expiry_Date, Reservation_Status, Deleted_At)
VALUES
    (OLD.Reservation_ID, OLD.Member_ID, OLD.Book_ID, OLD.Reservation_Date,
     OLD.Expiry_Date, OLD.Reservation_Status, NOW())IST$$

DELIMITER ;


-- ========================================================
-- SECTION 2: DUMMY DATA INSERTION
-- ========================================================

-- Insert Publishers
INSERT INTO `publisher` (`Publisher_ID`, `Publisher_Name`, `Address`, `Contact_Number`, `Website`) VALUES
(1, 'Tech Publications', 'House 12, Road 5, Dhanmondi, Dhaka', '01711111111', 'www.techpub.com'),
(2, 'Academic Press', '45 Mirpur Road, Dhaka', '01822222222', 'www.academicpress.com'),
(3, 'Smart Learning', '23 Banani, Dhaka', '01933333333', 'www.smartlearning.com');

-- Insert Authors
INSERT INTO `author` (`Author_ID`, `Full_Name`, `Nationality`, `Date_of_Birth`, `Biography`) VALUES
(1, 'Abraham Silberschatz', 'American', '1952-01-01', 'Database author'),
(2, 'Raghu Ramakrishnan', 'American', '1950-01-01', 'Computer science author'),
(3, 'Elmasri Navathe', 'American', '1940-01-01', 'Database author');

-- Insert Books (Including IDs 1 through 7 referenced in borrowing/reservations)
INSERT INTO `book` (`Book_ID`, `Title`, `ISBN`, `Publication_Year`, `Category`, `Edition`, `Availability_Status`, `Publisher_ID`) VALUES
(1, 'Database Systems', '978-0131471490', 2022, 'Computer Science', '3rd', 'Available', 1),
(2, 'Data Structures', '978-0263384112', 2021, 'Computer Science', '2nd', 'Available', 2),
(3, 'Artificial Intelligence', '978-0136042594', 2023, 'Technology', '4th', 'Borrowed', 3),
(4, 'Computer Networks', '978-0123744852', 2020, 'Networking', '5th', 'Available', 1),
(5, 'Operating Systems', '978-0133591620', 2018, 'Computer Science', '10th', 'Available', 1),
(6, 'Machine Learning', '978-1449369415', 2024, 'Artificial Intelligence', '1st', 'Available', 2),
(7, 'Software Engineering', '978-0133943030', 2019, 'Software', '9th', 'Available', 3);

-- Insert Members
INSERT INTO `member` (`Member_ID`, `Full_Name`, `Email`, `Phone_Number`, `Membership_Type`, `Registration_Date`, `Status`) VALUES
(1, 'Omar Al-Farsi', 'omar.alfarsi@iub.edu.bd', '01711000001', 'Student', '2025-01-15', 'Active'),
(2, 'Sophie Gomez', 'sophie.gomez@iub.edu.bd', '01711000002', 'Student', '2025-02-10', 'Active'),
(3, 'Dante Al-Rashid', 'dante.alrashid@iub.edu.bd', '01711000003', 'Faculty', '2024-08-20', 'Active'),
(4, 'Elena Rossi', 'elena.rossi@iub.edu.bd', '01711000004', 'Student', '2025-03-05', 'Active'),
(5, 'Alex Volov', 'alex.volkov@iub.edu.bd', '01711000005', 'Faculty', '2023-11-12', 'Active'),
(6, 'Arsh Al-Mansour', 'arsh.almansour@iub.edu.bd', '01711000006', 'Student', '2025-06-01', 'Active'),
(7, 'Lloyd Frontera', 'lloyd.frontera@iub.edu.bd', '01711000007', 'Student', '2025-07-18', 'Inactive'),
(8, 'Eli King', 'eli.king@iub.edu.bd', '01711000008', 'Student', '2026-01-09', 'Suspended');

-- Insert Borrowing Records
INSERT INTO `borrowing` (`Borrowing_ID`, `Issue_Date`, `Due_Date`, `Return_Date`, `Member_ID`, `Book_ID`) VALUES
(1, '2026-09-01', '2026-09-15', '2026-09-14', 1, 1),
(2, '2026-09-03', '2026-09-17', '2026-09-24', 2, 2),
(3, '2026-09-10', '2026-09-24', '2026-10-04', 3, 3),
(4, '2026-09-15', '2026-09-29', '2026-10-02', 4, 4),
(5, '2026-10-01', '2026-10-15', NULL, 5, 5),
(6, '2026-10-05', '2026-10-19', '2026-10-21', 6, 6),
(7, '2026-10-10', '2026-10-24', NULL, 7, 7),
(8, '2026-10-20', '2026-11-03', NULL, 1, 2);

-- Insert Fines
INSERT INTO `fine` (`Fine_ID`, `Borrowing_ID`, `Fine_Amount`, `Payment_Date`, `Payment_Status`, `Overdue_Days`, `Daily_Fine_Rate`) VALUES
(1, 2, 70.00, '2026-09-25', 'Paid', 7, 10.00),
(2, 3, 100.00, '2026-10-05', 'Paid', 10, 10.00),
(3, 4, 30.00, NULL, 'Unpaid', 3, 10.00),
(4, 5, 210.00, NULL, 'Unpaid', 21, 10.00),
(5, 6, 20.00, '2026-10-22', 'Paid', 2, 10.00),
(6, 7, 120.00, NULL, 'Unpaid', 12, 10.00),
(7, 8, 20.00, NULL, 'Unpaid', 2, 10.00);

-- Insert Reservations
INSERT INTO `reservation` (`Reservation_ID`, `Member_ID`, `Book_ID`, `Reservation_Date`, `Expiry_Date`, `Reservation_Status`) VALUES
(1, 1, 1, '2025-06-01', '2025-06-08', 'Waiting'),
(2, 2, 2, '2025-06-02', '2025-06-09', 'Available'),
(3, 3, 3, '2025-06-03', '2025-06-10', 'Cancelled');

-- Insert Reservation Logs
INSERT INTO `reservation_log` (`Log_ID`, `Reservation_ID`, `Member_ID`, `Book_ID`, `Reservation_Date`, `Expiry_Date`, `Reservation_Status`, `Deleted_At`) VALUES
(1, 4, 4, 4, '2025-06-04', '2025-06-11', 'Expired', '2026-11-05 23:57:42'),
(2, 4, 4, 4, '2025-06-04', '2025-06-11', 'Expired', '2026-11-06 00:00:38');

COMMIT;