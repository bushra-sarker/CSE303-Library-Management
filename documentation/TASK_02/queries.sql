-- a. Show member name, membership type, and phone number for all library members. 
SELECT Full_Name AS Member_Name, Membership_Type, Phone_Number
FROM Member;

-- c. Find members whose names contain “Md.” and show their email addresses. 
SELECT Full_Name AS Member_Name, Email
FROM Member
WHERE Full_Name LIKE '%Md.%';

-- d. Show borrowing ID, member name, book title, and issue date for all borrowing records. 
SELECT BR.Borrowing_ID, M.Full_Name AS Member_Name, B.Title AS Book_Title, BR.Issue_Date
FROM Borrowing BR
JOIN Member M ON BR.Member_ID = M.Member_ID
JOIN Book B ON BR.Book_ID = B.Book_ID;

-- i. Display member name and due date for all books that have not yet been returned. 
SELECT M.Full_Name AS Member_Name, BR.Due_Date
FROM Borrowing BR
JOIN Member M ON BR.Member_ID = M.Member_ID
WHERE BR.Return_Date IS NULL;

-- j. Find the total fine amount paid by each member. 
SELECT M.Member_ID, M.Full_Name AS Member_Name, SUM(F.Fine_Amount) AS Total_Fine_Paid
FROM Member M
JOIN Borrowing BR ON M.Member_ID = BR.Member_ID
JOIN Fine F ON BR.Borrowing_ID = F.Borrowing_ID
WHERE F.Payment_Status = 'Paid'
GROUP BY M.Member_ID, M.Full_Name;
