
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>EmployeeHub | Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

<style>
* {
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

body {
    margin: 0;
    background: #f8f7f1;
    color: #354b4b;
}

/* Navbar */
.navbar-custom {
    background: linear-gradient(110deg, #126b70, #20999a);
    padding: 19px 6%;
    color: white;
    box-shadow: 0 5px 18px rgba(18,107,112,.16);
}

.brand {
    display: flex;
    align-items: center;
    gap: 13px;
}

.brand-icon {
    width: 47px;
    height: 47px;
    background: #f28c55;
    color: white;
    border-radius: 13px;
    display: grid;
    place-items: center;
    font-size: 23px;
}

.brand h1 {
    font-size: 22px;
    font-weight: 700;
    margin: 0;
}

.brand p {
    font-size: 12px;
    color: #e0f5f1;
    margin: 4px 0 0;
}

.add-btn {
    background: #f28c55;
    color: white;
    padding: 11px 19px;
    border-radius: 8px;
    font-size: 13px;
    font-weight: 700;
    text-decoration: none;
    transition: .25s;
}

.add-btn:hover {
    background: #e77940;
    color: white;
    transform: translateY(-2px);
}

/* Main */
.container-main {
    width: 89%;
    max-width: 1300px;
    margin: 38px auto;
}

.page-heading {
    margin-bottom: 25px;
}

.page-heading h2 {
    color: #176b70;
    font-size: 27px;
    font-weight: 750;
    margin-bottom: 7px;
}

.page-heading p {
    color: #82918c;
    font-size: 14px;
}

/* Summary Cards */
.stats-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 21px;
    margin-bottom: 29px;
}

.stat-card {
    padding: 23px;
    border-radius: 15px;
    transition: .25s;
    border: 1px solid transparent;
}

.stat-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 10px 22px rgba(53,75,75,.09);
}

.stat-card:nth-child(1) {
    background: #dff1ec;
    border-color: #c7e6dd;
}

.stat-card:nth-child(2) {
    background: #fce9dd;
    border-color: #f5d7c5;
}

.stat-card:nth-child(3) {
    background: #fff2ce;
    border-color: #f2e4b8;
}

.stat-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.stat-label {
    color: #657a75;
    font-size: 13px;
    font-weight: 650;
}

.stat-icon {
    width: 43px;
    height: 43px;
    border-radius: 12px;
    display: grid;
    place-items: center;
    font-size: 21px;
}

.stat-card:nth-child(1) .stat-icon {
    background: #b9dfd3;
    color: #14776e;
}

.stat-card:nth-child(2) .stat-icon {
    background: #f7cbb3;
    color: #bd643d;
}

.stat-card:nth-child(3) .stat-icon {
    background: #f0dda0;
    color: #92701e;
}

.stat-value {
    color: #285b58;
    font-size: 30px;
    font-weight: 750;
    margin-top: 14px;
}

/* Employee Table Card */
.table-card {
    background: white;
    border: 1px solid #e9e9df;
    border-radius: 15px;
    padding: 25px;
    box-shadow: 0 5px 20px rgba(53,75,75,.045);
}

.table-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 10px;
    margin-bottom: 22px;
}

.table-heading h3 {
    font-size: 18px;
    color: #176b70;
    font-weight: 700;
    margin: 0;
}

.table-heading span {
    color: #91a09a;
    font-size: 12px;
}

.table-responsive {
    overflow-x: auto;
}

table {
    width: 100%;
    min-width: 850px;
    border-collapse: collapse;
}

thead {
    background: #e5f2ee;
}

th {
    padding: 15px 13px;
    color: #39736c;
    font-size: 11px;
    text-align: left;
    text-transform: uppercase;
    letter-spacing: .4px;
}

td {
    padding: 16px 13px;
    border-bottom: 1px solid #edf0eb;
    font-size: 13px;
    color: #5e706b;
}

tbody tr:hover {
    background: #f8fcfa;
}

tbody tr:last-child td {
    border-bottom: none;
}

.employee-id {
    color: #167d83;
    font-weight: 700;
}

.salary {
    color: #19836c;
    font-weight: 700;
}

/* Actions */
.action-links {
    display: flex;
    gap: 8px;
}

.edit-btn, .delete-btn {
    text-decoration: none;
    padding: 7px 12px;
    border-radius: 6px;
    font-size: 12px;
    font-weight: 650;
    transition: .2s;
}

.edit-btn {
    color: #167d83;
    background: #e0f2ef;
}

.edit-btn:hover {
    background: #167d83;
    color: white;
}

.delete-btn {
    color: #d9684d;
    background: #fff0e8;
}

.delete-btn:hover {
    background: #e77958;
    color: white;
}

