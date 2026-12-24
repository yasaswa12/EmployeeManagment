# 👨‍💼 Employee Management System

## 📌 Project Overview

The **Employee Management System** is a web-based application developed using Java Spring Boot that helps organizations manage employee information efficiently.

The application allows users to perform CRUD (Create, Read, Update, Delete) operations on employee records. It provides an organized way to store, retrieve, update, and delete employee details through a user-friendly interface.

## 🚀 Features

- **Add Employee:** Register new employees with their details.
- **View Employees:** Display all employee records.
- **Update Employee:** Modify existing employee information.
- **Delete Employee:** Remove employee records from the database.
- **Employee Details:** Store employee name, email, salary, department, and designation.
- **Database Integration:** Persist employee information using MySQL.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Java | Backend programming |
| Spring Boot | Application development |
| Spring MVC | Request handling and controller management |
| Spring JDBC | Database connectivity |
| JdbcTemplate | Executing SQL queries |
| MySQL | Relational database |
| HTML | Frontend structure |
| CSS | Styling |
| JSP / Thymeleaf | Dynamic web pages (as implemented) |
| Maven | Dependency management |
| Eclipse IDE | Development environment |

## 🏗️ Project Architecture

The application follows the MVC (Model-View-Controller) architecture.

```text
EmployeeManagement/
│
├── src/main/java/
│   └── com/employeemanagment/
│       │
│       ├── controller/
│       │   └── EmployeeController.java
│       │
│       ├── model/
│       │   └── Employee.java
│       │
│       ├── dao/
│       │   └── EmployeeDAO.java
│       │
│       └── EmployeeManagementApplication.java
│
├── src/main/resources/
│   ├── application.properties
│   └── templates/
│
├── pom.xml
└── README.md
```

## 🗄️ Database Structure

**Database Name:** employeedb

**Employee Table**

| Column | Data Type | Description |
|---|---|---|
| id | INT | Employee ID (Primary Key) |
| name | VARCHAR | Employee Name |
| email | VARCHAR | Employee Email |
| salary | DOUBLE | Employee Salary |
| department | VARCHAR | Employee Department |
| designation | VARCHAR | Employee Designation |

## ⚙️ Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/your-username/EmployeeManagement.git
```

### 2. Open the Project

- Open Eclipse IDE.
- Import the project as an Existing Maven Project.
- Wait for Maven dependencies to download.

### 3. Create MySQL Database

```sql
CREATE DATABASE employeedb;
```

Create the employee table:

```sql
CREATE TABLE employee (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    salary DOUBLE,
    department VARCHAR(100),
    designation VARCHAR(100)
);
```

### 4. Configure Database Connection

Update `application.properties`:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/employeedb
spring.datasource.username=root
spring.datasource.password=your_password

spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver
```

### 5. Run the Application

- Run the main Spring Boot application class.
- Ensure MySQL is running.
- Open your browser and access the application.

```text
http://localhost:8080/
```

## 📖 Concepts Implemented

- Spring Boot Application Configuration
- Spring MVC Architecture
- DispatcherServlet
- Dependency Injection
- Inversion of Control (IoC)
- Model-View-Controller (MVC)
- JdbcTemplate
- DAO Pattern
- SQL Queries
- CRUD Operations
- MySQL Database Connectivity
- Form Handling
- Exception Handling

## 🎯 Learning Outcomes

- Understanding Spring MVC request-response flow.
- Implementing CRUD operations using JdbcTemplate.
- Connecting Spring Boot applications with MySQL.
- Understanding Dependency Injection and IoC.
- Separating application logic using MVC architecture.
- Performing database operations using SQL queries.

## 👨‍💻 Developer

**Project:** Employee Management System  
**Language:** Java  
**Framework:** Spring Boot  
**Database:** MySQL  
**Architecture:** MVC  
**Build Tool:** Maven

---

⭐ If you find this project useful, consider giving it a star!
