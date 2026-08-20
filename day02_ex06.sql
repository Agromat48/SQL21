select m.pizza_name, pi.name as pizzeria_name
from menu m 
	join person_order po on po.menu_id = m.id 
	join pizzeria pi on pi.id = m.pizzeria_id 
	join person p on p.id = po.person_id
where p.name in ('Denis', 'Anna')
order by m.pizza_name, pi.name;