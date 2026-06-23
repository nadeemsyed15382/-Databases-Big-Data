-- ============================================================
-- BANKING SYSTEM DATABASE
-- Script 02: Sample Data Insertion
-- ============================================================

USE banking_system;

-- ============================================================
-- COUNTRIES
-- ============================================================
INSERT INTO countries (country_code, country_name) VALUES
('DE', 'Germany'),
('US', 'United States'),
('GB', 'United Kingdom'),
('FR', 'France'),
('TR', 'Turkey');

-- ============================================================
-- CITIES
-- ============================================================
INSERT INTO cities (city_name, country_id) VALUES
('Berlin',      1),   -- city_id 1
('Munich',      1),   -- city_id 2
('Frankfurt',   1),   -- city_id 3
('Hamburg',     1),   -- city_id 4
('New York',    2),   -- city_id 5
('London',      3),   -- city_id 6
('Paris',       4),   -- city_id 7
('Istanbul',    5);   -- city_id 8

-- ============================================================
-- BRANCHES
-- ============================================================
INSERT INTO branches (branch_name, branch_code, address_line, city_id, phone, email, opened_date) VALUES
('Berlin Main Branch',    'BRL-001', 'Unter den Linden 1',   1, '+49-30-100001', 'berlin@bsbank.com',    '2005-03-15'),
('Munich Central',        'MCH-001', 'Marienplatz 5',        2, '+49-89-100002', 'munich@bsbank.com',    '2007-06-01'),
('Frankfurt Financial',   'FRK-001', 'Kaiserstrasse 10',     3, '+49-69-100003', 'frankfurt@bsbank.com', '2008-09-20'),
('Hamburg North',         'HMB-001', 'Reeperbahn 22',        4, '+49-40-100004', 'hamburg@bsbank.com',   '2010-01-10'),
('London International',  'LDN-001', '1 Canada Square',      6, '+44-20-100005', 'london@bsbank.com',    '2012-05-05');

-- ============================================================
-- DEPARTMENTS
-- ============================================================
INSERT INTO departments (dept_name) VALUES
('Retail Banking'),
('Corporate Banking'),
('Loans & Credit'),
('Information Technology'),
('Human Resources'),
('Compliance & Risk'),
('Customer Service');

-- ============================================================
-- EMPLOYEES  (manager_id NULL for top-level managers)
-- ============================================================
INSERT INTO employees (first_name, last_name, email, phone, hire_date, job_title, salary, branch_id, department_id, manager_id) VALUES
-- Branch Managers (no manager above them at branch level)
('Klaus',   'Müller',    'k.mueller@bsbank.com',  '+49-30-200001', '2005-03-15', 'Branch Manager',        90000.00, 1, 1, NULL),
('Sabine',  'Schmidt',   's.schmidt@bsbank.com',  '+49-89-200002', '2007-06-01', 'Branch Manager',        88000.00, 2, 1, NULL),
('Markus',  'Weber',     'm.weber@bsbank.com',    '+49-69-200003', '2008-09-20', 'Branch Manager',        87000.00, 3, 1, NULL),
-- Loan Officers
('Anna',    'Fischer',   'a.fischer@bsbank.com',  '+49-30-200004', '2010-05-10', 'Senior Loan Officer',   62000.00, 1, 3, 1),
('Thomas',  'Bauer',     't.bauer@bsbank.com',    '+49-89-200005', '2011-03-22', 'Loan Officer',          55000.00, 2, 3, 2),
-- Tellers / Customer Service
('Maria',   'Hoffmann',  'm.hoffmann@bsbank.com', '+49-30-200006', '2015-07-01', 'Senior Teller',         42000.00, 1, 7, 1),
('Lukas',   'Klein',     'l.klein@bsbank.com',    '+49-30-200007', '2018-01-15', 'Teller',                36000.00, 1, 7, 6),
('Sophie',  'Wolf',      's.wolf@bsbank.com',     '+49-69-200008', '2019-04-01', 'Teller',                36000.00, 3, 7, 3),
-- IT
('Felix',   'Schröder',  'f.schroeder@bsbank.com','+49-30-200009', '2013-09-01', 'IT Systems Engineer',   70000.00, 1, 4, 1),
-- Compliance
('Elena',   'Richter',   'e.richter@bsbank.com',  '+49-30-200010', '2012-11-01', 'Compliance Officer',    68000.00, 1, 6, 1);

