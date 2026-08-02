select distinct

    patient_id,
    patient_age,
    patient_gender,
    patient_income,
    patient_marital_status,
    patient_employment_status

from {{ ref('stg_claims') }}