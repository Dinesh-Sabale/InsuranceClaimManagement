# Insurance Claim Management System

A Java-based web application developed to manage insurance claim records and streamline claim processing using Spring MVC, JSP, MySQL, and Maven.

## Overview

The Insurance Claim Management System provides a web-based platform for managing insurance claim information. It demonstrates Java web development concepts, MVC architecture, database connectivity, and server-side application development.

## Technologies Used

| Technology | Purpose |
|---|---|
| Java 21 | Backend programming |
| Spring MVC 5.3.39 | Web application framework |
| Spring JDBC | Database connectivity |
| MySQL | Relational database |
| JSP | Dynamic web pages |
| JSTL | JSP tag library |
| Maven | Build and dependency management |
| Apache Tomcat | Servlet container |
| Eclipse IDE | Development environment |

## Key Features

- Web-based insurance claim management.
- Organized MVC architecture.
- Database connectivity using Spring JDBC.
- MySQL-based claim data storage.
- JSP-based user interface.
- Maven-based dependency management.
- XML-based Spring configuration.

## Project Architecture

The application follows the Model-View-Controller (MVC) architecture.

```text
InsuranceClaimManagement/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/insurance/
│       │       ├── controller/
│       │       ├── service/
│       │       ├── dao/
│       │       └── model/
│       │
│       ├── resources/
│       │
│       └── webapp/
│           └── WEB-INF/
│               └── views/
│
├── pom.xml
└── README.md
```

*Note: The structure above illustrates the intended architectural organization. Adjust folder names to match your actual source code.*

## Application Architecture

- **Model:** Represents application data.
- **View:** JSP pages display information to users.
- **Controller:** Handles incoming HTTP requests.
- **Service:** Contains application business logic.
- **DAO:** Handles database operations using Spring JDBC.

## Prerequisites

Make sure you have installed:

- JDK 21
- Eclipse IDE
- Apache Maven
- MySQL Server
- Apache Tomcat

## Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/Dinesh-Sabale/InsuranceClaimManagement.git
```

### 2. Open the Project

- Open Eclipse IDE.
- Select File → Import.
- Choose Existing Maven Projects.
- Select the cloned project directory.
- Click Finish.

### 3. Configure MySQL

Create your database in MySQL Workbench and configure the database connection in the project's Spring configuration.

Update the database URL, username, and password according to your local MySQL setup.

### 4. Build the Project

```bash
mvn clean install
```

### 5. Run the Application

- Configure Apache Tomcat in Eclipse.
- Add the project to the Tomcat server.
- Start the server.
- Open the application in your browser using the configured context path.

## Learning Outcomes

- Practical understanding of Core Java and MVC architecture.
- Experience developing Java web applications using Spring MVC.
- Understanding of database integration using Spring JDBC.
- Experience working with JSP and JSTL.
- Understanding of Maven-based project management.

## Author

**Dinesh Machhindranath Sabale**

- GitHub: https://github.com/Dinesh-Sabale
- LinkedIn: https://www.linkedin.com/in/dinesh-sabale-8b25a5257/
