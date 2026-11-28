# Assignment-5---DDL-Commands-Constraints
https://drive.google.com/drive/u/0/folders/17ohOPntx1k_3_Kv1pkC2ZEymeVf1aHLC

## 📌 Project Overview
This project demonstrates the implementation of **Data Definition Language (DDL) Commands** and **SQL Constraints** in MySQL. The assignment focuses on creating and managing database objects while maintaining data integrity using constraints.

---

## 🎯 Objectives
- Understand DDL commands in SQL.
- Create and modify database tables.
- Apply constraints to enforce data integrity.
- Manage database schema efficiently.
- Practice real-world database design concepts.

---

## 🛠️ Technologies Used
- MySQL
- SQL
- MySQL Workbench

---

## 📚 DDL Commands Covered

### CREATE
Used to create databases and tables.

### ALTER
Used to modify existing table structures.

### DROP
Used to permanently remove database objects.

### TRUNCATE
Used to delete all records from a table while keeping its structure.

### RENAME
Used to change the name of a table or column.

---

## 🔒 Constraints Implemented

### PRIMARY KEY
Ensures each record is uniquely identified.

### FOREIGN KEY
Maintains relationships between tables.

### NOT NULL
Prevents null values in specified columns.

### UNIQUE
Ensures unique values within a column.

### CHECK
Validates data based on specified conditions.

### DEFAULT
Assigns a default value when no value is provided.

---

## 📂 Database Structure

### Departments Table
| Column Name | Data Type | Constraint |
|------------|-----------|------------|
| Department_ID | INT | PRIMARY KEY |
| Department_Name | VARCHAR(50) | NOT NULL, UNIQUE |

### Employees Table
| Column Name | Data Type | Constraint |
|------------|-----------|------------|
| Employee_ID | INT | PRIMARY KEY |
| Employee_Name | VARCHAR(50) | NOT NULL |
| Gender | CHAR(1) | CHECK |
| Age | INT | CHECK |
| Date_of_Joining | DATE | NOT NULL |
| Designation | VARCHAR(50) | - |
| Department_ID | INT | FOREIGN KEY |
| City | VARCHAR(50) | DEFAULT |
| Salary | DECIMAL(10,2) | CHECK |

---

## 🚀 Operations Performed

- Created a database named **CompanyDB**
- Created **Departments** and **Employees** tables
- Applied constraints for data validation
- Inserted sample records
- Added new columns using ALTER
- Modified column data types
- Renamed columns
- Dropped columns
- Truncated table records
- Dropped tables and database

---

## 📖 Learning Outcomes

- Gained practical experience with DDL commands.
- Learned how constraints improve data integrity.
- Understood database schema modification techniques.
- Implemented table relationships using foreign keys.
- Explored database management best practices.

---

## ✅ Conclusion

This assignment provides a strong foundation in database design and management using SQL. By implementing DDL commands and constraints, data integrity, consistency, and reliability are effectively maintained within a relational database system.

---
