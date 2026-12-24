# 👨‍💼 Employee Management System

## 📌 Project Overview

The **Employee Management System** is a web-based application developed using Java Spring Boot that helps organizations manage employee information efficiently.

The application allows users to perform CRUD (Create, Read, Update, Delete) operations on employee records. It provides an organized way to store, retrieve, update, and delete employee details through a user-friendly interface.

---

## 📸 Application Screenshots

### 1. Add Employee

![Add Employee](ProjectScreenShots/AddEmployee.png)

### 2. Employee Dashboard

![Employee Dashboard](ProjectScreenShots/EmployeeDashboard.png)

### 3. Update Employee

![Update Employee](ProjectScreenShots/UpdateEmployee.png)

### 4. Delete Employee

![Delete Employee](ProjectScreenShots/DeleteEmployee.png)

---

## 🚀 Features

- **Add Employee:** Register new employees with their details.
- **View Employees:** Display all employee records.
- **Update Employee:** Modify existing employee information.
- **Delete Employee:** Remove employee records from the database.
- **Employee Details:** Store employee name, email, salary, department, and designation.
- **Database Integration:** Persist employee information using MySQL.

---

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

---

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
├── ProjectScreenShots/
│   ├── AddEmployee.png
│   ├── DeleteEmployee.png
│   ├── EmployeeDashboard.png
│   └── UpdateEmployee.png
│
├── pom.xml
└── README.md
```

---

## 🗄️ Database Structure

**Database Name:** `employeedb`

### Employee Table

| Column | Data Type | Description |
|---|---|---|
| id | INT | Employee ID (Primary Key) |
| name | VARCHAR | Employee Name |
| email | VARCHAR | Employee Email |
| salary | DOUBLE | Employee Salary |
| department | VARCHAR | Employee Department |
| designation | VARCHAR | Employee Designation |

---

## ⚙️ Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/your-username/EmployeeManagement.git
```

### 2. Open the Project

1. Open Eclipse IDE.
