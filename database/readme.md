Naming Conventions
- name tables with nouns in singular form
- name single-column, non-foreign, primary keys id
- name foreign keys <origin>_id with the following exceptions: 
    - medical_order (id) = order_id
    - order_type (id) = type_id
- name DATE and DATETIME columns <description>_date
- name outside/alternate IDs <description>_no

Case Conventions
- use snake_case for table names
- use snake_case for column names
- use capital letters for SQL



