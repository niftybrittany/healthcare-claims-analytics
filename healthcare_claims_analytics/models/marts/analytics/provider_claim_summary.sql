select
    provider_id,
    provider_specialty,
    count(*) as claim_count,
    sum(claim_amount) as total_claim_amount,
    avg(claim_amount) as avg_claim_amount

from {{ ref('fact_claims') }} f

join {{ ref('dim_provider') }} p
using(provider_id)

group by 1,2