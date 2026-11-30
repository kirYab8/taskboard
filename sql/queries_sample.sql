select id, title, due_at
from tasks
where owner_id = 1
and status = 'TODO'
and id < 5000
order by id desc
limit 20