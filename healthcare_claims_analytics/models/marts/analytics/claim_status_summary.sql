select
    claim_status,
    count(*) as claim_count,
    sum(claim_amount) as total_amount

from {{ ref('fact_claims') }}

group by claim_status