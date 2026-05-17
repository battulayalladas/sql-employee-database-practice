# sql-employee-database-practice
🗄️ Complete SQL practice file — SELECT, WHERE, GROUP BY, HAVING, JOINS, CASE, Window Functions on a 30-employee real database | Beginner to Intermediate
# 🗄️ SQL Employee Database — Complete Practice File

> **Beginner to Intermediate SQL queries on a real 30-employee database**
> MySQL | SELECT · WHERE · JOINS · GROUP BY · CASE · Window Functions · Subqueries

---

## 👤 About This Project

This project contains a complete, hands-on SQL practice file built from scratch.
I created a real employee database with 30 records and wrote 40+ queries covering
all core SQL concepts — from basic SELECT to advanced JOINs and Window Functions.

This is not just a tutorial copy — every query is written and tested on real data.

---

## 📁 File Structure

```
📦 sql-employee-database-practice/
 ┣ 📄 Complete_SQL_Task.sql     ← All queries in one file
 ┗ 📄 README.md
```

---

## 🗃️ Database Structure

### Table 1 — `employes` (Main Table — 30 Employees)

| Column | Type | Description |
|--------|------|-------------|
| emp_id | INT PRIMARY KEY | Unique employee ID |
| name | VARCHAR(50) | Employee name |
| age | INT | Age in years |
| gender | VARCHAR(10) | Male / Female |
| department | VARCHAR(50) | IT, HR, Finance, Sales |
| job_role | VARCHAR(50) | Developer, Manager, Analyst, etc. |
| salary | INT | Monthly salary |
| bonus | INT | Annual bonus |
| city | VARCHAR(50) | Mumbai, Pune, Delhi, Bangalore |
| join_date | DATE | Date joined company |
| experience | INT | Years of experience |
| performance_score | INT | Score out of 10 |

### Table 2 — `employe1` + `department1` (Created for JOINs)

- `employe1` — 11 employees with dept_id (one with no matching dept)
- `department1` — 5 departments (one with no employees — Legal)
- This split creates perfect scenarios for all JOIN types

---

## 📋 What I Covered — Full Topic List

---

### 1️⃣ Database & Table Setup
- ✅ `CREATE DATABASE` — created `campany` database
- ✅ `CREATE TABLE` with proper data types and `PRIMARY KEY`
- ✅ `INSERT INTO` — inserted 30 real employee records

---

### 2️⃣ Basic SELECT Queries
- ✅ `SELECT *` — fetch all records
- ✅ `SELECT column1, column2` — fetch specific columns
- ✅ `SELECT DISTINCT` — show unique values (cities, departments)

---

### 3️⃣ WHERE Clause — Filtering Data
- ✅ `WHERE salary > 50000` — comparison operators
- ✅ `WHERE department = 'IT' AND city = 'Mumbai'` — AND condition
- ✅ `WHERE salary > 80000 OR city = 'Mumbai'` — OR condition
- ✅ `WHERE salary BETWEEN 50000 AND 70000` — range filter
- ✅ `WHERE city IN ('Delhi', 'Mumbai')` — IN list
- ✅ `WHERE city NOT IN ('Delhi', 'Mumbai')` — NOT IN
- ✅ `WHERE name LIKE 'A%'` — starts with letter
- ✅ `WHERE name LIKE '%n'` — ends with letter
- ✅ `WHERE department <> 'IT'` — not equal filter

---

### 4️⃣ ORDER BY — Sorting
- ✅ `ORDER BY name ASC` — alphabetical ascending
- ✅ `ORDER BY salary DESC` — salary highest first
- ✅ `ORDER BY city ASC/DESC` — city wise sorting
- ✅ Combined with `TOP 3` — get top N records

---

### 5️⃣ TOP / LIMIT
- ✅ `SELECT TOP 3 *` — limit rows returned
- ✅ `SELECT TOP 3 WHERE salary > 75000` — top with condition
- ✅ Combined with ORDER BY for meaningful results

---

### 6️⃣ Aggregate Functions
- ✅ `COUNT(*)` — total number of employees
- ✅ `SUM(salary)` — total salary bill
- ✅ `AVG(salary)` — average salary
- ✅ `MAX(salary)` — highest salary
- ✅ `MIN(salary)` — lowest salary

---

### 7️⃣ GROUP BY — Grouping Data
- ✅ `GROUP BY city` — count employees per city
- ✅ `GROUP BY city, name` — multiple column grouping
- ✅ `GROUP BY salary ORDER BY AVG(salary)` — sort groups
- ✅ `GROUP BY department` — department-wise analysis

---

### 8️⃣ HAVING Clause — Filter After Grouping
- ✅ `HAVING MAX(salary) > 60000` — filter groups by condition
- ✅ `HAVING MAX(salary) >= 80000` — find high-paying cities
- ✅ `HAVING COUNT(*) > 2` — cities with more than 2 employees

---

### 9️⃣ CASE Statement — IF/ELSE Logic in SQL
```sql
SELECT name, salary,
CASE
    WHEN salary >= 75000 THEN 'High Salary'
    WHEN salary >= 55000 THEN 'Mid Salary'
    WHEN salary >= 45000 THEN 'Low Salary'
    ELSE 'Entry Level'
END AS salary_category
FROM employes;
```
- ✅ Categorised all 30 employees into salary bands
- ✅ Multi-condition CASE with ELSE fallback

