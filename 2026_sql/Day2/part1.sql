-- expected: 3692
-- Table available: input(line_num BIGINT, line VARCHAR)

with broken_up as (
    select
        instr('roygbv', character) - 1 as current_character,
        coalesce(lag(current_character) over (
            partition by line_num order by idx
        ), 0) as prev_character
    from input
    left join lateral unnest(string_split(line, ''))
        with ordinality as c(character, idx) on true
)
select
    sum(
        coalesce((current_character - prev_character + 5) % 6 + 1, 0)
    ) as dist
from broken_up
