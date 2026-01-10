{{
    config( materialized='ephemeral')
}}

with sources as
     (select CUSTOMERID,FIRSTNAME,LASTNAME,EMAIL,PHONE,ADDRESS,CITY,STATE,ZIPCODE,UPDATED_AT
    from {{ source('snowflake_source','STG_CUSTOMERS')}}
)
select * from sources