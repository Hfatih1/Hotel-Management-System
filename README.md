# Hotel Management System

A desktop application designed to streamline hotel operations, including guest registration, room management, check-in/check-out workflows, and automated PDF invoice generation. Built using Java Swing and the NetBeans GUI Builder.

## Repository Structure
* `src/` — Java source code (NetBeans GUI forms and logic).
* `dist/` — Compiled JAR file and required libraries.
* `docs/` — Technical documentation, diagrams, and database scripts.

## Quick Start

### 1. Prerequisites
* Install JDK (Version 11 or higher).
* Install MySQL Server.

### 2. Database Setup
* Create a new MySQL database named `hotel`.
* Run the SQL initialization script located at `docs/init_db.sql` (alternatively, you can execute `src/project/tables.java` directly from your IDE to generate the required tables).
* Verify and update your database credentials in `src/project/ConnectionProvider.java`.

### 3. Running the Application
Navigate to the root directory and run the compiled JAR file:
```bash
java -jar dist/HotelManagement.jar
