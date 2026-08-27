-- migrate:up

-- Raw click events, partitioned by day.
--
-- Partitioning matters because this is the only table that grows without
-- bound. Dropping a partition is instant; deleting a month of rows from a
-- single large table is not. Queries that filter on occurred_at also skip
-- partitions they cannot match.
create table click_events (
  id            bigint      generated always as identity,
  link_id       bigint      not null references links (id) on delete cascade,
  occurred_at   timestamptz not null,

  -- SQS message id. SQS delivers at least once, so the consumer will
  -- occasionally see the same event twice: it writes the row, then dies
  -- before deleting the message, and the message becomes visible again.
  -- The unique index below turns that duplicate into a harmless constraint
  -- violation instead of an inflated click count.
  message_id    text        not null,

  country       char(2),
  ua_browser    text,
  ua_os         text,
  ua_device     text,
  referrer_host text,

  -- Postgres requires the partition key in every unique constraint, which is
  -- why occurred_at appears here and in the index below.
  primary key (id, occurred_at)
) partition by range (occurred_at);

create unique index click_events_message_id_key
  on click_events (message_id, occurred_at);

create index click_events_link_time_idx
  on click_events (link_id, occurred_at desc);

-- Creates one daily partition, named click_events_YYYYMMDD. Idempotent, so
-- the loop below and any later scheduled job can both call it safely.
create function create_click_events_partition(day date) returns void
  language plpgsql
as $$
declare
  part_name text := 'click_events_' || to_char(day, 'YYYYMMDD');
begin
  execute format(
    'create table if not exists %I partition of click_events for values from (%L) to (%L)',
    part_name,
    day,
    day + 1
  );
end;
$$;

-- A window of partitions so development and tests have somewhere to write.
-- Creating these on a schedule is a later task: for now the default partition
-- catches anything outside the window.
do $$
declare
  d date;
begin
  for d in
    select generate_series(current_date - 7, current_date + 30, interval '1 day')::date
  loop
    perform create_click_events_partition(d);
  end loop;
end;
$$;

-- Safety net. Rows landing here mean the window ran out, which is a bug worth
-- alerting on rather than an error worth losing data over.
create table click_events_default partition of click_events default;

-- migrate:down

drop function if exists create_click_events_partition(date);
drop table if exists click_events;
