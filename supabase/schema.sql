create extension if not exists pgcrypto;

create table if not exists public.profiles (
    id uuid primary key references auth.users(id) on delete cascade,
    email text not null unique,
    display_name text not null default '',
    role text not null default 'member' check (role in ('owner', 'member')),
    status text not null default 'active' check (status in ('active', 'disabled')),
    created_at timestamptz not null default now()
);

create table if not exists public.rooms (
    id text primary key,
    name text not null,
    description text not null default '',
    icon text not null default '📚',
    created_at timestamptz not null default now()
);

create table if not exists public.resources (
    id text primary key,
    title text not null,
    description text not null default '',
    category text not null default '',
    room_id text references public.rooms(id) on delete set null,
    type text not null default 'Other',
    storage_path text,
    file_name text not null default '',
    url text not null default '',
    created_at timestamptz not null default now()
);

create table if not exists public.posts (
    id text primary key,
    author_id uuid references public.profiles(id) on delete set null,
    author_name text not null default '',
    body text not null,
    created_at timestamptz not null default now()
);

create table if not exists public.events (
    id text primary key,
    title text not null,
    description text not null default '',
    event_date date not null,
    created_at timestamptz not null default now()
);

create table if not exists public.notes (
    id text primary key,
    title text not null,
    category text not null default '',
    room_id text references public.rooms(id) on delete set null,
    body text not null,
    created_at timestamptz not null default now()
);

create table if not exists public.courses (
    id text primary key,
    room_id text references public.rooms(id) on delete set null,
    title text not null,
    description text not null default '',
    published boolean not null default false,
    settings jsonb not null default '{"attachments":true,"progress":true}'::jsonb,
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now()
);

create table if not exists public.course_modules (
    id text primary key,
    course_id text not null references public.courses(id) on delete cascade,
    title text not null,
    position integer not null default 0
);

create table if not exists public.course_lessons (
    id text primary key,
    module_id text not null references public.course_modules(id) on delete cascade,
    title text not null,
    body text not null default '',
    attachment_path text,
    attachment_url text,
    position integer not null default 0
);

create table if not exists public.course_progress (
    user_id uuid not null references public.profiles(id) on delete cascade,
    lesson_id text not null references public.course_lessons(id) on delete cascade,
    completed_at timestamptz not null default now(),
    primary key (user_id, lesson_id)
);

create or replace function public.is_active_member()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
    select exists (
        select 1 from public.profiles
        where id = (select auth.uid()) and status = 'active'
    );
$$;

create or replace function public.is_owner()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
    select exists (
        select 1 from public.profiles
        where id = (select auth.uid()) and role = 'owner' and status = 'active'
    );
$$;

create or replace function public.create_member_profile()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
    insert into public.profiles (id, email, display_name)
    values (
        new.id,
        coalesce(new.email, ''),
        coalesce(new.raw_user_meta_data->>'display_name', '')
    )
    on conflict (id) do update set email = excluded.email;
    return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
    after insert on auth.users
    for each row execute procedure public.create_member_profile();

alter table public.profiles enable row level security;
alter table public.rooms enable row level security;
alter table public.resources enable row level security;
alter table public.posts enable row level security;
alter table public.events enable row level security;
alter table public.notes enable row level security;
alter table public.courses enable row level security;
alter table public.course_modules enable row level security;
alter table public.course_lessons enable row level security;
alter table public.course_progress enable row level security;

drop policy if exists "profiles read self or owner" on public.profiles;
create policy "profiles read self or owner" on public.profiles
    for select to authenticated using (id = (select auth.uid()) or public.is_owner());
drop policy if exists "owner manages profiles" on public.profiles;
create policy "owner manages profiles" on public.profiles
    for update to authenticated using (public.is_owner()) with check (public.is_owner());

drop policy if exists "members read rooms" on public.rooms;
create policy "members read rooms" on public.rooms
    for select to authenticated using (public.is_active_member());
drop policy if exists "owner manages rooms" on public.rooms;
create policy "owner manages rooms" on public.rooms
    for all to authenticated using (public.is_owner()) with check (public.is_owner());

drop policy if exists "members read resources" on public.resources;
create policy "members read resources" on public.resources
    for select to authenticated using (public.is_active_member());
drop policy if exists "owner manages resources" on public.resources;
create policy "owner manages resources" on public.resources
    for all to authenticated using (public.is_owner()) with check (public.is_owner());

drop policy if exists "members read posts" on public.posts;
create policy "members read posts" on public.posts
    for select to authenticated using (public.is_active_member());
drop policy if exists "owner manages posts" on public.posts;
create policy "owner manages posts" on public.posts
    for all to authenticated using (public.is_owner()) with check (public.is_owner());

