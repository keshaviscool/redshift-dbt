{{
  config(
    materialized = 'incremental',
    unique_key = 'sale_id'
    )
}}

select
    sale_id,
    buyerid,
    amount,
    saletime
from {{ ref('stg_sales') }}

{% if is_incremental() %}

    where saletime > (select max(saletime) from {{ this}}) -- This condition ensures that only new records are added to the incremental model

{% endif %}