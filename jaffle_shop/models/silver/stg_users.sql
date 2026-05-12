SELECT
userid as user_id,
firstname || ' ' || lastname as name
from {{ source('public', 'users') }}