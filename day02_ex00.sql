select distinct pi.name, pi.rating 
from pizzeria pi
	left join person_visits pv on pv.pizzeria_id = pi.id 
where pv.pizzeria_id is null;