-- ============================================================
-- ACCOUNT TYPES
-- ============================================================
INSERT INTO account_types (type_name, interest_rate, min_balance, transaction_limit, description) VALUES
('Savings Account',       2.50,  100.00, 20,   'Standard savings account with monthly transaction limit'),
('Checking Account',      0.10,    0.00, NULL,  'Everyday current account with no transaction limit'),
('Fixed Deposit',         4.75, 1000.00,    1, 'Fixed term deposit with higher interest rate'),
('Business Account',      0.50,  500.00, NULL,  'Corporate and business current account'),
('Premium Savings',       3.25, 5000.00, 10,   'High-balance savings with premium interest');

-- ============================================================
-- CUSTOMERS
-- ============================================================
INSERT INTO customers (first_name, last_name, date_of_birth, gender, email, phone, national_id, branch_id) VALUES
('Ahmed',     'Al-Hassan',   '1985-04-12', 'M', 'ahmed.hassan@email.com',    '+49-160-1111111', 'DE-ID-10001', 1),
('Laura',     'Bergmann',    '1990-07-23', 'F', 'laura.bergmann@email.com',  '+49-160-2222222', 'DE-ID-10002', 1),
('James',     'Thornton',    '1978-11-05', 'M', 'james.thornton@email.com',  '+44-770-3333333', 'GB-PP-30003', 5),
('Yuki',      'Nakamura',    '1995-02-18', 'F', 'yuki.nakamura@email.com',   '+49-160-4444444', 'DE-ID-10004', 2),
('Carlos',    'Reyes',       '1982-09-30', 'M', 'carlos.reyes@email.com',    '+49-160-5555555', 'DE-ID-10005', 3),
('Fatima',    'Yilmaz',      '1993-06-14', 'F', 'fatima.yilmaz@email.com',   '+49-160-6666666', 'TR-ID-60006', 1),
('Michael',   'Braun',       '1975-12-28', 'M', 'michael.braun@email.com',   '+49-160-7777777', 'DE-ID-10007', 4),
('Sarah',     'Lindner',     '1988-03-09', 'F', 'sarah.lindner@email.com',   '+49-160-8888888', 'DE-ID-10008', 2),
('David',     'Cohen',       '1980-08-17', 'M', 'david.cohen@email.com',     '+49-160-9999999', 'DE-ID-10009', 3),
('Priya',     'Sharma',      '1997-01-25', 'F', 'priya.sharma@email.com',    '+49-160-0000000', 'DE-ID-10010', 1);

-- ============================================================
-- CUSTOMER ADDRESSES
-- ============================================================
INSERT INTO customer_addresses (customer_id, address_type, address_line1, city_id, postal_code, is_primary) VALUES
(1,  'HOME', 'Alexanderplatz 7, Apt 3B',   1, '10178', 1),
(2,  'HOME', 'Kurfürstendamm 45',          1, '10707', 1),
(3,  'HOME', '42 Baker Street',            6, 'NW1 6XE', 1),
(4,  'HOME', 'Schillerstraße 12',          2, '80336', 1),
(5,  'HOME', 'Neue Mainzer Str. 20',       3, '60311', 1),
(6,  'HOME', 'Potsdamer Platz 3',          1, '10785', 1),
(7,  'HOME', 'Mönckebergstraße 7',         4, '20095', 1),
(8,  'HOME', 'Leopoldstraße 55',           2, '80804', 1),
(9,  'HOME', 'Zeil 100',                   3, '60313', 1),
(10, 'HOME', 'Friedrichstraße 55',         1, '10117', 1),
-- Work addresses for some
(1,  'WORK', 'Unter den Linden 10',        1, '10117', 0),
(5,  'WORK', 'Bockenheimer Landstr. 38',   3, '60323', 0);

