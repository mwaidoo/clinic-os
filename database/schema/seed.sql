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

INSERT INTO
    patient (
        title,
        suffix,
        first_name,
        last_name,
        middle_name,
        first_alias,
        last_alias,
        birth_date,
        address_line_1,
        address_line_2,
        city,
        state,
        postal_code
    )
VALUES
    (
        'Mr.',
        NULL,
        'John',
        'Doe',
        'A.',
        NULL,
        NULL,
        '1980-01-01',
        '123 Main St',
        NULL,
        'Anytown',
        'CA',
        '12345'
    ),
    (
        'Ms.',
        NULL,
        'Jane',
        'Smith',
        NULL,
        NULL,
        NULL,
        '1990-02-02',
        '456 Elm St',
        NULL,
        'Othertown',
        'NY',
        '67890'
    ),
    (
        'Dr.',
        NULL,
        'Alice',
        'Johnson',
        NULL,
        NULL,
        NULL,
        '1975-03-03',
        '789 Oak St',
        NULL,
        'Sometown',
        'TX',
        '54321'
    ),
    (
        'Mrs.',
        NULL,
        'Emily',
        'Brown',
        NULL,
        NULL,
        NULL,
        '1985-04-04',
        '321 Pine St',
        NULL,
        'Anycity',
        'FL',
        '98765'
    ),
    (
        'Mr.',
        NULL,
        'Michael',
        'Davis',
        NULL,
        NULL,
        NULL,
        '1995-05-05',
        '654 Cedar St',
        NULL,
        'Othercity',
        'WA',
        '24680'
    );

INSERT INTO
    provider (
        npi,
        first_name,
        last_name,
        qualification
    )
VALUES
    ('1234567890', 'John', 'Doe', 'MD'),
    (
        '0987654321',
        'Jane',
        'Smith',
        'DO',
    ),
    (
        '1122334455',
        'Alice',
        'Johnson',
        'NP',
    );

INSERT INTO
    medical_order (
        patient_id,
        order_type_id,
        completion_status_id,
        authorization_status_id,
        urgency_id,
        ordering_npi,
    )
VALUES
    (1, 1, 1, 1, 1, '1234567890'),
    (2, 1, 1, 1, 1, '1234567890');

