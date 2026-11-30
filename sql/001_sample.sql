create table users (
                       id bigint generated always as identity primary key,
                       email text not null unique,
                       name text not null,
                       created_at timestamptz not null default now()
);

create table tasks (
    id bigint generated always as identity primary key,
    owner_id bigint not null references users (id),
    title text not null,
    status text not null check ( status in ('TODO', 'IN_PROGRESS', 'DONE') ),
    due_at timestamptz,
    version int not null default 0,
    created_at timestamptz not null default now()
)