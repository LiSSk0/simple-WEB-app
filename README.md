# WEB Application “Customer & Orders Service”
**Customer & Orders Service** — is a web application for managing cities, customers, and their orders. It provides a convenient interface for performing basic CRUD operations (Create, Read, Update, Delete) and serves as an example of interaction between a JSP backend, React frontend, and a MySQL database.

## Technologies
- Backend: Java (JSP, Servlets)
- Frontend: JavaScript (React), HTML, CSS
- Application Server: Apache Tomcat 9
- Database: MySQL 8
- Language: Java 17


## Main Features
- Managing the city directory (add, view, delete)
- Managing customer data with reference to a city
- Managing customer orders
- Retrieving all data in a convenient format with table joins (customers + city, orders + customers)

## Architecture
The application is built on a classic three-tier client-server architecture:
- Frontend: React application interacting with the server via HTTP/JSON.
- Backend: A set of JSP scripts that process requests and execute business logic.
- Database: MySQL database in the third normal form with tables: city, customer, orders.


## Installation and Setup
**1. Prerequisites:**
- Installed Java 17 (or newer)
- Installed and running Apache Tomcat 9
- Installed and running MySQL 8
- A browser with support for modern JavaScript standards

**2. Database Setup**  
- Create a database (user_db)
- Execute the SQL script from db_dump.sql (in the database.zip archive) to create tables and structure.

**3. Backend Deployment (JSP)**  
- Extract the contents of backend.zip into your Tomcat web application folder (e.g., webapps/Final_Project/).
In each .jsp file, find and set the correct database connection parameters: String dbUser, String dbPass.
- Place the required JAR libraries (mysql-connector-j-*.jar, json-*.jar, groovy-*.jar) into your application's WEB-INF/lib/ folder.
- Create a WEB-INF/web.xml file with content to configure the welcome page (an example is provided in the project description).

**4. Frontend Deployment (React)**  
- Extract the contents of frontend.zip (files index.html, style.css, JS scripts) into the root of your web application folder (next to the JSP files).

**5. Running the Application**
- Start/restart the Apache Tomcat server.
- Open the following address in your browser: http://localhost:8080/Final_Project/ (or the address corresponding to your host and application name).

**6. Stopping the Application**
- Use the shutdown.bat (or shutdown.sh) script in your Tomcat server's bin folder.

## Contact Information
**Elizaveta (Developer)**
Telegram: [@lissk0](https://t.me/lissk0)  
Email: lissk0@mail.ru
