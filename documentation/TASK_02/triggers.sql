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
