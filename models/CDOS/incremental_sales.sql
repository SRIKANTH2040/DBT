{{
    config(
        materialized='incremental',
        unique_key='CUSTOMERID',
        alias='incr_customers',
        transient= false
    )
}}

with incr_customer as (

    select
        CUSTOMERID,
        FIRSTNAME,
        LASTNAME,
        EMAIL,
        PHONE,
        ADDRESS,
        CITY,
        STATE,
        ZIPCODE,
        UPDATED_AT,
        CURRENT_TIMESTAMP as LOAD_DATE
    from {{ ref('stg_customers') }}

    {% if is_incremental() %}
        where UPDATED_AT > (select max(UPDATED_AT) from {{ this }})
    {% endif %}

)

select * from incr_customer
