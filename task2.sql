
-- Step 1: Create a table
CREATE TABLE employees (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER DEFAULT 25,
    department TEXT,
    salary INTEGER,
    email TEXT
);

-- Step 2: Insert full data rows
INSERT INTO employees (id, name, age, department, salary, email)
VALUES 
(1, 'John Doe', 30, 'IT', 50000, 'john@example.com'),
(2, 'Jane Smith', 28, 'HR', 45000, 'jane@example.com');

-- Step 3: Insert rows with NULLs and defaults
INSERT INTO employees (id, name, department, salary)
VALUES 
(3, 'Mike Johnson', 'Finance', 40000); -- Age will use default 25, email is NULL

INSERT INTO employees (id, name, salary)
VALUES 
(4, 'Emma Williams', 47000); -- Age = default, dept = NULL, email = NULL

-- Step 4: Update example (updating specific rows)
UPDATE employees
SET department = 'Marketing'
WHERE name = 'Emma Williams';

-- Step 5: Update multiple columns
UPDATE employees
SET salary = salary + 5000,
    department = 'Operations'
WHERE department IS NULL;

-- Step 6: Delete example (delete specific row)
DELETE FROM employees
WHERE id = 2;

-- Step 7: Handle NULL values explicitly
SELECT * FROM employees
WHERE email IS NULL;

-- Step 8: Insert using SELECT (example)
INSERT INTO employees (id, name, age, department, salary, email)
SELECT 5, 'Copied User', 35, department, salary, email FROM employees WHERE id = 1;

-- Step 9: Insert into specific columns only
INSERT INTO employees (id, name)
VALUES (6, 'New Person');

-- Step 10: Example to show NOT NULL constraint failure
-- This will throw an error if you uncomment it
-- INSERT INTO employees (id, age) VALUES (7, 29);

-- Step 11: Rollback example (in actual environments)
-- BEGIN TRANSACTION;
-- DELETE FROM employees WHERE id = 1;
-- ROLLBACK;
