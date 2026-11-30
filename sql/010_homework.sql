create table projects (
    id bigint generated always as identity primary key,
    owner_id bigint not null references users(id),
    name text not null,
    created_at timestamptz not null default now()
);


select id, email, name
from users
order by id
limit 5;


insert into projects (owner_id, name, created_at)
VALUES (1, 'Транспортир', now());


insert into projects (owner_id, name)
values (1, 'Пустой проект')
returning id;


alter table tasks
add column project_id bigint references projects(id);


update tasks
set project_id = 1
where project_id is null;


select count(*) from tasks
where project_id is null;


alter table tasks alter column project_id set not null;


-- 1.10
select project_id, title, count(*)
from tasks
group by project_id, title
having count(*) > 1;

-- 1.11
alter table tasks
add constraint uq_title_project unique (title, project_id);

-- 1.12
select id, project_id, title from tasks order by id limit 5;
select id, name from projects where id = 2;

-- 1.13
insert into tasks (owner_id, project_id, title, status)
values (1, 2, 'Пустой проект', 'TODO')
returning id; -- 5001

-- 1.14
insert into tasks (owner_id, project_id, title, status)
values (1, 2, 'Пустой проект', 'TODO')
returning id; -- 5001

select * from tasks where id = 5001;
delete from tasks
where id = 5001;

-- 1.15
create table tags (
    id bigint generated always as identity primary key,
    name text unique not null
);

create table task_tags (
    task_id bigint not null references tasks(id),
    tag_id bigint not null references tags(id),
    primary key (task_id, tag_id)
);

-- 1.16
insert into tags (name) values ('срочно'), ('учеба');

-- 1.17
insert into task_tags (task_id, tag_id) VALUES (7, 1)
returning *;

-- 1.18
select tasks.id, tasks.title, tags.id, tags.name as tag from task_tags tt
join tasks on tasks.id = tt.task_id
join tags on tags.id = tt.tag_id;
