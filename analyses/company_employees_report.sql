SELECT * FROM {{ref('stg_customers')}}

-- dbt build --select company_employees_report