select DISTINCT service_center 
from {{ ref('stg_services') }}