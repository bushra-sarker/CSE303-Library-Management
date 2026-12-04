# Project Overview
## University Library Management System

**Course:** CSE303 L – Database Management Systems  
**Institution:** Independent University, Bangladesh (IUB)  
**Section:** 5  
**Group:** 4  
**Project Status:** Completed  
**Semester:** Summer 2026  
**Last Updated:** 4 December 2026

---

## 1. Introduction

The University Library Management System is a database management project developed as part of the CSE303 Database Management Systems course at Independent University, Bangladesh.

The project focuses on designing and implementing a relational database that supports the management of university library operations. It provides a structured way to organize information about library members, books, authors, publishers, borrowing activities, reservations, and fines.

The system uses MySQL to store and manage data while applying fundamental database concepts, including relational modelling, primary and foreign keys, SQL queries, integrity constraints, database triggers, normalization, indexing, and database recovery mechanisms.

In addition to the database implementation, the project includes a PHP-based web application independently developed by one group member for user authentication and book record management.

The project was completed through six major tasks, covering database design, SQL implementation, RAID 4 architecture, normalization, indexing, and web application development. The final project report was submitted, and the project viva was completed on 3 December 2026.

## 2. Project Objectives

The main objectives of this project were to:

- Design a structured relational database for university library operations.
- Identify entities, attributes, domains, candidate keys, and primary keys.
- Develop an Entity-Relationship (ER) diagram representing database relationships.
- Establish primary keys and foreign keys to maintain data integrity.
- Implement SQL queries to retrieve and manage library information.
- Use database triggers to automate selected operations and enforce business rules.
- Demonstrate RAID 4 architecture and its parity-based data recovery mechanism.
- Apply database normalization techniques up to Third Normal Form (3NF).
- Explore B-Tree and B+ Tree indexing techniques.
- Develop a library management web application with user authentication and database connectivity.

## 3. Project Scope

The database was designed to represent the core operations of a university library.

Its primary components include:

- **Member Management:** Maintaining information about registered library members, including students and faculty members.
- **Book Management:** Organizing information about library books, including ISBN, publication year, category, edition, and availability status.
- **Author Management:** Storing information about book authors.
- **Publisher Management:** Maintaining publisher information.
- **Borrowing Management:** Recording book issuance, due dates, return dates, and borrowing transactions.
- **Reservation Management:** Managing book reservations, expiry dates, and reservation statuses.
- **Fine Management:** Recording overdue fines, payment dates, and payment statuses.

The project also includes a separate web application component demonstrating user authentication and CRUD operations for library book records.

## 4. Key Database Components

The database consists of seven main entities.

| Entity | Purpose |
|---|---|
| Member | Stores library member information, membership type, registration date, and status. |
| Book | Stores book details, including title, ISBN, publication year, category, edition, and availability. |
| Author | Maintains author records, including name, nationality, date of birth, and biography. |
| Publisher | Stores publisher information, including name, address, contact number, and website. |
| Borrowing | Records borrowing transactions, issue dates, due dates, and return dates. |
| Reservation | Maintains reservation records, including reservation date, expiry date, and status. |
| Fine | Stores fine amounts, payment dates, payment statuses, and overdue information. |

The database establishes relationships between these entities using primary keys and foreign keys. Additional supporting tables, such as Reservation_Log, are included where required by the implementation.

## 5. Implementation Features

### Relational Database Design

The project includes entity identification, attribute domains, candidate keys, primary keys, and a detailed ER diagram.

The relational database was designed using appropriate relationships, cardinalities, participation constraints, and integrity constraints.

### SQL Queries

Ten SQL queries were implemented to retrieve and analyze library information.

These include:

- Displaying member and book information.
- Finding members whose names contain "Md.".
- Retrieving borrowing records with member and book details.
- Finding books published after the average publication year.
- Calculating the total number of books published by each publisher.
- Identifying publishers with an average publication year greater than 2018.
- Retrieving reservation information.
- Identifying books that have not yet been returned.
- Calculating total fine amounts paid by members.

### Database Triggers

Four database triggers were implemented to automate selected operations and enforce business rules:

