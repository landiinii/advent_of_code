-- expected: 2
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
        case
            when u1.row = u2.row then 'horizontal'
            when u1.col = u2.col then 'vertical'
        end as direction,
        abs(u1.row - u2.row) + abs(u1.col - u2.col) as distance
    from coordinates as u1
    join coordinates as u2 on
        not (u1.row = u2.row and u1.col = u2.col)
        and (u1.row = u2.row or u1.col = u2.col)
        and (u1.row < u2.row or u1.col < u2.col)
)
, line_pairs as (
    select
        case
            when l1.c1 = l2.c1 then l1.c2
            when l1.c1 = l2.c2 then l2.c1
            when l1.c2 = l2.c1 then l1.c1
            when l1.c2 = l2.c2 then l2.c1
        end as left,
        case
            when l1.c1 = l2.c1 then l1.c1
            when l1.c1 = l2.c2 then l1.c1
            when l1.c2 = l2.c1 then l1.c2
            when l1.c2 = l2.c2 then l1.c2
        end as joint,
        case
            when l1.c1 = l2.c1 then l2.c2
            when l1.c1 = l2.c2 then l1.c2
            when l1.c2 = l2.c1 then l2.c2
            when l1.c2 = l2.c2 then l1.c1
        end as right
    from lines as l1
    join lines as l2 on
        l1.distance = l2.distance
        and l1.direction = 'vertical'
        and l2.direction = 'horizontal'
        and (
            l1.c1 = l2.c1
            or l1.c1 = l2.c2
            or l1.c2 = l2.c1
            or l1.c2 = l2.c2
        )
)
select
    count(distinct list_sort([lp1.left, lp1.joint, lp1.right, lp2.joint]))
from line_pairs lp1
join line_pairs lp2 on
    lp1.left = lp2.left
    and lp1.right = lp2.right
    and lp1.joint != lp2.joint
;
