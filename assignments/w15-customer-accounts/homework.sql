begin;

create schema if not exists w15_homework;

create table if not exists w15_homework.branch (
    branch_id text primary key,
    branch_name text not null
);

create table if not exists w15_homework.customer (
    customer_id text primary key,
    customer_name text not null,
    branch_id text not null references w15_homework.branch (branch_id)
);

create table if not exists w15_homework.account (
    account_id text primary key,
    account_type text not null,
    customer_id text not null references w15_homework.customer (customer_id)
);

insert into w15_homework.branch (branch_id, branch_name)
select distinct branch_id, branch_name from w15_input.account_export
on conflict (branch_id) do update
set branch_name = excluded.branch_name;

insert into w15_homework.customer 
(customer_id, customer_name, branch_id)
select distinct customer_id, customer_name, branch_id from w15_input.account_export
on conflict (customer_id) do update
set customer_name = excluded.customer_name,
    branch_id = excluded.branch_id;

insert into w15_homework.account (account_id, account_type, customer_id)
select account_id, account_type, customer_id from w15_input.account_export
on conflict (account_id) do update
set account_type = excluded.account_type,
    customer_id = excluded.customer_id;

commit;

select c.customer_id, c.customer_name, b.branch_name from w15_homework.customer as c
join w15_homework.branch as b on b.branch_id = c.branch_id
order by c.customer_id;

select a.account_id, a.account_type, c.customer_name from w15_homework.account as a
join w15_homework.customer as c on c.customer_id = a.customer_id
order by a.account_id;

select
    a.account_id,
    a.account_type,
    c.customer_id,
    c.customer_name,
    b.branch_id,
    b.branch_name
from w15_homework.account as a
join w15_homework.customer as c on c.customer_id = a.customer_id
join w15_homework.branch as b on b.branch_id = c.branch_id
order by a.account_id;

insert into w15_homework.customer (customer_id, customer_name, branch_id)
values ('C04', 'Dung', 'B02')
on conflict (customer_id) do update
set customer_name = excluded.customer_name,
    branch_id = excluded.branch_id;

select c.customer_id, c.customer_name, a.account_id, a.account_type
from w15_homework.customer as c
left join w15_homework.account as a on a.customer_id = c.customer_id
order by c.customer_id, a.account_id;
