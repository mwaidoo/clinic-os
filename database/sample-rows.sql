USE order_db;\
\
INSERT INTO urgency_level (code, name, description)\
VALUES\
    ('ROUTINE', 'Routine', 'Standard processing priority'),\
    ('URGENT', 'Urgent', 'Requires expedited processing'),\
    ('STAT', 'STAT', 'Requires immediate attention');\
\
INSERT INTO category (code, name, description)\
VALUES\
    ('IMAGING', 'Imaging', 'Diagnostic imaging services'),\
    ('LAB', 'Laboratory', 'Laboratory testing services'),\
    ('SPECIALTY', 'Specialty', 'Specialty medical services'),\
    ('THERAPY', 'Therapy', 'Physical or occupational therapy');\
\
INSERT INTO completion_status (code, name, description)\
VALUES\
    ('PENDING', 'Pending', 'Order has not been completed'),\
    ('IN_PROGRESS', 'In Progress', 'Order is currently being processed'),\
    ('COMPLETED', 'Completed', 'Order has been completed'),\
    ('CANCELLED', 'Cancelled', 'Order has been cancelled'),\
    ('EXPIRED', 'Expired', 'Order has expired');\
\
INSERT INTO medical_order (\
    policy_set_id,\
    urgency_level_id,\
    category_id,\
    ordering_npi,\
    servicing_npi,\
    service_location_id,\
    recommended_completion_date,\
    expires_on\
)\
VALUES\
(\
    1, 1, 1,\
    '1234567890',\
    '9876543210',\
    101,\
    '2026-12-05',\
    '2027-01-05'\
),\
(\
    1, 2, 2,\
    '1234567890',\
    '9876543211',\
    102,\
    '2026-11-30',\
    '2026-12-30'\
),\
(\
    2, 3, 3,\
    '1111111111',\
    '2222222222',\
    103,\
    '2026-11-29',\
    '2026-12-29'\
);}

INSERT INTO medical_order_completion_status (
    medical_order_id,
    completion_status_id
)
VALUES
    (1, 1),
    (2, 2),
    (3, 1);

INSERT INTO service (
    medical_order_id,
    cpt_id,
    units
)
VALUES
    (1, 70551, 1),
    (1, 72148, 2),
    (2, 80053, 1),
    (3, 99214, 1);

INSERT INTO covered_service (
    service_id,
    maximum_allowable_amount,
    coinsurance_rate,
    copay_amount,
    deductible_applies
)
VALUES
    (1, 1200.00, 20.00, 40.00, TRUE),
    (3, 150.00, 10.00, 20.00, FALSE);

INSERT INTO non_covered_service (
    service_id
)
VALUES
    (2);

INSERT INTO authorization_exemption (
    service_id
)
VALUES
    (1);

INSERT INTO authorization_request (
    service_id,
    units_requested
)
VALUES (
    2,
    2
);

INSERT INTO authorization_submission (
    authorization_request_id,
    tracking_code
)
VALUES (
    1,
    'AUTH-TEST-001'
);

INSERT INTO approval (
    authorization_request_id,
    approval_code,
    units_approved,
    effective_date,
    expiration_date
)
VALUES (
    1,
    'APP-TEST-001',
    2,
    '2026-11-28',
    '2027-11-28'
);

USE order_db;

INSERT INTO denial (
    authorization_request_id,
    reason,
    final
)
VALUES (
    1,
    'Additional clinical documentation required.',
    FALSE
);

INSERT INTO appeal (
    denial_id
)
VALUES (
    1
);