-- ============================================================
-- ACCOUNTS
-- ============================================================
INSERT INTO accounts (account_number, customer_id, account_type_id, branch_id, balance, currency, opened_date, status) VALUES
('DE89370400440001000001', 1,  2, 1,  15420.50, 'EUR', '2020-01-10', 'ACTIVE'),  -- Ahmed  Checking
('DE89370400440001000002', 1,  1, 1,   8300.00, 'EUR', '2020-01-10', 'ACTIVE'),  -- Ahmed  Savings
('DE89370400440002000001', 2,  2, 1,   3210.75, 'EUR', '2019-05-22', 'ACTIVE'),  -- Laura  Checking
('DE89370400440002000002', 2,  1, 1,  12000.00, 'EUR', '2019-05-22', 'ACTIVE'),  -- Laura  Savings
('DE89370400440003000001', 3,  2, 5,  45000.00, 'EUR', '2018-03-15', 'ACTIVE'),  -- James  Checking
('DE89370400440003000002', 3,  3, 5,  50000.00, 'EUR', '2021-01-01', 'ACTIVE'),  -- James  Fixed Deposit
('DE89370400440004000001', 4,  2, 2,   9870.25, 'EUR', '2021-08-05', 'ACTIVE'),  -- Yuki   Checking
('DE89370400440005000001', 5,  4, 3, 120000.00, 'EUR', '2017-11-20', 'ACTIVE'),  -- Carlos Business
('DE89370400440006000001', 6,  2, 1,   2580.00, 'EUR', '2022-03-01', 'ACTIVE'),  -- Fatima Checking
('DE89370400440006000002', 6,  1, 1,   4100.00, 'EUR', '2022-03-01', 'ACTIVE'),  -- Fatima Savings
('DE89370400440007000001', 7,  2, 4,  31500.00, 'EUR', '2016-06-10', 'ACTIVE'),  -- Michael Checking
('DE89370400440008000001', 8,  5, 2,  75000.00, 'EUR', '2020-09-15', 'ACTIVE'),  -- Sarah  Premium Savings
('DE89370400440009000001', 9,  4, 3,  88000.00, 'EUR', '2015-04-20', 'ACTIVE'),  -- David  Business
('DE89370400440010000001', 10, 2, 1,   1200.00, 'EUR', '2023-06-01', 'ACTIVE'),  -- Priya  Checking
('DE89370400440010000002', 10, 1, 1,   3500.00, 'EUR', '2023-06-01', 'ACTIVE');  -- Priya  Savings

-- ============================================================
-- TRANSACTION TYPES
-- ============================================================
INSERT INTO transaction_types (type_name, direction, description) VALUES
('DEPOSIT',          'CREDIT', 'Cash or cheque deposit into account'),
('WITHDRAWAL',       'DEBIT',  'Cash withdrawal from account'),
('TRANSFER_OUT',     'DEBIT',  'Funds transferred to another account'),
('TRANSFER_IN',      'CREDIT', 'Funds received from another account'),
('LOAN_DISBURSEMENT','CREDIT', 'Loan funds credited to account'),
('LOAN_REPAYMENT',   'DEBIT',  'Monthly loan installment payment'),
('FEE',              'DEBIT',  'Bank service or maintenance fee'),
('INTEREST_CREDIT',  'CREDIT', 'Interest earned on account balance'),
('CARD_PAYMENT',     'DEBIT',  'Point-of-sale card payment'),
('REVERSAL',         'BOTH',   'Transaction reversal / correction');

-- ============================================================
-- TRANSACTIONS  (realistic history)
-- ============================================================
INSERT INTO transactions
    (transaction_ref, account_id, related_account_id, transaction_type_id,
     amount, currency, balance_before, balance_after, description, status, processed_by, transaction_date)
