select p.name as person_name, m.pizza_name as pizza_name, pi.name as pizzeria_name
from person p
	inner join person_order po on p.id = po.person_id
	inner join menu m on m.id = po.menu_id
	inner join pizzeria pi on pi.id = m.pizzeria_id
order by person_name, pizza_name, pizzeria_name;