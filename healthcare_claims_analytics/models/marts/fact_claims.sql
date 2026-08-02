select

    claim_id,
    patient_id,
    provider_id,
    claim_date,

    diagnosis_code,
    procedure_code,

    claim_amount,

    claim_status,
    claim_type,
    claim_submission_method

from {{ ref('stg_claims') }}