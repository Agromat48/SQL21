select day::date as missing_date 
from generate_series('2022-01-01'::date, '2022-01-10'::date, '1 day') as day 
left join person_visits operation 
       on day::date = operation.visit_date 
      and operation.person_id between 1 and 2
where operation.visit_date is null 
order by 1;