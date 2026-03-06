<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Form</title>
    <script>
        function validateForm() {
            var name = document.forms["employeeForm"]["name"].value;
            var email = document.forms["employeeForm"]["email"].value;
            var department = document.forms["employeeForm"]["department"].value;
            var salary = document.forms["employeeForm"]["salary"].value;
            var errors = [];

            if (name == "") {
                errors.push("Name is required");
            }
            if (email == "" || !email.includes("@")) {
                errors.push("Valid email is required");
            }
            if (department == "") {
                errors.push("Department is required");
            }
            if (salary == "" || isNaN(salary) || parseFloat(salary) <= 0) {
                errors.push("Valid positive salary is required");
            }

            if (errors.length > 0) {
                alert(errors.join("\n"));
                return false;
            }
            return true;
        }
    </script>
</head>
<body>
    <h1><c:if test="${employee != null}">Edit Employee</c:if><c:if test="${employee == null}">Add New Employee</c:if></h1>
    <c:if test="${not empty errors}">
        <ul>
            <c:forEach var="error" items="${errors}">
                <li style="color:red;">${error}</li>
            </c:forEach>
        </ul>
    </c:if>
    <form name="employeeForm" action="${employee != null ? 'update' : 'insert'}" method="post" onsubmit="return validateForm()">
        <c:if test="${employee != null}">
            <input type="hidden" name="id" value="${employee.id}" />
        </c:if>
        <label for="name">Name:</label>
        <input type="text" name="name" value="${employee != null ? employee.name : name}" required><br>
        <label for="email">Email:</label>
        <input type="email" name="email" value="${employee != null ? employee.email : email}" required><br>
        <label for="department">Department:</label>
        <input type="text" name="department" value="${employee != null ? employee.department : department}" required><br>
        <label for="salary">Salary:</label>
        <input type="number" step="0.01" name="salary" value="${employee != null ? employee.salary : salary}" required><br>
        <input type="submit" value="Save">
    </form>
    <a href="list">Back to List</a>
</body>
</html>