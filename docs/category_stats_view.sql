drop view if exists public.category_stats;

create view public.category_stats
with (security_invoker = on)
as
select
  c.id as category_id,
  c.name as category_name,
  count(t.id)::bigint as total_count,
  count(*) filter (where t.checked is true)::bigint as completed_count,
  count(*) filter (where t.id is not null and t.checked is false)::bigint as remaining_count,
  round(
    avg(
      case
        when t.checked is true and t.completed_at is not null
          then (t.completed_at::date - t.target_date)::numeric
        else null
      end
    ),
    1
  ) as average_completion_speed_days
from public.categories c
left join public.todos t on t.category_id = c.id
group by c.id, c.name, c.created_at
order by c.created_at;

grant select on public.category_stats to anon, authenticated;

select * from public.category_stats order by category_name;
