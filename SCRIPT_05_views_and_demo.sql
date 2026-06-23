-- ============================================================
-- BANKING SYSTEM — Final Demo Queries
-- Run this after all 4 main scripts
-- ============================================================

USE banking_system;

-- ============================================================
-- STEP 1: CREATE VIEWS
-- ============================================================

CREATE OR REPLACE VIEW vw_account_summary AS
SELECT
    a.account_id,
    a.account_number,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.email,
    at.type_name                            AS account_type,
    a.balance,
    a.currency,
    a.status,
    b.branch_name,
    a.opened_date
FROM accounts      a
JOIN customers     c  ON a.customer_id     = c.customer_id
JOIN account_types at ON a.account_type_id = at.account_type_id
JOIN branches      b  ON a.branch_id       = b.branch_id;

CREATE OR REPLACE VIEW vw_active_loans AS
SELECT
    l.loan_id,
    l.loan_number,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    lt.type_name                            AS loan_type,
    l.principal_amount,
    l.outstanding_balance,
    l.interest_rate,
    l.monthly_payment,
    l.maturity_date,
    b.branch_name,
    CONCAT(e.first_name, ' ', e.last_name) AS approved_by
FROM loans      l
JOIN customers  c  ON l.customer_id  = c.customer_id
JOIN loan_types lt ON l.loan_type_id = lt.loan_type_id
JOIN branches   b  ON l.branch_id    = b.branch_id
LEFT JOIN employees e ON l.approved_by = e.employee_id
WHERE l.status = 'ACTIVE';

-- ============================================================
-- STEP 2: QUERY THE VIEWS
-- ============================================================
SELECT * FROM vw_account_summary ORDER BY balance DESC;

SELECT * FROM vw_active_loans ORDER BY outstanding_balance DESC;

-- ============================================================
-- STEP 3: TEST STORED PROCEDURE — FUND TRANSFER
-- ============================================================

CALL sp_transfer_funds(1, 3, 500.00, 'Test transfer Ahmed to Laura', 6, @status, @message);
SELECT @status AS transfer_status, @message AS transfer_message;

-- ============================================================
-- STEP 4: CHECK AUDIT LOG (proves triggers are working)
-- ============================================================

SELECT * FROM audit_log ORDER BY changed_at DESC LIMIT 10;

-- ============================================================
-- END
-- ============================================================