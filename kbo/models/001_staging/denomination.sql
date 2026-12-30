select *
from {{ read_kbo_csv('denomination') }}
