-- expected: 3
-- Table available: input(line_num BIGINT, line VARCHAR)

with coordinates as (
    select
        line_num as row,
        idx as col
    from input
    left join lateral unnest(string_split(line, '')) 
        with ordinality as u(ch, idx) on true
    where ch = '#'
)
, lines as (
    select
        (u1.row, u1.col) as c1,
        (u2.row, u2.col) as c2,
        abs(u1.row - u2.row)^2 + abs(u1.col - u2.col)^2 as distance_squared
    from coordinates as u1
    join coordinates as u2 on
        not (u1.row = u2.row and u1.col = u2.col)
        and (
            u1.row <= u2.row
            or (u1.row = u2.row and u1.col < u2.col)
        )
)
, line_pairs as (
    select
        case
            when l1.c1 = l2.c1 and l1.c2[2] < l2.c2[2] then l1.c2
            when l1.c1 = l2.c1 and l1.c2[2] > l2.c2[2] then l2.c2
            when l1.c1 = l2.c2 and l1.c2[2] < l2.c1[2] then l1.c2
            when l1.c1 = l2.c2 and l1.c2[2] > l2.c1[2] then l2.c1
            when l1.c2 = l2.c1 and l1.c1[2] < l2.c2[2] then l1.c1
            when l1.c2 = l2.c1 and l1.c1[2] > l2.c2[2] then l2.c2
            when l1.c2 = l2.c2 and l1.c1[2] < l2.c1[2] then l1.c1
            when l1.c2 = l2.c2 and l1.c1[2] > l2.c1[2] then l2.c1
        end as left,
        case
            when l1.c1 = l2.c1 then l1.c1
            when l1.c1 = l2.c2 then l1.c1
            when l1.c2 = l2.c1 then l1.c2
            when l1.c2 = l2.c2 then l1.c2
        end as joint,
        case
            when l1.c1 = l2.c1 and l1.c2[2] > l2.c2[2] then l1.c2
            when l1.c1 = l2.c1 and l1.c2[2] < l2.c2[2] then l2.c2
            when l1.c1 = l2.c2 and l1.c2[2] > l2.c1[2] then l1.c2
            when l1.c1 = l2.c2 and l1.c2[2] < l2.c1[2] then l2.c1
            when l1.c2 = l2.c1 and l1.c1[2] > l2.c2[2] then l1.c1
            when l1.c2 = l2.c1 and l1.c1[2] < l2.c2[2] then l2.c2
            when l1.c2 = l2.c2 and l1.c1[2] > l2.c1[2] then l1.c1
            when l1.c2 = l2.c2 and l1.c1[2] < l2.c1[2] then l2.c1
        end as right
    from lines as l1
    join lines as l2 on
        l1.distance_squared = l2.distance_squared
        and (
            l1.c1 = l2.c1
            or l1.c1 = l2.c2
            or l1.c2 = l2.c1
            or l1.c2 = l2.c2
        )
        and case
            when l1.c1 = l2.c1
            then (abs(l1.c2[1] - l2.c2[1])^2
                + abs(l1.c2[2] - l2.c2[2])^2)
            when l1.c1 = l2.c2
            then (abs(l1.c2[1] - l2.c1[1])^2
                + abs(l1.c2[2] - l2.c1[2])^2)
            when l1.c2 = l2.c1
            then (abs(l1.c1[1] - l2.c2[1])^2
                + abs(l1.c1[2] - l2.c2[2])^2)
            when l1.c2 = l2.c2
            then (abs(l1.c1[1] - l2.c1[1])^2
                + abs(l1.c1[2] - l2.c1[2])^2)
        end = (l1.distance_squared * 2)
)
select
    count(distinct list_sort([lp1.left, lp1.joint, lp1.right, lp2.joint]))
from line_pairs lp1
join line_pairs lp2 on
    lp1.left = lp2.left
    and lp1.right = lp2.right
    and lp1.joint != lp2.joint
;
