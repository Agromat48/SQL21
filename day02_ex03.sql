with date_series as (
    select day::date as missing_date
    from generate_series(timestamp '2022-01-01', '2022-01-10', '1 day') as day
)
select ds.missing_date
from date_series ds
left join (
    select distinct visit_date
    from person_visits
    where person_id in (1, 2)
) fv on ds.missing_date = fv.visit_date
where fv.visit_date is null
order by 1;