(
    select pz.name as pizzeria_name
    from person_visits pv
        join person p on p.id = pv.person_id
        join pizzeria pz on pz.id = pv.pizzeria_id
    where p.gender = 'female'
    except all
    select pz.name as pizzeria_name
    from person_visits pv
        join person p on p.id = pv.person_id
        join pizzeria pz on pz.id = pv.pizzeria_id
    where p.gender = 'male'
)
union all
(
    select pz.name as pizzeria_name
    from person_visits pv
        join person p on p.id = pv.person_id
        join pizzeria pz on pz.id = pv.pizzeria_id
    where p.gender = 'male'
    except all
    select pz.name as pizzeria_name
    from person_visits pv
        join person p on p.id = pv.person_id
        join pizzeria pz on pz.id = pv.pizzeria_id
    where p.gender = 'female'
)
order by 1;