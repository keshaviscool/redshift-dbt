select
    u.user_id,
    u.name,
    sum(s.amount) as total_sales,
    count(*) as total_orders
from {{ ref('stg_users') }} u
join {{ ref('int_sales_incremental') }} s
    on u.user_id = s.buyerid
group by 1,2