VALUES
-- Ahmed deposits salary
('TXN-2024-000001',  1,  NULL, 1, 3500.00, 'EUR',  11920.50, 15420.50, 'Salary deposit January',        'COMPLETED', 6, '2024-01-31 09:00:00'),
-- Ahmed pays rent via transfer
('TXN-2024-000002',  1,  NULL, 3,  900.00, 'EUR',  15420.50, 14520.50, 'Rent payment February',         'COMPLETED', 6, '2024-02-01 10:30:00'),
-- Laura deposits
('TXN-2024-000003',  3,  NULL, 1, 2800.00, 'EUR',    410.75,  3210.75, 'Salary deposit January',        'COMPLETED', 6, '2024-01-31 09:05:00'),
-- Laura withdraws cash
('TXN-2024-000004',  3,  NULL, 2,  500.00, 'EUR',   3210.75,  2710.75, 'ATM withdrawal',                'COMPLETED', NULL, '2024-02-05 14:20:00'),
-- Transfer: Ahmed savings → Ahmed checking
('TXN-2024-000005',  2,  1,   3, 1000.00, 'EUR',   8300.00,  7300.00, 'Transfer to checking account',  'COMPLETED', 7, '2024-02-10 11:00:00'),
('TXN-2024-000006',  1,  2,   4, 1000.00, 'EUR',  14520.50, 15520.50, 'Transfer from savings account', 'COMPLETED', 7, '2024-02-10 11:00:01'),
-- James large deposit
('TXN-2024-000007',  5,  NULL, 1, 10000.00,'EUR',  35000.00, 45000.00, 'Business revenue deposit',      'COMPLETED', 8, '2024-02-12 09:30:00'),
-- Card payment - Priya
('TXN-2024-000008', 14,  NULL, 9,   75.40, 'EUR',   1275.40,  1200.00, 'Amazon.de purchase',            'COMPLETED', NULL, '2024-02-14 16:45:00'),
-- Monthly fee
('TXN-2024-000009',  3,  NULL, 7,    5.00, 'EUR',   2710.75,  2705.75, 'Monthly account maintenance fee','COMPLETED', NULL, '2024-02-28 00:00:00'),
-- Interest credit on Savings
('TXN-2024-000010',  4,  NULL, 8,   25.00, 'EUR',  11975.00, 12000.00, 'Monthly interest credit',       'COMPLETED', NULL, '2024-02-29 00:00:01'),
-- Fatima deposits
('TXN-2024-000011',  9,  NULL, 1,  500.00, 'EUR',   2080.00,  2580.00, 'Cash deposit',                  'COMPLETED', 6, '2024-03-01 10:00:00'),
-- Michael withdraws
('TXN-2024-000012', 11,  NULL, 2, 2000.00, 'EUR',  33500.00, 31500.00, 'Cash withdrawal for renovation', 'COMPLETED', NULL, '2024-03-05 12:00:00'),
-- Carlos business transfer out
('TXN-2024-000013',  8,  NULL, 3, 5000.00, 'EUR', 125000.00,120000.00, 'Supplier payment',               'COMPLETED', 8, '2024-03-10 09:00:00'),
-- David business deposit
('TXN-2024-000014', 13,  NULL, 1, 8000.00, 'EUR',  80000.00, 88000.00, 'Client payment received',        'COMPLETED', 8, '2024-03-15 14:00:00'),
-- Failed transaction
('TXN-2024-000015', 14,  NULL, 2, 5000.00, 'EUR',   1200.00,  1200.00, 'Withdrawal declined - insufficient funds', 'FAILED', NULL, '2024-03-20 11:00:00');

-- ============================================================
-- CARDS
-- ============================================================
INSERT INTO cards (account_id, card_number, card_type, card_network, expiry_date, cvv_hash, daily_limit, status, issued_date) VALUES
(1,  '4111111111111001', 'DEBIT',  'VISA',       '2027-01-31', '$2b$10$hash001', 2000.00, 'ACTIVE',  '2020-01-10'),
(2,  '4111111111111002', 'DEBIT',  'VISA',       '2027-01-31', '$2b$10$hash002',  500.00, 'ACTIVE',  '2020-01-10'),
(3,  '5500111111111003', 'DEBIT',  'MASTERCARD', '2026-05-31', '$2b$10$hash003', 1500.00, 'ACTIVE',  '2019-05-22'),
(3,  '5500111111111004', 'CREDIT', 'MASTERCARD', '2026-05-31', '$2b$10$hash004', 5000.00, 'ACTIVE',  '2020-01-01'),
(5,  '4111111111111005', 'DEBIT',  'VISA',       '2025-03-31', '$2b$10$hash005', 3000.00, 'EXPIRED', '2018-03-15'),
(7,  '5500111111111006', 'DEBIT',  'MASTERCARD', '2028-08-31', '$2b$10$hash006', 2000.00, 'ACTIVE',  '2021-08-05'),
(14, '4111111111111007', 'DEBIT',  'VISA',       '2028-06-30', '$2b$10$hash007', 1000.00, 'ACTIVE',  '2023-06-01');

