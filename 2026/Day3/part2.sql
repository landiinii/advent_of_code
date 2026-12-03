-- expected: 3
-- Table available: input(line_num BIGINT, line VARCHAR)

with coordinates as (
    select
        row(line_num, idx) as c
    from input
    left join lateral unnest(string_split(line, '')) 
        with ordinality as u(ch, idx) on true
    where ch = '#'
)
, lines as (
    select
        row(u1.c, u2.c) as l,
        abs(u1.c[1] - u2.c[1])^2 + abs(u1.c[2] - u2.c[2])^2 as distance_squared
    from coordinates as u1
    join coordinates as u2 on
        u1.c != u2.c and u1.c < u2.c
)
, line_pairs as (
    select
        case
            when l1.l[1] = l2.l[1] and l1.l[2][2] < l2.l[2][2] then row(l1.l[2], l1.l[1], l2.l[2])
            when l1.l[1] = l2.l[1] and l1.l[2][2] > l2.l[2][2] then row(l2.l[2], l1.l[1], l1.l[2])
            when l1.l[1] = l2.l[2] and l1.l[2][2] < l2.l[1][2] then row(l1.l[2], l1.l[1], l2.l[1])
            when l1.l[1] = l2.l[2] and l1.l[2][2] > l2.l[1][2] then row(l2.l[1], l1.l[1], l1.l[2])
            when l1.l[2] = l2.l[1] and l1.l[1][2] < l2.l[2][2] then row(l1.l[1], l1.l[2], l2.l[2])
            when l1.l[2] = l2.l[1] and l1.l[1][2] > l2.l[2][2] then row(l2.l[2], l1.l[2], l1.l[1])
            when l1.l[2] = l2.l[2] and l1.l[1][2] < l2.l[1][2] then row(l1.l[1], l1.l[2], l2.l[1])
            when l1.l[2] = l2.l[2] and l1.l[1][2] > l2.l[1][2] then row(l2.l[1], l1.l[2], l1.l[1])
        end as lp
    from lines as l1
    join lines as l2 on
        l1.distance_squared = l2.distance_squared
        and l1.l != l2.l
        and case
            when l1.l[1] = l2.l[1]
            then (abs(l1.l[2][2] - l2.l[2][2])^2
                + abs(l1.l[2][1] - l2.l[2][1])^2)
            when l1.l[1] = l2.l[2]
            then (abs(l1.l[2][2] - l2.l[1][2])^2
                + abs(l1.l[2][1] - l2.l[1][1])^2)
            when l1.l[2] = l2.l[1]
            then (abs(l1.l[1][2] - l2.l[2][2])^2
                + abs(l1.l[1][1] - l2.l[2][1])^2)
            when l1.l[2] = l2.l[2]
            then (abs(l1.l[1][2] - l2.l[1][2])^2
                + abs(l1.l[1][1] - l2.l[1][1])^2)
        end = (l1.distance_squared * 2)
)
select
    count(distinct list_sort([lp1.lp[1], lp1.lp[2], lp1.lp[3], lp2.lp[2]]))
from line_pairs lp1
join line_pairs lp2 on
    lp1.lp[1] = lp2.lp[1]
    and lp1.lp[3] = lp2.lp[3]
    and lp1.lp[2] != lp2.lp[2]
