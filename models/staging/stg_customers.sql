{{ config(
    materialized = 'view'
) }}

SELECT
    CUSTOMER_ID,
    NAME AS CUSTOMER_NAME,
    LOWER(EMAIL) AS EMAIL,          -- normalize emails to lowercase
    CASE
        WHEN UPPER(GENDER) IN ('MALE', 'FEMALE') THEN UPPER(GENDER)
        ELSE 'OTHER'
    END AS GENDER,                  -- standardize gender values
    SIGNUP_DATE,
    COUNTRY
FROM {{ source('raw_data', 'CUSTOMERS') }};
