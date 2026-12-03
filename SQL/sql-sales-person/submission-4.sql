-- Write your query below
select sp.name
from sales_person sp
where sp.sales_id not in (
    select distinct sales_id from orders
    join company on orders.com_id = company.com_id
    where company.name = 'CRIMSON'
)
order by sp.name;