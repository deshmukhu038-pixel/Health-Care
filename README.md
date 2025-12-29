# Health-Care

🏥 Healthcare Database SQL Queries
This repository contains a collection of SQL queries designed for a Healthcare Management Database. The queries support data exploration, reporting, and analytics across patients, doctors, appointments, billing, and treatments.

📁 File Included
healthcaredb Queries.sql
A SQL script containing multiple queries for retrieving, analyzing, and summarizing healthcare data.

🗄️ Database Overview
The queries assume an existing database named:

healthcaredb
Main Tables Used
patients – Patient demographic and medical details

doctors – Doctor information and specialties

appointments – Patient-doctor appointment records

treatments – Medical treatments provided

billing – Billing and payment information

🔍 Query Categories
The SQL file includes queries for:

1️⃣ Data Exploration
Retrieve all records from core tables

SELECT * FROM patients;
SELECT * FROM appointments;
2️⃣ Patient & Appointment Insights
Patient appointment history

Doctor-wise appointment counts

Upcoming and completed appointments

3️⃣ Doctor Analytics
Doctors by specialization

Appointment load per doctor

4️⃣ Billing & Financial Reports
Total billed amount

Total paid amount

Outstanding balances

Revenue summaries

5️⃣ Advanced Queries
Subqueries for aggregated billing analysis

Joins across multiple tables for consolidated reports

⚙️ How to Use
Ensure the healthcaredb database exists

Import the database schema and data (not included in this repo)

Open the SQL file in your SQL client (MySQL / MariaDB recommended)

Run the script:

USE healthcaredb;
Execute queries individually or as a full script

🧪 Example Use Cases
Hospital management reporting

Healthcare data analytics practice

SQL learning with real-world healthcare scenarios

Academic projects and assignments

🚀 Future Enhancements
Add database schema (CREATE TABLE scripts)

Include sample data inserts

Add stored procedures and views

Optimize queries with indexes

Create dashboards using BI tools

🛠️ Technologies
SQL (MySQL compatible)

Relational Database Concepts

Healthcare Data Modeling

📜 License
This project is open for educational and learning purposes.
