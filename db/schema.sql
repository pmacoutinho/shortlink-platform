\restrict dbmate

-- Dumped from database version 17.11
-- Dumped by pg_dump version 18.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: citext; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS citext WITH SCHEMA public;


--
-- Name: EXTENSION citext; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION citext IS 'data type for case-insensitive character strings';


--
-- Name: create_click_events_partition(date); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.create_click_events_partition(day date) RETURNS void
    LANGUAGE plpgsql
    AS $$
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


SET default_tablespace = '';

--
-- Name: click_events; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
)
PARTITION BY RANGE (occurred_at);


SET default_table_access_method = heap;

--
-- Name: click_events_20260820; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260820 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260821; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260821 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260822; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260822 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260823; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260823 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260824; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260824 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260825; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260825 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260826; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260826 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260827; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260827 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260828; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260828 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260829; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260829 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260830; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260830 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260831; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260831 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260901; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260901 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260902; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260902 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260903; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260903 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260904; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260904 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260905; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260905 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260906; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260906 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260907; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260907 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260908; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260908 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260909; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260909 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260910; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260910 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260911; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260911 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260912; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260912 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260913; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260913 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260914; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260914 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260915; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260915 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260916; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260916 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260917; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260917 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260918; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260918 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260919; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260919 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260920; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260920 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260921; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260921 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260922; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260922 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260923; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260923 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260924; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260924 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260925; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260925 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_20260926; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_20260926 (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_default; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_events_default (
    id bigint NOT NULL,
    link_id bigint NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    message_id text NOT NULL,
    country character(2),
    ua_browser text,
    ua_os text,
    ua_device text,
    referrer_host text
);


--
-- Name: click_events_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.click_events ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.click_events_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: click_rollup_dim; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_rollup_dim (
    link_id bigint NOT NULL,
    day date NOT NULL,
    dim_type text NOT NULL,
    dim_value text NOT NULL,
    clicks bigint DEFAULT 0 NOT NULL,
    CONSTRAINT click_rollup_dim_known_type CHECK ((dim_type = ANY (ARRAY['country'::text, 'referrer'::text, 'device'::text, 'browser'::text, 'os'::text])))
);


--
-- Name: click_rollup_hourly; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.click_rollup_hourly (
    link_id bigint NOT NULL,
    bucket timestamp with time zone NOT NULL,
    clicks bigint DEFAULT 0 NOT NULL,
    CONSTRAINT click_rollup_hourly_bucket_aligned CHECK ((bucket = date_trunc('hour'::text, bucket)))
);


--
-- Name: links; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.links (
    id bigint NOT NULL,
    short_code text NOT NULL,
    long_url text NOT NULL,
    created_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone,
    is_active boolean DEFAULT true NOT NULL,
    CONSTRAINT links_long_url_length CHECK (((length(long_url) >= 1) AND (length(long_url) <= 2048))),
    CONSTRAINT links_long_url_scheme CHECK ((long_url ~* '^https?://'::text)),
    CONSTRAINT links_short_code_shape CHECK ((short_code ~ '^[0-9A-Za-z]{11,}$'::text))
);


--
-- Name: links_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.links ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.links_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.schema_migrations (
    version character varying NOT NULL
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    email public.citext NOT NULL,
    password_hash text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: click_events_20260820; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260820 FOR VALUES FROM ('2026-08-20 00:00:00+00') TO ('2026-08-21 00:00:00+00');


--
-- Name: click_events_20260821; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260821 FOR VALUES FROM ('2026-08-21 00:00:00+00') TO ('2026-08-22 00:00:00+00');


--
-- Name: click_events_20260822; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260822 FOR VALUES FROM ('2026-08-22 00:00:00+00') TO ('2026-08-23 00:00:00+00');


--
-- Name: click_events_20260823; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260823 FOR VALUES FROM ('2026-08-23 00:00:00+00') TO ('2026-08-24 00:00:00+00');


--
-- Name: click_events_20260824; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260824 FOR VALUES FROM ('2026-08-24 00:00:00+00') TO ('2026-08-25 00:00:00+00');


--
-- Name: click_events_20260825; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260825 FOR VALUES FROM ('2026-08-25 00:00:00+00') TO ('2026-08-26 00:00:00+00');


--
-- Name: click_events_20260826; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260826 FOR VALUES FROM ('2026-08-26 00:00:00+00') TO ('2026-08-27 00:00:00+00');


--
-- Name: click_events_20260827; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260827 FOR VALUES FROM ('2026-08-27 00:00:00+00') TO ('2026-08-28 00:00:00+00');


--
-- Name: click_events_20260828; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260828 FOR VALUES FROM ('2026-08-28 00:00:00+00') TO ('2026-08-29 00:00:00+00');


--
-- Name: click_events_20260829; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260829 FOR VALUES FROM ('2026-08-29 00:00:00+00') TO ('2026-08-30 00:00:00+00');


--
-- Name: click_events_20260830; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260830 FOR VALUES FROM ('2026-08-30 00:00:00+00') TO ('2026-08-31 00:00:00+00');


--
-- Name: click_events_20260831; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260831 FOR VALUES FROM ('2026-08-31 00:00:00+00') TO ('2026-09-01 00:00:00+00');


--
-- Name: click_events_20260901; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260901 FOR VALUES FROM ('2026-09-01 00:00:00+00') TO ('2026-09-02 00:00:00+00');


--
-- Name: click_events_20260902; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260902 FOR VALUES FROM ('2026-09-02 00:00:00+00') TO ('2026-09-03 00:00:00+00');


--
-- Name: click_events_20260903; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260903 FOR VALUES FROM ('2026-09-03 00:00:00+00') TO ('2026-09-04 00:00:00+00');


--
-- Name: click_events_20260904; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260904 FOR VALUES FROM ('2026-09-04 00:00:00+00') TO ('2026-09-05 00:00:00+00');


--
-- Name: click_events_20260905; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260905 FOR VALUES FROM ('2026-09-05 00:00:00+00') TO ('2026-09-06 00:00:00+00');


--
-- Name: click_events_20260906; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260906 FOR VALUES FROM ('2026-09-06 00:00:00+00') TO ('2026-09-07 00:00:00+00');


--
-- Name: click_events_20260907; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260907 FOR VALUES FROM ('2026-09-07 00:00:00+00') TO ('2026-09-08 00:00:00+00');


--
-- Name: click_events_20260908; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260908 FOR VALUES FROM ('2026-09-08 00:00:00+00') TO ('2026-09-09 00:00:00+00');


--
-- Name: click_events_20260909; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260909 FOR VALUES FROM ('2026-09-09 00:00:00+00') TO ('2026-09-10 00:00:00+00');


--
-- Name: click_events_20260910; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260910 FOR VALUES FROM ('2026-09-10 00:00:00+00') TO ('2026-09-11 00:00:00+00');


--
-- Name: click_events_20260911; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260911 FOR VALUES FROM ('2026-09-11 00:00:00+00') TO ('2026-09-12 00:00:00+00');


--
-- Name: click_events_20260912; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260912 FOR VALUES FROM ('2026-09-12 00:00:00+00') TO ('2026-09-13 00:00:00+00');


--
-- Name: click_events_20260913; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260913 FOR VALUES FROM ('2026-09-13 00:00:00+00') TO ('2026-09-14 00:00:00+00');


--
-- Name: click_events_20260914; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260914 FOR VALUES FROM ('2026-09-14 00:00:00+00') TO ('2026-09-15 00:00:00+00');


--
-- Name: click_events_20260915; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260915 FOR VALUES FROM ('2026-09-15 00:00:00+00') TO ('2026-09-16 00:00:00+00');


--
-- Name: click_events_20260916; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260916 FOR VALUES FROM ('2026-09-16 00:00:00+00') TO ('2026-09-17 00:00:00+00');


--
-- Name: click_events_20260917; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260917 FOR VALUES FROM ('2026-09-17 00:00:00+00') TO ('2026-09-18 00:00:00+00');


--
-- Name: click_events_20260918; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260918 FOR VALUES FROM ('2026-09-18 00:00:00+00') TO ('2026-09-19 00:00:00+00');


--
-- Name: click_events_20260919; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260919 FOR VALUES FROM ('2026-09-19 00:00:00+00') TO ('2026-09-20 00:00:00+00');


--
-- Name: click_events_20260920; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260920 FOR VALUES FROM ('2026-09-20 00:00:00+00') TO ('2026-09-21 00:00:00+00');


--
-- Name: click_events_20260921; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260921 FOR VALUES FROM ('2026-09-21 00:00:00+00') TO ('2026-09-22 00:00:00+00');


--
-- Name: click_events_20260922; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260922 FOR VALUES FROM ('2026-09-22 00:00:00+00') TO ('2026-09-23 00:00:00+00');


--
-- Name: click_events_20260923; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260923 FOR VALUES FROM ('2026-09-23 00:00:00+00') TO ('2026-09-24 00:00:00+00');


--
-- Name: click_events_20260924; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260924 FOR VALUES FROM ('2026-09-24 00:00:00+00') TO ('2026-09-25 00:00:00+00');


--
-- Name: click_events_20260925; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260925 FOR VALUES FROM ('2026-09-25 00:00:00+00') TO ('2026-09-26 00:00:00+00');


--
-- Name: click_events_20260926; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_20260926 FOR VALUES FROM ('2026-09-26 00:00:00+00') TO ('2026-09-27 00:00:00+00');


--
-- Name: click_events_default; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events ATTACH PARTITION public.click_events_default DEFAULT;


--
-- Name: click_events click_events_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events
    ADD CONSTRAINT click_events_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260820 click_events_20260820_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260820
    ADD CONSTRAINT click_events_20260820_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260821 click_events_20260821_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260821
    ADD CONSTRAINT click_events_20260821_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260822 click_events_20260822_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260822
    ADD CONSTRAINT click_events_20260822_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260823 click_events_20260823_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260823
    ADD CONSTRAINT click_events_20260823_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260824 click_events_20260824_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260824
    ADD CONSTRAINT click_events_20260824_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260825 click_events_20260825_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260825
    ADD CONSTRAINT click_events_20260825_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260826 click_events_20260826_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260826
    ADD CONSTRAINT click_events_20260826_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260827 click_events_20260827_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260827
    ADD CONSTRAINT click_events_20260827_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260828 click_events_20260828_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260828
    ADD CONSTRAINT click_events_20260828_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260829 click_events_20260829_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260829
    ADD CONSTRAINT click_events_20260829_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260830 click_events_20260830_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260830
    ADD CONSTRAINT click_events_20260830_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260831 click_events_20260831_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260831
    ADD CONSTRAINT click_events_20260831_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260901 click_events_20260901_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260901
    ADD CONSTRAINT click_events_20260901_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260902 click_events_20260902_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260902
    ADD CONSTRAINT click_events_20260902_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260903 click_events_20260903_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260903
    ADD CONSTRAINT click_events_20260903_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260904 click_events_20260904_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260904
    ADD CONSTRAINT click_events_20260904_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260905 click_events_20260905_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260905
    ADD CONSTRAINT click_events_20260905_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260906 click_events_20260906_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260906
    ADD CONSTRAINT click_events_20260906_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260907 click_events_20260907_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260907
    ADD CONSTRAINT click_events_20260907_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260908 click_events_20260908_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260908
    ADD CONSTRAINT click_events_20260908_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260909 click_events_20260909_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260909
    ADD CONSTRAINT click_events_20260909_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260910 click_events_20260910_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260910
    ADD CONSTRAINT click_events_20260910_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260911 click_events_20260911_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260911
    ADD CONSTRAINT click_events_20260911_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260912 click_events_20260912_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260912
    ADD CONSTRAINT click_events_20260912_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260913 click_events_20260913_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260913
    ADD CONSTRAINT click_events_20260913_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260914 click_events_20260914_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260914
    ADD CONSTRAINT click_events_20260914_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260915 click_events_20260915_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260915
    ADD CONSTRAINT click_events_20260915_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260916 click_events_20260916_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260916
    ADD CONSTRAINT click_events_20260916_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260917 click_events_20260917_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260917
    ADD CONSTRAINT click_events_20260917_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260918 click_events_20260918_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260918
    ADD CONSTRAINT click_events_20260918_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260919 click_events_20260919_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260919
    ADD CONSTRAINT click_events_20260919_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260920 click_events_20260920_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260920
    ADD CONSTRAINT click_events_20260920_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260921 click_events_20260921_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260921
    ADD CONSTRAINT click_events_20260921_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260922 click_events_20260922_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260922
    ADD CONSTRAINT click_events_20260922_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260923 click_events_20260923_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260923
    ADD CONSTRAINT click_events_20260923_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260924 click_events_20260924_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260924
    ADD CONSTRAINT click_events_20260924_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260925 click_events_20260925_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260925
    ADD CONSTRAINT click_events_20260925_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_20260926 click_events_20260926_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_20260926
    ADD CONSTRAINT click_events_20260926_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_events_default click_events_default_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_events_default
    ADD CONSTRAINT click_events_default_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: click_rollup_dim click_rollup_dim_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_rollup_dim
    ADD CONSTRAINT click_rollup_dim_pkey PRIMARY KEY (link_id, day, dim_type, dim_value);


--
-- Name: click_rollup_hourly click_rollup_hourly_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_rollup_hourly
    ADD CONSTRAINT click_rollup_hourly_pkey PRIMARY KEY (link_id, bucket);


--
-- Name: links links_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.links
    ADD CONSTRAINT links_pkey PRIMARY KEY (id);


--
-- Name: links links_short_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.links
    ADD CONSTRAINT links_short_code_key UNIQUE (short_code);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: click_events_link_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_link_time_idx ON ONLY public.click_events USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260820_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260820_link_id_occurred_at_idx ON public.click_events_20260820 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_message_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_message_id_key ON ONLY public.click_events USING btree (message_id, occurred_at);


--
-- Name: click_events_20260820_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260820_message_id_occurred_at_idx ON public.click_events_20260820 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260821_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260821_link_id_occurred_at_idx ON public.click_events_20260821 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260821_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260821_message_id_occurred_at_idx ON public.click_events_20260821 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260822_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260822_link_id_occurred_at_idx ON public.click_events_20260822 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260822_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260822_message_id_occurred_at_idx ON public.click_events_20260822 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260823_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260823_link_id_occurred_at_idx ON public.click_events_20260823 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260823_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260823_message_id_occurred_at_idx ON public.click_events_20260823 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260824_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260824_link_id_occurred_at_idx ON public.click_events_20260824 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260824_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260824_message_id_occurred_at_idx ON public.click_events_20260824 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260825_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260825_link_id_occurred_at_idx ON public.click_events_20260825 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260825_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260825_message_id_occurred_at_idx ON public.click_events_20260825 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260826_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260826_link_id_occurred_at_idx ON public.click_events_20260826 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260826_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260826_message_id_occurred_at_idx ON public.click_events_20260826 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260827_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260827_link_id_occurred_at_idx ON public.click_events_20260827 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260827_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260827_message_id_occurred_at_idx ON public.click_events_20260827 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260828_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260828_link_id_occurred_at_idx ON public.click_events_20260828 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260828_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260828_message_id_occurred_at_idx ON public.click_events_20260828 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260829_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260829_link_id_occurred_at_idx ON public.click_events_20260829 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260829_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260829_message_id_occurred_at_idx ON public.click_events_20260829 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260830_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260830_link_id_occurred_at_idx ON public.click_events_20260830 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260830_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260830_message_id_occurred_at_idx ON public.click_events_20260830 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260831_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260831_link_id_occurred_at_idx ON public.click_events_20260831 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260831_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260831_message_id_occurred_at_idx ON public.click_events_20260831 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260901_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260901_link_id_occurred_at_idx ON public.click_events_20260901 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260901_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260901_message_id_occurred_at_idx ON public.click_events_20260901 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260902_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260902_link_id_occurred_at_idx ON public.click_events_20260902 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260902_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260902_message_id_occurred_at_idx ON public.click_events_20260902 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260903_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260903_link_id_occurred_at_idx ON public.click_events_20260903 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260903_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260903_message_id_occurred_at_idx ON public.click_events_20260903 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260904_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260904_link_id_occurred_at_idx ON public.click_events_20260904 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260904_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260904_message_id_occurred_at_idx ON public.click_events_20260904 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260905_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260905_link_id_occurred_at_idx ON public.click_events_20260905 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260905_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260905_message_id_occurred_at_idx ON public.click_events_20260905 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260906_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260906_link_id_occurred_at_idx ON public.click_events_20260906 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260906_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260906_message_id_occurred_at_idx ON public.click_events_20260906 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260907_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260907_link_id_occurred_at_idx ON public.click_events_20260907 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260907_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260907_message_id_occurred_at_idx ON public.click_events_20260907 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260908_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260908_link_id_occurred_at_idx ON public.click_events_20260908 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260908_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260908_message_id_occurred_at_idx ON public.click_events_20260908 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260909_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260909_link_id_occurred_at_idx ON public.click_events_20260909 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260909_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260909_message_id_occurred_at_idx ON public.click_events_20260909 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260910_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260910_link_id_occurred_at_idx ON public.click_events_20260910 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260910_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260910_message_id_occurred_at_idx ON public.click_events_20260910 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260911_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260911_link_id_occurred_at_idx ON public.click_events_20260911 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260911_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260911_message_id_occurred_at_idx ON public.click_events_20260911 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260912_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260912_link_id_occurred_at_idx ON public.click_events_20260912 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260912_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260912_message_id_occurred_at_idx ON public.click_events_20260912 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260913_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260913_link_id_occurred_at_idx ON public.click_events_20260913 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260913_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260913_message_id_occurred_at_idx ON public.click_events_20260913 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260914_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260914_link_id_occurred_at_idx ON public.click_events_20260914 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260914_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260914_message_id_occurred_at_idx ON public.click_events_20260914 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260915_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260915_link_id_occurred_at_idx ON public.click_events_20260915 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260915_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260915_message_id_occurred_at_idx ON public.click_events_20260915 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260916_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260916_link_id_occurred_at_idx ON public.click_events_20260916 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260916_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260916_message_id_occurred_at_idx ON public.click_events_20260916 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260917_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260917_link_id_occurred_at_idx ON public.click_events_20260917 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260917_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260917_message_id_occurred_at_idx ON public.click_events_20260917 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260918_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260918_link_id_occurred_at_idx ON public.click_events_20260918 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260918_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260918_message_id_occurred_at_idx ON public.click_events_20260918 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260919_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260919_link_id_occurred_at_idx ON public.click_events_20260919 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260919_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260919_message_id_occurred_at_idx ON public.click_events_20260919 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260920_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260920_link_id_occurred_at_idx ON public.click_events_20260920 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260920_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260920_message_id_occurred_at_idx ON public.click_events_20260920 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260921_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260921_link_id_occurred_at_idx ON public.click_events_20260921 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260921_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260921_message_id_occurred_at_idx ON public.click_events_20260921 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260922_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260922_link_id_occurred_at_idx ON public.click_events_20260922 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260922_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260922_message_id_occurred_at_idx ON public.click_events_20260922 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260923_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260923_link_id_occurred_at_idx ON public.click_events_20260923 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260923_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260923_message_id_occurred_at_idx ON public.click_events_20260923 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260924_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260924_link_id_occurred_at_idx ON public.click_events_20260924 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260924_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260924_message_id_occurred_at_idx ON public.click_events_20260924 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260925_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260925_link_id_occurred_at_idx ON public.click_events_20260925 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260925_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260925_message_id_occurred_at_idx ON public.click_events_20260925 USING btree (message_id, occurred_at);


--
-- Name: click_events_20260926_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_20260926_link_id_occurred_at_idx ON public.click_events_20260926 USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_20260926_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_20260926_message_id_occurred_at_idx ON public.click_events_20260926 USING btree (message_id, occurred_at);


--
-- Name: click_events_default_link_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_events_default_link_id_occurred_at_idx ON public.click_events_default USING btree (link_id, occurred_at DESC);


--
-- Name: click_events_default_message_id_occurred_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX click_events_default_message_id_occurred_at_idx ON public.click_events_default USING btree (message_id, occurred_at);


--
-- Name: click_rollup_dim_type_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX click_rollup_dim_type_idx ON public.click_rollup_dim USING btree (dim_type, day DESC, clicks DESC);


--
-- Name: links_created_by_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX links_created_by_idx ON public.links USING btree (created_by, created_at DESC);


--
-- Name: click_events_20260820_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260820_link_id_occurred_at_idx;


--
-- Name: click_events_20260820_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260820_message_id_occurred_at_idx;


--
-- Name: click_events_20260820_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260820_pkey;


--
-- Name: click_events_20260821_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260821_link_id_occurred_at_idx;


--
-- Name: click_events_20260821_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260821_message_id_occurred_at_idx;


--
-- Name: click_events_20260821_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260821_pkey;


--
-- Name: click_events_20260822_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260822_link_id_occurred_at_idx;


--
-- Name: click_events_20260822_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260822_message_id_occurred_at_idx;


--
-- Name: click_events_20260822_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260822_pkey;


--
-- Name: click_events_20260823_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260823_link_id_occurred_at_idx;


--
-- Name: click_events_20260823_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260823_message_id_occurred_at_idx;


--
-- Name: click_events_20260823_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260823_pkey;


--
-- Name: click_events_20260824_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260824_link_id_occurred_at_idx;


--
-- Name: click_events_20260824_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260824_message_id_occurred_at_idx;


--
-- Name: click_events_20260824_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260824_pkey;


--
-- Name: click_events_20260825_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260825_link_id_occurred_at_idx;


--
-- Name: click_events_20260825_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260825_message_id_occurred_at_idx;


--
-- Name: click_events_20260825_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260825_pkey;


--
-- Name: click_events_20260826_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260826_link_id_occurred_at_idx;


--
-- Name: click_events_20260826_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260826_message_id_occurred_at_idx;


--
-- Name: click_events_20260826_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260826_pkey;


--
-- Name: click_events_20260827_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260827_link_id_occurred_at_idx;


--
-- Name: click_events_20260827_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260827_message_id_occurred_at_idx;


--
-- Name: click_events_20260827_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260827_pkey;


--
-- Name: click_events_20260828_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260828_link_id_occurred_at_idx;


--
-- Name: click_events_20260828_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260828_message_id_occurred_at_idx;


--
-- Name: click_events_20260828_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260828_pkey;


--
-- Name: click_events_20260829_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260829_link_id_occurred_at_idx;


--
-- Name: click_events_20260829_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260829_message_id_occurred_at_idx;


--
-- Name: click_events_20260829_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260829_pkey;


--
-- Name: click_events_20260830_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260830_link_id_occurred_at_idx;


--
-- Name: click_events_20260830_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260830_message_id_occurred_at_idx;


--
-- Name: click_events_20260830_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260830_pkey;


--
-- Name: click_events_20260831_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260831_link_id_occurred_at_idx;


--
-- Name: click_events_20260831_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260831_message_id_occurred_at_idx;


--
-- Name: click_events_20260831_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260831_pkey;


--
-- Name: click_events_20260901_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260901_link_id_occurred_at_idx;


--
-- Name: click_events_20260901_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260901_message_id_occurred_at_idx;


--
-- Name: click_events_20260901_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260901_pkey;


--
-- Name: click_events_20260902_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260902_link_id_occurred_at_idx;


--
-- Name: click_events_20260902_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260902_message_id_occurred_at_idx;


--
-- Name: click_events_20260902_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260902_pkey;


--
-- Name: click_events_20260903_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260903_link_id_occurred_at_idx;


--
-- Name: click_events_20260903_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260903_message_id_occurred_at_idx;


--
-- Name: click_events_20260903_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260903_pkey;


--
-- Name: click_events_20260904_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260904_link_id_occurred_at_idx;


--
-- Name: click_events_20260904_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260904_message_id_occurred_at_idx;


--
-- Name: click_events_20260904_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260904_pkey;


--
-- Name: click_events_20260905_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260905_link_id_occurred_at_idx;


--
-- Name: click_events_20260905_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260905_message_id_occurred_at_idx;


--
-- Name: click_events_20260905_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260905_pkey;


--
-- Name: click_events_20260906_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260906_link_id_occurred_at_idx;


--
-- Name: click_events_20260906_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260906_message_id_occurred_at_idx;


--
-- Name: click_events_20260906_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260906_pkey;


--
-- Name: click_events_20260907_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260907_link_id_occurred_at_idx;


--
-- Name: click_events_20260907_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260907_message_id_occurred_at_idx;


--
-- Name: click_events_20260907_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260907_pkey;


--
-- Name: click_events_20260908_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260908_link_id_occurred_at_idx;


--
-- Name: click_events_20260908_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260908_message_id_occurred_at_idx;


--
-- Name: click_events_20260908_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260908_pkey;


--
-- Name: click_events_20260909_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260909_link_id_occurred_at_idx;


--
-- Name: click_events_20260909_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260909_message_id_occurred_at_idx;


--
-- Name: click_events_20260909_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260909_pkey;


--
-- Name: click_events_20260910_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260910_link_id_occurred_at_idx;


--
-- Name: click_events_20260910_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260910_message_id_occurred_at_idx;


--
-- Name: click_events_20260910_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260910_pkey;


--
-- Name: click_events_20260911_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260911_link_id_occurred_at_idx;


--
-- Name: click_events_20260911_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260911_message_id_occurred_at_idx;


--
-- Name: click_events_20260911_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260911_pkey;


--
-- Name: click_events_20260912_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260912_link_id_occurred_at_idx;


--
-- Name: click_events_20260912_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260912_message_id_occurred_at_idx;


--
-- Name: click_events_20260912_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260912_pkey;


--
-- Name: click_events_20260913_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260913_link_id_occurred_at_idx;


--
-- Name: click_events_20260913_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260913_message_id_occurred_at_idx;


--
-- Name: click_events_20260913_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260913_pkey;


--
-- Name: click_events_20260914_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260914_link_id_occurred_at_idx;


--
-- Name: click_events_20260914_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260914_message_id_occurred_at_idx;


--
-- Name: click_events_20260914_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260914_pkey;


--
-- Name: click_events_20260915_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260915_link_id_occurred_at_idx;


--
-- Name: click_events_20260915_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260915_message_id_occurred_at_idx;


--
-- Name: click_events_20260915_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260915_pkey;


--
-- Name: click_events_20260916_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260916_link_id_occurred_at_idx;


--
-- Name: click_events_20260916_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260916_message_id_occurred_at_idx;


--
-- Name: click_events_20260916_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260916_pkey;


--
-- Name: click_events_20260917_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260917_link_id_occurred_at_idx;


--
-- Name: click_events_20260917_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260917_message_id_occurred_at_idx;


--
-- Name: click_events_20260917_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260917_pkey;


--
-- Name: click_events_20260918_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260918_link_id_occurred_at_idx;


--
-- Name: click_events_20260918_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260918_message_id_occurred_at_idx;


--
-- Name: click_events_20260918_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260918_pkey;


--
-- Name: click_events_20260919_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260919_link_id_occurred_at_idx;


--
-- Name: click_events_20260919_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260919_message_id_occurred_at_idx;


--
-- Name: click_events_20260919_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260919_pkey;


--
-- Name: click_events_20260920_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260920_link_id_occurred_at_idx;


--
-- Name: click_events_20260920_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260920_message_id_occurred_at_idx;


--
-- Name: click_events_20260920_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260920_pkey;


--
-- Name: click_events_20260921_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260921_link_id_occurred_at_idx;


--
-- Name: click_events_20260921_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260921_message_id_occurred_at_idx;


--
-- Name: click_events_20260921_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260921_pkey;


--
-- Name: click_events_20260922_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260922_link_id_occurred_at_idx;


--
-- Name: click_events_20260922_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260922_message_id_occurred_at_idx;


--
-- Name: click_events_20260922_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260922_pkey;


--
-- Name: click_events_20260923_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260923_link_id_occurred_at_idx;


--
-- Name: click_events_20260923_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260923_message_id_occurred_at_idx;


--
-- Name: click_events_20260923_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260923_pkey;


--
-- Name: click_events_20260924_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260924_link_id_occurred_at_idx;


--
-- Name: click_events_20260924_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260924_message_id_occurred_at_idx;


--
-- Name: click_events_20260924_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260924_pkey;


--
-- Name: click_events_20260925_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260925_link_id_occurred_at_idx;


--
-- Name: click_events_20260925_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260925_message_id_occurred_at_idx;


--
-- Name: click_events_20260925_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260925_pkey;


--
-- Name: click_events_20260926_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_20260926_link_id_occurred_at_idx;


--
-- Name: click_events_20260926_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_20260926_message_id_occurred_at_idx;


--
-- Name: click_events_20260926_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_20260926_pkey;


--
-- Name: click_events_default_link_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_link_time_idx ATTACH PARTITION public.click_events_default_link_id_occurred_at_idx;


--
-- Name: click_events_default_message_id_occurred_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_message_id_key ATTACH PARTITION public.click_events_default_message_id_occurred_at_idx;


--
-- Name: click_events_default_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.click_events_pkey ATTACH PARTITION public.click_events_default_pkey;


--
-- Name: click_events click_events_link_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE public.click_events
    ADD CONSTRAINT click_events_link_id_fkey FOREIGN KEY (link_id) REFERENCES public.links(id) ON DELETE CASCADE;


--
-- Name: click_rollup_dim click_rollup_dim_link_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_rollup_dim
    ADD CONSTRAINT click_rollup_dim_link_id_fkey FOREIGN KEY (link_id) REFERENCES public.links(id) ON DELETE CASCADE;


--
-- Name: click_rollup_hourly click_rollup_hourly_link_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.click_rollup_hourly
    ADD CONSTRAINT click_rollup_hourly_link_id_fkey FOREIGN KEY (link_id) REFERENCES public.links(id) ON DELETE CASCADE;


--
-- Name: links links_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.links
    ADD CONSTRAINT links_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--

\unrestrict dbmate


--
-- Dbmate schema migrations
--

INSERT INTO public.schema_migrations (version) VALUES
    ('20260827000001'),
    ('20260827000002'),
    ('20260827000003');
