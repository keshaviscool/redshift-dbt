select
    salesid as sale_id,
    buyerid,
    pricepaid as amount,
    saletime
from {{ source('public', 'sales') }}