# AIP-Exp

This is a Java EE web application for Employee Management System.

## Features

- List employees
- Add new employee
- Edit existing employee
- Delete employee
- Form validation (client-side and server-side)

## Technologies Used

- Java EE (Servlets, JSP)
- H2 Database (in-memory)
- JSTL
- Maven

## Prerequisites

- Java 11 or higher
- Maven 3.6 or higher
- Tomcat 9 or higher (or use Maven Tomcat plugin)

## Build and Run

1. Clone the repository
2. Navigate to the project directory
3. Run `mvn clean install`
4. Run `mvn tomcat7:run` to start the application on http://localhost:8080

## Usage

- Access the application at http://localhost:8080
- Click "List Employees" to view all employees
- Use "Add New Employee" to add employees
- Edit and Delete options are available in the list

## Validation

- Client-side validation using JavaScript
- Server-side validation in the servlet
- Required fields: Name, Email, Department, Salary
- Email must contain '@'
- Salary must be a positive number