
create database if not exists sports_sections
use sports_sections;

create table clients (
    client_id int auto_increment primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    phone varchar(20) not null,
    email varchar(100) unique,
    birth_date date,

    constraint chk_client_birth_date
        check (birth_date is null or birth_date <= current_date)
) engine=innodb;

create table trainers (
    trainer_id int auto_increment primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    specialization varchar(100) not null,
    phone varchar(20) not null unique
) engine=innodb;

create table sports (
    sport_id int auto_increment primary key,
    sport_name varchar(100) not null unique,
    description text
) engine=innodb;

create table sections (
    section_id int auto_increment primary key,
    sport_id int not null,
    section_name varchar(100) not null,
    description text,

    constraint fk_sections_sports
        foreign key (sport_id)
        references sports(sport_id)
        on update cascade
        on delete restrict,

    constraint uq_section_sport
        unique (sport_id, section_name)
) engine=innodb;

create table `groups` (
    group_id int auto_increment primary key,
    section_id int not null,
    trainer_id int not null,
    group_name varchar(100) not null,
    level varchar(50) not null default 'начальный',

    constraint fk_groups_sections
        foreign key (section_id)
        references sections(section_id)
        on update cascade
        on delete restrict,

    constraint fk_groups_trainers
        foreign key (trainer_id)
        references trainers(trainer_id)
        on update cascade
        on delete restrict,

    constraint chk_group_level
        check (level in ('начальный', 'средний', 'продвинутый'))
) engine=innodb;

create table memberships (
    membership_id int auto_increment primary key,
    client_id int not null,
    title varchar(100) not null,
    price decimal(10,2) not null,
    duration_days int not null,

    constraint fk_memberships_clients
        foreign key (client_id)
        references clients(client_id)
        on update cascade
        on delete restrict,

    constraint chk_membership_price
        check (price > 0),

    constraint chk_membership_duration
        check (duration_days > 0)
) engine=innodb;

create table schedules (
    schedule_id int auto_increment primary key,
    group_id int not null,
    class_name varchar(100) not null,
    start_time datetime not null,
    room varchar(50) not null,
    max_capacity int not null default 15,

    constraint fk_schedules_groups
        foreign key (group_id)
        references `groups`(group_id)
        on update cascade
        on delete restrict,

    constraint chk_schedule_capacity
        check (max_capacity > 0)
) engine=innodb;

create table enrollments (
    enrollment_id int auto_increment primary key,
    client_id int not null,
    group_id int not null,
    enrollment_date date not null default (current_date),
    status varchar(30) not null default 'активна',

    constraint fk_enrollments_clients
        foreign key (client_id)
        references clients(client_id)
        on update cascade
        on delete restrict,

    constraint fk_enrollments_groups
        foreign key (group_id)
        references `groups`(group_id)
        on update cascade
        on delete restrict,

    constraint uq_client_group
        unique (client_id, group_id),

    constraint chk_enrollment_status
        check (status in ('активна', 'ожидает', 'отменена'))
) engine=innodb;

create table attendance (
    attendance_id int auto_increment primary key,
    enrollment_id int not null,
    schedule_id int not null,
    attendance_status varchar(30) not null default 'присутствовал',

    constraint fk_attendance_enrollments
        foreign key (enrollment_id)
        references enrollments(enrollment_id)
        on update cascade
        on delete restrict,

    constraint fk_attendance_schedules
        foreign key (schedule_id)
        references schedules(schedule_id)
        on update cascade
        on delete restrict,

    constraint uq_attendance
        unique (enrollment_id, schedule_id),

    constraint chk_attendance_status
        check (attendance_status in
            ('присутствовал', 'отсутствовал', 'уважительная причина'))
) engine=innodb;

create table payments (
    payment_id int auto_increment primary key,
    membership_id int not null,
    amount decimal(10,2) not null,
    payment_date date not null default (current_date),
    payment_method varchar(50) not null default 'наличные',

    constraint fk_payments_memberships
        foreign key (membership_id)
        references memberships(membership_id)
        on update cascade
        on delete restrict,

    constraint chk_payment_amount
        check (amount > 0),

    constraint chk_payment_method
        check (payment_method in
            ('наличные', 'карта', 'перевод'))
) engine=innodb;
