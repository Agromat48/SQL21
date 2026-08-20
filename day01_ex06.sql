select distinct po.order_date as action_date, p.name as person_name
from person_order po, person_visits pv, person p
where po.person_id = pv.person_id 
	and po.order_date = pv.visit_date 
	and p.id = po.person_id
order by action_date, person_name desc;