-- ============================================================
-- LOAN TYPES
-- ============================================================
INSERT INTO loan_types (type_name, interest_rate, max_amount, max_term_months, requires_collateral) VALUES
('Personal Loan',   8.50,   50000.00,  84, 0),
('Mortgage',        3.75, 1000000.00, 360, 1),
('Auto Loan',       5.99,  100000.00,  72, 1),
('Business Loan',   6.50,  500000.00, 120, 1),
('Student Loan',    4.25,   30000.00, 120, 0);

-- ============================================================
-- LOANS
-- ============================================================
INSERT INTO loans
    (loan_number, customer_id, account_id, loan_type_id, branch_id, approved_by,
     principal_amount, interest_rate, term_months, monthly_payment,
     outstanding_balance, disbursed_date, maturity_date, status)
VALUES
('LN-2022-0001', 1, 1, 1, 1, 4,  15000.00, 8.50, 36,  473.11,  9000.00, '2022-03-01', '2025-03-01', 'ACTIVE'),
('LN-2021-0002', 2, 3, 2, 1, 4, 250000.00, 3.75,240, 1472.20,230000.00, '2021-06-01', '2041-06-01', 'ACTIVE'),
('LN-2023-0003', 4, 7, 3, 2, 5,  28000.00, 5.99, 60,  541.20,  21500.00,'2023-01-15', '2028-01-15', 'ACTIVE'),
('LN-2023-0004', 5, 8, 4, 3, 4, 100000.00, 6.50, 60, 1955.04,  85000.00,'2023-04-01', '2028-04-01', 'ACTIVE'),
('LN-2024-0005', 10,14, 1, 1, 4,   5000.00, 8.50, 24,  226.98,   4700.00,'2024-01-10', '2026-01-10', 'ACTIVE'),
('LN-2020-0006', 7, 11, 2, 4, 4, 180000.00, 3.75,300, 1013.34,  95000.00,'2020-07-01', '2045-07-01', 'ACTIVE'),
-- Rejected
('LN-2024-0007', 6, 9, 1, 1, 4,  10000.00, 8.50, 36,  315.41,   0.00,    NULL,          NULL,         'REJECTED');

-- ============================================================
-- LOAN REPAYMENT SCHEDULE (sample - first 3 installments per active loan)
-- ============================================================
INSERT INTO loan_payments
    (loan_id, installment_no, due_date, principal_amount, interest_amount, total_due, paid_amount, paid_date, status, transaction_id)
VALUES
-- Loan 1 (Ahmed - Personal)
(1, 1, '2022-04-01', 367.86, 106.25,  473.11,  473.11, '2022-04-01', 'PAID',    1),
(1, 2, '2022-05-01', 370.47, 102.64,  473.11,  473.11, '2022-05-02', 'PAID',    1),
(1, 3, '2022-06-01', 373.10,  100.01, 473.11,  473.11, '2022-06-01', 'PAID',    1),
-- Loan 2 (Laura - Mortgage)
(2, 1, '2021-07-01', 690.53, 781.25, 1472.20, 1472.20, '2021-07-01', 'PAID',    3),
(2, 2, '2021-08-01', 692.69, 779.51, 1472.20, 1472.20, '2021-08-02', 'PAID',    3),
(2, 3, '2021-09-01', 694.85, 777.35, 1472.20, 1472.20, '2021-09-01', 'PAID',    3),
-- Loan 5 (Priya - overdue)
(5, 1, '2024-02-10',  207.48, 35.42,  242.90,  242.90, '2024-02-10', 'PAID',   11),
(5, 2, '2024-03-10',  208.95, 33.95,  242.90,    0.00,  NULL,         'OVERDUE', NULL);

-- ============================================================
-- END OF SCRIPT 02
-- ============================================================