drop policy if exists "members read events" on public.events;
create policy "members read events" on public.events
    for select to authenticated using (public.is_active_member());
drop policy if exists "owner manages events" on public.events;
create policy "owner manages events" on public.events
    for all to authenticated using (public.is_owner()) with check (public.is_owner());

drop policy if exists "owner manages notes" on public.notes;
create policy "owner manages notes" on public.notes
    for all to authenticated using (public.is_owner()) with check (public.is_owner());

drop policy if exists "members read published courses" on public.courses;
create policy "members read published courses" on public.courses
    for select to authenticated using (public.is_active_member() and (published or public.is_owner()));
drop policy if exists "owner manages courses" on public.courses;
create policy "owner manages courses" on public.courses
    for all to authenticated using (public.is_owner()) with check (public.is_owner());

drop policy if exists "members read published modules" on public.course_modules;
create policy "members read published modules" on public.course_modules
    for select to authenticated using (
        public.is_active_member() and exists (
            select 1 from public.courses c
            where c.id = course_id and (c.published or public.is_owner())
        )
    );
drop policy if exists "owner manages modules" on public.course_modules;
create policy "owner manages modules" on public.course_modules
    for all to authenticated using (public.is_owner()) with check (public.is_owner());

drop policy if exists "members read published lessons" on public.course_lessons;
create policy "members read published lessons" on public.course_lessons
    for select to authenticated using (
        public.is_active_member() and exists (
            select 1 from public.course_modules m
            join public.courses c on c.id = m.course_id
            where m.id = module_id and (c.published or public.is_owner())
        )
    );
drop policy if exists "owner manages lessons" on public.course_lessons;
create policy "owner manages lessons" on public.course_lessons
    for all to authenticated using (public.is_owner()) with check (public.is_owner());

drop policy if exists "members manage own course progress" on public.course_progress;
create policy "members manage own course progress" on public.course_progress
    for all to authenticated using (
        user_id = (select auth.uid()) and public.is_active_member()
        and exists (
            select 1 from public.course_lessons lesson
            join public.course_modules module on module.id = lesson.module_id
            join public.courses course on course.id = module.course_id
            where lesson.id = course_progress.lesson_id and course.published
        )
    ) with check (
        user_id = (select auth.uid()) and public.is_active_member()
        and exists (
            select 1 from public.course_lessons lesson
            join public.course_modules module on module.id = lesson.module_id
            join public.courses course on course.id = module.course_id
            where lesson.id = course_progress.lesson_id and course.published
        )
    );
drop policy if exists "owner reads course progress" on public.course_progress;
create policy "owner reads course progress" on public.course_progress
    for select to authenticated using (public.is_owner());

insert into storage.buckets (id, name, public)
values ('knovate-files', 'knovate-files', false)
on conflict (id) do nothing;

drop policy if exists "members read learning files" on storage.objects;
create policy "members read learning files" on storage.objects
    for select to authenticated using (
        bucket_id = 'knovate-files'
        and public.is_active_member()
        and (
            public.is_owner()
            or name like 'resources/%'
            or exists (
                select 1 from public.course_lessons lesson
                join public.course_modules module on module.id = lesson.module_id
                join public.courses course on course.id = module.course_id
                where lesson.attachment_path = name and course.published
                    and course.settings->>'attachments' = 'true'
            )
        )
    );
drop policy if exists "owner uploads learning files" on storage.objects;
create policy "owner uploads learning files" on storage.objects
    for insert to authenticated with check (
        bucket_id = 'knovate-files' and public.is_owner()
    );
drop policy if exists "owner updates learning files" on storage.objects;
create policy "owner updates learning files" on storage.objects
    for update to authenticated using (
        bucket_id = 'knovate-files' and public.is_owner()
    ) with check (bucket_id = 'knovate-files' and public.is_owner());
drop policy if exists "owner deletes learning files" on storage.objects;
create policy "owner deletes learning files" on storage.objects
    for delete to authenticated using (
        bucket_id = 'knovate-files' and public.is_owner()
    );

insert into public.rooms (id, name, description, icon)
values
    ('room_quran', 'Qur''an & Tafsir', 'Study the Qur''an, its meanings, Tafsir and related sciences.', '📖'),
    ('room_aqeedah', 'Aqeedah', 'Explore foundational topics in Islamic creed.', '◇'),
    ('room_fiqh', 'Fiqh', 'Organised learning resources for Islamic jurisprudence.', '⚖'),
    ('room_hadith', 'Hadith Studies', 'Learn about the Sunnah and the sciences of Hadith.', '✦'),
    ('room_arabic', 'Arabic Studies', 'Develop Arabic language skills through structured learning.', 'ع')
on conflict (id) do nothing;