- **Book Availability:** Checking book availability before inserting a borrowing record.
- **Fine Calculation:** Recalculating fine amounts using overdue days and the daily fine rate.
- **Fine Updates:** Automatically updating fine amounts when overdue days or daily fine rates change.
- **Reservation Deletion Log:** Recording deleted reservation information along with the deletion date and time.

### Sample Data Management

Sample records were inserted into the database to test table structures, relationships, SQL queries, and trigger operations.

### RAID 4 Demonstration

The project includes a RAID Level 4 storage architecture demonstration involving:

- Six data disks (D1–D6) and one dedicated parity disk (P).
- Block-level striping using 4-bit data blocks.
- XOR-based parity calculation.
- Recovery of a failed Borrowing Data block (D5).
- Verification of the recovered data against its original value.
- Explanation of RAID 4 single-disk fault tolerance.

The calculated parity block is **0101**, and the recovered D5 value is **0011**.

### Database Normalization

The project applies normalization techniques to an unnormalized sample table from the University Library Database System.

The process involves:

- First Normal Form (1NF).
- Second Normal Form (2NF).
- Third Normal Form (3NF).

The resulting tables are presented at each normalization stage.

### Hashing and Indexing

The project explores indexing using B-Tree and B+ Tree structures.

The implementation uses the Book table with Book_ID as the index key and a specified insertion sequence of 13 book records.

The task includes:

- Constructing a B-Tree with a maximum of three keys per node.
- Constructing a B+ Tree while maintaining balanced nodes.
- Demonstrating a B-Tree search for Book_ID = 112.
- Demonstrating a B+ Tree search for Book_ID = 105.

### User Authentication and Database Connectivity

A PHP and MySQL-based University Library Management Web Application was independently developed by **Bushra Sarker** as Task 6.

The completed application includes:

- **User Registration:** Creating accounts using a username, email, and password.
- **User Login:** Secure authentication using either username or email and password.
- **Session Management:** Restricting access to the book management interface to authenticated users.
- **Book Management:** Providing a dedicated interface for managing book records.
- **CRUD Operations:**
  - **Create:** Adding new book records.
  - **Read:** Displaying existing book records, including publisher information.
  - **Update:** Editing existing book information.
  - **Delete:** Removing book records from the database.
- **Database Connectivity:** Connecting the PHP application to the MySQL `University_Library` database to store user accounts and book information persistently.

The application uses MySQLi Object-Oriented connectivity and prepared statements for database operations. Passwords are hashed using PHP's password hashing functionality.

Unlike the earlier database tasks, Task 6 was implemented independently by Bushra Sarker rather than divided among the group members.

## 6. Technologies and Tools

- **MySQL:** Relational database management system.
- **PHP:** Backend development for the web application.
- **HTML and CSS:** Web application structure and styling.
- **MySQLi (Object-Oriented):** PHP–MySQL database connectivity.
- **XAMPP:** Local development environment, including Apache and MySQL.
- **phpMyAdmin:** Graphical interface for database administration.
- **Visual Studio Code:** SQL script development, PHP development, and documentation.
- **Git:** Version control.
- **GitHub:** Collaborative source-code and documentation management.
- **draw.io:** Entity-Relationship diagram development.

## 7. Group Members and Responsibilities

| Group Member | Assigned Responsibilities |
|---|---|
| **Bushra Sarker** | **Task 1:** Member, Borrowing, and Fine entities; assigned SQL queries; book availability trigger; RAID 4 structure and parity calculation. **Task 4:** Unnormalized Form (UNF) and First Normal Form (1NF). **Task 5:** B-Tree construction. **Task 6:** Independently developed the PHP-based web application, including user registration, login, session management, database connectivity, and book CRUD operations. |
| **Tahmid Alam** | **Task 1:** Book and Author entities; assigned SQL queries; fine calculation and recalculation triggers; RAID 4 recovery calculation and verification. **Task 4:** Second Normal Form (2NF). **Task 5:** B-Tree search for Book_ID 112 and B+ Tree search for Book_ID 105. |
| **Homaira Taher** | **Task 1:** Publisher and Reservation entities; assigned SQL queries; reservation deletion log trigger; RAID 4 single-disk failure recovery explanation. **Task 4:** Third Normal Form (3NF). **Task 5:** B+ Tree construction, including internal and leaf nodes. |

