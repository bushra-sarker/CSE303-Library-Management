# Project Overview
## University Library Management System

**Course:** CSE303L – Database Management Systems  
**Institution:** Independent University, Bangladesh (IUB)  
**Section:** 5  
**Group:** 4  
**Project Status:** In Progress  
**Last Updated:** 7 November 2026

---

## 1. Introduction

The University Library Management System is a database management project developed as part of the CSE303 Database Management Systems course at Independent University, Bangladesh.

The project focuses on designing and implementing a relational database that supports the management of university library operations. It provides a structured way to organize information about library members, books, authors, publishers, borrowing activities, reservations, and fines.

The system uses MySQL to store and manage data while applying fundamental database concepts, including relational modelling, primary and foreign keys, SQL queries, integrity constraints, and database triggers.

## 2. Project Objectives

The main objectives of this project are to:

- Design a structured relational database for university library operations.
- Identify entities, attributes, and relationships required by the system.
- Establish primary keys and foreign keys to maintain data integrity.
- Implement SQL queries to retrieve and manage library information.
- Use database triggers to automate selected operations and enforce business rules.
- Demonstrate RAID 4 architecture and its parity-based data recovery mechanism.
- Apply database management concepts through practical implementation.

## 3. Project Scope

The database is designed to represent the core operations of a university library.

Its primary components include:

- **Member Management:** Maintaining information about registered library members.
- **Book Management:** Organizing information about library books.
- **Author Management:** Storing information about book authors.
- **Publisher Management:** Maintaining publisher information.
- **Borrowing Management:** Recording book issuance, due dates, and returns.
- **Reservation Management:** Managing book reservation records.
- **Fine Management:** Recording overdue fines and payment information.

## 4. Key Database Components

| Entity | Purpose |
|---|---|
| Member | Stores library member information. |
| Book | Stores information about library books. |
| Author | Maintains author records. |
| Publisher | Stores publisher information. |
| Borrowing | Records book borrowing transactions. |
| Reservation | Maintains book reservation records. |
| Fine | Stores fine and payment information. |

The final database structure may include additional supporting tables if required by the integrated design.

## 5. Implementation Features

### Relational Database Design
Tables are connected using primary keys and foreign keys to establish relationships and maintain referential integrity.

### SQL Queries
SQL queries are implemented to retrieve, filter, join, group, and summarize information across multiple tables.

### Database Triggers
Triggers automate selected database operations and enforce specific business rules, including checking book availability before inserting a borrowing record.

### Data Management
Sample records are used to test the database structure, queries, constraints, and triggers.

### RAID 4 Demonstration
The project includes a RAID 4 storage architecture demonstration involving data blocks, a dedicated parity disk, XOR-based parity calculation, and recovery from a single-disk failure.

## 6. Technologies and Tools

- **MySQL:** Relational database management system.
- **XAMPP:** Local development environment for running MySQL.
- **phpMyAdmin:** Graphical interface for database administration.
- **Visual Studio Code:** SQL script development and documentation.
- **Git:** Version control.
- **GitHub:** Collaborative source-code and documentation management.

## 7. Group Members and Responsibilities

| Group Member | Assigned Responsibilities |
|---|---|
| Bushra Sarker | Member, Borrowing, and Fine entities; assigned SQL queries; book availability trigger; RAID 4 structure and parity calculation. |
| Tahmid | Book and Author entities; assigned SQL queries; fine calculation and recalculation triggers; RAID 4 recovery calculation and verification. |
| Homaira | Publisher and Reservation entities; assigned SQL queries; reservation deletion log trigger; RAID 4 single-disk failure recovery explanation. |

## 8. Project Timeline and Progress

The project is divided into six major tasks. The timeline below records the current progress and will be updated as development continues.

| Task | Description | Current Status |
|---|---|---|
| Task 1 | Entity identification and database design | Update status |
| Task 2 | Table creation, SQL queries, and database triggers | In Progress |
| Task 3 | RAID 4 structure, parity calculation, and recovery | In Progress |
| Task 4 | To be updated | Not Started |
| Task 5 | To be updated | Not Started |
| Task 6 | To be updated | Not Started |

**Progress Legend:**
- Not Started – Work has not begun.
- In Progress – Work is currently underway.
- Completed – Work has been implemented and verified.
- Under Review – Work has been submitted for checking or revision.

### Important Project Milestones

| Date | Milestone |
|---|---|
| 10 October 2026 | First Meeting to divide work among the members |
| 16 October 2026 | Task 1 submitted in Google Doc Via Google Classroom |
| 6 November 2026 | GitHub repository and SQL file organization established. |
| 7 November 2026 | Initial project overview and progress-tracking structure documented. + Task 2 implementation my part |
| 8 November 2026 | Task 2 integration all sql quiries |
| 10 November 2026 | Task 3 RAID 4 implementation and verification. |
| 12 November 2026 | Task 2 & 3 submitted in Google Doc Via Google Classroom |
| To be updated | Completion of Tasks 4–6. |
| To be updated | Final database integration, testing, and submission. |

*Dates represent recorded milestones, not necessarily official course deadlines.*

## 9. Development and Collaboration Workflow

The project follows a collaborative development workflow:

1. Divide database entities, queries, and triggers among group members.
2. Agree on table structures, attributes, data types, primary keys, and foreign keys.
3. Develop and test assigned SQL scripts independently using local XAMPP and phpMyAdmin installations.
4. Save SQL scripts and share them through the group's repository.
5. Integrate individual database components into a unified database.
6. Test the integrated database, including its queries, triggers, and relationships.
7. Maintain project files and documentation using Git and GitHub.

## 10. Repository Organization

The repository is organized into the following directories:

- `database/schema/` – SQL table definitions.
- `database/queries/` – SQL queries.
- `database/triggers/` – SQL triggers.
- `database/backups/` – Database export files.
- `documentation/` – Project documentation and technical explanations.
- `screenshots/` – Evidence of implementation and testing.

## 11. Expected Outcome

The expected outcome is a functional relational database representing the core operations of a university library.

Through this project, the group aims to demonstrate practical understanding of relational database design, SQL implementation, integrity constraints, triggers, collaborative development, and RAID 4 data recovery concepts.

## 12. Conclusion

The University Library Management System provides a practical application of database management principles in an academic environment. By combining relational modelling, SQL operations, automated database rules, and storage-recovery concepts, the project demonstrates how structured database systems can support organized and reliable information management.
