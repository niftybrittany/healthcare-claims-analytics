select distinct

    provider_id,
    provider_specialty,
    provider_location

from {{ ref('stg_claims') }}