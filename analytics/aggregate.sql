create schema wrapped_metrics;
revoke all on schema wrapped_metrics from public,anon,authenticated;
create table wrapped_metrics.counters (code text primary key, category text not null, label text not null, total bigint not null default 0);
alter table wrapped_metrics.counters enable row level security;
revoke all on wrapped_metrics.counters from public,anon,authenticated;
insert into wrapped_metrics.counters(code,category,label) values
('answer0','First hike','I came solo'),
('answer1','First hike','With a friend'),
('answer2','First hike','With a group'),
('answer3','First hike','With family'),
('stop0','Destination','Surrey Hills · Denbies'),
('stop1','Destination','Seaford · Seven Sisters'),
('stop2','Destination','Arundel'),
('stop3','Destination','Newlands Corner'),
('stop4','Destination','Malvern Hills'),
('stop5','Destination','Hassocks to Lewes'),
('stop6','Destination','Curbar Gap'),
('stop7','Destination','Kinder Scout'),
('stop8','Destination','Lewes · Big Day Out'),
('stop9','Destination','London City Walk'),
('stop10','Destination','Mountain biking · Swinley Forest'),
('stop11','Destination','Durdle Door'),
('stop12','Destination','Bamford Edge'),
('stop13','Destination','King’s Cross'),
('stop14','Destination','Zürich to Laax'),
('stop15','Destination','Ilanz'),
('stop16','Destination','Flims'),
('stop17','Destination','Cleeve Hill'),
('stop18','Destination','Devil’s Dyke'),
('stop19','Destination','Haslemere'),
('action0','Engagement','Community recap reached'),
('action1','Engagement','Personal recap reached'),
('action2','Engagement','Share Story clicked');
create view wrapped_metrics.dashboard with (security_invoker=true) as
select category,label,total,case when category='First hike' then round(100.0*total/nullif(sum(total) over(partition by category),0),1) end as response_percent
from wrapped_metrics.counters order by category,total desc,label;
revoke all on wrapped_metrics.dashboard from public,anon,authenticated;
create function wrapped_metrics.bump(metric text) returns void language sql security definer set search_path='' as $$
update wrapped_metrics.counters set total=total+1 where code=metric;
$$;
revoke all on function wrapped_metrics.bump(text) from public,authenticated;
grant usage on schema wrapped_metrics to anon;
grant execute on function wrapped_metrics.bump(text) to anon;
create function public.wrapped_count_2026(metric text) returns void language sql security invoker set search_path='' as $$
select wrapped_metrics.bump(metric);
$$;
revoke all on function public.wrapped_count_2026(text) from public,authenticated;
grant execute on function public.wrapped_count_2026(text) to anon;
