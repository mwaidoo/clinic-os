
from database.connection import get_connection


def get_all_orders():

    connection = None
    cursor = None

    try:
        connection = get_connection()

        # Dictionary cursor returns rows as dictionaries
        cursor = connection.cursor(dictionary=True)

        query = """
            SELECT
                mo.id,
                mo.ordering_npi,
                mo.servicing_npi,
                mo.created_at,
                mo.recommended_completion_date,
                mo.expires_on,
                ul.name AS urgency_name,
                c.name AS category_name

            FROM medical_order mo

            JOIN urgency_level ul
                ON mo.urgency_level_id = ul.id

            JOIN category c
                ON mo.category_id = c.id

            ORDER BY mo.created_at DESC
        """

        cursor.execute(query)

        orders = cursor.fetchall()

        return orders

    finally:

        if cursor is not None:
            cursor.close()

        if connection is not None and connection.is_connected():
            connection.close()


def get_order_by_id(order_id):

    connection = None
    cursor = None

    try:
        connection = get_connection()
        cursor = connection.cursor(dictionary=True)

        query = """
            SELECT
                mo.id,
                mo.policy_set_id,
                mo.ordering_npi,
                mo.servicing_npi,
                mo.service_location_id,
                mo.created_at,
                mo.recommended_completion_date,
                mo.expires_on,

                ul.name AS urgency_name,
                c.name AS category_name,

                cs.name AS completion_status

            FROM medical_order mo

            JOIN urgency_level ul
                ON mo.urgency_level_id = ul.id

            JOIN category c
                ON mo.category_id = c.id

            LEFT JOIN medical_order_completion_status mocs
                ON mocs.id = (
                    SELECT mocs2.id
                    FROM medical_order_completion_status mocs2
                    WHERE mocs2.medical_order_id = mo.id
                    ORDER BY mocs2.updated_at DESC, mocs2.id DESC
                    LIMIT 1
                )

            LEFT JOIN completion_status cs
                ON mocs.completion_status_id = cs.id

            WHERE mo.id = %s
        """

        cursor.execute(query, (order_id,))

        order = cursor.fetchone()

        return order

    finally:

        if cursor is not None:
            cursor.close()

        if connection is not None and connection.is_connected():
            connection.close()


def get_services_by_order_id(order_id):

    connection = None
    cursor = None

    try:
        connection = get_connection()
        cursor = connection.cursor(dictionary=True)

        query = """
            SELECT
                s.id AS service_id,
                s.cpt_id,
                s.units,

                CASE
                    WHEN covered.id IS NOT NULL THEN 'Covered'
                    WHEN non_covered.id IS NOT NULL THEN 'Non-covered'
                    ELSE 'Undetermined'
                END AS coverage_status,

                covered.maximum_allowable_amount,
                covered.coinsurance_rate,
                covered.copay_amount,
                covered.deductible_applies,

                CASE
                    WHEN exemption.id IS NOT NULL THEN 'Exempt'
                    WHEN auth.id IS NOT NULL THEN 'Authorization Required'
                    ELSE 'Not Determined'
                END AS authorization_status

            FROM service s

            LEFT JOIN covered_service covered
                ON covered.service_id = s.id

            LEFT JOIN non_covered_service non_covered
                ON non_covered.service_id = s.id

            LEFT JOIN authorization_exemption exemption
                ON exemption.service_id = s.id

            LEFT JOIN authorization_request auth
                ON auth.service_id = s.id

            WHERE s.medical_order_id = %s

            ORDER BY s.id
        """

        cursor.execute(query, (order_id,))

        services = cursor.fetchall()

        return services

    finally:

        if cursor is not None:
            cursor.close()

        if connection is not None and connection.is_connected():
            connection.close()


def get_authorizations_by_order_id(order_id):

    connection = None
    cursor = None

    try:
        connection = get_connection()
        cursor = connection.cursor(dictionary=True)

        query = """
            SELECT
                ar.id AS authorization_request_id,
                ar.units_requested,
                ar.created_at,

                s.id AS service_id,
                s.cpt_id,

                sub.tracking_code,
                sub.submitted_at,

                approval.approval_code,
                approval.units_approved,
                approval.decision_at AS approval_decision_at,
                approval.effective_date,
                approval.expiration_date,

                denial.reason AS denial_reason,
                denial.final AS denial_final,
                denial.decision_at AS denial_decision_at

            FROM authorization_request ar

            JOIN service s
                ON ar.service_id = s.id

            LEFT JOIN authorization_submission sub
                ON sub.authorization_request_id = ar.id

            LEFT JOIN approval
                ON approval.authorization_request_id = ar.id

            LEFT JOIN denial
                ON denial.authorization_request_id = ar.id

            WHERE s.medical_order_id = %s

            ORDER BY ar.created_at DESC, ar.id DESC
        """

        cursor.execute(query, (order_id,))

        authorizations = cursor.fetchall()

        return authorizations

    finally:

        if cursor is not None:
            cursor.close()

        if connection is not None and connection.is_connected():
            connection.close()


def get_denials_by_order_id(order_id):

    connection = None
    cursor = None

    try:
        connection = get_connection()
        cursor = connection.cursor(dictionary=True)

        query = """
            SELECT
                d.id AS denial_id,
                d.authorization_request_id,
                d.reason,
                d.final,
                d.decision_at,

                ar.units_requested,

                s.cpt_id,

                a.id AS appeal_id,
                a.submitted_at AS appeal_submitted_at

            FROM denial d

            JOIN authorization_request ar
                ON d.authorization_request_id = ar.id

            JOIN service s
                ON ar.service_id = s.id

            LEFT JOIN appeal a
                ON a.denial_id = d.id

            WHERE s.medical_order_id = %s

            ORDER BY d.decision_at DESC, d.id DESC

        """

        cursor.execute(query, (order_id,))

        denials = cursor.fetchall()

        return denials

    finally:

        if cursor is not None:
            cursor.close()

        if connection is not None and connection.is_connected():
            connection.close()
