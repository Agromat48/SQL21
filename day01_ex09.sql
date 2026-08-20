select name
from pizzeria pi
where pi.id not in (
    select pizzeria_id
    from person_visits
);

select name
from pizzeria pi
where not exists(
    select pizzeria_id
    from person_visits pv
    where pv.pizzeria_id = pi.id
);