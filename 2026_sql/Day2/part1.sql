-- expected: 23
-- Table available: input(line_num BIGINT, line VARCHAR)

with broken_up as (
    select 
        line_num, 
        unnest(string_split(line, '')) AS character,
        generate_subscripts(string_split(line, ''), 1) AS idx,
    from input
)
, conversion as (
    select
        case
            when character = 'r' then 0
            when character = 'o' then 1
            when character = 'y' then 2
            when character = 'g' then 3
            when character = 'b' then 4
            when character = 'v' then 5
        end as character,
        idx,
        line_num
    from broken_up
)
, pairs as (
    select
        coalesce(
            lag(character) over (
                partition by line_num order by idx
            ),
            0
        ) as prev_character,
        character as current_character,
    from conversion
)
select
    sum(case
        when prev_character < current_character
        then current_character - prev_character
        when prev_character >= current_character
        then (current_character + 6) - prev_character
    end) as dist
from pairs


