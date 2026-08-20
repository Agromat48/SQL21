select pi.name as pizzeria_name
from pizzeria pi
	join person_visits pv on pv.pizzeria_id = pi.id
	join person p on p.id = pv.person_id
	join menu m on m.pizzeria_id = pi.id
where pv.visit_date = '2022-01-08' and p.name = 'Dmitriy' and m.price < 800;