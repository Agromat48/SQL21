insert into person_order(id, person_id, menu_id, order_date)
select (
    select max(id) from person_order) + gener_id,
    id,
    (select id from menu where pizza_name = 'greek pizza'),
    '2022-02-25'::date
from person
join generate_series(1, ( select count(*) from person)) as gener_id on gener_id = person.id