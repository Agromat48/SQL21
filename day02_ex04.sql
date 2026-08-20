select m.pizza_name, pi.name as pizzeria_name, m.price  
from pizzeria pi
	join menu m on m.pizzeria_id = pi.id
where m.pizza_name in ('mushroom pizza','pepperoni pizza')
order by m.pizza_name, pi.name;