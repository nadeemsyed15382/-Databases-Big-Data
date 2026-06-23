# Design and Implementation of a Relational Banking System Database

An enterprise-grade, highly normalized relational database design for a modern retail and corporate banking system, implemented in MySQL. 

Designed and developed by **Nadeem Syed** for the *B103 Databases & Big Data* assignment.

---

## 📌 Project Overview
This project models a relational database for a banking institution. It covers essential entities such as customers, branches, accounts, transactions, cards, loans, repayments, and employee hierarchies. It implements relational integrity constraints, indexes for query optimization, views for summary reporting, and audit logging to track modifications.

---

## 🗂️ File Structure
The project files are organized as follows:

*   **`01_create_db.sql`**: Script to initialize the `banking_system` database, create all 16 tables with foreign keys and constraints, and configure query optimization indexes.
*   **`02_insert_data.sql`**: Seeds the database with realistic sample data including country lookups, cities, bank branches, departments, employee structures, customer accounts, transaction histories, credit/debit cards, and loans.
*   **`03_stored_procedures_triggers.sql`**: Placeholder script reserved for stored procedures (e.g., fund transfers) and auditing triggers.
*   **`04_queries.sql`**: Script for analytical queries and reports.
*   **`SCRIPT_05_views_and_demo.sql`**: Defines reporting views (`vw_account_summary`, `vw_active_loans`) and demonstrates transactional operations (e.g. executing a fund transfer, checking audit logs).
*   **`results/`**: Directory containing screenshots of the execution outputs, ER diagrams, and system performance verifications:
    *   `ER Diagram.png`: The visual entity-relationship structure.
    *   `Db creation.png` & `Tables Creation.png`: Successful schema initialization.
    *   `Values inserted.png`: Seed data insertion confirmation.
    *   `Views.png`: Verification of the view outputs.
    *   `transfer_procedure.png` & `procedures and triggers created.png`: Execution output for stored procedures.
    *   `audit_logs.png`: Demonstrates automatic triggers tracking database updates.
    *   `loan health.png`: Visualization of active loans and payment schedules.
    *   `queries.png`, `queries1.png`, `queries2.png`, `queries3.png`, `queries4.png`: Visual representations of operational queries.

---

## 📐 Database Schema & Architecture

The database is built on **16 relational tables** designed to prevent redundancy, maintain high performance, and enforce data integrity:

```
┌────────────────────────────────────────────────────────┐
│                        LOCATION                        │
│  [countries] ───< [cities] ───< [customer_addresses]   │
└──────────────────────────┬─────────────────────────────┘
                           │ (via city_id)
                           ▼
┌────────────────────────────────────────────────────────┐
│                   BRANCH & EMPLOYEES                   │
│   [branches] ───< [employees] (Self-referencing for    │
│       │               │        manager hierarchy)      │
│       │               ▼                                │
│       │          [departments]                         │
└───────┼────────────────────────────────────────────────┘
        │
        ├─────────────────────────┐
        ▼                         ▼
┌──────────────────┐      ┌───────────────┐
│     CUSTOMER     │      │   ACCOUNTS    │
│   [customers] ───┼─────>│  [accounts]  ─┼─< [account_types]
└──────────────────┘      └───────┬───────┘
                                  │
         ┌────────────────────────┼────────────────────────┐
         ▼                        ▼                        ▼
┌──────────────────┐      ┌───────────────┐        ┌───────────────┐
│      CARDS       │      │  TRANSACTIONS │        │     LOANS     │
│    [cards]       │      │[transactions] │        │   [loans]     │
└──────────────────┘      └───────┬───────┘        └───────┬───────┘
                                  │ (via tx_type_id)       │
                                  ▼                        ▼
                          [transaction_types]      [loan_payments]
                                                   [loan_types]
```

### Key Entities
1.  **Geography & Branches**: `countries`, `cities`, and `branches` model the physical layout of the bank.
2.  **Employees**: `employees` utilizes a self-referencing relationship (`manager_id` -> `employee_id`) to track management structures, coupled with `departments`.
3.  **Customers**: `customers` linked to multiple addresses in `customer_addresses` (1-to-many relationship supporting types like HOME, WORK, etc.).
4.  **Accounts**: `accounts` mapped to specific `account_types` (Savings, Checking, Business, etc.), featuring strict check constraints (`balance >= 0`).
5.  **Transactions**: `transactions` detailing financial interactions (deposits, transfers, withdrawals, card payments) mapped to `transaction_types`.
6.  **Cards**: `cards` tracking physical Visa/Mastercard issue status, daily transaction limits, and encrypted CVVs.
7.  **Loans**: `loans`, `loan_types`, and `loan_payments` managing loan disbursement, interest rates, term lengths, and amortization schedules.
8.  **Security**: `audit_log` records system activity using `JSON` columns to document old and new records following database mutations (inserts, updates, deletes).

---

## ⚡ Performance Optimization (Indexes)
To ensure fast retrieval under heavy loads, custom indexes are defined beyond primary and unique constraints:
*   `idx_customers_name`: Speeds up customer lookups by first and last name.
*   `idx_accounts_cust`: Optimizes retrieval of accounts owned by specific customers.
*   `idx_tx_account_date`: Accelerates chronological ledger history for specific accounts.
*   `idx_tx_date`: Optimizes searches for transactions occurring within dynamic date ranges.
*   `idx_loans_customer`: Speeds up credit checks and outstanding loan balances per customer.
*   `idx_lp_due_status`: Rapidly scans for late or overdue loan installments.
*   `idx_audit_table_rec`: Direct target access for administrative auditing.

---

## 🚀 Setup & Execution Guide

### Prerequisites
*   MySQL Server (version 8.0 or higher recommended)
*   A database client (MySQL Workbench, DBeaver, or command line interface)

### Step-by-Step Installation
Run the SQL scripts in the following order:

1.  **Initialize Database & Tables**:
    ```bash
    mysql -u [username] -p < 01_create_db.sql
    ```
2.  **Insert Seed Data**:
    ```bash
    mysql -u [username] -p < 02_insert_data.sql
    ```
3.  **Procedures & Triggers**:
    ```bash
    mysql -u [username] -p < 03_stored_procedures_triggers.sql
    ```
4.  **Analytical Reports (Optional)**:
    ```bash
    mysql -u [username] -p < 04_queries.sql
    ```
5.  **Run Demo Views and Verification Queries**:
    ```bash
    mysql -u [username] -p < SCRIPT_05_views_and_demo.sql
    ```

---

## 📈 Verification & Demo Details
*   **Account Summary View (`vw_account_summary`)**: Consolidates customer data with accounts, balances, and branches. Run `SELECT * FROM vw_account_summary ORDER BY balance DESC;` to view high-value account holders.
*   **Active Loans View (`vw_active_loans`)**: Tracks risk exposure by displaying active loans, monthly payments, and approving loan officers.
*   **Fund Transfer (`sp_transfer_funds`)**: Validates transaction mechanisms. Run the demo script to process a fund transfer and observe automated balance adjustments and logs.
*   **Audit Logging**: Verify triggers by querying the `audit_log` table to see change tracking in JSON format (`old_values` and `new_values`).
