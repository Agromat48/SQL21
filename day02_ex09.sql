select distinct p.name 
from person p 
	join person_order po on po.person_id = p.id
	join menu m on m.id = po.menu_id 
where p.gender = 'female' and m.pizza_name = 'cheese pizza' 
	and p.id in (
		select distinct po2.person_id
		from person_order po2 
			join menu m2 on m2.id = po2.menu_id 
		where m2.pizza_name = 'pepperoni pizza'
);