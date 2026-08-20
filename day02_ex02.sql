select 
    coalesce(p.name, '-') as person_name,
    pv.visit_date,
    coalesce(pz.name, '-') as pizzeria_name
from person p
full join (
    select person_id, pizzeria_id, visit_date 
    from person_visits 
    where visit_date between '2022-01-01' and '2022-01-03'
) pv on p.id = pv.person_id
full join pizzeria pz on pv.pizzeria_id = pz.id
order by person_name, visit_date, pizzeria_name;