.empty-message {
    text-align: center;
    padding: 40px !important;
    color: #98a59f;
}

.footer {
    text-align: center;
    padding: 25px;
    color: #98a49e;
    font-size: 12px;
}

/* Responsive */
@media(max-width: 800px) {
    .stats-grid {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media(max-width: 576px) {
    .navbar-custom {
        padding: 18px 5%;
    }

    .container-main {
        width: 94%;
        margin: 25px auto;
    }

    .stats-grid {
        grid-template-columns: 1fr;
    }

    .table-card {
        padding: 15px;
    }

    .add-btn {
        width: 100%;
        text-align: center;
    }
}
</style>
</head>

<body>

<nav class="navbar-custom">
    <div class="d-flex justify-content-between align-items-center flex-wrap gap-3">

        <div class="brand">
            <div class="brand-icon">
                <i class="bi bi-people-fill"></i>
            </div>
            <div>
                <h1>EmployeeHub</h1>
                <p>Employee Management System</p>
            </div>
        </div>

        <a href="addEmployeeForm" class="add-btn">
            <i class="bi bi-plus-lg me-2"></i>Add Employee
        </a>

    </div>
</nav>

<main class="container-main">

    <div class="page-heading">
        <h2>Dashboard Overview</h2>
        <p>Manage your workforce and employee records efficiently.</p>
    </div>

    <!-- Summary Cards -->
    <div class="stats-grid">

        <div class="stat-card">
            <div class="stat-top">
                <span class="stat-label">Total Employees</span>
                <div class="stat-icon"><i class="bi bi-people-fill"></i></div>
            </div>
            <div class="stat-value">${listOfEmployees.size()}</div>
        </div>

        <div class="stat-card">
            <div class="stat-top">
                <span class="stat-label">Departments</span>
                <div class="stat-icon"><i class="bi bi-building"></i></div>
            </div>
            <div class="stat-value" id="departmentCount">0</div>
        </div>

        <div class="stat-card">
            <div class="stat-top">
                <span class="stat-label">Average Salary</span>
                <div class="stat-icon"><i class="bi bi-currency-rupee"></i></div>
            </div>
            <div class="stat-value" id="averageSalary">₹0</div>
        </div>

    </div>

    <!-- Employee Directory -->
    <div class="table-card">

        <div class="table-heading">
            <h3><i class="bi bi-person-lines-fill me-2"></i>Employee Directory</h3>
            <span>Manage all registered employees</span>
        </div>

        <div class="table-responsive">
            <table id="employeeTable">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Salary</th>
                        <th>Department</th>
                        <th>Designation</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>
                    <c:choose>
                        <c:when test="${not empty listOfEmployees}">

                            <c:forEach var="emp" items="${listOfEmployees}">
                                <tr>
                                    <td class="employee-id">${emp.id}</td>
                                    <td>${emp.name}</td>
                                    <td>${emp.email}</td>
                                    <td class="salary">${emp.salary}</td>
                                    <td class="department">${emp.department}</td>
                                    <td>${emp.designation}</td>

                                    <td>
                                        <div class="action-links">
                                            <a href="editEmployee/${emp.id}" class="edit-btn">
                                                <i class="bi bi-pencil-square"></i> Edit
                                            </a>

                                            <a href="deleteEmployee/${emp.id}"
                                               class="delete-btn"
                                               onclick="return confirm('Are you sure you want to delete this employee?');">
                                                <i class="bi bi-trash"></i> Delete
                                            </a>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>

                        </c:when>

                        <c:otherwise>
                            <tr>
                                <td colspan="7" class="empty-message">
                                    <i class="bi bi-inbox fs-2 d-block mb-2"></i>
                                    No employee records found. Add your first employee!
                                </td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>

            </table>
        </div>

    </div>

</main>

<footer class="footer">
    EmployeeHub © 2026 | Employee Management System
</footer>

<script>
    const departmentCells = document.querySelectorAll(".department");
    const departments = new Set();

    departmentCells.forEach(cell => {
        const value = cell.textContent.trim();
        if (value) departments.add(value.toLowerCase());
    });

    document.getElementById("departmentCount").textContent = departments.size;

    const salaryCells = document.querySelectorAll(".salary");
    let totalSalary = 0;
    let count = 0;

    salaryCells.forEach(cell => {
        const value = parseFloat(cell.textContent.trim());

        if (Number.isFinite(value)) {
            totalSalary += value;
            count++;
        }
    });

    const average = count ? totalSalary / count : 0;

    document.getElementById("averageSalary").textContent =
        "₹" + average.toLocaleString("en-IN", {
            maximumFractionDigits: 2
        });
</script>

</body>
</html>
