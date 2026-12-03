-- expected: 186276
-- Table available: input(line_num BIGINT, line VARCHAR)

with top3 as (
    select
        line::integer as key,
        count(*) as value
    from input
    group by key
    order by value desc
    limit 3
)
select
    product(key)::int as result
from top3
