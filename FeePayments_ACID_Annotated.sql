DROP TABLE IF EXISTS FeePayments;

CREATE TABLE FeePayments (
    payment_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    payment_date DATE NOT NULL
);

-- Part A: Insert Multiple Fee Payments (Atomicity)
START TRANSACTION;

INSERT INTO FeePayments VALUES
(1, 'Ashish', 5000.00, '2024-06-01'),
(2, 'Smaran', 4500.00, '2024-06-02'),
(3, 'Vaibhav', 5500.00, '2024-06-03');

COMMIT;

SELECT * FROM FeePayments;

-- Part B: Demonstrate ROLLBACK for Failed Payment Insertion
START TRANSACTION;

INSERT INTO FeePayments VALUES
(4, 'Kiran', 6000.00, '2024-06-04');

INSERT INTO FeePayments VALUES
(1, 'Ashish Duplicate', 5000.00, '2024-06-05');  -- This will fail

ROLLBACK;

SELECT * FROM FeePayments;

-- Part C: Simulate Partial Failure
START TRANSACTION;

INSERT INTO FeePayments VALUES
(5, 'Neha', 4800.00, '2024-06-06');

INSERT INTO FeePayments VALUES
(6, NULL, 5200.00, '2024-06-07');  -- This will fail

ROLLBACK;

SELECT * FROM FeePayments;

-- Part D: Verify ACID Isolation (simulate with two tabs)
-- Tab 1
START TRANSACTION;
INSERT INTO FeePayments VALUES
(7, 'Rohit', 5300.00, '2024-06-08');
-- Keep this transaction open

-- Tab 2
START TRANSACTION;
SELECT * FROM FeePayments WHERE payment_id = 7;  -- Will not see the new record

-- Commit Tab 1
COMMIT;

-- Tab 2 now sees the new record
SELECT * FROM FeePayments;

-- Final check of all committed transactions
SELECT * FROM FeePayments;
