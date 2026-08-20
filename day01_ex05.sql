select *
from person p
	cross join pizzeria pi
order by p.id, pi.id;