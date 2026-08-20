(
    select pz.name as pizzeria_name
    from person_order po
	    join menu m on m.id = po.menu_id
	    join pizzeria pz on pz.id = m.pizzeria_id
	    join person p on p.id = po.person_id
    where p.gender = 'female'
    except
    select pz.name as pizzeria_name
    from person_order po
	    join menu m on m.id = po.menu_id
	    join pizzeria pz on pz.id = m.pizzeria_id
	    join person p on p.id = po.person_id
    where p.gender = 'male'
)
union
(
    select pz.name as pizzeria_name
    from person_order po
	    join menu m on m.id = po.menu_id
	    join pizzeria pz on pz.id = m.pizzeria_id
	    join person p on p.id = po.person_id
    where p.gender = 'male'
    except
    select pz.name as pizzeria_name
    from person_order po
	    join menu m on m.id = po.menu_id
	    join pizzeria pz on pz.id = m.pizzeria_id
	    join person p on p.id = po.person_id
    where p.gender = 'female'
)
order by 1;