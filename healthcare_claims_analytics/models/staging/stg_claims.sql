with source as (

    select *
    from {{ source('healthcare', 'raw_data') }}

),

renamed as (

    select

        cast(ClaimID as string) as claim_id,
        cast(PatientID as string) as patient_id,
        cast(ProviderID as string) as provider_id,

        cast(ClaimAmount as numeric) as claim_amount,

        ClaimDate as claim_date,

        DiagnosisCode as diagnosis_code,
        ProcedureCode as procedure_code,

        PatientAge as patient_age,
        PatientGender as patient_gender,

        ProviderSpecialty as provider_specialty,

        ClaimStatus as claim_status,

        cast(PatientIncome as numeric) as patient_income,

        PatientMaritalStatus as patient_marital_status,
        PatientEmploymentStatus as patient_employment_status,

        ProviderLocation as provider_location,

        ClaimType as claim_type,

        ClaimSubmissionMethod as claim_submission_method

    from source

)

select *
from renamed