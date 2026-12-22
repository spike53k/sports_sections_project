use sports_sections;

-- вывод клиентов, отсортированных по фамилии
select *
from clients
where birth_date < '2005-01-01'
order by last_name asc;

-- поиск клиентов с именами на букву а или и
select *
from clients
where first_name like 'а%'
   or first_name like 'и%'
   and client_id in (1, 2, 3, 4, 5, 6);

-- вывод клиентов и их абонементов
select
    clients.first_name,
    clients.last_name,
    memberships.title,
    memberships.price
from clients
join memberships
    on clients.client_id = memberships.client_id;

-- вывод клиентов, групп, секций и тренеров
select
    clients.first_name,
    clients.last_name,
    `groups`.group_name,
    sections.section_name,
    trainers.first_name as trainer_name
from enrollments
join clients
    on enrollments.client_id = clients.client_id
join `groups`
    on enrollments.group_id = `groups`.group_id
join sections
    on `groups`.section_id = sections.section_id
join trainers
    on `groups`.trainer_id = trainers.trainer_id;

-- подсчет количества клиентов в каждой группе
select
    `groups`.group_name,
    count(enrollments.enrollment_id) as clients_count
from `groups`
left join enrollments
    on `groups`.group_id = enrollments.group_id
group by `groups`.group_id, `groups`.group_name;

-- вывод групп, в которых записано больше одного клиента
select
    `groups`.group_name,
    count(enrollments.enrollment_id) as clients_count
from `groups`
join enrollments
    on `groups`.group_id = enrollments.group_id
group by `groups`.group_id, `groups`.group_name
having count(enrollments.enrollment_id) > 1;

-- вывод клиентов, у которых стоимость абонемента выше средней
select
    first_name,
    last_name
from clients
where client_id in (
    select client_id
    from memberships
    where price > (
        select avg(price)
        from memberships
    )
);

-- демонстрация изменения тестовой записи
start transaction;

insert into clients
(first_name, last_name, phone, email, birth_date)
values
('тест', 'тестов', '+79990000000',
 'test_client@mail.ru', '2000-01-01');

set @test_client_id = last_insert_id();

update clients
set phone = '+79990000001'
where client_id = @test_client_id;

delete from clients
where client_id = @test_client_id;

rollback;