**Individual Contribution Note:** Task 6 was undertaken and developed independently by Bushra Sarker. The implementation covered the complete web application workflow, from user authentication to book record management.

## 8. Project Timeline and Final Progress

The project was divided into six major tasks, all of which were completed and submitted as part of the course project.

| Task | Description | Final Status |
|---|---|---|
| Task 1 | Entity identification and database design | Completed |
| Task 2 | Table creation, SQL queries, and database triggers | Completed |
| Task 3 | RAID 4 structure, parity calculation, and recovery | Completed |
| Task 4 | Database Normalization (1NF, 2NF, 3NF) | Completed |
| Task 5 | Hashing and Indexing (B-Tree and B+ Tree) | Completed |
| Task 6 | User Authentication and Database Connectivity | Completed – Independently Implemented |

<text-placeholder />

### Important Project Milestones

| Date | Milestone |
|---|---|
| 10 October 2026 | First meeting to divide work among group members. |
| 16 October 2026 | Task 1 submitted through Google Classroom. |
| 6 November 2026 | GitHub repository and SQL file organization established. |
| 7 November 2026 | Initial project overview and progress-tracking structure documented; Task 2 implementation (assigned work). |
| 8 November 2026 | Task 2 SQL query integration. |
| 10 November 2026 | Task 3 RAID 4 implementation and verification. |
| 12 November 2026 | Tasks 2 and 3 submitted through Google Classroom. |
| 22 November 2026 | Task 4 Database Normalization work begins. |
| 24 November 2026 | Task 5 Hashing and Indexing. |
| 26 November 2026 | Planned submission of Tasks 4 and 5 through Google Classroom. |
| 1–2 December 2026 | Task 6 web application development, including user authentication, database connectivity, and book CRUD functionality. |
| 2 December 2026 | Task 6 implementation independently completed; final testing and evidence preparation. |
| 2 December 2026 | Project overview and documentation updated. |
| 3 December 2026 | Final project report submitted. |
| 3 December 2026 | Project viva completed. |

*Dates represent recorded milestones and planned activities, not necessarily official course deadlines.*

## 9. Development and Collaboration Workflow

The project followed a collaborative development workflow:

1. Divide database entities, queries, triggers, and assigned tasks among group members.
2. Identify database entities, attributes, domains, data types, candidate keys, and primary keys.
3. Develop the ER diagram and establish the relational database structure.
4. Create and test assigned SQL scripts using MySQL, XAMPP, and phpMyAdmin.
5. Integrate individual database components into a unified database.
6. Test the integrated database, including its queries, triggers, and relationships.
7. Complete normalization, indexing, and database recovery demonstrations.
8. Independently develop the Task 6 web application, including authentication and CRUD functionality.
9. Maintain project files and documentation using Git and GitHub.
10. Finalize project documentation, verify deliverables, submit the final report, and complete the project viva.

## 10. Final Project Outcome

The University Library Management System was successfully completed, demonstrating the practical application of database management principles through a combination of relational database design, SQL implementation, database automation, storage recovery concepts, normalization, indexing, and web application development.

The completed project demonstrates practical understanding of:

- Relational database design and ER modelling.
- SQL implementation and database triggers.
- Primary keys, foreign keys, and integrity constraints.
- RAID 4 parity calculation and data recovery.
- Database normalization up to 3NF.
- B-Tree and B+ Tree indexing.
- User authentication and CRUD operations.
- Database connectivity and collaborative development.

The project also provided an opportunity to apply theoretical DBMS concepts to practical implementation while working collaboratively on a semester-long academic project.

## 11. Conclusion

The University Library Management System provided a comprehensive practical application of the database management principles covered in CSE303 L.

Across six tasks, the project progressed from relational database design and SQL implementation to database triggers, RAID 4 recovery, normalization, indexing, and web application development.

The completion of Task 6 extended the project beyond database design and SQL implementation by demonstrating how a relational database can be integrated into a functional PHP-based web application. Its independent development by Bushra Sarker represented an additional individual contribution to the group's overall project.

The final report was submitted, and the project viva was completed on 3 December 2026, marking the successful completion of the semester-long project.

**Project Status: Completed. Alhamdulillah.**