---

### 🔟 Subqueries — Query Inside Query
- ✅ Find employees earning more than their department average
- ✅ Find employees with maximum salary using subquery
- ✅ Find 3rd highest salary using `DENSE_RANK()` inside subquery

```sql
-- Employees earning above their own department average
SELECT * FROM employes e
WHERE salary > (
    SELECT AVG(salary) FROM employes
    WHERE department = e.department
);
```

---

### 1️⃣1️⃣ Window Functions
- ✅ `RANK() OVER (ORDER BY salary DESC)` — rank all employees by salary
- ✅ `DENSE_RANK() OVER (ORDER BY salary DESC)` — no gaps in ranking
- ✅ Used inside subquery to find Nth highest salary

```sql
-- Rank employees by salary
SELECT name,
RANK() OVER (ORDER BY salary DESC) AS rank
FROM employes;
```

---

### 1️⃣2️⃣ JOINs — All 6 Types

Created two separate tables (`employe1` + `department1`) to practice all join types.
**Vikas** has dept_id=99 (no match). **Legal** department has no employees.
This makes every JOIN produce different, meaningful results.

#### INNER JOIN — Only matching rows
```sql
SELECT e.emp_id, e.name, e.salary, d.dept_name, d.city
FROM employe1 e
INNER JOIN department1 d ON e.dept_id = d.dept_id;
-- Result: 10 rows (Vikas excluded, Legal excluded)
```

#### LEFT JOIN — All employees + matching department
```sql
SELECT e.emp_id, e.name, e.salary, d.dept_name, d.city
FROM employe1 e
LEFT JOIN department1 d ON e.dept_id = d.dept_id;
-- Result: 11 rows (Vikas shown with NULL dept)
```

#### RIGHT JOIN — All departments + matching employees
```sql
SELECT e.emp_id, e.name, e.salary, d.dept_name, d.city
FROM employe1 e
RIGHT JOIN department1 d ON e.dept_id = d.dept_id;
-- Result: 11 rows (Legal shown with NULL employee)
```

#### FULL JOIN — Everything from both tables
```sql
-- LEFT JOIN + UNION + RIGHT JOIN (MySQL approach)
-- Result: 12 rows (Vikas + Legal both shown)
```

#### CROSS JOIN — Every combination
```sql
SELECT e.name, d.dept_name
FROM employe1 e CROSS JOIN department1 d;
-- Result: 11 × 5 = 55 rows
```

#### SELF JOIN — Employees of same age
```sql
SELECT a.name AS employee_1, b.name AS employee_2, a.age
FROM employe1 a
JOIN employe1 b ON a.age = b.age AND a.emp_id < b.emp_id;
-- Result: Amit & Pooja (age 28), Sneha & Vikas (age 29)
```

---

### 1️⃣3️⃣ Advanced Queries
- ✅ Find employees with odd `emp_id` using `MOD()`
- ✅ Find duplicate cities using `GROUP BY + HAVING COUNT(*) > 1`
- ✅ Get department with highest average salary using `TOP 1 + ORDER BY`
- ✅ Find minimum salary in each department
- ✅ Count employees city-wise where count > 2

---

## 🛠️ Tech Stack

| Tool | Purpose |
|------|---------|
| MySQL / SQL Server | Database engine |
| SQL | Query language |
| MySQL Workbench | Editor used |

---

## 🚀 How to Run

```bash
# Step 1 — Open MySQL Workbench or any SQL editor

# Step 2 — Open the file
File → Open SQL Script → Select Complete_SQL_Task.sql

# Step 3 — Run the full file
Click ⚡ Execute  (or press Ctrl + Shift + Enter)

# Step 4 — Run individual queries
Select any query → Press Ctrl + Enter
```

---

## 📊 Query Summary — At a Glance

```
✅ CREATE DATABASE & TABLE     → Database setup
✅ INSERT INTO                 → 30 employee records
✅ SELECT, WHERE               → Basic filtering
✅ AND, OR, NOT, IN, BETWEEN   → Logical operators
✅ LIKE                        → Pattern matching
✅ ORDER BY, TOP               → Sorting & limiting
✅ COUNT, SUM, AVG, MIN, MAX   → Aggregate functions
✅ GROUP BY                    → Grouping & summary
✅ HAVING                      → Filter after grouping
✅ DISTINCT                    → Unique values
✅ CASE                        → IF/ELSE logic
✅ Subqueries                  → Query inside query
✅ RANK, DENSE_RANK            → Window functions
✅ INNER JOIN                  → Only matching rows
✅ LEFT JOIN                   → All left + match
✅ RIGHT JOIN                  → All right + match
✅ FULL JOIN (UNION method)    → Everything
✅ CROSS JOIN                  → All combinations
✅ SELF JOIN                   → Table with itself
```

---

## 🎯 What's Next

- [ ] Stored Procedures
- [ ] Triggers
- [ ] Indexes & Query Optimization
- [ ] Views
- [ ] Transactions (COMMIT, ROLLBACK)
- [ ] Python + MySQL connection

---

## 🤝 Connect With Me

---

⭐ **If this helped you, please give the repo a star!**
