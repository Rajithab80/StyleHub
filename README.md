StyleHub

StyleHub is a Java web application built with Maven, JSP, Servlets, and MySQL, running on Apache Tomcat. It provides a product catalog with category filtering, product images, user authentication, and shopping cart actions.

Tech Stack

* Backend: Java, Servlets (javax.servlet), JSP
* Database: MySQL (stylehub_db)
* Build Tool: Maven
* Server: Apache Tomcat v9.0
* IDE: Eclipse IDE for Enterprise Java and Web Developers

## Project Structure

- StyleHub/
	- .gitignore
	- pom.xml
	- sql/ — SQL scripts to set up the database
	- src/main/
		- java/com/stylehub/
			- model/ — Data models (Product, User)
			- servlet/ — Controllers (AuthServlet, CatalogServlet)
			- util/ — Database connection and utilities
		- resources/
		- webapp/
			- assets/images/ — Product images
			- WEB-INF/web.xml
			- index.jsp

## Prerequisites

- JDK 17 (or compatible JDK)
- Apache Maven
- Apache Tomcat v9.0
- MySQL Server

## Local Setup

1. Clone the repository
git clone https://github.com/Rajithab80/StyleHub.git
2. Create the MySQL database
Create a database named stylehub_db and run the SQL script inside the sql/ folder to set up your tables and sample product rows.
3. Configure database credentials
Update the database URL, username, and password inside src/main/java/com/stylehub/util/ to match your local MySQL setup.
4. Import into Eclipse
- Open Eclipse and go to File -> Import -> Maven -> Existing Maven Projects.
- Select the cloned StyleHub folder and finish importing.
- Right-click the project -> Properties -> Targeted Runtimes, and select Apache Tomcat v9.0.
5. Run the application
- Right-click the project -> Run As -> Run on Server and select Apache Tomcat v9.0.
- Open http://localhost:8080/StyleHub/ in your browser.
