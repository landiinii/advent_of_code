-- expected: 6079
-- Table available: input(line_num BIGINT, line VARCHAR)

with broken_up as (
    select
        instr('roygbv', character) - 1 as character_code,
        (6 - character_code) % 6 as position,
        (count(*) - 1) * 6 as dist,
        lead(character_code) over (order by position) as next_char,
    from input
    left join lateral unnest(string_split('r'||line, '')) as u(character) on true
    group by character
)
select
    sum(dist) + sum(coalesce(
        (next_char - character_code + 6) % 6, 
    0)) as total_distance
from broken_up
