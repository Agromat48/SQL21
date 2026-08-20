select po.order_date as order_date, concat(name, ' (age:', age,')') as person_information
from person_order po 
	natural join (
        select p.id as person_id, p.name, p.age
        from person p 
    ) as person_information
order by order_date, person_information;