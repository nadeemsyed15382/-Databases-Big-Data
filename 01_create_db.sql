-- ============================================================
-- BANKING SYSTEM DATABASE
-- Script 01: Database & Table Creation
-- Author: Nadeem Syed
-- Description: B103 Databases & Big Data - Assignment
-- ============================================================

DROP DATABASE IF EXISTS banking_system;
CREATE DATABASE banking_system
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE banking_system;

-- ============================================================
-- TABLE 1: COUNTRIES
-- ============================================================
CREATE TABLE countries (
    country_id      TINYINT UNSIGNED    NOT NULL AUTO_INCREMENT,
    country_code    CHAR(2)             NOT NULL,   -- ISO 3166-1 alpha-2
    country_name    VARCHAR(100)        NOT NULL,
    PRIMARY KEY (country_id),
    UNIQUE KEY uq_country_code (country_code)
);

-- ============================================================
-- TABLE 2: CITIES
-- ============================================================
CREATE TABLE cities (
    city_id         SMALLINT UNSIGNED   NOT NULL AUTO_INCREMENT,
    city_name       VARCHAR(100)        NOT NULL,
    country_id      TINYINT UNSIGNED    NOT NULL,
    PRIMARY KEY (city_id),
    CONSTRAINT fk_cities_country
        FOREIGN KEY (country_id) REFERENCES countries (country_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- ============================================================
-- TABLE 3: BRANCHES
-- ============================================================
CREATE TABLE branches (
    branch_id       SMALLINT UNSIGNED   NOT NULL AUTO_INCREMENT,
    branch_name     VARCHAR(150)        NOT NULL,
    branch_code     VARCHAR(10)         NOT NULL,  -- e.g. BRL-001
    address_line    VARCHAR(255)        NOT NULL,
    city_id         SMALLINT UNSIGNED   NOT NULL,
    phone           VARCHAR(20)         NULL,
    email           VARCHAR(150)        NULL,
    opened_date     DATE                NOT NULL,
    is_active       TINYINT(1)          NOT NULL DEFAULT 1,
    PRIMARY KEY (branch_id),
    UNIQUE KEY uq_branch_code (branch_code),
    CONSTRAINT fk_branches_city
        FOREIGN KEY (city_id) REFERENCES cities (city_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- ============================================================
-- TABLE 4: DEPARTMENTS
-- ============================================================
CREATE TABLE departments (
    department_id   TINYINT UNSIGNED    NOT NULL AUTO_INCREMENT,
    dept_name       VARCHAR(100)        NOT NULL,  -- Retail, Loans, IT, HR …
    PRIMARY KEY (department_id)
);

-- ============================================================
-- TABLE 5: EMPLOYEES
-- ============================================================
CREATE TABLE employees (
    employee_id     INT UNSIGNED        NOT NULL AUTO_INCREMENT,
    first_name      VARCHAR(80)         NOT NULL,
    last_name       VARCHAR(80)         NOT NULL,
    email           VARCHAR(150)        NOT NULL,
    phone           VARCHAR(20)         NULL,
    hire_date       DATE                NOT NULL,
    job_title       VARCHAR(100)        NOT NULL,
    salary          DECIMAL(12,2)       NOT NULL,
    branch_id       SMALLINT UNSIGNED   NOT NULL,
    department_id   TINYINT UNSIGNED    NOT NULL,
    manager_id      INT UNSIGNED        NULL,      -- self-referencing hierarchy
    is_active       TINYINT(1)          NOT NULL DEFAULT 1,
    PRIMARY KEY (employee_id),
    UNIQUE KEY uq_emp_email (email),
    CONSTRAINT fk_emp_branch
        FOREIGN KEY (branch_id) REFERENCES branches (branch_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_emp_dept
        FOREIGN KEY (department_id) REFERENCES departments (department_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_emp_manager
        FOREIGN KEY (manager_id) REFERENCES employees (employee_id)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- ============================================================
-- TABLE 6: CUSTOMERS
-- ============================================================
CREATE TABLE customers (
    customer_id     INT UNSIGNED        NOT NULL AUTO_INCREMENT,
    first_name      VARCHAR(80)         NOT NULL,
    last_name       VARCHAR(80)         NOT NULL,
    date_of_birth   DATE                NOT NULL,
    gender          ENUM('M','F','O')   NOT NULL,
    email           VARCHAR(150)        NOT NULL,
    phone           VARCHAR(20)         NOT NULL,
    national_id     VARCHAR(50)         NOT NULL,  -- passport or ID number
    branch_id       SMALLINT UNSIGNED   NOT NULL,  -- home branch
    created_at      DATETIME            NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      DATETIME            NOT NULL DEFAULT CURRENT_TIMESTAMP
                                                   ON UPDATE CURRENT_TIMESTAMP,
    is_active       TINYINT(1)          NOT NULL DEFAULT 1,
    PRIMARY KEY (customer_id),
    UNIQUE KEY uq_cust_email   (email),
    UNIQUE KEY uq_cust_natid   (national_id),
    CONSTRAINT fk_cust_branch
        FOREIGN KEY (branch_id) REFERENCES branches (branch_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- ============================================================
-- TABLE 7: CUSTOMER ADDRESSES  (normalised – one customer, many addresses)
-- ============================================================
CREATE TABLE customer_addresses (
    address_id      INT UNSIGNED        NOT NULL AUTO_INCREMENT,
    customer_id     INT UNSIGNED        NOT NULL,
    address_type    ENUM('HOME','WORK','OTHER') NOT NULL DEFAULT 'HOME',
    address_line1   VARCHAR(255)        NOT NULL,
    address_line2   VARCHAR(255)        NULL,
    city_id         SMALLINT UNSIGNED   NOT NULL,
    postal_code     VARCHAR(20)         NULL,
    is_primary      TINYINT(1)          NOT NULL DEFAULT 0,
    PRIMARY KEY (address_id),
    CONSTRAINT fk_addr_customer
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_addr_city
        FOREIGN KEY (city_id) REFERENCES cities (city_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- ============================================================
-- TABLE 8: ACCOUNT TYPES
-- ============================================================
CREATE TABLE account_types (
    account_type_id     TINYINT UNSIGNED    NOT NULL AUTO_INCREMENT,
    type_name           VARCHAR(80)         NOT NULL,  -- Savings, Checking, Fixed Deposit
    interest_rate       DECIMAL(5,2)        NOT NULL DEFAULT 0.00,  -- annual %
    min_balance         DECIMAL(12,2)       NOT NULL DEFAULT 0.00,
    transaction_limit   INT UNSIGNED        NULL,      -- monthly tx limit, NULL = unlimited
    description         VARCHAR(255)        NULL,
    PRIMARY KEY (account_type_id)
);

-- ============================================================
-- TABLE 9: ACCOUNTS
-- ============================================================
CREATE TABLE accounts (
    account_id          INT UNSIGNED        NOT NULL AUTO_INCREMENT,
    account_number      VARCHAR(20)         NOT NULL,  -- e.g. DE89370400440532013000
    customer_id         INT UNSIGNED        NOT NULL,
    account_type_id     TINYINT UNSIGNED    NOT NULL,
    branch_id           SMALLINT UNSIGNED   NOT NULL,
    balance             DECIMAL(15,2)       NOT NULL DEFAULT 0.00,
    currency            CHAR(3)             NOT NULL DEFAULT 'EUR',
    opened_date         DATE                NOT NULL,
    closed_date         DATE                NULL,
    status              ENUM('ACTIVE','DORMANT','CLOSED','FROZEN')
                                            NOT NULL DEFAULT 'ACTIVE',
    created_at          DATETIME            NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (account_id),
    UNIQUE KEY uq_account_number (account_number),
    CONSTRAINT fk_acc_customer
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_acc_type
        FOREIGN KEY (account_type_id) REFERENCES account_types (account_type_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_acc_branch
        FOREIGN KEY (branch_id) REFERENCES branches (branch_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_balance
        CHECK (balance >= 0)
);

-- ============================================================
-- TABLE 10: TRANSACTION TYPES
-- ============================================================
CREATE TABLE transaction_types (
    transaction_type_id TINYINT UNSIGNED    NOT NULL AUTO_INCREMENT,
    type_name           VARCHAR(80)         NOT NULL,  -- DEPOSIT, WITHDRAWAL, TRANSFER, FEE …
    direction           ENUM('CREDIT','DEBIT','BOTH') NOT NULL,
    description         VARCHAR(255)        NULL,
    PRIMARY KEY (transaction_type_id)
);

-- ============================================================
-- TABLE 11: TRANSACTIONS
-- ============================================================
CREATE TABLE transactions (
    transaction_id          BIGINT UNSIGNED     NOT NULL AUTO_INCREMENT,
    transaction_ref         VARCHAR(30)         NOT NULL,   -- unique human-readable ref
    account_id              INT UNSIGNED        NOT NULL,   -- source/affected account
    related_account_id      INT UNSIGNED        NULL,       -- destination (transfers)
    transaction_type_id     TINYINT UNSIGNED    NOT NULL,
    amount                  DECIMAL(15,2)       NOT NULL,
    currency                CHAR(3)             NOT NULL DEFAULT 'EUR',
    balance_before          DECIMAL(15,2)       NOT NULL,
    balance_after           DECIMAL(15,2)       NOT NULL,
    description             VARCHAR(255)        NULL,
    status                  ENUM('PENDING','COMPLETED','FAILED','REVERSED')
                                                NOT NULL DEFAULT 'COMPLETED',
    processed_by            INT UNSIGNED        NULL,       -- employee_id
    transaction_date        DATETIME            NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (transaction_id),
    UNIQUE KEY uq_tx_ref (transaction_ref),
    CONSTRAINT fk_tx_account
        FOREIGN KEY (account_id) REFERENCES accounts (account_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_tx_related_account
        FOREIGN KEY (related_account_id) REFERENCES accounts (account_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_tx_type
        FOREIGN KEY (transaction_type_id) REFERENCES transaction_types (transaction_type_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_tx_employee
        FOREIGN KEY (processed_by) REFERENCES employees (employee_id)
        ON UPDATE CASCADE ON DELETE SET NULL,
    CONSTRAINT chk_tx_amount CHECK (amount > 0)
);

-- ============================================================
-- TABLE 12: CARDS
-- ============================================================
CREATE TABLE cards (
    card_id         INT UNSIGNED        NOT NULL AUTO_INCREMENT,
    account_id      INT UNSIGNED        NOT NULL,
    card_number     VARCHAR(20)         NOT NULL,   -- stored hashed in production
    card_type       ENUM('DEBIT','CREDIT') NOT NULL,
    card_network    ENUM('VISA','MASTERCARD','AMEX') NOT NULL,
    expiry_date     DATE                NOT NULL,
    cvv_hash        VARCHAR(255)        NOT NULL,   -- bcrypt hash
    daily_limit     DECIMAL(10,2)       NOT NULL DEFAULT 2000.00,
    status          ENUM('ACTIVE','BLOCKED','EXPIRED','CANCELLED')
                                        NOT NULL DEFAULT 'ACTIVE',
    issued_date     DATE                NOT NULL,
    PRIMARY KEY (card_id),
    UNIQUE KEY uq_card_number (card_number),
    CONSTRAINT fk_card_account
        FOREIGN KEY (account_id) REFERENCES accounts (account_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- ============================================================
-- TABLE 13: LOAN TYPES
-- ============================================================
CREATE TABLE loan_types (
    loan_type_id        TINYINT UNSIGNED    NOT NULL AUTO_INCREMENT,
    type_name           VARCHAR(80)         NOT NULL,  -- Personal, Mortgage, Auto, Business
    interest_rate       DECIMAL(5,2)        NOT NULL,  -- annual %
    max_amount          DECIMAL(15,2)       NOT NULL,
    max_term_months     SMALLINT UNSIGNED   NOT NULL,
    requires_collateral TINYINT(1)          NOT NULL DEFAULT 0,
    PRIMARY KEY (loan_type_id)
);

-- ============================================================
-- TABLE 14: LOANS
-- ============================================================
CREATE TABLE loans (
    loan_id             INT UNSIGNED        NOT NULL AUTO_INCREMENT,
    loan_number         VARCHAR(20)         NOT NULL,
    customer_id         INT UNSIGNED        NOT NULL,
    account_id          INT UNSIGNED        NOT NULL,  -- disbursement account
    loan_type_id        TINYINT UNSIGNED    NOT NULL,
    branch_id           SMALLINT UNSIGNED   NOT NULL,
    approved_by         INT UNSIGNED        NULL,       -- employee_id
    principal_amount    DECIMAL(15,2)       NOT NULL,
    interest_rate       DECIMAL(5,2)        NOT NULL,
    term_months         SMALLINT UNSIGNED   NOT NULL,
    monthly_payment     DECIMAL(12,2)       NOT NULL,
    outstanding_balance DECIMAL(15,2)       NOT NULL,
    disbursed_date      DATE                NULL,
    maturity_date       DATE                NULL,
    status              ENUM('PENDING','APPROVED','ACTIVE','CLOSED','DEFAULTED','REJECTED')
                                            NOT NULL DEFAULT 'PENDING',
    created_at          DATETIME            NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (loan_id),
    UNIQUE KEY uq_loan_number (loan_number),
    CONSTRAINT fk_loan_customer
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_loan_account
        FOREIGN KEY (account_id) REFERENCES accounts (account_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_loan_type
        FOREIGN KEY (loan_type_id) REFERENCES loan_types (loan_type_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_loan_branch
        FOREIGN KEY (branch_id) REFERENCES branches (branch_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_loan_approver
        FOREIGN KEY (approved_by) REFERENCES employees (employee_id)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- ============================================================
-- TABLE 15: LOAN REPAYMENT SCHEDULE
-- ============================================================
CREATE TABLE loan_payments (
    payment_id          INT UNSIGNED        NOT NULL AUTO_INCREMENT,
    loan_id             INT UNSIGNED        NOT NULL,
    installment_no      SMALLINT UNSIGNED   NOT NULL,
    due_date            DATE                NOT NULL,
    principal_amount    DECIMAL(12,2)       NOT NULL,
    interest_amount     DECIMAL(12,2)       NOT NULL,
    total_due           DECIMAL(12,2)       NOT NULL,
    paid_amount         DECIMAL(12,2)       NOT NULL DEFAULT 0.00,
    paid_date           DATE                NULL,
    status              ENUM('PENDING','PAID','OVERDUE','PARTIAL')
                                            NOT NULL DEFAULT 'PENDING',
    transaction_id      BIGINT UNSIGNED     NULL,       -- links to transactions
    PRIMARY KEY (payment_id),
    UNIQUE KEY uq_loan_installment (loan_id, installment_no),
    CONSTRAINT fk_lp_loan
        FOREIGN KEY (loan_id) REFERENCES loans (loan_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_lp_transaction
        FOREIGN KEY (transaction_id) REFERENCES transactions (transaction_id)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- ============================================================
-- TABLE 16: AUDIT LOG  (immutable – never update/delete rows here)
-- ============================================================
CREATE TABLE audit_log (
    log_id          BIGINT UNSIGNED     NOT NULL AUTO_INCREMENT,
    table_name      VARCHAR(80)         NOT NULL,
    record_id       BIGINT UNSIGNED     NOT NULL,
    action          ENUM('INSERT','UPDATE','DELETE') NOT NULL,
    changed_by      INT UNSIGNED        NULL,
    old_values      JSON                NULL,
    new_values      JSON                NULL,
    changed_at      DATETIME            NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ip_address      VARCHAR(45)         NULL,
    PRIMARY KEY (log_id)
);

-- ============================================================
-- INDEXES  (performance – beyond primary & unique keys)
-- ============================================================

-- Fast customer look-ups by name
CREATE INDEX idx_customers_name   ON customers (last_name, first_name);
-- Fast account queries per customer
CREATE INDEX idx_accounts_cust    ON accounts  (customer_id);
-- Fast transaction history per account
CREATE INDEX idx_tx_account_date  ON transactions (account_id, transaction_date);
-- Fast transaction history for a given date range
CREATE INDEX idx_tx_date          ON transactions (transaction_date);
-- Loan queries per customer
CREATE INDEX idx_loans_customer   ON loans (customer_id);
-- Overdue payment detection
CREATE INDEX idx_lp_due_status    ON loan_payments (due_date, status);
-- Audit log queries per table+record
CREATE INDEX idx_audit_table_rec  ON audit_log (table_name, record_id);

-- ============================================================
-- END OF SCRIPT 01
-- ============================================================