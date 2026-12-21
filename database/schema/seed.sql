USE clinic_os_dev;

INSERT INTO
    order_type (code, name, description)
VALUES
    (
        'LAB',
        'Laboratory Test',
        'A test performed in a laboratory setting.'
    ),
    (
        'RAD',
        'Radiology Test',
        'A test performed in a radiology setting.'
    ),
    (
        'PROC',
        'Procedure',
        'A medical procedure performed on a patient.'
    ),
    (
        'CONSULT',
        'Consultation',
        'A consultation with a specialist or other healthcare provider.'
    );

INSERT INTO
    urgency (code, name, description)
VALUES
    ('STAT', 'Stat', 'Immediate attention required.'),
    ('ROUTINE', 'Routine', 'Standard processing time.'),
    (
        'URGENT',
        'Urgent',
        'Requires prompt attention but not immediate.'
    ),
    (
        'ASAP',
        'As Soon As Possible',
        'Needs to be addressed as soon as possible, but not necessarily immediately.'
    ),
    (
        'TIMED',
        'Timed',
        'Must be completed within a specific timeframe.'
    );

INSERT INTO
    authorization_status (code, name, description)
VALUES
    ('PENDING', 'Pending', 'Authorization is pending.'),
    (
        'APPROVED',
        'Approved',
        'Authorization has been approved.'
    ),
    (
        'DENIED',
        'Denied',
        'Authorization has been denied.'
    ),
    (
        'EXPIRED',
        'Expired',
        'Authorization has expired.'
    ),
    (
        'REVOKED',
        'Revoked',
        'Authorization has been revoked.'
    ),
    (
        'NOT_REQUIRED',
        'Not Required',
        'Authorization is not required for this order.'
    );

INSERT INTO
    completion_status (code, name, description)
VALUES
    (
        'PENDING',
        'Pending',
        'Order is pending completion.'
    ),
    (
        'COMPLETED',
        'Completed',
        'Order has been completed.'
    ),
    (
        'CANCELLED',
        'Cancelled',
        'Order has been cancelled.'
    ),
    (
        'IN_PROGRESS',
        'In Progress',
        'Order is currently in progress.'
    ),
    (
        'ON_HOLD',
        'On Hold',
        'Order is currently on hold.'
    ),
    (
        'FAILED',
        'Failed',
        'Order has failed to complete.'
    ),
    (
        'PARTIALLY_COMPLETED',
        'Partially Completed',
        'Order has been partially completed.'
    ),
    (
        'REQUIRES_FOLLOW_UP',
        'Requires Follow-Up',
        'Order requires follow-up action or additional steps to be completed.'
    );

