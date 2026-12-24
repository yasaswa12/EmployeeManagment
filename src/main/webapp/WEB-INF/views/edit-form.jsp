
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>

<%@ taglib prefix="form"
    uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Update Employee | EmployeeHub</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

<style>
* {
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

body {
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

.nav-btn {
    background: #f28c55;
    color: white;
    text-decoration: none;
    padding: 11px 18px;
    border-radius: 8px;
    font-size: 13px;
    font-weight: 700;
}

.nav-btn:hover {
    background: #e77940;
    color: white;
}

/* Form */
.form-container {
    max-width: 950px;
    margin: 48px auto;
}

.form-card {
    background: white;
    border-radius: 17px;
    overflow: hidden;
    border: 1px solid #e9e9df;
    box-shadow: 0 10px 30px rgba(53,75,75,.07);
}

.form-header {
    background: linear-gradient(110deg, #167d83, #239b96);
    border-bottom: 5px solid #f28c55;
    color: white;
    padding: 28px 38px;
}

.form-header h2 {
    font-size: 24px;
    font-weight: 750;
    margin-bottom: 6px;
}

.form-header p {
    color: #e0f5f1;
    font-size: 13px;
    margin: 0;
}

.form-body {
    padding: 38px;
}

.form-label {
    font-size: 13px;
    font-weight: 650;
    color: #435c55;
    margin-bottom: 8px;
}

.input-group-text {
    background: #e5f3ef;
    color: #167d83;
    border-color: #d6e6df;
    min-width: 46px;
    justify-content: center;
}

.form-control {
    min-height: 47px;
    border: 1px solid #dce6df;
    border-radius: 8px;
    font-size: 13px;
    background: #fffefa;
}

.input-group .form-control {
    border-radius: 0 8px 8px 0;
}

.form-control:focus {
    border-color: #20999a;
    box-shadow: 0 0 0 .2rem rgba(32,153,154,.13);
}

.form-divider {
    border-color: #e9eee8;
    margin: 28px 0;
}

.btn-update {
    background: #f28c55;
    color: white;
    border: none;
    padding: 12px 28px;
    border-radius: 8px;
    font-size: 13px;
    font-weight: 700;
    transition: .2s;
}

.btn-update:hover {
    background: #e77940;
    color: white;
    transform: translateY(-2px);
}

.btn-cancel {
    background: #e4f0ec;
    color: #27756c;
    padding: 12px 25px;
    border-radius: 8px;
    text-decoration: none;
    font-size: 13px;
    font-weight: 700;
}

.btn-cancel:hover {
    background: #cce6dc;
    color: #176b70;
}

.footer {
    text-align: center;
    padding: 25px;
    color: #98a49e;
    font-size: 12px;
}

@media(max-width: 576px) {
    .navbar-custom {
        padding: 17px 5%;
    }

    .form-container {
        margin: 25px 12px;
    }

    .form-header {
        padding: 25px 20px;
    }

    .form-body {
        padding: 25px 20px;
    }

    .form-buttons {
        flex-direction: column;
    }

    .form-buttons button,
    .form-buttons a {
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

        <a href="index" class="nav-btn">
            <i class="bi bi-grid me-2"></i> Dashboard
        </a>

    </div>
</nav>

<div class="container form-container">

    <div class="form-card">

        <div class="form-header">
            <h2><i class="bi bi-pencil-square me-2"></i>Update Employee</h2>
            <p>Modify employee details and save your changes.</p>
        </div>

        <div class="form-body">

            <form:form action="update" method="post"
                       modelAttribute="employee">

                <!-- Hidden Employee ID -->
                <form:hidden path="id"/>

                <div class="row">

                    <div class="col-md-6 mb-4">
                        <label class="form-label">Employee Name</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-person"></i></span>
                            <form:input path="name" class="form-control"
                                placeholder="Enter employee name"
                                required="required"/>
                        </div>
                    </div>

                    <div class="col-md-6 mb-4">
                        <label class="form-label">Email Address</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                            <form:input path="email" type="email"
                                class="form-control"
                                placeholder="Enter email address"
                                required="required"/>
                        </div>
                    </div>

                    <div class="col-md-6 mb-4">
                        <label class="form-label">Salary</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-currency-rupee"></i></span>
                            <form:input path="salary" type="number"
                                step="0.01" min="0"
                                class="form-control"
                                placeholder="Enter salary"
                                required="required"/>
                        </div>
                    </div>

                    <div class="col-md-6 mb-4">
                        <label class="form-label">Department</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-building"></i></span>
                            <form:input path="department" class="form-control"
                                placeholder="Enter department"
                                required="required"/>
                        </div>
                    </div>

                    <div class="col-md-6 mb-4">
                        <label class="form-label">Designation</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-briefcase"></i></span>
                            <form:input path="designation" class="form-control"
                                placeholder="Enter designation"
                                required="required"/>
                        </div>
                    </div>

                </div>

                <hr class="form-divider">

                <div class="form-buttons d-flex justify-content-center gap-3 flex-wrap">

                    <button type="submit" class="btn-update">
                        <i class="bi bi-check-circle me-2"></i>Update Employee
                    </button>

                    <a href="index" class="btn-cancel">
                        <i class="bi bi-arrow-left me-2"></i>Cancel
                    </a>

                </div>

            </form:form>

        </div>
    </div>

</div>

<footer class="footer">
    EmployeeHub © 2026 | Employee Management System
</footer>

</body>
</html>
