-- migrate:up

-- Pre-aggregated click counts. The dashboard reads only these, never the raw
-- events table, so a link with a million clicks costs the same to display as
-- one with ten.

-- The time series behind the clicks-over-time chart.
create table click_rollup_hourly (
  link_id bigint      not null references links (id) on delete cascade,
  bucket  timestamptz not null,
  clicks  bigint      not null default 0,

  primary key (link_id, bucket),
  constraint click_rollup_hourly_bucket_aligned
    check (bucket = date_trunc('hour', bucket))
);

-- Breakdowns: country, referrer, device, browser, os. Kept separate from the
-- hourly series because the two have different shapes, and forcing them into
-- one table makes both queries worse. Bucketed by day rather than hour, since
-- nobody asks which browser was used in a particular hour.
create table click_rollup_dim (
  link_id   bigint not null references links (id) on delete cascade,
  day       date   not null,
  dim_type  text   not null,
  dim_value text   not null,
  clicks    bigint not null default 0,

  primary key (link_id, day, dim_type, dim_value),
  constraint click_rollup_dim_known_type
    check (dim_type in ('country', 'referrer', 'device', 'browser', 'os'))
);

-- Top values for a dimension across all links, for the overview page.
create index click_rollup_dim_type_idx
  on click_rollup_dim (dim_type, day desc, clicks desc);

-- migrate:down

drop table if exists click_rollup_dim;
drop table if exists click_rollup_hourly;
