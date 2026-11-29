-- a. Automatically check book availability before inserting a borrowing record 
DELIMITER $$

CREATE TRIGGER trg_check_book_availability
BEFORE INSERT ON Borrowing
FOR EACH ROW
BEGIN
    DECLARE book_status VARCHAR(20);
    SELECT Availability_Status INTO book_status
    FROM Book
    WHERE Book_ID = NEW.Book_ID;
    IF book_status IS NULL OR book_status <> 'Available' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Borrowing denied: the book is not available.';
    END IF;
END$$

DELIMITER ;

Sample INSERT: expected to see: Successful INSERT
INSERT INTO Borrowing  (Issue_Date, Due_Date, Return_Date, Member_ID, Book_ID)
VALUES ('2026-11-28', '2026-12-12', NULL, 1, 1);

Sample INSERT: expected to see: Rejected INSERT 
INSERT INTO Borrowing  (Issue_Date, Due_Date, Return_Date, Member_ID, Book_ID)
VALUES ('2026-11-28', '2026-12-12', NULL, 1, 3);

-- b. Recalculate the fine amount before updating a fine record.

DELIMITER $$

CREATE TRIGGER trg_recalculate_fine_before_update
BEFORE UPDATE ON Fine
FOR EACH ROW
BEGIN
    SET NEW.Fine_Amount = NEW.Overdue_Days * NEW.Daily_Fine_Rate;
END$$

DELIMITER ;

-- c. Automatically update Fine_Amount whenever Overdue_Days or Daily_Fine_Rate is modified.
DELIMITER $$

CREATE TRIGGER trg_update_fine_on_days_or_rate_change
BEFORE UPDATE ON Fine
FOR EACH ROW
BEGIN
    IF NEW.Overdue_Days <> OLD.Overdue_Days
       OR NEW.Daily_Fine_Rate <> OLD.Daily_Fine_Rate THEN
        SET NEW.Fine_Amount =
            NEW.Overdue_Days * NEW.Daily_Fine_Rate;

    END IF;
END$$

DELIMITER ;

-- d.  Store deleted reservation information in Reservation_Log
DELIMITER $$

CREATE TRIGGER trg_reservation_delete_log
AFTER DELETE ON Reservation
FOR EACH ROW
BEGIN
    INSERT INTO Reservation_Log
        (Reservation_ID, Member_ID, Book_ID, Reservation_Date, Expiry_Date, Reservation_Status, Deleted_At)
    VALUES
        (OLD.Reservation_ID, OLD.Member_ID, OLD.Book_ID, OLD.Reservation_Date, OLD.Expiry_Date, OLD.Reservation_Status, NOW());
END$$

DELIMITER ;
