select p.name
from person p 
	join person_order po on po.person_id = p.id 
	join menu m on m.id = po.menu_id
where p.address in ('Moscow', 'Samara') and p.gender = 'male' and m.pizza_name in ('pepperoni pizza', 'mushroom pizza')
order by p.name desc;