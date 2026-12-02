-- expected: 103
-- Table available: input(line_num BIGINT, line VARCHAR)

with broken_up as (
    select 
        unnest(string_split('r'||line, '')) AS character,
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
        case
            when character = 'r' then 0
            when character = 'o' then 5
            when character = 'y' then 4
            when character = 'g' then 3
            when character = 'b' then 2
            when character = 'v' then 1
        end as position,
    from broken_up
)
, counts as (
    select
        character,
        position,
        (count(*) - 1) * 6 as dist,
    from conversion
    group by character, position
    order by position
)
, steps as (
    select
        character,
        lead(character) over (order by position) as next_char,
        dist
    from counts
)
select
    sum(dist) + sum(case
        when character < next_char
        then next_char - character
        when character >= next_char
        then (next_char + 6) - character
        else 0
    end) as toal_distance
from steps

