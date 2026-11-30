insert into users (email, name)
select 'user' || n || '@example.com', 'User ' || n   -- получится email:user3@example.com, name:User3
from generate_series(1, 10) as n;

insert into tasks (owner_id, title, status, due_at)
select
    1,
    'Task ' || n,
    (array['TODO', 'IN_PROGRESS', 'DONE'])[1 + (n % 3)],
    now() + (n || ' hours')::interval
from generate_series(1, 5000) as n