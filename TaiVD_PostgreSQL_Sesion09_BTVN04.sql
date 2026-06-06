create database session09;

create schema btvn04;

set search_path to btvn04;

create table sales
(
    sale_id     serial primary key,
    customer_id int,
    product_id  int,
    sale_date   date,
    amount      numeric
);

insert into sales (customer_id, product_id, sale_date, amount)
values (1, 101, '2026-06-01', 500),
       (1, 102, '2026-06-02', 600),
       (2, 101, '2026-06-03', 400),
       (2, 103, '2026-06-04', 300),
       (3, 105, '2026-06-05', 1500);

--1. Tạo View CustomerSales tổng hợp tổng amount theo từng customer_id
create view v_customer_sales as
select customer_id, sum(amount) as total_amount
from sales
group by customer_id
order by customer_id;

select *
from v_customer_sales;

--2. Viết truy vấn SELECT * FROM CustomerSales WHERE total_amount > 1000; để xem khách hàng mua nhiều
select *
from v_customer_sales
where total_amount > 1000;

--3. Thử cập nhật một bản ghi qua View và quan sát kết quả
update v_customer_sales
set total_amount = 5000
where customer_id = 2;
/* Sau khi cập nhật view thì đã bã lỗi như sau
 [55000] ERROR: cannot update view "v_customer_sales"
    Detail: Views containing GROUP BY are not automatically updatable.
    Hint: To enable updating the view, provide an INSTEAD OF UPDATE trigger or an unconditional ON UPDATE DO INSTEAD rule.
*/

select *
from sales
order by sale_id;