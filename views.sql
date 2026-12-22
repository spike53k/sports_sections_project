use sports_sections;

-- представление с информацией о клиентах и группах
create or replace view client_groups_view as
select
    clients.client_id,
    clients.first_name,
    clients.last_name,
    `groups`.group_name,
    sections.section_name,
    trainers.first_name as trainer_first_name,
    trainers.last_name as trainer_last_name,
    enrollments.enrollment_date,
    enrollments.status
from enrollments
join clients
    on enrollments.client_id = clients.client_id
join `groups`
    on enrollments.group_id = `groups`.group_id
join sections
    on `groups`.section_id = sections.section_id
join trainers
    on `groups`.trainer_id = trainers.trainer_id;


-- представление с финансовой информацией
create or replace view payments_summary_view as
select
    memberships.membership_id,
    clients.first_name,
    clients.last_name,
    memberships.title,
    memberships.price,
    payments.amount,
    payments.payment_date,
    payments.payment_method
from memberships
join clients
    on memberships.client_id = clients.client_id
left join payments
    on memberships.membership_id = payments.membership_id;

select *
from client_groups_view;

select *
from payments_summary_view;
