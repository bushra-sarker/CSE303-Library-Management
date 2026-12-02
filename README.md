# University Library Management System

## Project Information

| Category | Details |
|---|---|
| Course | CSE303 – Database Management Systems |
| Course Type | Core |
| Institution | Independent University, Bangladesh (IUB) |
| Section | 5 |
| Group | 4 |
| Semester | Summer 2026 |
| Project Status | Almost Done |

## Project Overview

This project focuses on designing and implementing a relational database for a University Library Management System.

The system manages library members, books, authors, publishers, borrowings, reservations, and fines. It applies database management concepts through relational database design, SQL implementation, database triggers, normalization, indexing, and RAID-based data recovery.

## Project Objectives

- Design a relational database for university library operations.
- Implement database tables, relationships, and integrity constraints.
- Develop SQL queries and database triggers.
- Apply database normalization techniques.
- Demonstrate RAID Level 4 data recovery.
- Explore indexing using B-Tree and B+ Tree structures.
- Develop a web application with user authentication and database connectivity.

## Group Members

| Member | Student ID | Assigned Responsibilities |
|---|---|---|
| Bushra Sarker | 2411837 | Member, Borrowing, Fine |
| Tahmid Alam | 2430835 | Book, Author |
| Homaira Taher | 2110574 | Publisher, Reservation |

## Database Components

The project includes:

- Entity-Relationship (ER) diagram and relational database schema.
- Seven main entities: Member, Book, Author, Publisher, Borrowing, Reservation, and Fine.
- Primary and foreign key constraints.
- SQL queries for data retrieval and analysis.
- Database triggers for book availability, fine calculation, and reservation deletion logging.
- Sample database records.
- RAID Level 4 structure, parity calculation, and data recovery.
- Database normalization (1NF, 2NF, and 3NF).
- B-Tree and B+ Tree indexing.
- User authentication and database connectivity with CRUD operations.

## Technologies and Tools

- **MySQL** – Relational database management system.
- **XAMPP** – Local development environment.
- **phpMyAdmin** – Database administration.
- **Visual Studio Code** – SQL development and documentation.
- **Git** – Version control.
- **GitHub** – Project repository and collaboration.

## Repository Structure

```text
CSE303-Library-Management/
│
├── README.md
│
├── documentation/
│   ├── Project_Overview.md
│   ├── Database_Design_TASK_01.pdf
│   ├── database_TASK_02/
│   └── RAID_Level_4_TASK_03.pdf
│
├── database/
│
└── .gitignore
```

*The repository structure will be updated as additional task files and implementation materials are organized.*

## How to Run the Database

1. Install XAMPP.
2. Start Apache and MySQL.
3. Open phpMyAdmin.
4. Create or select the `University_Library` database.
5. Import the SQL schema files in the correct dependency order.
6. Import sample data.
7. Execute the query and trigger scripts.
8. Verify the database using the provided SQL queries.

## Project Tasks

The project consists of six major tasks:

| Task | Description |
|---|---|
| Task 1 | Database Design and ER Diagram |
| Task 2 | Database Creation, SQL Queries, and Triggers |
| Task 3 | Scenario-Based Database Recovery (RAID Level 4) |
| Task 4 | Database Normalization (1NF, 2NF, 3NF) |
| Task 5 | Hashing and Indexing (B-Tree and B+ Tree) |
| Task 6 | User Authentication and Database Connectivity |

## Documentation

Detailed database design, SQL implementation, RAID Level 4 calculations, normalization, indexing, and other project materials are maintained in the `documentation/` folder.

Refer to **[Project Overview](documentation/Project_Overview.md)** for detailed project information, group responsibilities, implementation features, and progress tracking.

## Version Control and Collaboration

Git and GitHub are used for collaborative development, SQL script management, documentation, and project version control.

The repository is updated as individual tasks are completed and integrated.

---

**Course:** CSE303 – Database Management Systems  
**Institution:** Independent University, Bangladesh  
**Section:** 5 | **Group:** 4

*Academic Project – Summer 2026*
