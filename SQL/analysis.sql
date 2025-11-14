-- Total Revenue per Date
select tr.transaction_date, sum(t.price) as total_revenue
from ticket t
join transaction tr on t.tiket_id = tr.tiket_id
group by tr.transaction_date
order by transaction_date asc;

-- Number of tickets sold per movie
select m.title, sum(t.quantity) as total_ticket
from movie m
join ticket t on m.movie_id = t.movie_id
group by m.title
order by total_ticket desc;

-- Number of tickets purchased per hour
select 
	extract(hour from purchase_time) as purchase_hour, 
	sum(quantity) as total_tickets
from ticket
group by purchase_hour
order by purchase_hour;

-- Number of tickets purchased per months
select 
	extract(month from purchase_time) as purchase_month, 
	sum(quantity) as total_tickets
from ticket
group by purchase_month
order by purchase_month;