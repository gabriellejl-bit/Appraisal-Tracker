--
-- PostgreSQL database dump
--

\restrict M3p0huUJvcrGl48NfD8bN9WNSejIcQ3mE8j9sNHJAtxswcwsHsKVtCAIOViBuLu

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.12 (Ubuntu 17.12-1.pgdg26.04+1)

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
-- Name: auth; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA auth;


ALTER SCHEMA auth OWNER TO supabase_admin;

--
-- Name: extensions; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA extensions;


ALTER SCHEMA extensions OWNER TO postgres;

--
-- Name: graphql; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql;


ALTER SCHEMA graphql OWNER TO supabase_admin;

--
-- Name: graphql_public; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql_public;


ALTER SCHEMA graphql_public OWNER TO supabase_admin;

--
-- Name: pgbouncer; Type: SCHEMA; Schema: -; Owner: pgbouncer
--

CREATE SCHEMA pgbouncer;


ALTER SCHEMA pgbouncer OWNER TO pgbouncer;

--
-- Name: realtime; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA realtime;


ALTER SCHEMA realtime OWNER TO supabase_admin;

--
-- Name: storage; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA storage;


ALTER SCHEMA storage OWNER TO supabase_admin;

--
-- Name: vault; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA vault;


ALTER SCHEMA vault OWNER TO supabase_admin;

--
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA extensions;


--
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- Name: supabase_vault; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS supabase_vault WITH SCHEMA vault;


--
-- Name: EXTENSION supabase_vault; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION supabase_vault IS 'Supabase Vault Extension';


--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA extensions;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- Name: aal_level; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.aal_level AS ENUM (
    'aal1',
    'aal2',
    'aal3'
);


ALTER TYPE auth.aal_level OWNER TO supabase_auth_admin;

--
-- Name: code_challenge_method; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.code_challenge_method AS ENUM (
    's256',
    'plain'
);


ALTER TYPE auth.code_challenge_method OWNER TO supabase_auth_admin;

--
-- Name: factor_status; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_status AS ENUM (
    'unverified',
    'verified'
);


ALTER TYPE auth.factor_status OWNER TO supabase_auth_admin;

--
-- Name: factor_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_type AS ENUM (
    'totp',
    'webauthn',
    'phone',
    'recovery_code'
);


ALTER TYPE auth.factor_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_authorization_status; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_authorization_status AS ENUM (
    'pending',
    'approved',
    'denied',
    'expired'
);


ALTER TYPE auth.oauth_authorization_status OWNER TO supabase_auth_admin;

--
-- Name: oauth_client_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_client_type AS ENUM (
    'public',
    'confidential'
);


ALTER TYPE auth.oauth_client_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_registration_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_registration_type AS ENUM (
    'dynamic',
    'manual'
);


ALTER TYPE auth.oauth_registration_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_response_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_response_type AS ENUM (
    'code'
);


ALTER TYPE auth.oauth_response_type OWNER TO supabase_auth_admin;

--
-- Name: one_time_token_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.one_time_token_type AS ENUM (
    'confirmation_token',
    'reauthentication_token',
    'recovery_token',
    'email_change_token_new',
    'email_change_token_current',
    'phone_change_token'
);


ALTER TYPE auth.one_time_token_type OWNER TO supabase_auth_admin;

--
-- Name: action; Type: TYPE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TYPE realtime.action AS ENUM (
    'INSERT',
    'UPDATE',
    'DELETE',
    'TRUNCATE',
    'ERROR'
);


ALTER TYPE realtime.action OWNER TO supabase_realtime_admin;

--
-- Name: equality_op; Type: TYPE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TYPE realtime.equality_op AS ENUM (
    'eq',
    'neq',
    'lt',
    'lte',
    'gt',
    'gte',
    'in',
    'like',
    'ilike',
    'is',
    'match',
    'imatch',
    'isdistinct'
);


ALTER TYPE realtime.equality_op OWNER TO supabase_realtime_admin;

--
-- Name: user_defined_filter; Type: TYPE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TYPE realtime.user_defined_filter AS (
	column_name text,
	op realtime.equality_op,
	value text,
	negate boolean
);


ALTER TYPE realtime.user_defined_filter OWNER TO supabase_realtime_admin;

--
-- Name: wal_column; Type: TYPE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TYPE realtime.wal_column AS (
	name text,
	type_name text,
	type_oid oid,
	value jsonb,
	is_pkey boolean,
	is_selectable boolean
);


ALTER TYPE realtime.wal_column OWNER TO supabase_realtime_admin;

--
-- Name: wal_rls; Type: TYPE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TYPE realtime.wal_rls AS (
	wal jsonb,
	is_rls_enabled boolean,
	subscription_ids uuid[],
	errors text[]
);


ALTER TYPE realtime.wal_rls OWNER TO supabase_realtime_admin;

--
-- Name: buckettype; Type: TYPE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TYPE storage.buckettype AS ENUM (
    'STANDARD',
    'ANALYTICS',
    'VECTOR'
);


ALTER TYPE storage.buckettype OWNER TO supabase_storage_admin;

--
-- Name: email(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.email() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.email', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'email')
  )::text
$$;


ALTER FUNCTION auth.email() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION email(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.email() IS 'Deprecated. Use auth.jwt() -> ''email'' instead.';


--
-- Name: jwt(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.jwt() RETURNS jsonb
    LANGUAGE sql STABLE
    AS $$
  select 
    coalesce(
        nullif(current_setting('request.jwt.claim', true), ''),
        nullif(current_setting('request.jwt.claims', true), '')
    )::jsonb
$$;


ALTER FUNCTION auth.jwt() OWNER TO supabase_auth_admin;

--
-- Name: role(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.role() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.role', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'role')
  )::text
$$;


ALTER FUNCTION auth.role() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION role(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.role() IS 'Deprecated. Use auth.jwt() -> ''role'' instead.';


--
-- Name: uid(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.uid() RETURNS uuid
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.sub', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'sub')
  )::uuid
$$;


ALTER FUNCTION auth.uid() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION uid(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.uid() IS 'Deprecated. Use auth.jwt() -> ''sub'' instead.';


--
-- Name: grant_pg_cron_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_cron_access() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
BEGIN
  IF EXISTS (
    SELECT
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_cron'
  )
  THEN
    grant usage on schema cron to postgres with grant option;

    alter default privileges in schema cron grant all on tables to postgres with grant option;
    alter default privileges in schema cron grant all on functions to postgres with grant option;
    alter default privileges in schema cron grant all on sequences to postgres with grant option;

    alter default privileges for user supabase_admin in schema cron grant all
        on sequences to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on tables to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on functions to postgres with grant option;

    grant all privileges on all tables in schema cron to postgres with grant option;
    revoke all on table cron.job from postgres;
    grant select on table cron.job to postgres with grant option;
    revoke trigger on cron.job_run_details from postgres;
  END IF;
END;
$$;


ALTER FUNCTION extensions.grant_pg_cron_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_cron_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_cron_access() IS 'Grants access to pg_cron';


--
-- Name: grant_pg_graphql_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_graphql_access() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $_$
begin
    if not exists (
        select 1
        from pg_catalog.pg_event_trigger_ddl_commands() ev
        join pg_catalog.pg_extension e on ev.objid = e.oid
        where e.extname = 'pg_graphql'
    ) then
        return;
    end if;

    drop function if exists graphql_public.graphql;
    create or replace function graphql_public.graphql(
        "operationName" text default null,
        query text default null,
        variables jsonb default null,
        extensions jsonb default null
    )
        returns jsonb
        language sql
    as $$
        select graphql.resolve(
            query := query,
            variables := coalesce(variables, '{}'),
            "operationName" := "operationName",
            extensions := extensions
        );
    $$;

    -- Attach the wrapper to the extension so DROP EXTENSION cascades to it,
    -- which in turn triggers set_graphql_placeholder to reinstall the "not enabled" stub.
    alter extension pg_graphql add function graphql_public.graphql(text, text, jsonb, jsonb);

    grant usage on schema graphql to postgres, anon, authenticated, service_role;
    grant execute on function graphql.resolve to postgres, anon, authenticated, service_role;
    grant usage on schema graphql to postgres with grant option;
    grant usage on schema graphql_public to postgres with grant option;
end;
$_$;


ALTER FUNCTION extensions.grant_pg_graphql_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_graphql_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_graphql_access() IS 'Grants access to pg_graphql';


--
-- Name: grant_pg_net_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_net_access() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_net'
  )
  THEN
    IF NOT EXISTS (
      SELECT 1
      FROM pg_roles
      WHERE rolname = 'supabase_functions_admin'
    )
    THEN
      CREATE USER supabase_functions_admin NOINHERIT CREATEROLE LOGIN NOREPLICATION;
    END IF;

    GRANT USAGE ON SCHEMA net TO supabase_functions_admin, postgres, anon, authenticated, service_role;

    IF EXISTS (
      SELECT FROM pg_extension
      WHERE extname = 'pg_net'
      -- all versions in use on existing projects as of 2025-02-20
      -- version 0.12.0 onwards don't need these applied
      AND extversion IN ('0.2', '0.6', '0.7', '0.7.1', '0.8.0', '0.10.0', '0.11.0')
    ) THEN
      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;

      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;

      REVOKE ALL ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;
      REVOKE ALL ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;

      GRANT EXECUTE ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
      GRANT EXECUTE ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
    END IF;
  END IF;
END;
$$;


ALTER FUNCTION extensions.grant_pg_net_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_net_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_net_access() IS 'Grants access to pg_net';


--
-- Name: pgrst_ddl_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.pgrst_ddl_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
DECLARE
  cmd record;
  obj_schema text;
BEGIN
  FOR cmd IN SELECT * FROM pg_event_trigger_ddl_commands()
  LOOP
    -- triggers and rules have no schema of their own (schema_name is NULL),
    -- so use the schema of the table they belong to
    obj_schema := CASE
      WHEN cmd.object_type IN ('trigger', 'rule')
        THEN (pg_identify_object_as_address(cmd.classid, cmd.objid, cmd.objsubid)).object_names[1]
      ELSE cmd.schema_name
    END;

    IF cmd.command_tag IN (
      'CREATE SCHEMA', 'ALTER SCHEMA'
    , 'CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO', 'ALTER TABLE'
    , 'CREATE FOREIGN TABLE', 'ALTER FOREIGN TABLE'
    , 'CREATE VIEW', 'ALTER VIEW'
    , 'CREATE MATERIALIZED VIEW', 'ALTER MATERIALIZED VIEW'
    , 'CREATE FUNCTION', 'ALTER FUNCTION'
    , 'CREATE TRIGGER'
    , 'CREATE TYPE', 'ALTER TYPE'
    , 'CREATE RULE'
    , 'COMMENT'
    )
    -- don't notify in case of CREATE TEMP table or other objects created on pg_temp
    -- also exclude any objects inside Supabase schemas
    AND COALESCE(obj_schema, '') NOT IN ('pg_temp', 'auth', 'realtime', '_realtime', 'storage')
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


ALTER FUNCTION extensions.pgrst_ddl_watch() OWNER TO supabase_admin;

--
-- Name: pgrst_drop_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.pgrst_drop_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
DECLARE
  obj record;
  obj_schema text;
BEGIN
  FOR obj IN SELECT * FROM pg_event_trigger_dropped_objects()
  LOOP
    -- triggers and rules have no schema of their own (schema_name is NULL),
    -- so use the schema of the table they belonged to
    obj_schema := CASE
      WHEN obj.object_type IN ('trigger', 'rule') THEN obj.address_names[1]
      ELSE obj.schema_name
    END;

    IF obj.object_type IN (
      'schema'
    , 'table'
    , 'foreign table'
    , 'view'
    , 'materialized view'
    , 'function'
    , 'trigger'
    , 'type'
    , 'rule'
    )
    AND obj.is_temporary IS false -- no pg_temp objects
    -- also exclude any objects inside Supabase schemas
    AND COALESCE(obj_schema, '') NOT IN ('pg_temp', 'auth', 'realtime', '_realtime', 'storage')
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


ALTER FUNCTION extensions.pgrst_drop_watch() OWNER TO supabase_admin;

--
-- Name: set_graphql_placeholder(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.set_graphql_placeholder() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $_$
    DECLARE
    graphql_is_dropped bool;
    BEGIN
    graphql_is_dropped = (
        SELECT ev.schema_name = 'graphql_public'
        FROM pg_event_trigger_dropped_objects() AS ev
        WHERE ev.schema_name = 'graphql_public'
    );

    IF graphql_is_dropped
    THEN
        create or replace function graphql_public.graphql(
            "operationName" text default null,
            query text default null,
            variables jsonb default null,
            extensions jsonb default null
        )
            returns jsonb
            language plpgsql
            set search_path to ''
        as $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;
    END IF;

    END;
$_$;


ALTER FUNCTION extensions.set_graphql_placeholder() OWNER TO supabase_admin;

--
-- Name: FUNCTION set_graphql_placeholder(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.set_graphql_placeholder() IS 'Reintroduces placeholder function for graphql_public.graphql';


--
-- Name: graphql(text, text, jsonb, jsonb); Type: FUNCTION; Schema: graphql_public; Owner: supabase_admin
--

CREATE FUNCTION graphql_public.graphql("operationName" text DEFAULT NULL::text, query text DEFAULT NULL::text, variables jsonb DEFAULT NULL::jsonb, extensions jsonb DEFAULT NULL::jsonb) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;


ALTER FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) OWNER TO supabase_admin;

--
-- Name: get_auth(text); Type: FUNCTION; Schema: pgbouncer; Owner: supabase_admin
--

CREATE FUNCTION pgbouncer.get_auth(p_usename text) RETURNS TABLE(username text, password text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $_$
  BEGIN
      RAISE DEBUG 'PgBouncer auth request: %', p_usename;

      RETURN QUERY
      SELECT
          rolname::text,
          CASE WHEN rolvaliduntil < now()
              THEN null
              ELSE rolpassword::text
          END
      FROM pg_authid
      WHERE rolname=$1 and rolcanlogin;
  END;
  $_$;


ALTER FUNCTION pgbouncer.get_auth(p_usename text) OWNER TO supabase_admin;

--
-- Name: apply_rls(jsonb, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer DEFAULT (1024 * 1024)) RETURNS SETOF realtime.wal_rls
    LANGUAGE plpgsql
    AS $$
declare
    -- Regclass of the table e.g. public.notes
    entity_ regclass = (quote_ident(wal ->> 'schema') || '.' || quote_ident(wal ->> 'table'))::regclass;

    -- I, U, D, T: insert, update ...
    action realtime.action = (
        case wal ->> 'action'
            when 'I' then 'INSERT'
            when 'U' then 'UPDATE'
            when 'D' then 'DELETE'
            else 'ERROR'
        end
    );

    -- Is row level security enabled for the table
    is_rls_enabled bool = relrowsecurity from pg_class where oid = entity_;

    subscriptions realtime.subscription[] = array_agg(subs)
        from
            realtime.subscription subs
        where
            subs.entity = entity_
            -- Filter by action early - only get subscriptions interested in this action
            -- action_filter column can be: '*' (all), 'INSERT', 'UPDATE', or 'DELETE'
            and (subs.action_filter = '*' or subs.action_filter = action::text);

    -- Subscription vars
    working_role regrole;
    working_selected_columns text[];
    claimed_role regrole;
    claims jsonb;

    subscription_id uuid;
    subscription_has_access bool;
    visible_to_subscription_ids uuid[] = '{}';

    -- structured info for wal's columns
    columns realtime.wal_column[];
    -- previous identity values for update/delete
    old_columns realtime.wal_column[];

    error_record_exceeds_max_size boolean = octet_length(wal::text) > max_record_bytes;

    -- Primary jsonb output for record
    output jsonb;

    -- Loop record for iterating unique roles (outer loop)
    role_record record;
    -- Loop record for iterating unique selected_columns within a role (inner loop)
    cols_record record;
    -- Subscription ids visible at the role level (before fanning out by selected_columns)
    visible_role_sub_ids uuid[] = '{}';

begin
    perform set_config('role', null, true);

    columns =
        array_agg(
            (
                x->>'name',
                x->>'type',
                x->>'typeoid',
                realtime.cast(
                    (x->'value') #>> '{}',
                    coalesce(
                        (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                        (x->>'type')::regtype
                    )
                ),
                (pks ->> 'name') is not null,
                true
            )::realtime.wal_column
        )
        from
            jsonb_array_elements(wal -> 'columns') x
            left join jsonb_array_elements(wal -> 'pk') pks
                on (x ->> 'name') = (pks ->> 'name');

    old_columns =
        array_agg(
            (
                x->>'name',
                x->>'type',
                x->>'typeoid',
                realtime.cast(
                    (x->'value') #>> '{}',
                    coalesce(
                        (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                        (x->>'type')::regtype
                    )
                ),
                (pks ->> 'name') is not null,
                true
            )::realtime.wal_column
        )
        from
            jsonb_array_elements(wal -> 'identity') x
            left join jsonb_array_elements(wal -> 'pk') pks
                on (x ->> 'name') = (pks ->> 'name');

    for role_record in
        select claims_role
        from (select distinct claims_role from unnest(subscriptions)) t
        order by claims_role::text
    loop
        working_role := role_record.claims_role;

        -- Update `is_selectable` for columns and old_columns (once per role)
        columns =
            array_agg(
                (
                    c.name,
                    c.type_name,
                    c.type_oid,
                    c.value,
                    c.is_pkey,
                    pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                )::realtime.wal_column
            )
            from
                unnest(columns) c;

        old_columns =
                array_agg(
                    (
                        c.name,
                        c.type_name,
                        c.type_oid,
                        c.value,
                        c.is_pkey,
                        pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                    )::realtime.wal_column
                )
                from
                    unnest(old_columns) c;

        if action <> 'DELETE' and count(1) = 0 from unnest(columns) c where c.is_pkey then
            -- Fan out 400 error per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;
                return next (
                    jsonb_build_object(
                        'schema', wal ->> 'schema',
                        'table', wal ->> 'table',
                        'type', action
                    ),
                    is_rls_enabled,
                    (select array_agg(s.subscription_id) from unnest(subscriptions) as s where s.claims_role = working_role and (s.selected_columns is not distinct from working_selected_columns)),
                    array['Error 400: Bad Request, no primary key']
                )::realtime.wal_rls;
            end loop;

        -- The claims role does not have SELECT permission to the primary key of entity
        elsif action <> 'DELETE' and sum(c.is_selectable::int) <> count(1) from unnest(columns) c where c.is_pkey then
            -- Fan out 401 error per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;
                return next (
                    jsonb_build_object(
                        'schema', wal ->> 'schema',
                        'table', wal ->> 'table',
                        'type', action
                    ),
                    is_rls_enabled,
                    (select array_agg(s.subscription_id) from unnest(subscriptions) as s where s.claims_role = working_role and (s.selected_columns is not distinct from working_selected_columns)),
                    array['Error 401: Unauthorized']
                )::realtime.wal_rls;
            end loop;

        else
            -- Create the prepared statement (once per role)
            if is_rls_enabled and action <> 'DELETE' then
                if (select 1 from pg_prepared_statements where name = 'walrus_rls_stmt' limit 1) > 0 then
                    deallocate walrus_rls_stmt;
                end if;
                execute realtime.build_prepared_statement_sql('walrus_rls_stmt', entity_, columns);
            end if;

            -- Collect all visible subscription IDs for this role (filter check + RLS check)
            visible_role_sub_ids = '{}';

            for subscription_id, claims in (
                    select
                        subs.subscription_id,
                        subs.claims
                    from
                        unnest(subscriptions) subs
                    where
                        subs.entity = entity_
                        and subs.claims_role = working_role
                        and (
                            realtime.is_visible_through_filters(columns, subs.filters)
                            or (
                              action = 'DELETE'
                              and realtime.is_visible_through_filters(old_columns, subs.filters)
                            )
                        )
            ) loop

                if not is_rls_enabled or action = 'DELETE' then
                    visible_role_sub_ids = visible_role_sub_ids || subscription_id;
                else
                    -- Check if RLS allows the role to see the record
                    perform
                        -- Trim leading and trailing quotes from working_role because set_config
                        -- doesn't recognize the role as valid if they are included
                        set_config('role', trim(both '"' from working_role::text), true),
                        set_config('request.jwt.claims', claims::text, true);

                    execute 'execute walrus_rls_stmt' into subscription_has_access;

                    -- Reset the role on every FOR..LOOP batch execution.
                    -- The first batch of 10 rows is pre-fetched using the current connection role (PG internal behaviour)
                    -- then we have to reset it again otherwise it would use the role defined in the `set_config` above
                    -- to fetch the remaining rows when rows>10, which could be a user-defined role that lacks execution grants.
                    -- The flow is:
                    --   1. run batch with conn role
                    --   2. set_config working_role
                    --   3. execute walrus
                    --   4. reset role (revert)
                    --   5. repeat
                    perform set_config('role', null, true);

                    if subscription_has_access then
                        visible_role_sub_ids = visible_role_sub_ids || subscription_id;
                    end if;
                end if;
            end loop;

            perform set_config('role', null, true);

            -- Inner loop: per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;

                output = jsonb_build_object(
                    'schema', wal ->> 'schema',
                    'table', wal ->> 'table',
                    'type', action,
                    'commit_timestamp', to_char(
                        ((wal ->> 'timestamp')::timestamptz at time zone 'utc'),
                        'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'
                    ),
                    'columns', (
                        select
                            jsonb_agg(
                                jsonb_build_object(
                                    'name', pa.attname,
                                    'type', pt.typname
                                )
                                order by pa.attnum asc
                            )
                        from
                            pg_attribute pa
                            join pg_type pt
                                on pa.atttypid = pt.oid
                            left join (
                                select unnest(conkey) as pkey_attnum
                                from pg_constraint
                                where conrelid = entity_ and contype = 'p'
                            ) pk on pk.pkey_attnum = pa.attnum
                        where
                            attrelid = entity_
                            and attnum > 0
                            and pg_catalog.has_column_privilege(working_role, entity_, pa.attname, 'SELECT')
                            and (working_selected_columns is null or pa.attname = any(working_selected_columns) or pk.pkey_attnum is not null)
                    )
                )
                -- Add "record" key for insert and update
                || case
                    when action in ('INSERT', 'UPDATE') then
                        jsonb_build_object(
                            'record',
                            (
                                select
                                    jsonb_object_agg(
                                        -- if unchanged toast, get column name and value from old record
                                        coalesce((c).name, (oc).name),
                                        case
                                            when (c).name is null then (oc).value
                                            else (c).value
                                        end
                                    )
                                from
                                    unnest(columns) c
                                    full outer join unnest(old_columns) oc
                                        on (c).name = (oc).name
                                where
                                    coalesce((c).is_selectable, (oc).is_selectable)
                                    and (working_selected_columns is null or coalesce((c).name, (oc).name) = any(working_selected_columns) or coalesce((c).is_pkey, (oc).is_pkey))
                                    and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                            )
                        )
                    else '{}'::jsonb
                end
                -- Add "old_record" key for update and delete
                || case
                    when action = 'UPDATE' then
                        jsonb_build_object(
                                'old_record',
                                (
                                    select jsonb_object_agg((c).name, (c).value)
                                    from unnest(old_columns) c
                                    where
                                        (c).is_selectable
                                        and (working_selected_columns is null or (c).name = any(working_selected_columns) or (c).is_pkey)
                                        and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                                )
                            )
                    when action = 'DELETE' then
                        jsonb_build_object(
                            'old_record',
                            (
                                select jsonb_object_agg((c).name, (c).value)
                                from unnest(old_columns) c
                                where
                                    (c).is_selectable
                                    and (working_selected_columns is null or (c).name = any(working_selected_columns) or (c).is_pkey)
                                    and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                                    and ( not is_rls_enabled or (c).is_pkey ) -- if RLS enabled, we can't secure deletes so filter to pkey
                            )
                        )
                    else '{}'::jsonb
                end;

                -- Filter visible_role_sub_ids to those matching the current selected_columns group
                visible_to_subscription_ids = coalesce(
                    (
                        select array_agg(s.subscription_id)
                        from unnest(subscriptions) s
                        where s.claims_role = working_role
                          and (s.selected_columns is not distinct from working_selected_columns)
                          and s.subscription_id = any(visible_role_sub_ids)
                    ),
                    '{}'::uuid[]
                );

                return next (
                    output,
                    is_rls_enabled,
                    visible_to_subscription_ids,
                    case
                        when error_record_exceeds_max_size then array['Error 413: Payload Too Large']
                        else '{}'
                    end
                )::realtime.wal_rls;
            end loop;

        end if;
    end loop;

    perform set_config('role', null, true);
end;
$$;


ALTER FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) OWNER TO supabase_realtime_admin;

--
-- Name: broadcast_changes(text, text, text, text, text, record, record, text); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text DEFAULT 'ROW'::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    -- Declare a variable to hold the JSONB representation of the row
    row_data jsonb := '{}'::jsonb;
BEGIN
    IF level = 'STATEMENT' THEN
        RAISE EXCEPTION 'function can only be triggered for each row, not for each statement';
    END IF;
    -- Check the operation type and handle accordingly
    IF operation = 'INSERT' OR operation = 'UPDATE' OR operation = 'DELETE' THEN
        row_data := jsonb_build_object('old_record', OLD, 'record', NEW, 'operation', operation, 'table', table_name, 'schema', table_schema);
        PERFORM realtime.send (row_data, event_name, topic_name);
    ELSE
        RAISE EXCEPTION 'Unexpected operation type: %', operation;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Failed to process the row: %', SQLERRM;
END;

$$;


ALTER FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) OWNER TO supabase_realtime_admin;

--
-- Name: build_prepared_statement_sql(text, regclass, realtime.wal_column[]); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) RETURNS text
    LANGUAGE sql
    AS $$
      /*
      Builds a sql string that, if executed, creates a prepared statement to
      tests retrive a row from *entity* by its primary key columns.
      Example
          select realtime.build_prepared_statement_sql('public.notes', '{"id"}'::text[], '{"bigint"}'::text[])
      */
          select
      'prepare ' || prepared_statement_name || ' as
          select
              exists(
                  select
                      1
                  from
                      ' || entity || '
                  where
                      ' || string_agg(quote_ident(pkc.name) || '=' || quote_nullable(pkc.value #>> '{}') , ' and ') || '
              )'
          from
              unnest(columns) pkc
          where
              pkc.is_pkey
          group by
              entity
      $$;


ALTER FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) OWNER TO supabase_realtime_admin;

--
-- Name: cast(text, regtype); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime."cast"(val text, type_ regtype) RETURNS jsonb
    LANGUAGE plpgsql IMMUTABLE
    AS $$
declare
  res jsonb;
begin
  if type_::text = 'bytea' then
    return to_jsonb(val);
  end if;
  execute format('select to_jsonb(%L::'|| type_::text || ')', val) into res;
  return res;
end
$$;


ALTER FUNCTION realtime."cast"(val text, type_ regtype) OWNER TO supabase_realtime_admin;

--
-- Name: check_equality_op(realtime.equality_op, regtype, text, text); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) RETURNS boolean
    LANGUAGE plpgsql IMMUTABLE
    AS $$
/*
Casts *val_1* and *val_2* as type *type_* and check the *op* condition for truthiness
*/
declare
    op_symbol text = (
        case
            when op = 'eq' then '='
            when op = 'neq' then '!='
            when op = 'lt' then '<'
            when op = 'lte' then '<='
            when op = 'gt' then '>'
            when op = 'gte' then '>='
            when op = 'in' then '= any'
            else 'UNKNOWN OP'
        end
    );
    res boolean;
begin
    execute format(
        'select %L::'|| type_::text || ' ' || op_symbol
        || ' ( %L::'
        || (
            case
                when op = 'in' then type_::text || '[]'
                else type_::text end
        )
        || ')', val_1, val_2) into res;
    return res;
end;
$$;


ALTER FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) OWNER TO supabase_realtime_admin;

--
-- Name: check_equality_op(realtime.equality_op, regtype, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) RETURNS boolean
    LANGUAGE plpgsql STABLE
    AS $$
declare
    op_symbol text;
    res boolean;
begin
    -- IS DISTINCT FROM / IS NOT DISTINCT FROM: infix, both sides typed literals
    if op = 'isdistinct' then
        execute format(
            'select %L::%s %s %L::%s',
            val_1,
            type_::text,
            case when negate then 'IS NOT DISTINCT FROM' else 'IS DISTINCT FROM' end,
            val_2,
            type_::text
        ) into res;
        return res;
    end if;

    -- IS requires a keyword RHS (NULL, TRUE, FALSE, UNKNOWN), not a typed literal
    if op = 'is' then
        if val_2 not in ('null', 'true', 'false', 'unknown') then
            raise exception 'invalid value for is filter: must be null, true, false, or unknown';
        end if;
        execute format(
            'select %L::%s %s %s',
            val_1,
            type_::text,
            case when negate then 'IS NOT' else 'IS' end,
            upper(val_2)
        ) into res;
        return res;
    end if;

    op_symbol = case
        when op = 'eq'    then '='
        when op = 'neq'   then '!='
        when op = 'lt'    then '<'
        when op = 'lte'   then '<='
        when op = 'gt'    then '>'
        when op = 'gte'   then '>='
        when op = 'in'    then '= any'
        when op = 'like'   then 'LIKE'
        when op = 'ilike'  then 'ILIKE'
        when op = 'match'  then '~'
        when op = 'imatch' then '~*'
        else null
    end;

    if op_symbol is null then
        raise exception 'unsupported equality operator: %', op::text;
    end if;

    execute format(
        'select %L::%s %s (%L::%s)',
        val_1,
        type_::text,
        op_symbol,
        val_2,
        case when op = 'in' then type_::text || '[]' else type_::text end
    ) into res;

    return case when negate then not res else res end;
end;
$$;


ALTER FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) OWNER TO supabase_realtime_admin;

--
-- Name: is_visible_through_filters(realtime.wal_column[], realtime.user_defined_filter[]); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
    select
        filters is null
        or array_length(filters, 1) is null
        or coalesce(
            count(col.name) = count(1)
            and sum(
                realtime.check_equality_op(
                    op:=f.op,
                    type_:=coalesce(col.type_oid::regtype, col.type_name::regtype),
                    val_1:=col.value #>> '{}',
                    val_2:=f.value,
                    negate:=coalesce(f.negate, false)
                )::int
            ) filter (where col.name is not null) = count(col.name),
            false
        )
    from
        unnest(filters) f
        left join unnest(columns) col
            on f.column_name = col.name;
$$;


ALTER FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) OWNER TO supabase_realtime_admin;

--
-- Name: list_changes(name, name, integer, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) RETURNS TABLE(wal jsonb, is_rls_enabled boolean, subscription_ids uuid[], errors text[], slot_changes_count bigint)
    LANGUAGE sql
    SET log_min_messages TO 'fatal'
    AS $$
  WITH pub AS (
    SELECT
      concat_ws(
        ',',
        CASE WHEN bool_or(pubinsert) THEN 'insert' ELSE NULL END,
        CASE WHEN bool_or(pubupdate) THEN 'update' ELSE NULL END,
        CASE WHEN bool_or(pubdelete) THEN 'delete' ELSE NULL END
      ) AS w2j_actions,
      coalesce(
        string_agg(
          realtime.quote_wal2json(format('%I.%I', schemaname, tablename)::regclass),
          ','
        ) filter (WHERE ppt.tablename IS NOT NULL),
        ''
      ) AS w2j_add_tables
    FROM pg_publication pp
    LEFT JOIN pg_publication_tables ppt ON pp.pubname = ppt.pubname
    WHERE pp.pubname = publication
    GROUP BY pp.pubname
    LIMIT 1
  ),
  -- MATERIALIZED ensures pg_logical_slot_get_changes is called exactly once
  w2j AS MATERIALIZED (
    SELECT x.*, pub.w2j_add_tables
    FROM pub,
         pg_logical_slot_get_changes(
           slot_name, null, max_changes,
           'include-pk', 'true',
           'include-transaction', 'false',
           'include-timestamp', 'true',
           'include-type-oids', 'true',
           'format-version', '2',
           'actions', pub.w2j_actions,
           'add-tables', pub.w2j_add_tables
         ) x
  ),
  slot_count AS (
    SELECT count(*)::bigint AS cnt
    FROM w2j
    WHERE w2j.w2j_add_tables <> ''
  ),
  rls_filtered AS (
    SELECT xyz.wal, xyz.is_rls_enabled, xyz.subscription_ids, xyz.errors
    FROM w2j,
         realtime.apply_rls(
           wal := w2j.data::jsonb,
           max_record_bytes := max_record_bytes
         ) xyz(wal, is_rls_enabled, subscription_ids, errors)
    WHERE w2j.w2j_add_tables <> ''
      AND xyz.subscription_ids[1] IS NOT NULL
  )
  SELECT rf.wal, rf.is_rls_enabled, rf.subscription_ids, rf.errors, sc.cnt
  FROM rls_filtered rf, slot_count sc

  UNION ALL

  SELECT null, null, null, null, sc.cnt
  FROM slot_count sc
  WHERE NOT EXISTS (SELECT 1 FROM rls_filtered)
$$;


ALTER FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) OWNER TO supabase_realtime_admin;

--
-- Name: quote_wal2json(regclass); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.quote_wal2json(entity regclass) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
  SELECT
    realtime.wal2json_escape_identifier(nsp.nspname::text)
    || '.'
    || realtime.wal2json_escape_identifier(pc.relname::text)
  FROM pg_class pc
  JOIN pg_namespace nsp ON pc.relnamespace = nsp.oid
  WHERE pc.oid = entity
$$;


ALTER FUNCTION realtime.quote_wal2json(entity regclass) OWNER TO supabase_realtime_admin;

--
-- Name: send(jsonb, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
  final_payload jsonb;
BEGIN
  BEGIN
    generated_id := gen_random_uuid();

    -- Check if payload has an 'id' key, if not, add the generated UUID
    IF payload ? 'id' THEN
      final_payload := payload;
    ELSE
      final_payload := jsonb_set(payload, '{id}', to_jsonb(generated_id));
    END IF;

    -- Set the topic configuration
    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    INSERT INTO realtime.messages (id, payload, event, topic, private, extension)
    VALUES (generated_id, final_payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      RAISE WARNING 'WarnSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


ALTER FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) OWNER TO supabase_realtime_admin;

--
-- Name: send_binary(bytea, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
BEGIN
  BEGIN
    generated_id := gen_random_uuid();

    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    INSERT INTO realtime.messages (id, binary_payload, event, topic, private, extension)
    VALUES (generated_id, payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      RAISE WARNING 'WarnSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


ALTER FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean) OWNER TO supabase_realtime_admin;

--
-- Name: subscription_check_filters(); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.subscription_check_filters() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
declare
    col_names text[] = coalesce(
            array_agg(a.attname order by a.attnum),
            '{}'::text[]
        )
        from
            pg_catalog.pg_attribute a
        where
            a.attrelid = new.entity
            and a.attnum > 0
            and not a.attisdropped
            and pg_catalog.has_column_privilege(
                (new.claims ->> 'role'),
                a.attrelid,
                a.attnum,
                'SELECT'
            );
    filter realtime.user_defined_filter;
    col_type regtype;
    in_val jsonb;
    selected_col text;
begin
    for filter in select * from unnest(new.filters) loop
        if not filter.column_name = any(col_names) then
            raise exception 'invalid column for filter %', filter.column_name;
        end if;

        col_type = (
            select atttypid::regtype
            from pg_catalog.pg_attribute
            where attrelid = new.entity
                  and attname = filter.column_name
        );
        if col_type is null then
            raise exception 'failed to lookup type for column %', filter.column_name;
        end if;

        if filter.op = 'in'::realtime.equality_op then
            in_val = realtime.cast(filter.value, (col_type::text || '[]')::regtype);
            if coalesce(jsonb_array_length(in_val), 0) > 100 then
                raise exception 'too many values for `in` filter. Maximum 100';
            end if;
        elsif filter.op = 'is'::realtime.equality_op then
            -- `is` requires a keyword RHS rather than a typed literal
            if filter.value not in ('null', 'true', 'false', 'unknown') then
                raise exception 'invalid value for is filter: must be null, true, false, or unknown';
            end if;
            -- IS NULL works for any type, but IS TRUE/FALSE/UNKNOWN require a boolean
            -- operand. Reject the non-null keywords on non-boolean columns here so they
            -- don't abort apply_rls at WAL time.
            if filter.value <> 'null' and col_type <> 'boolean'::regtype then
                raise exception 'is % filter requires a boolean column, got %', filter.value, col_type::text;
            end if;
        elsif filter.op in ('like'::realtime.equality_op, 'ilike'::realtime.equality_op) then
            -- like/ilike apply the text pattern operator (~~); reject column types that
            -- have no such operator instead of failing at WAL time
            if not exists (
                select 1 from pg_catalog.pg_operator
                where oprname = '~~' and oprleft = col_type
            ) then
                raise exception 'operator % requires a text-compatible column type, got %', filter.op::text, col_type::text;
            end if;
        elsif filter.op in ('match'::realtime.equality_op, 'imatch'::realtime.equality_op) then
            -- match/imatch apply the regex operators ~ / ~*; reject column types that have
            -- no such operator (e.g. integer) instead of failing at WAL time, mirroring the
            -- like/ilike guard above.
            if not exists (
                select 1 from pg_catalog.pg_operator
                where oprname = case when filter.op = 'imatch'::realtime.equality_op then '~*' else '~' end
                  and oprleft = col_type
                  and oprright = col_type
                  and oprresult = 'boolean'::regtype
            ) then
                raise exception 'operator % requires a text-compatible column type, got %', filter.op::text, col_type::text;
            end if;
            -- validate the regex eagerly so a bad pattern is rejected here, not inside
            -- apply_rls where it would abort the WAL stream for the entity
            begin
                perform '' ~ filter.value;
            exception when others then
                raise exception 'invalid regular expression for % filter: %', filter.op::text, sqlerrm;
            end;
        else
            -- eq/neq/lt/lte/gt/gte: value must be coercable to the type
            perform realtime.cast(filter.value, col_type);
        end if;
    end loop;

    if new.selected_columns is not null then
        for selected_col in select * from unnest(new.selected_columns) loop
            if not selected_col = any(col_names) then
                raise exception 'invalid column for select %', selected_col;
            end if;
        end loop;
    end if;

    -- Apply consistent order to filters so the unique constraint can't be tricked by a
    -- different filter order. negate is part of the sort key.
    new.filters = coalesce(
        array_agg(f order by f.column_name, f.op, f.value, f.negate),
        '{}'
    ) from unnest(new.filters) f;

    new.selected_columns = (
        select array_agg(c order by c)
        from unnest(new.selected_columns) c
    );

    return new;
end;
$$;


ALTER FUNCTION realtime.subscription_check_filters() OWNER TO supabase_realtime_admin;

--
-- Name: to_regrole(text); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.to_regrole(role_name text) RETURNS regrole
    LANGUAGE sql IMMUTABLE
    AS $$ select role_name::regrole $$;


ALTER FUNCTION realtime.to_regrole(role_name text) OWNER TO supabase_realtime_admin;

--
-- Name: topic(); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.topic() RETURNS text
    LANGUAGE sql STABLE
    AS $$
select nullif(current_setting('realtime.topic', true), '')::text;
$$;


ALTER FUNCTION realtime.topic() OWNER TO supabase_realtime_admin;

--
-- Name: wal2json_escape_identifier(text); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.wal2json_escape_identifier(name text) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
  -- Prefix `\`, `,`, `.`, and any whitespace with `\`
  SELECT regexp_replace(name, '([\\,.[:space:]])', '\\\1', 'g')
$$;


ALTER FUNCTION realtime.wal2json_escape_identifier(name text) OWNER TO supabase_realtime_admin;

--
-- Name: allow_any_operation(text[]); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.allow_any_operation(expected_operations text[]) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT CASE
      WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
      ELSE raw_operation
    END AS current_operation
    FROM current_operation
  )
  SELECT EXISTS (
    SELECT 1
    FROM normalized n
    CROSS JOIN LATERAL unnest(expected_operations) AS expected_operation
    WHERE expected_operation IS NOT NULL
      AND expected_operation <> ''
      AND n.current_operation = CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END
  );
$$;


ALTER FUNCTION storage.allow_any_operation(expected_operations text[]) OWNER TO supabase_storage_admin;

--
-- Name: allow_only_operation(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.allow_only_operation(expected_operation text) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT
      CASE
        WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
        ELSE raw_operation
      END AS current_operation,
      CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END AS requested_operation
    FROM current_operation
  )
  SELECT CASE
    WHEN requested_operation IS NULL OR requested_operation = '' THEN FALSE
    ELSE COALESCE(current_operation = requested_operation, FALSE)
  END
  FROM normalized;
$$;


ALTER FUNCTION storage.allow_only_operation(expected_operation text) OWNER TO supabase_storage_admin;

--
-- Name: can_insert_object(text, text, uuid, jsonb); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  INSERT INTO "storage"."objects" ("bucket_id", "name", "owner", "metadata") VALUES (bucketid, name, owner, metadata);
  -- hack to rollback the successful insert
  RAISE sqlstate 'PT200' using
  message = 'ROLLBACK',
  detail = 'rollback successful insert';
END
$$;


ALTER FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) OWNER TO supabase_storage_admin;

--
-- Name: enforce_bucket_name_length(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.enforce_bucket_name_length() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
    if length(new.name) > 100 then
        raise exception 'bucket name "%" is too long (% characters). Max is 100.', new.name, length(new.name);
    end if;
    return new;
end;
$$;


ALTER FUNCTION storage.enforce_bucket_name_length() OWNER TO supabase_storage_admin;

--
-- Name: extension(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.extension(name text) RETURNS text
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
    _filename text;
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Get the last path segment (the actual filename)
    SELECT _parts[array_length(_parts, 1)] INTO _filename;
    -- Extract extension: reverse, split on '.', then reverse again
    RETURN reverse(split_part(reverse(_filename), '.', 1));
END
$$;


ALTER FUNCTION storage.extension(name text) OWNER TO supabase_storage_admin;

--
-- Name: filename(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.filename(name text) RETURNS text
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
BEGIN
    SELECT string_to_array(name, '/') INTO _parts;
    RETURN _parts[array_length(_parts, 1)];
END
$$;


ALTER FUNCTION storage.filename(name text) OWNER TO supabase_storage_admin;

--
-- Name: foldername(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.foldername(name text) RETURNS text[]
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Return everything except the last segment
    RETURN _parts[1 : array_length(_parts,1) - 1];
END
$$;


ALTER FUNCTION storage.foldername(name text) OWNER TO supabase_storage_admin;

--
-- Name: get_common_prefix(text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_common_prefix(p_key text, p_prefix text, p_delimiter text) RETURNS text
    LANGUAGE sql IMMUTABLE
    AS $$
SELECT CASE
    WHEN position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1)) > 0
    THEN left(p_key, length(p_prefix) + position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1)))
    ELSE NULL
END;
$$;


ALTER FUNCTION storage.get_common_prefix(p_key text, p_prefix text, p_delimiter text) OWNER TO supabase_storage_admin;

--
-- Name: get_size_by_bucket(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_size_by_bucket() RETURNS TABLE(size bigint, bucket_id text)
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    return query
        select sum((metadata->>'size')::bigint)::bigint as size, obj.bucket_id
        from "storage".objects as obj
        group by obj.bucket_id;
END
$$;


ALTER FUNCTION storage.get_size_by_bucket() OWNER TO supabase_storage_admin;

--
-- Name: list_multipart_uploads_with_delimiter(text, text, text, integer, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, next_key_token text DEFAULT ''::text, next_upload_token text DEFAULT ''::text) RETURNS TABLE(key text, id text, created_at timestamp with time zone)
    LANGUAGE plpgsql
    AS $_$
BEGIN
    RETURN QUERY EXECUTE
        'SELECT DISTINCT ON(key COLLATE "C") * from (
            SELECT
                CASE
                    WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                        substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1)))
                    ELSE
                        key
                END AS key, id, created_at
            FROM
                storage.s3_multipart_uploads
            WHERE
                bucket_id = $5 AND
                key ILIKE $1 || ''%'' AND
                CASE
                    WHEN $4 != '''' AND $6 = '''' THEN
                        CASE
                            WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                                substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1))) COLLATE "C" > $4
                            ELSE
                                key COLLATE "C" > $4
                            END
                    ELSE
                        true
                END AND
                CASE
                    WHEN $6 != '''' THEN
                        id COLLATE "C" > $6
                    ELSE
                        true
                    END
            ORDER BY
                key COLLATE "C" ASC, created_at ASC) as e order by key COLLATE "C" LIMIT $3'
        USING prefix_param, delimiter_param, max_keys, next_key_token, bucket_id, next_upload_token;
END;
$_$;


ALTER FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer, next_key_token text, next_upload_token text) OWNER TO supabase_storage_admin;

--
-- Name: list_objects_with_delimiter(text, text, text, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.list_objects_with_delimiter(_bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, start_after text DEFAULT ''::text, next_token text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, metadata jsonb, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;

    -- Configuration
    v_is_asc BOOLEAN;
    v_prefix TEXT;
    v_start TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;

    -- Seek state
    v_next_seek TEXT;
    v_count INT := 0;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;

BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_is_asc := lower(coalesce(sort_order, 'asc')) = 'asc';
    v_prefix := coalesce(prefix_param, '');
    v_start := CASE WHEN coalesce(next_token, '') <> '' THEN next_token ELSE coalesce(start_after, '') END;
    v_file_batch_size := LEAST(GREATEST(max_keys * 2, 100), 1000);

    -- Calculate upper bound for prefix filtering (bytewise, using COLLATE "C")
    IF v_prefix = '' THEN
        v_upper_bound := NULL;
    ELSIF right(v_prefix, 1) = delimiter_param THEN
        v_upper_bound := left(v_prefix, -1) || chr(ascii(delimiter_param) + 1);
    ELSE
        v_upper_bound := left(v_prefix, -1) || chr(ascii(right(v_prefix, 1)) + 1);
    END IF;

    -- Build batch query (dynamic SQL - called infrequently, amortized over many rows)
    IF v_is_asc THEN
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" >= $2 ' ||
                'AND o.name COLLATE "C" < $3 ORDER BY o.name COLLATE "C" ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" >= $2 ' ||
                'ORDER BY o.name COLLATE "C" ASC LIMIT $4';
        END IF;
    ELSE
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" < $2 ' ||
                'AND o.name COLLATE "C" >= $3 ORDER BY o.name COLLATE "C" DESC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" < $2 ' ||
                'ORDER BY o.name COLLATE "C" DESC LIMIT $4';
        END IF;
    END IF;

    -- ========================================================================
    -- SEEK INITIALIZATION: Determine starting position
    -- ========================================================================
    IF v_start = '' THEN
        IF v_is_asc THEN
            v_next_seek := v_prefix;
        ELSE
            -- DESC without cursor: find the last item in range
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_prefix AND o.name COLLATE "C" < v_upper_bound
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix <> '' THEN
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            END IF;

            IF v_next_seek IS NOT NULL THEN
                v_next_seek := v_next_seek || delimiter_param;
            ELSE
                RETURN;
            END IF;
        END IF;
    ELSE
        -- Cursor provided: determine if it refers to a folder or leaf
        IF EXISTS (
            SELECT 1 FROM storage.objects o
            WHERE o.bucket_id = _bucket_id
              AND o.name COLLATE "C" LIKE v_start || delimiter_param || '%'
            LIMIT 1
        ) THEN
            -- Cursor refers to a folder
            IF v_is_asc THEN
                v_next_seek := v_start || chr(ascii(delimiter_param) + 1);
            ELSE
                v_next_seek := v_start || delimiter_param;
            END IF;
        ELSE
            -- Cursor refers to a leaf object
            IF v_is_asc THEN
                v_next_seek := v_start || delimiter_param;
            ELSE
                v_next_seek := v_start;
            END IF;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= max_keys;

        -- STEP 1: PEEK using STATIC SQL (plan cached, very fast)
        IF v_is_asc THEN
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_next_seek AND o.name COLLATE "C" < v_upper_bound
                ORDER BY o.name COLLATE "C" ASC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_next_seek
                ORDER BY o.name COLLATE "C" ASC LIMIT 1;
            END IF;
        ELSE
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix <> '' THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(v_peek_name, v_prefix, delimiter_param);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Emit and skip to next folder (no heap access needed)
            name := rtrim(v_common_prefix, delimiter_param);
            id := NULL;
            updated_at := NULL;
            created_at := NULL;
            last_accessed_at := NULL;
            metadata := NULL;
            RETURN NEXT;
            v_count := v_count + 1;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := left(v_common_prefix, -1) || chr(ascii(delimiter_param) + 1);
            ELSE
                v_next_seek := v_common_prefix;
            END IF;
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE v_batch_query USING _bucket_id, v_next_seek,
                CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix) ELSE v_prefix END, v_file_batch_size
            LOOP
                v_common_prefix := storage.get_common_prefix(v_current.name, v_prefix, delimiter_param);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it
                    v_next_seek := v_current.name;
                    EXIT;
                END IF;

                -- Emit file
                name := v_current.name;
                id := v_current.id;
                updated_at := v_current.updated_at;
                created_at := v_current.created_at;
                last_accessed_at := v_current.last_accessed_at;
                metadata := v_current.metadata;
                RETURN NEXT;
                v_count := v_count + 1;

                -- Advance seek past this file
                IF v_is_asc THEN
                    v_next_seek := v_current.name || delimiter_param;
                ELSE
                    v_next_seek := v_current.name;
                END IF;

                EXIT WHEN v_count >= max_keys;
            END LOOP;
        END IF;
    END LOOP;
END;
$_$;


ALTER FUNCTION storage.list_objects_with_delimiter(_bucket_id text, prefix_param text, delimiter_param text, max_keys integer, start_after text, next_token text, sort_order text) OWNER TO supabase_storage_admin;

--
-- Name: operation(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.operation() RETURNS text
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    RETURN current_setting('storage.operation', true);
END;
$$;


ALTER FUNCTION storage.operation() OWNER TO supabase_storage_admin;

--
-- Name: protect_delete(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.protect_delete() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Check if storage.allow_delete_query is set to 'true'
    IF COALESCE(current_setting('storage.allow_delete_query', true), 'false') != 'true' THEN
        RAISE EXCEPTION 'Direct deletion from storage tables is not allowed. Use the Storage API instead.'
            USING HINT = 'This prevents accidental data loss from orphaned objects.',
                  ERRCODE = '42501';
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION storage.protect_delete() OWNER TO supabase_storage_admin;

--
-- Name: search(text, text, integer, integer, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search(prefix text, bucketname text, limits integer DEFAULT 100, levels integer DEFAULT 1, offsets integer DEFAULT 0, search text DEFAULT ''::text, sortcolumn text DEFAULT 'name'::text, sortorder text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;
    v_delimiter CONSTANT TEXT := '/';

    -- Configuration
    v_limit INT;
    v_prefix TEXT;
    v_prefix_lower TEXT;
    v_prefix_len INT;
    v_prefix_start INT;
    v_combined_levels INT;
    v_is_asc BOOLEAN;
    v_order_by TEXT;
    v_sort_order TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;

    -- Seek state
    v_next_seek TEXT;
    v_count INT := 0;
    v_skipped INT := 0;
BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_limit := LEAST(coalesce(limits, 100), 1500);
    v_prefix := coalesce(prefix, '') || coalesce(search, '');
    v_prefix_lower := lower(v_prefix);
    v_prefix_len := length(coalesce(prefix, ''));
    v_prefix_start := coalesce(array_length(string_to_array(coalesce(prefix, ''), v_delimiter), 1), 1);
    v_combined_levels := coalesce(array_length(string_to_array(v_prefix, v_delimiter), 1), 1);
    v_is_asc := lower(coalesce(sortorder, 'asc')) = 'asc';
    v_file_batch_size := LEAST(GREATEST(v_limit * 2, 100), 1000);

    -- Validate sort column
    CASE lower(coalesce(sortcolumn, 'name'))
        WHEN 'name' THEN v_order_by := 'name';
        WHEN 'updated_at' THEN v_order_by := 'updated_at';
        WHEN 'created_at' THEN v_order_by := 'created_at';
        WHEN 'last_accessed_at' THEN v_order_by := 'last_accessed_at';
        ELSE v_order_by := 'name';
    END CASE;

    v_sort_order := CASE WHEN v_is_asc THEN 'asc' ELSE 'desc' END;

    -- ========================================================================
    -- NON-NAME SORTING: Use path_tokens approach
    -- ========================================================================
    IF v_order_by != 'name' THEN
        RETURN QUERY EXECUTE format(
            $sql$
            WITH folders AS (
                SELECT array_to_string(path_tokens[$1:$2], '/') AS folder
                FROM storage.objects
                WHERE objects.name ILIKE $3 || '%%'
                  AND bucket_id = $4
                  AND array_length(objects.path_tokens, 1) <> $2
                GROUP BY folder
                ORDER BY folder %s
            )
            (SELECT folder AS "name",
                   NULL::uuid AS id,
                   NULL::timestamptz AS updated_at,
                   NULL::timestamptz AS created_at,
                   NULL::timestamptz AS last_accessed_at,
                   NULL::jsonb AS metadata FROM folders)
            UNION ALL
            (SELECT array_to_string(path_tokens[$1:$2], '/') AS "name",
                   id, updated_at, created_at, last_accessed_at, metadata
             FROM storage.objects
             WHERE objects.name ILIKE $3 || '%%'
               AND bucket_id = $4
               AND array_length(objects.path_tokens, 1) = $2
             ORDER BY %I %s)
            LIMIT $5 OFFSET $6
            $sql$, v_sort_order, v_order_by, v_sort_order
        ) USING v_prefix_start, v_combined_levels, v_prefix, bucketname, v_limit, offsets;
        RETURN;
    END IF;

    -- ========================================================================
    -- NAME SORTING: Hybrid skip-scan with batch optimization
    -- ========================================================================

    -- Calculate upper bound for prefix filtering
    IF v_prefix_lower = '' THEN
        v_upper_bound := NULL;
    ELSIF right(v_prefix_lower, 1) = v_delimiter THEN
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(v_delimiter) + 1);
    ELSE
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(right(v_prefix_lower, 1)) + 1);
    END IF;

    -- Build batch query (dynamic SQL - called infrequently, amortized over many rows)
    IF v_is_asc THEN
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" >= $2 ' ||
                'AND lower(o.name) COLLATE "C" < $3 ORDER BY lower(o.name) COLLATE "C" ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" >= $2 ' ||
                'ORDER BY lower(o.name) COLLATE "C" ASC LIMIT $4';
        END IF;
    ELSE
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2 ' ||
                'AND lower(o.name) COLLATE "C" >= $3 ORDER BY lower(o.name) COLLATE "C" DESC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2 ' ||
                'ORDER BY lower(o.name) COLLATE "C" DESC LIMIT $4';
        END IF;
    END IF;

    -- Initialize seek position
    IF v_is_asc THEN
        v_next_seek := v_prefix_lower;
    ELSE
        -- DESC: find the last item in range first (static SQL)
        IF v_upper_bound IS NOT NULL THEN
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_prefix_lower AND lower(o.name) COLLATE "C" < v_upper_bound
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        ELSIF v_prefix_lower <> '' THEN
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_prefix_lower
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        ELSE
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        END IF;

        IF v_peek_name IS NOT NULL THEN
            v_next_seek := lower(v_peek_name) || v_delimiter;
        ELSE
            RETURN;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= v_limit;

        -- STEP 1: PEEK using STATIC SQL (plan cached, very fast)
        IF v_is_asc THEN
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek AND lower(o.name) COLLATE "C" < v_upper_bound
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            END IF;
        ELSE
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix_lower <> '' THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(lower(v_peek_name), v_prefix_lower, v_delimiter);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Handle offset, emit if needed, skip to next folder
            IF v_skipped < offsets THEN
                v_skipped := v_skipped + 1;
            ELSE
                name := substring(rtrim(storage.get_common_prefix(v_peek_name, v_prefix, v_delimiter), v_delimiter) from v_prefix_len + 1);
                id := NULL;
                updated_at := NULL;
                created_at := NULL;
                last_accessed_at := NULL;
                metadata := NULL;
                RETURN NEXT;
                v_count := v_count + 1;
            END IF;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := lower(left(v_common_prefix, -1)) || chr(ascii(v_delimiter) + 1);
            ELSE
                v_next_seek := lower(v_common_prefix);
            END IF;
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix_lower is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE v_batch_query
                USING bucketname, v_next_seek,
                    CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix_lower) ELSE v_prefix_lower END, v_file_batch_size
            LOOP
                v_common_prefix := storage.get_common_prefix(lower(v_current.name), v_prefix_lower, v_delimiter);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it
                    v_next_seek := lower(v_current.name);
                    EXIT;
                END IF;

                -- Handle offset skipping
                IF v_skipped < offsets THEN
                    v_skipped := v_skipped + 1;
                ELSE
                    -- Emit file
                    name := substring(v_current.name from v_prefix_len + 1);
                    id := v_current.id;
                    updated_at := v_current.updated_at;
                    created_at := v_current.created_at;
                    last_accessed_at := v_current.last_accessed_at;
                    metadata := v_current.metadata;
                    RETURN NEXT;
                    v_count := v_count + 1;
                END IF;

                -- Advance seek past this file
                IF v_is_asc THEN
                    v_next_seek := lower(v_current.name) || v_delimiter;
                ELSE
                    v_next_seek := lower(v_current.name);
                END IF;

                EXIT WHEN v_count >= v_limit;
            END LOOP;
        END IF;
    END LOOP;
END;
$_$;


ALTER FUNCTION storage.search(prefix text, bucketname text, limits integer, levels integer, offsets integer, search text, sortcolumn text, sortorder text) OWNER TO supabase_storage_admin;

--
-- Name: search_by_timestamp(text, text, integer, integer, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search_by_timestamp(p_prefix text, p_bucket_id text, p_limit integer, p_level integer, p_start_after text, p_sort_order text, p_sort_column text, p_sort_column_after text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_cursor_op text;
    v_query text;
    v_prefix text;
    v_sort_order text;
    v_sort_column text;
BEGIN
    v_prefix := coalesce(p_prefix, '');

    -- Defense-in-depth: this function is independently reachable and must
    -- not trust p_sort_order/p_sort_column to already be validated by a
    -- caller. Normalize to the same strict allow-list storage.search_v2
    -- uses before interpolating anything into dynamic SQL below.
    v_sort_order := lower(coalesce(p_sort_order, 'asc'));
    IF v_sort_order NOT IN ('asc', 'desc') THEN
        v_sort_order := 'asc';
    END IF;

    v_sort_column := lower(coalesce(p_sort_column, 'updated_at'));
    IF v_sort_column NOT IN ('updated_at', 'created_at') THEN
        v_sort_column := 'updated_at';
    END IF;

    IF v_sort_order = 'asc' THEN
        v_cursor_op := '>';
    ELSE
        v_cursor_op := '<';
    END IF;

    v_query := format($sql$
        WITH raw_objects AS (
            SELECT
                o.name AS obj_name,
                o.id AS obj_id,
                o.updated_at AS obj_updated_at,
                o.created_at AS obj_created_at,
                o.last_accessed_at AS obj_last_accessed_at,
                o.metadata AS obj_metadata,
                storage.get_common_prefix(o.name, $1, '/') AS common_prefix
            FROM storage.objects o
            WHERE o.bucket_id = $2
              AND o.name COLLATE "C" LIKE $1 || '%%'
        ),
        -- Aggregate common prefixes (folders)
        -- Both created_at and updated_at use MIN(obj_created_at) to match the old prefixes table behavior
        aggregated_prefixes AS (
            SELECT
                rtrim(common_prefix, '/') AS name,
                NULL::uuid AS id,
                MIN(obj_created_at) AS updated_at,
                MIN(obj_created_at) AS created_at,
                NULL::timestamptz AS last_accessed_at,
                NULL::jsonb AS metadata,
                TRUE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NOT NULL
            GROUP BY common_prefix
        ),
        leaf_objects AS (
            SELECT
                obj_name AS name,
                obj_id AS id,
                obj_updated_at AS updated_at,
                obj_created_at AS created_at,
                obj_last_accessed_at AS last_accessed_at,
                obj_metadata AS metadata,
                FALSE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NULL
        ),
        combined AS (
            SELECT * FROM aggregated_prefixes
            UNION ALL
            SELECT * FROM leaf_objects
        ),
        filtered AS (
            SELECT *
            FROM combined
            WHERE (
                $5 = ''
                OR ROW(
                    date_trunc('milliseconds', %I),
                    name COLLATE "C"
                ) %s ROW(
                    COALESCE(NULLIF($6, '')::timestamptz, 'epoch'::timestamptz),
                    $5
                )
            )
        )
        SELECT
            split_part(name, '/', $3) AS key,
            name,
            id,
            updated_at,
            created_at,
            last_accessed_at,
            metadata
        FROM filtered
        ORDER BY
            COALESCE(date_trunc('milliseconds', %I), 'epoch'::timestamptz) %s,
            name COLLATE "C" %s
        LIMIT $4
    $sql$,
        v_sort_column,
        v_cursor_op,
        v_sort_column,
        v_sort_order,
        v_sort_order
    );

    RETURN QUERY EXECUTE v_query
    USING v_prefix, p_bucket_id, p_level, p_limit, p_start_after, p_sort_column_after;
END;
$_$;


ALTER FUNCTION storage.search_by_timestamp(p_prefix text, p_bucket_id text, p_limit integer, p_level integer, p_start_after text, p_sort_order text, p_sort_column text, p_sort_column_after text) OWNER TO supabase_storage_admin;

--
-- Name: search_v2(text, text, integer, integer, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer DEFAULT 100, levels integer DEFAULT 1, start_after text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text, sort_column text DEFAULT 'name'::text, sort_column_after text DEFAULT ''::text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $$
DECLARE
    v_sort_col text;
    v_sort_ord text;
    v_limit int;
BEGIN
    -- Cap limit to maximum of 1500 records
    v_limit := LEAST(coalesce(limits, 100), 1500);

    -- Validate and normalize sort_order
    v_sort_ord := lower(coalesce(sort_order, 'asc'));
    IF v_sort_ord NOT IN ('asc', 'desc') THEN
        v_sort_ord := 'asc';
    END IF;

    -- Validate and normalize sort_column
    v_sort_col := lower(coalesce(sort_column, 'name'));
    IF v_sort_col NOT IN ('name', 'updated_at', 'created_at') THEN
        v_sort_col := 'name';
    END IF;

    -- Route to appropriate implementation
    IF v_sort_col = 'name' THEN
        -- Use list_objects_with_delimiter for name sorting (most efficient: O(k * log n))
        RETURN QUERY
        SELECT
            split_part(l.name, '/', levels) AS key,
            l.name AS name,
            l.id,
            l.updated_at,
            l.created_at,
            l.last_accessed_at,
            l.metadata
        FROM storage.list_objects_with_delimiter(
            bucket_name,
            coalesce(prefix, ''),
            '/',
            v_limit,
            start_after,
            '',
            v_sort_ord
        ) l;
    ELSE
        -- Use aggregation approach for timestamp sorting
        -- Not efficient for large datasets but supports correct pagination
        RETURN QUERY SELECT * FROM storage.search_by_timestamp(
            prefix, bucket_name, v_limit, levels, start_after,
            v_sort_ord, v_sort_col, sort_column_after
        );
    END IF;
END;
$$;


ALTER FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer, levels integer, start_after text, sort_order text, sort_column text, sort_column_after text) OWNER TO supabase_storage_admin;

--
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW; 
END;
$$;


ALTER FUNCTION storage.update_updated_at_column() OWNER TO supabase_storage_admin;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: audit_log_entries; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.audit_log_entries (
    instance_id uuid,
    id uuid NOT NULL,
    payload json,
    created_at timestamp with time zone,
    ip_address character varying(64) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE auth.audit_log_entries OWNER TO supabase_auth_admin;

--
-- Name: TABLE audit_log_entries; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.audit_log_entries IS 'Auth: Audit trail for user actions.';


--
-- Name: custom_oauth_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.custom_oauth_providers (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    provider_type text NOT NULL,
    identifier text NOT NULL,
    name text NOT NULL,
    client_id text NOT NULL,
    client_secret text NOT NULL,
    acceptable_client_ids text[] DEFAULT '{}'::text[] NOT NULL,
    scopes text[] DEFAULT '{}'::text[] NOT NULL,
    pkce_enabled boolean DEFAULT true NOT NULL,
    attribute_mapping jsonb DEFAULT '{}'::jsonb NOT NULL,
    authorization_params jsonb DEFAULT '{}'::jsonb NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    email_optional boolean DEFAULT false NOT NULL,
    issuer text,
    discovery_url text,
    skip_nonce_check boolean DEFAULT false NOT NULL,
    cached_discovery jsonb,
    discovery_cached_at timestamp with time zone,
    authorization_url text,
    token_url text,
    userinfo_url text,
    jwks_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    custom_claims_allowlist text[] DEFAULT '{}'::text[] NOT NULL,
    client_auth_method text DEFAULT 'client_secret'::text NOT NULL,
    client_assertion_audience text,
    CONSTRAINT custom_oauth_providers_authorization_url_https CHECK (((authorization_url IS NULL) OR (authorization_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_authorization_url_length CHECK (((authorization_url IS NULL) OR (char_length(authorization_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_client_id_length CHECK (((char_length(client_id) >= 1) AND (char_length(client_id) <= 512))),
    CONSTRAINT custom_oauth_providers_discovery_url_length CHECK (((discovery_url IS NULL) OR (char_length(discovery_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_identifier_format CHECK ((identifier ~ '^[a-z0-9][a-z0-9:-]{0,48}[a-z0-9]$'::text)),
    CONSTRAINT custom_oauth_providers_issuer_length CHECK (((issuer IS NULL) OR ((char_length(issuer) >= 1) AND (char_length(issuer) <= 2048)))),
    CONSTRAINT custom_oauth_providers_jwks_uri_https CHECK (((jwks_uri IS NULL) OR (jwks_uri ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_jwks_uri_length CHECK (((jwks_uri IS NULL) OR (char_length(jwks_uri) <= 2048))),
    CONSTRAINT custom_oauth_providers_name_length CHECK (((char_length(name) >= 1) AND (char_length(name) <= 100))),
    CONSTRAINT custom_oauth_providers_oauth2_requires_endpoints CHECK (((provider_type <> 'oauth2'::text) OR ((authorization_url IS NOT NULL) AND (token_url IS NOT NULL) AND (userinfo_url IS NOT NULL)))),
    CONSTRAINT custom_oauth_providers_oidc_discovery_url_https CHECK (((provider_type <> 'oidc'::text) OR (discovery_url IS NULL) OR (discovery_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_issuer_https CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NULL) OR (issuer ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_requires_issuer CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NOT NULL))),
    CONSTRAINT custom_oauth_providers_provider_type_check CHECK ((provider_type = ANY (ARRAY['oauth2'::text, 'oidc'::text]))),
    CONSTRAINT custom_oauth_providers_token_url_https CHECK (((token_url IS NULL) OR (token_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_token_url_length CHECK (((token_url IS NULL) OR (char_length(token_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_userinfo_url_https CHECK (((userinfo_url IS NULL) OR (userinfo_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_userinfo_url_length CHECK (((userinfo_url IS NULL) OR (char_length(userinfo_url) <= 2048)))
);


ALTER TABLE auth.custom_oauth_providers OWNER TO supabase_auth_admin;

--
-- Name: flow_state; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.flow_state (
    id uuid NOT NULL,
    user_id uuid,
    auth_code text,
    code_challenge_method auth.code_challenge_method,
    code_challenge text,
    provider_type text NOT NULL,
    provider_access_token text,
    provider_refresh_token text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    authentication_method text NOT NULL,
    auth_code_issued_at timestamp with time zone,
    invite_token text,
    referrer text,
    oauth_client_state_id uuid,
    linking_target_id uuid,
    email_optional boolean DEFAULT false NOT NULL
);


ALTER TABLE auth.flow_state OWNER TO supabase_auth_admin;

--
-- Name: TABLE flow_state; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.flow_state IS 'Stores metadata for all OAuth/SSO login flows';


--
-- Name: identities; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.identities (
    provider_id text NOT NULL,
    user_id uuid NOT NULL,
    identity_data jsonb NOT NULL,
    provider text NOT NULL,
    last_sign_in_at timestamp with time zone,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    email text GENERATED ALWAYS AS (lower((identity_data ->> 'email'::text))) STORED,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE auth.identities OWNER TO supabase_auth_admin;

--
-- Name: TABLE identities; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.identities IS 'Auth: Stores identities associated to a user.';


--
-- Name: COLUMN identities.email; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.identities.email IS 'Auth: Email is a generated column that references the optional email property in the identity_data';


--
-- Name: instances; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.instances (
    id uuid NOT NULL,
    uuid uuid,
    raw_base_config text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);


ALTER TABLE auth.instances OWNER TO supabase_auth_admin;

--
-- Name: TABLE instances; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.instances IS 'Auth: Manages users across multiple sites.';


--
-- Name: mfa_amr_claims; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_amr_claims (
    session_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    authentication_method text NOT NULL,
    id uuid NOT NULL
);


ALTER TABLE auth.mfa_amr_claims OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_amr_claims; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_amr_claims IS 'auth: stores authenticator method reference claims for multi factor authentication';


--
-- Name: mfa_challenges; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_challenges (
    id uuid NOT NULL,
    factor_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    verified_at timestamp with time zone,
    ip_address inet NOT NULL,
    otp_code text,
    web_authn_session_data jsonb
);


ALTER TABLE auth.mfa_challenges OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_challenges; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_challenges IS 'auth: stores metadata about challenge requests made';


--
-- Name: mfa_factors; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_factors (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    friendly_name text,
    factor_type auth.factor_type NOT NULL,
    status auth.factor_status NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    secret text,
    phone text,
    last_challenged_at timestamp with time zone,
    web_authn_credential jsonb,
    web_authn_aaguid uuid,
    last_webauthn_challenge_data jsonb
);


ALTER TABLE auth.mfa_factors OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_factors; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_factors IS 'auth: stores metadata about factors';


--
-- Name: COLUMN mfa_factors.last_webauthn_challenge_data; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.mfa_factors.last_webauthn_challenge_data IS 'Stores the latest WebAuthn challenge data including attestation/assertion for customer verification';


--
-- Name: mfa_recovery_code_sets; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_recovery_code_sets (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    mfa_factor_id uuid NOT NULL,
    failed_verification_count integer DEFAULT 0 NOT NULL,
    verification_locked_until timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT mfa_recovery_code_sets_failed_verification_count_check CHECK ((failed_verification_count >= 0))
);


ALTER TABLE auth.mfa_recovery_code_sets OWNER TO supabase_auth_admin;

--
-- Name: mfa_recovery_codes; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_recovery_codes (
    id uuid NOT NULL,
    mfa_recovery_code_set_id uuid NOT NULL,
    code_hash text NOT NULL,
    consumed_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE auth.mfa_recovery_codes OWNER TO supabase_auth_admin;

--
-- Name: oauth_authorizations; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_authorizations (
    id uuid NOT NULL,
    authorization_id text NOT NULL,
    client_id uuid NOT NULL,
    user_id uuid,
    redirect_uri text NOT NULL,
    scope text NOT NULL,
    state text,
    resource text,
    code_challenge text,
    code_challenge_method auth.code_challenge_method,
    response_type auth.oauth_response_type DEFAULT 'code'::auth.oauth_response_type NOT NULL,
    status auth.oauth_authorization_status DEFAULT 'pending'::auth.oauth_authorization_status NOT NULL,
    authorization_code text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone DEFAULT (now() + '00:03:00'::interval) NOT NULL,
    approved_at timestamp with time zone,
    nonce text,
    CONSTRAINT oauth_authorizations_authorization_code_length CHECK ((char_length(authorization_code) <= 255)),
    CONSTRAINT oauth_authorizations_code_challenge_length CHECK ((char_length(code_challenge) <= 128)),
    CONSTRAINT oauth_authorizations_expires_at_future CHECK ((expires_at > created_at)),
    CONSTRAINT oauth_authorizations_nonce_length CHECK ((char_length(nonce) <= 255)),
    CONSTRAINT oauth_authorizations_redirect_uri_length CHECK ((char_length(redirect_uri) <= 2048)),
    CONSTRAINT oauth_authorizations_resource_length CHECK ((char_length(resource) <= 2048)),
    CONSTRAINT oauth_authorizations_scope_length CHECK ((char_length(scope) <= 4096)),
    CONSTRAINT oauth_authorizations_state_length CHECK ((char_length(state) <= 4096))
);


ALTER TABLE auth.oauth_authorizations OWNER TO supabase_auth_admin;

--
-- Name: oauth_client_states; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_client_states (
    id uuid NOT NULL,
    provider_type text NOT NULL,
    code_verifier text,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE auth.oauth_client_states OWNER TO supabase_auth_admin;

--
-- Name: TABLE oauth_client_states; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.oauth_client_states IS 'Stores OAuth states for third-party provider authentication flows where Supabase acts as the OAuth client.';


--
-- Name: oauth_clients; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_clients (
    id uuid NOT NULL,
    client_secret_hash text,
    registration_type auth.oauth_registration_type NOT NULL,
    redirect_uris text NOT NULL,
    grant_types text NOT NULL,
    client_name text,
    client_uri text,
    logo_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone,
    client_type auth.oauth_client_type DEFAULT 'confidential'::auth.oauth_client_type NOT NULL,
    token_endpoint_auth_method text NOT NULL,
    CONSTRAINT oauth_clients_client_name_length CHECK ((char_length(client_name) <= 1024)),
    CONSTRAINT oauth_clients_client_uri_length CHECK ((char_length(client_uri) <= 2048)),
    CONSTRAINT oauth_clients_logo_uri_length CHECK ((char_length(logo_uri) <= 2048)),
    CONSTRAINT oauth_clients_token_endpoint_auth_method_check CHECK ((token_endpoint_auth_method = ANY (ARRAY['client_secret_basic'::text, 'client_secret_post'::text, 'none'::text])))
);


ALTER TABLE auth.oauth_clients OWNER TO supabase_auth_admin;

--
-- Name: oauth_consents; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_consents (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    client_id uuid NOT NULL,
    scopes text NOT NULL,
    granted_at timestamp with time zone DEFAULT now() NOT NULL,
    revoked_at timestamp with time zone,
    CONSTRAINT oauth_consents_revoked_after_granted CHECK (((revoked_at IS NULL) OR (revoked_at >= granted_at))),
    CONSTRAINT oauth_consents_scopes_length CHECK ((char_length(scopes) <= 2048)),
    CONSTRAINT oauth_consents_scopes_not_empty CHECK ((char_length(TRIM(BOTH FROM scopes)) > 0))
);


ALTER TABLE auth.oauth_consents OWNER TO supabase_auth_admin;

--
-- Name: one_time_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.one_time_tokens (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    token_type auth.one_time_token_type NOT NULL,
    token_hash text NOT NULL,
    relates_to text NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone,
    link_token_hash text,
    CONSTRAINT one_time_tokens_token_hash_check CHECK ((char_length(token_hash) > 0))
);


ALTER TABLE auth.one_time_tokens OWNER TO supabase_auth_admin;

--
-- Name: refresh_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.refresh_tokens (
    instance_id uuid,
    id bigint NOT NULL,
    token character varying(255),
    user_id character varying(255),
    revoked boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    parent character varying(255),
    session_id uuid
);


ALTER TABLE auth.refresh_tokens OWNER TO supabase_auth_admin;

--
-- Name: TABLE refresh_tokens; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.refresh_tokens IS 'Auth: Store of tokens used to refresh JWT tokens once they expire.';


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE; Schema: auth; Owner: supabase_auth_admin
--

CREATE SEQUENCE auth.refresh_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE auth.refresh_tokens_id_seq OWNER TO supabase_auth_admin;

--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: auth; Owner: supabase_auth_admin
--

ALTER SEQUENCE auth.refresh_tokens_id_seq OWNED BY auth.refresh_tokens.id;


--
-- Name: saml_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.saml_providers (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    entity_id text NOT NULL,
    metadata_xml text NOT NULL,
    metadata_url text,
    attribute_mapping jsonb,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    name_id_format text,
    dedicated_scope boolean,
    CONSTRAINT "entity_id not empty" CHECK ((char_length(entity_id) > 0)),
    CONSTRAINT "metadata_url not empty" CHECK (((metadata_url = NULL::text) OR (char_length(metadata_url) > 0))),
    CONSTRAINT "metadata_xml not empty" CHECK ((char_length(metadata_xml) > 0))
);


ALTER TABLE auth.saml_providers OWNER TO supabase_auth_admin;

--
-- Name: TABLE saml_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_providers IS 'Auth: Manages SAML Identity Provider connections.';


--
-- Name: saml_relay_states; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.saml_relay_states (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    request_id text NOT NULL,
    for_email text,
    redirect_to text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    flow_state_id uuid,
    CONSTRAINT "request_id not empty" CHECK ((char_length(request_id) > 0))
);


ALTER TABLE auth.saml_relay_states OWNER TO supabase_auth_admin;

--
-- Name: TABLE saml_relay_states; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_relay_states IS 'Auth: Contains SAML Relay State information for each Service Provider initiated login.';


--
-- Name: schema_migrations; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.schema_migrations (
    version character varying(255) NOT NULL
);


ALTER TABLE auth.schema_migrations OWNER TO supabase_auth_admin;

--
-- Name: TABLE schema_migrations; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.schema_migrations IS 'Auth: Manages updates to the auth system.';


--
-- Name: scim_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.scim_tokens (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    token_hash text NOT NULL,
    prefix text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone,
    revoked_at timestamp with time zone,
    last_used_at timestamp with time zone,
    CONSTRAINT scim_tokens_expires_at_future CHECK (((expires_at IS NULL) OR (expires_at > created_at))),
    CONSTRAINT scim_tokens_revoked_after_created CHECK (((revoked_at IS NULL) OR (revoked_at >= created_at))),
    CONSTRAINT scim_tokens_token_hash_check CHECK ((token_hash ~ '^[0-9a-f]{64}$'::text))
);


ALTER TABLE auth.scim_tokens OWNER TO supabase_auth_admin;

--
-- Name: scim_users; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.scim_users (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    user_id uuid,
    resource jsonb NOT NULL,
    user_name text GENERATED ALWAYS AS (lower((resource ->> 'userName'::text))) STORED NOT NULL,
    external_id text GENERATED ALWAYS AS ((resource ->> 'externalId'::text)) STORED,
    active boolean GENERATED ALWAYS AS (COALESCE(((resource ->> 'active'::text))::boolean, true)) STORED NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone
);


ALTER TABLE auth.scim_users OWNER TO supabase_auth_admin;

--
-- Name: sessions; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sessions (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    factor_id uuid,
    aal auth.aal_level,
    not_after timestamp with time zone,
    refreshed_at timestamp without time zone,
    user_agent text,
    ip inet,
    tag text,
    oauth_client_id uuid,
    refresh_token_hmac_key text,
    refresh_token_counter bigint,
    scopes text,
    CONSTRAINT sessions_scopes_length CHECK ((char_length(scopes) <= 4096))
);


ALTER TABLE auth.sessions OWNER TO supabase_auth_admin;

--
-- Name: TABLE sessions; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sessions IS 'Auth: Stores session data associated to a user.';


--
-- Name: COLUMN sessions.not_after; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.not_after IS 'Auth: Not after is a nullable column that contains a timestamp after which the session should be regarded as expired.';


--
-- Name: COLUMN sessions.refresh_token_hmac_key; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.refresh_token_hmac_key IS 'Holds a HMAC-SHA256 key used to sign refresh tokens for this session.';


--
-- Name: COLUMN sessions.refresh_token_counter; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.refresh_token_counter IS 'Holds the ID (counter) of the last issued refresh token.';


--
-- Name: sso_domains; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_domains (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    domain text NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    CONSTRAINT "domain not empty" CHECK ((char_length(domain) > 0))
);


ALTER TABLE auth.sso_domains OWNER TO supabase_auth_admin;

--
-- Name: TABLE sso_domains; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_domains IS 'Auth: Manages SSO email address domain mapping to an SSO Identity Provider.';


--
-- Name: sso_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_providers (
    id uuid NOT NULL,
    resource_id text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    disabled boolean,
    CONSTRAINT "resource_id not empty" CHECK (((resource_id = NULL::text) OR (char_length(resource_id) > 0)))
);


ALTER TABLE auth.sso_providers OWNER TO supabase_auth_admin;

--
-- Name: TABLE sso_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_providers IS 'Auth: Manages SSO identity provider information; see saml_providers for SAML.';


--
-- Name: COLUMN sso_providers.resource_id; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sso_providers.resource_id IS 'Auth: Uniquely identifies a SSO provider according to a user-chosen resource ID (case insensitive), useful in infrastructure as code.';


--
-- Name: users; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.users (
    instance_id uuid,
    id uuid NOT NULL,
    aud character varying(255),
    role character varying(255),
    email character varying(255),
    encrypted_password character varying(255),
    email_confirmed_at timestamp with time zone,
    invited_at timestamp with time zone,
    confirmation_token character varying(255),
    confirmation_sent_at timestamp with time zone,
    recovery_token character varying(255),
    recovery_sent_at timestamp with time zone,
    email_change_token_new character varying(255),
    email_change character varying(255),
    email_change_sent_at timestamp with time zone,
    last_sign_in_at timestamp with time zone,
    raw_app_meta_data jsonb,
    raw_user_meta_data jsonb,
    is_super_admin boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    phone text DEFAULT NULL::character varying,
    phone_confirmed_at timestamp with time zone,
    phone_change text DEFAULT ''::character varying,
    phone_change_token character varying(255) DEFAULT ''::character varying,
    phone_change_sent_at timestamp with time zone,
    confirmed_at timestamp with time zone GENERATED ALWAYS AS (LEAST(email_confirmed_at, phone_confirmed_at)) STORED,
    email_change_token_current character varying(255) DEFAULT ''::character varying,
    email_change_confirm_status smallint DEFAULT 0,
    banned_until timestamp with time zone,
    reauthentication_token character varying(255) DEFAULT ''::character varying,
    reauthentication_sent_at timestamp with time zone,
    is_sso_user boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    is_anonymous boolean DEFAULT false NOT NULL,
    CONSTRAINT users_email_change_confirm_status_check CHECK (((email_change_confirm_status >= 0) AND (email_change_confirm_status <= 2)))
);


ALTER TABLE auth.users OWNER TO supabase_auth_admin;

--
-- Name: TABLE users; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.users IS 'Auth: Stores user login data within a secure schema.';


--
-- Name: COLUMN users.is_sso_user; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.users.is_sso_user IS 'Auth: Set this column to true when the account comes from SSO. These accounts can have duplicate emails.';


--
-- Name: webauthn_challenges; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.webauthn_challenges (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    challenge_type text NOT NULL,
    session_data jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    CONSTRAINT webauthn_challenges_challenge_type_check CHECK ((challenge_type = ANY (ARRAY['signup'::text, 'registration'::text, 'authentication'::text])))
);


ALTER TABLE auth.webauthn_challenges OWNER TO supabase_auth_admin;

--
-- Name: webauthn_credentials; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.webauthn_credentials (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    credential_id bytea NOT NULL,
    public_key bytea NOT NULL,
    attestation_type text DEFAULT ''::text NOT NULL,
    aaguid uuid,
    sign_count bigint DEFAULT 0 NOT NULL,
    transports jsonb DEFAULT '[]'::jsonb NOT NULL,
    backup_eligible boolean DEFAULT false NOT NULL,
    backed_up boolean DEFAULT false NOT NULL,
    friendly_name text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    last_used_at timestamp with time zone
);


ALTER TABLE auth.webauthn_credentials OWNER TO supabase_auth_admin;

--
-- Name: billing_runs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.billing_runs (
    id text NOT NULL,
    run_date text NOT NULL,
    user_name text NOT NULL,
    retailer_ids text NOT NULL,
    packet_ids text NOT NULL,
    status text DEFAULT 'completed'::text,
    created text NOT NULL
);


ALTER TABLE public.billing_runs OWNER TO postgres;

--
-- Name: billing_statuses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.billing_statuses (
    id integer NOT NULL,
    name text NOT NULL,
    show_in_dashboard boolean DEFAULT true,
    show_in_reports boolean DEFAULT true
);


ALTER TABLE public.billing_statuses OWNER TO postgres;

--
-- Name: billing_statuses_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.billing_statuses_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.billing_statuses_id_seq OWNER TO postgres;

--
-- Name: billing_statuses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.billing_statuses_id_seq OWNED BY public.billing_statuses.id;


--
-- Name: id_reports; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.id_reports (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone DEFAULT now(),
    date_of_issue date NOT NULL,
    identification text NOT NULL,
    description text NOT NULL,
    measurements text NOT NULL,
    photo_path text NOT NULL,
    report_number text NOT NULL
);


ALTER TABLE public.id_reports OWNER TO postgres;

--
-- Name: items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.items (
    name text NOT NULL,
    display_order integer DEFAULT 0
);


ALTER TABLE public.items OWNER TO postgres;

--
-- Name: job_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.job_types (
    id integer NOT NULL,
    name text NOT NULL,
    cost numeric(10,2) DEFAULT 60.00 NOT NULL,
    display_order integer DEFAULT 0
);


ALTER TABLE public.job_types OWNER TO postgres;

--
-- Name: job_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.job_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.job_types_id_seq OWNER TO postgres;

--
-- Name: job_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.job_types_id_seq OWNED BY public.job_types.id;


--
-- Name: nj_credit_notes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.nj_credit_notes (
    id text NOT NULL,
    nj_statement_id text,
    accounting_ref text,
    subtotal numeric,
    gst numeric,
    total numeric,
    issue_date text,
    status text DEFAULT 'draft'::text,
    created text,
    source_payment_id text
);


ALTER TABLE public.nj_credit_notes OWNER TO postgres;

--
-- Name: nj_payments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.nj_payments (
    id text NOT NULL,
    amount numeric NOT NULL,
    received_date text NOT NULL,
    reference text,
    nj_statement_id text,
    status text DEFAULT 'active'::text,
    created text
);


ALTER TABLE public.nj_payments OWNER TO postgres;

--
-- Name: nj_statement_lines; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.nj_statement_lines (
    id text NOT NULL,
    statement_id text,
    line_type text,
    tax_invoice_id text,
    credit_note_id text,
    payment_id text,
    sub_customer_name text,
    amount numeric
);


ALTER TABLE public.nj_statement_lines OWNER TO postgres;

--
-- Name: nj_statements; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.nj_statements (
    id text NOT NULL,
    period_start text,
    period_end text,
    generated_date text,
    statement_date text,
    subtotal numeric DEFAULT 0,
    gst numeric DEFAULT 0,
    total numeric DEFAULT 0,
    opening_balance numeric DEFAULT 0,
    aging_current numeric DEFAULT 0,
    aging_30 numeric DEFAULT 0,
    aging_60 numeric DEFAULT 0,
    aging_90 numeric DEFAULT 0,
    accounting_ref text,
    status text DEFAULT 'draft'::text,
    created text,
    paid_date text
);


ALTER TABLE public.nj_statements OWNER TO postgres;

--
-- Name: packet_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.packet_items (
    id text NOT NULL,
    packet_id text,
    item text NOT NULL,
    job_type_id integer,
    cost numeric(10,2),
    paula_pct integer DEFAULT 0 NOT NULL,
    gabrielle_pct integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.packet_items OWNER TO postgres;

--
-- Name: packets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.packets (
    id text NOT NULL,
    date text NOT NULL,
    retailer_id integer,
    customer_ref text NOT NULL,
    surname text NOT NULL,
    created text NOT NULL,
    modified text NOT NULL,
    status_id integer NOT NULL,
    paula_billed boolean DEFAULT false,
    gabby_billed boolean DEFAULT false,
    sub_customer text,
    shipping_run_id text,
    sub_customer_id text
);


ALTER TABLE public.packets OWNER TO postgres;

--
-- Name: profiles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.profiles (
    id uuid NOT NULL,
    full_name text NOT NULL,
    appraiser_id integer,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.profiles OWNER TO postgres;

--
-- Name: retailer_job_type_costs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.retailer_job_type_costs (
    retailer_id integer NOT NULL,
    job_type_id integer NOT NULL,
    cost numeric NOT NULL
);


ALTER TABLE public.retailer_job_type_costs OWNER TO postgres;

--
-- Name: retailers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.retailers (
    id integer NOT NULL,
    name text NOT NULL,
    code integer NOT NULL,
    discount_pct numeric DEFAULT 0 NOT NULL,
    combined_billing boolean DEFAULT false,
    requires_shipping boolean DEFAULT false NOT NULL
);


ALTER TABLE public.retailers OWNER TO postgres;

--
-- Name: retailers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.retailers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.retailers_id_seq OWNER TO postgres;

--
-- Name: retailers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.retailers_id_seq OWNED BY public.retailers.id;


--
-- Name: shipping_runs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shipping_runs (
    id text NOT NULL,
    ship_date text NOT NULL,
    shipping_cost numeric DEFAULT 0 NOT NULL,
    tracking_last4 text,
    retailer_id integer,
    sub_customer_name text,
    invoice_number text,
    created text,
    packing_slip_number text,
    sub_customer_id text,
    shipping_cost_billed numeric,
    status text DEFAULT 'active'::text NOT NULL,
    CONSTRAINT shipping_runs_status_check CHECK ((status = ANY (ARRAY['draft'::text, 'active'::text, 'void'::text])))
);


ALTER TABLE public.shipping_runs OWNER TO postgres;

--
-- Name: sub_customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sub_customers (
    id text NOT NULL,
    retailer_id integer NOT NULL,
    name text NOT NULL,
    display_order integer DEFAULT 0 NOT NULL,
    address_line1 text,
    suburb text,
    city text,
    postcode text,
    bill_to_line text
);


ALTER TABLE public.sub_customers OWNER TO postgres;

--
-- Name: tax_invoices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tax_invoices (
    id text NOT NULL,
    invoice_number text NOT NULL,
    shipping_run_id text,
    issue_date text NOT NULL,
    retailer_id integer,
    sub_customer_name text,
    status text DEFAULT 'active'::text NOT NULL,
    created text NOT NULL,
    sub_customer_id text,
    nj_statement_id text,
    paid_date text,
    paid_via_payment_id text
);


ALTER TABLE public.tax_invoices OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    name text NOT NULL,
    slug text NOT NULL,
    colour text NOT NULL,
    gst_registered boolean DEFAULT true,
    gst_rate numeric(5,2) DEFAULT 15.00,
    income_tax_rate numeric(5,2) DEFAULT 33.00,
    active boolean DEFAULT true
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: messages; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    skip_broadcast boolean DEFAULT false NOT NULL
)
PARTITION BY RANGE (inserted_at);


ALTER TABLE realtime.messages OWNER TO supabase_realtime_admin;

--
-- Name: schema_migrations; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.schema_migrations (
    version bigint NOT NULL,
    inserted_at timestamp(0) without time zone
);


ALTER TABLE realtime.schema_migrations OWNER TO supabase_admin;

--
-- Name: subscription; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.subscription (
    id bigint NOT NULL,
    subscription_id uuid NOT NULL,
    entity regclass NOT NULL,
    filters realtime.user_defined_filter[] DEFAULT '{}'::realtime.user_defined_filter[] NOT NULL,
    claims jsonb NOT NULL,
    claims_role regrole GENERATED ALWAYS AS (realtime.to_regrole((claims ->> 'role'::text))) STORED NOT NULL,
    created_at timestamp without time zone DEFAULT timezone('utc'::text, now()) NOT NULL,
    action_filter text DEFAULT '*'::text,
    selected_columns text[],
    CONSTRAINT subscription_action_filter_check CHECK ((action_filter = ANY (ARRAY['*'::text, 'INSERT'::text, 'UPDATE'::text, 'DELETE'::text])))
);


ALTER TABLE realtime.subscription OWNER TO supabase_realtime_admin;

--
-- Name: subscription_id_seq; Type: SEQUENCE; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.subscription ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME realtime.subscription_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: buckets; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets (
    id text NOT NULL,
    name text NOT NULL,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    public boolean DEFAULT false,
    avif_autodetection boolean DEFAULT false,
    file_size_limit bigint,
    allowed_mime_types text[],
    owner_id text,
    type storage.buckettype DEFAULT 'STANDARD'::storage.buckettype NOT NULL,
    versioning_status text DEFAULT 'DISABLED'::text NOT NULL,
    CONSTRAINT buckets_versioning_dark_check CHECK ((versioning_status = 'DISABLED'::text)),
    CONSTRAINT buckets_versioning_standard_only_check CHECK (((type = 'STANDARD'::storage.buckettype) OR (versioning_status = 'DISABLED'::text))),
    CONSTRAINT buckets_versioning_status_check CHECK ((versioning_status = ANY (ARRAY['DISABLED'::text, 'ENABLED'::text, 'SUSPENDED'::text])))
);


ALTER TABLE storage.buckets OWNER TO supabase_storage_admin;

--
-- Name: COLUMN buckets.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.buckets.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: buckets_analytics; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets_analytics (
    name text NOT NULL,
    type storage.buckettype DEFAULT 'ANALYTICS'::storage.buckettype NOT NULL,
    format text DEFAULT 'ICEBERG'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    deleted_at timestamp with time zone
);


ALTER TABLE storage.buckets_analytics OWNER TO supabase_storage_admin;

--
-- Name: buckets_vectors; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets_vectors (
    id text NOT NULL,
    type storage.buckettype DEFAULT 'VECTOR'::storage.buckettype NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.buckets_vectors OWNER TO supabase_storage_admin;

--
-- Name: migrations; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.migrations (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    hash character varying(40) NOT NULL,
    executed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE storage.migrations OWNER TO supabase_storage_admin;

--
-- Name: objects; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.objects (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    bucket_id text,
    name text,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    last_accessed_at timestamp with time zone DEFAULT now(),
    metadata jsonb,
    path_tokens text[] GENERATED ALWAYS AS (string_to_array(name, '/'::text)) STORED,
    version text,
    owner_id text,
    user_metadata jsonb,
    archived_at timestamp with time zone,
    is_delete_marker boolean DEFAULT false NOT NULL,
    is_versioned boolean DEFAULT false NOT NULL
);


ALTER TABLE storage.objects OWNER TO supabase_storage_admin;

--
-- Name: COLUMN objects.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.objects.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: s3_multipart_uploads; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.s3_multipart_uploads (
    id text NOT NULL,
    in_progress_size bigint DEFAULT 0 NOT NULL,
    upload_signature text NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    version text NOT NULL,
    owner_id text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    user_metadata jsonb,
    metadata jsonb
);


ALTER TABLE storage.s3_multipart_uploads OWNER TO supabase_storage_admin;

--
-- Name: s3_multipart_uploads_parts; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.s3_multipart_uploads_parts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    upload_id text NOT NULL,
    size bigint DEFAULT 0 NOT NULL,
    part_number integer NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    etag text NOT NULL,
    owner_id text,
    version text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.s3_multipart_uploads_parts OWNER TO supabase_storage_admin;

--
-- Name: vector_indexes; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.vector_indexes (
    id text DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL COLLATE pg_catalog."C",
    bucket_id text NOT NULL,
    data_type text NOT NULL,
    dimension integer NOT NULL,
    distance_metric text NOT NULL,
    metadata_configuration jsonb,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.vector_indexes OWNER TO supabase_storage_admin;

--
-- Name: refresh_tokens id; Type: DEFAULT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens ALTER COLUMN id SET DEFAULT nextval('auth.refresh_tokens_id_seq'::regclass);


--
-- Name: billing_statuses id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.billing_statuses ALTER COLUMN id SET DEFAULT nextval('public.billing_statuses_id_seq'::regclass);


--
-- Name: job_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_types ALTER COLUMN id SET DEFAULT nextval('public.job_types_id_seq'::regclass);


--
-- Name: retailers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.retailers ALTER COLUMN id SET DEFAULT nextval('public.retailers_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.audit_log_entries (instance_id, id, payload, created_at, ip_address) FROM stdin;
\.


--
-- Data for Name: custom_oauth_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.custom_oauth_providers (id, provider_type, identifier, name, client_id, client_secret, acceptable_client_ids, scopes, pkce_enabled, attribute_mapping, authorization_params, enabled, email_optional, issuer, discovery_url, skip_nonce_check, cached_discovery, discovery_cached_at, authorization_url, token_url, userinfo_url, jwks_uri, created_at, updated_at, custom_claims_allowlist, client_auth_method, client_assertion_audience) FROM stdin;
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.flow_state (id, user_id, auth_code, code_challenge_method, code_challenge, provider_type, provider_access_token, provider_refresh_token, created_at, updated_at, authentication_method, auth_code_issued_at, invite_token, referrer, oauth_client_state_id, linking_target_id, email_optional) FROM stdin;
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.identities (provider_id, user_id, identity_data, provider, last_sign_in_at, created_at, updated_at, id) FROM stdin;
2050fcad-2f14-4ee2-ab6e-570abce647a3	2050fcad-2f14-4ee2-ab6e-570abce647a3	{"sub": "2050fcad-2f14-4ee2-ab6e-570abce647a3", "email": "paula@jamies.co.nz", "email_verified": false, "phone_verified": false}	email	2026-07-01 04:46:22.482832+00	2026-07-01 04:46:22.482896+00	2026-07-01 04:46:22.482896+00	6be73e26-a09d-4704-ac0d-a20055535283
cf9e07b5-34a4-4fe8-88f9-0a6818df681d	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	{"sub": "cf9e07b5-34a4-4fe8-88f9-0a6818df681d", "email": "gabrielle@jamies.co.nz", "email_verified": false, "phone_verified": false}	email	2026-07-01 04:47:51.408237+00	2026-07-01 04:47:51.408294+00	2026-07-01 04:47:51.408294+00	7084e57c-5a9e-4cf3-a823-2a29ce358d96
e6c0d0c1-b88d-465f-be58-63a565dedef3	e6c0d0c1-b88d-465f-be58-63a565dedef3	{"sub": "e6c0d0c1-b88d-465f-be58-63a565dedef3", "email": "gabriellejl@gmail.com", "email_verified": true, "phone_verified": false}	email	2026-07-01 21:20:41.840747+00	2026-07-01 21:20:41.840797+00	2026-07-01 21:20:41.840797+00	9bb13a64-96f7-40f6-abc5-75b5745ef237
7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	{"sub": "7c66f4eb-c3b9-4773-ad14-dd7be65de9b7", "email": "rachel@jamies.co.nz", "email_verified": false, "phone_verified": false}	email	2026-07-02 00:05:22.524911+00	2026-07-02 00:05:22.525003+00	2026-07-02 00:05:22.525003+00	c5b8f5c9-ca81-4dd1-80a9-67f673440930
db147fe6-92c2-40f9-8cea-ea3115d361ff	db147fe6-92c2-40f9-8cea-ea3115d361ff	{"sub": "db147fe6-92c2-40f9-8cea-ea3115d361ff", "email": "tina@jamies.co.nz", "email_verified": false, "phone_verified": false}	email	2026-09-16 22:13:21.341076+00	2026-09-16 22:13:21.341126+00	2026-09-16 22:13:21.341126+00	fe250718-7073-4de1-ad04-c10a4819cbe1
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.instances (id, uuid, raw_base_config, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_amr_claims (session_id, created_at, updated_at, authentication_method, id) FROM stdin;
0eaa571d-f420-4ad9-9c5d-eac983927d41	2026-07-02 00:09:54.25341+00	2026-07-02 00:09:54.25341+00	password	d978d17d-3233-4b70-9478-8a1ddd2cf8db
a0c8afb9-5002-4129-a144-10d64df89031	2026-07-02 02:58:15.67266+00	2026-07-02 02:58:15.67266+00	password	3ac049ea-5c78-4653-b221-6da476264309
663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d	2026-07-02 03:00:22.582517+00	2026-07-02 03:00:22.582517+00	password	5cb5e11f-14f2-4bb0-91f3-bf22789a7f2e
2cf8b78f-75df-4b81-9a47-fdf6032f70a0	2026-07-02 03:04:12.970984+00	2026-07-02 03:04:12.970984+00	password	26eec57b-f4b3-489e-a2d6-4c25bafefc9d
a288011b-11b3-4bf2-93e9-1dd9e49e659e	2026-07-02 04:53:53.361352+00	2026-07-02 04:53:53.361352+00	password	fe2a9a35-862e-4d95-a6e4-a2f601fa8f49
ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3	2026-07-03 00:29:05.522913+00	2026-07-03 00:29:05.522913+00	password	3b7f8a58-1c0f-4561-8503-59390f1be880
1c3181be-21f7-4eae-831b-e6891e308bda	2026-07-13 02:52:00.014371+00	2026-07-13 02:52:00.014371+00	password	0d7a5689-1825-4e2d-b55f-28f900ffcc9d
71c5c60e-0405-4c23-8fed-f3fd8694849d	2026-08-04 00:29:57.903537+00	2026-08-04 00:29:57.903537+00	password	43fb3df2-4ded-4c40-bfa6-6025b48019d2
2917488d-0b3e-42d7-a228-a0300abd93fc	2026-09-10 22:10:48.293279+00	2026-09-10 22:10:48.293279+00	password	a3ca6b28-9485-44a3-8a4c-cf0269dbd2fd
3da6b85a-4c5d-46c0-9825-570416c2563e	2026-09-11 00:35:07.305282+00	2026-09-11 00:35:07.305282+00	password	031edf87-10be-424e-8178-905919cc7d1d
d7481755-a235-4d58-a0a3-51b582936a6e	2026-09-11 00:35:38.240907+00	2026-09-11 00:35:38.240907+00	password	5d2b3881-9819-44d1-b719-b178d236159b
6e3d741b-1789-451d-8d9e-541fdac1f266	2026-09-11 02:08:49.008709+00	2026-09-11 02:08:49.008709+00	password	933dd2ff-7435-4382-86cf-85f19760dc98
167cbde4-720a-4556-a2fb-5e377ab6c83b	2026-09-14 02:08:01.259191+00	2026-09-14 02:08:01.259191+00	password	52fa3046-a99c-487d-8923-f3e18f6d7606
e6f69ec6-b04c-4b99-9970-a2192d4698b7	2026-09-14 03:06:31.340874+00	2026-09-14 03:06:31.340874+00	password	03d9c05d-8078-4115-9859-0d62fc0d8e85
f2e5e9ed-0d51-4991-aedc-6b2848d5628a	2026-09-15 03:26:43.654983+00	2026-09-15 03:26:43.654983+00	password	d131c881-3d76-4875-a9dc-a6ba7c912356
a3dfaa81-5cb2-4110-9ca6-7587a4c025a8	2026-09-15 03:37:49.092089+00	2026-09-15 03:37:49.092089+00	password	eddfea6e-3900-4ada-9dc9-3a4a789beb90
8a6e29e9-5dd4-478f-8dc9-83bf2e624bd9	2026-09-16 22:29:59.267452+00	2026-09-16 22:29:59.267452+00	password	6c2a5ac4-de20-40bf-8a7d-4816f4f1e28d
8f5c2e2a-c686-4f37-bc46-70cd72492019	2026-09-21 17:49:11.976527+00	2026-09-21 17:49:11.976527+00	password	e1e16aa9-5418-4c71-9c33-60114bf16d84
f7d86f9d-e949-4211-a9bd-de5429ef01a5	2026-09-29 01:56:46.506405+00	2026-09-29 01:56:46.506405+00	password	bab2b3cb-0f2a-4d54-8642-d944c4ec3cbc
32772668-b495-4d51-b9c5-519084f76a55	2026-10-05 01:34:04.418695+00	2026-10-05 01:34:04.418695+00	password	b81b1367-f9b7-402b-87be-df7ab2ff6aac
0487b718-a77f-419e-8e5a-25b886ecab37	2026-10-26 22:50:01.936185+00	2026-10-26 22:50:01.936185+00	password	96cad854-2e9b-4c08-aad2-b768d8bb1365
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_challenges (id, factor_id, created_at, verified_at, ip_address, otp_code, web_authn_session_data) FROM stdin;
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_factors (id, user_id, friendly_name, factor_type, status, created_at, updated_at, secret, phone, last_challenged_at, web_authn_credential, web_authn_aaguid, last_webauthn_challenge_data) FROM stdin;
\.


--
-- Data for Name: mfa_recovery_code_sets; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_recovery_code_sets (id, user_id, mfa_factor_id, failed_verification_count, verification_locked_until, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: mfa_recovery_codes; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_recovery_codes (id, mfa_recovery_code_set_id, code_hash, consumed_at, created_at) FROM stdin;
\.


--
-- Data for Name: oauth_authorizations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_authorizations (id, authorization_id, client_id, user_id, redirect_uri, scope, state, resource, code_challenge, code_challenge_method, response_type, status, authorization_code, created_at, expires_at, approved_at, nonce) FROM stdin;
\.


--
-- Data for Name: oauth_client_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_client_states (id, provider_type, code_verifier, created_at) FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_clients (id, client_secret_hash, registration_type, redirect_uris, grant_types, client_name, client_uri, logo_uri, created_at, updated_at, deleted_at, client_type, token_endpoint_auth_method) FROM stdin;
\.


--
-- Data for Name: oauth_consents; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_consents (id, user_id, client_id, scopes, granted_at, revoked_at) FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.one_time_tokens (id, user_id, token_type, token_hash, relates_to, created_at, updated_at, expires_at, link_token_hash) FROM stdin;
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.refresh_tokens (instance_id, id, token, user_id, revoked, created_at, updated_at, parent, session_id) FROM stdin;
00000000-0000-0000-0000-000000000000	64	aiqrczu4v6rc	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-24 22:52:35.443734+00	2026-07-25 00:39:36.154585+00	o6ze7cohu7lw	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	56	imf6fihj4ypa	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-07-21 03:39:20.449495+00	2026-07-27 00:44:54.841602+00	tsujgfyjgsv6	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	60	y3hwkadwxn4s	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-07-21 23:04:48.584744+00	2026-07-27 05:08:45.060267+00	3mdj46irlxod	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	59	f5fwybotur7q	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-21 07:18:34.957964+00	2026-07-28 22:40:27.833217+00	7ww6ik6sfkri	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	14	iwqhd2zqkkam	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	f	2026-07-02 00:09:54.247687+00	2026-07-02 00:09:54.247687+00	\N	0eaa571d-f420-4ad9-9c5d-eac983927d41
00000000-0000-0000-0000-000000000000	15	5yjlnozsckm4	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	f	2026-07-02 02:58:15.655161+00	2026-07-02 02:58:15.655161+00	\N	a0c8afb9-5002-4129-a144-10d64df89031
00000000-0000-0000-0000-000000000000	18	747hsuj3vhvd	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	f	2026-07-02 03:04:12.966676+00	2026-07-02 03:04:12.966676+00	\N	2cf8b78f-75df-4b81-9a47-fdf6032f70a0
00000000-0000-0000-0000-000000000000	20	67yyito6ifki	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-03 00:29:05.473426+00	2026-07-03 03:29:42.845318+00	\N	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	21	ccszalx5v2e7	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-03 03:29:42.85759+00	2026-07-03 05:28:14.019331+00	67yyito6ifki	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	22	3awhkvtabobo	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-03 05:28:14.036989+00	2026-07-03 22:05:36.313515+00	ccszalx5v2e7	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	23	25nizavlcid7	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-03 22:05:36.335871+00	2026-07-04 00:27:10.86345+00	3awhkvtabobo	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	24	dc2bfnmsgtsm	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-04 00:27:10.871993+00	2026-07-04 02:18:43.549565+00	25nizavlcid7	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	19	o2wf2smxjcbo	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-07-02 04:53:53.34037+00	2026-07-08 00:56:36.992004+00	\N	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	26	wf5mpwezfncp	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-07-08 00:56:37.014205+00	2026-07-09 01:04:10.369529+00	o2wf2smxjcbo	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	25	v3r7lsbkl2rr	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-04 02:18:43.567347+00	2026-07-10 04:43:25.528588+00	dc2bfnmsgtsm	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	28	2pygvmuktjsm	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-10 04:43:25.548278+00	2026-07-10 05:41:27.638488+00	v3r7lsbkl2rr	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	29	plivd4ujw7n5	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-10 05:41:27.649397+00	2026-07-10 22:59:09.978497+00	2pygvmuktjsm	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	30	bnlj2reil37k	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-10 22:59:09.996517+00	2026-07-11 00:11:51.022388+00	plivd4ujw7n5	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	31	sfphcpxwqllb	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-11 00:11:51.030593+00	2026-07-11 01:10:07.684398+00	bnlj2reil37k	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	32	wkzxfrpvfuff	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-11 01:10:07.69069+00	2026-07-11 02:23:51.014894+00	sfphcpxwqllb	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	17	brtwsowhkudp	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-02 03:00:22.580998+00	2026-07-13 22:30:49.220704+00	\N	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	35	yexrbxwll4f3	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-13 22:30:49.243188+00	2026-07-14 00:04:16.821392+00	brtwsowhkudp	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	36	5k7fpoxnhwiu	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-14 00:04:16.827134+00	2026-07-14 03:28:19.046724+00	yexrbxwll4f3	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	27	cx7ans42fcx4	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-07-09 01:04:10.387611+00	2026-07-14 22:55:34.199862+00	wf5mpwezfncp	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	34	kule2butftil	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-07-13 02:51:59.973811+00	2026-07-15 02:25:49.1827+00	\N	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	37	4kafdkogrxwo	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-14 03:28:19.064915+00	2026-07-15 04:53:54.538413+00	5k7fpoxnhwiu	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	40	3ggpaqiyuciw	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-15 04:53:54.553924+00	2026-07-15 06:16:53.545874+00	4kafdkogrxwo	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	33	ifnytmp6ghqi	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-11 02:23:51.023502+00	2026-07-17 01:18:32.751354+00	wkzxfrpvfuff	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	42	dpr5uuv7vvjp	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-17 01:18:32.770357+00	2026-07-17 04:38:07.10383+00	ifnytmp6ghqi	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	43	pjjrjazl3b3o	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-17 04:38:07.114685+00	2026-07-17 05:36:15.106663+00	dpr5uuv7vvjp	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	44	3s3lcxkunfji	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-17 05:36:15.113021+00	2026-07-17 20:57:33.782454+00	pjjrjazl3b3o	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	45	cfnmaml2aksj	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-17 20:57:33.799857+00	2026-07-17 22:10:55.264269+00	3s3lcxkunfji	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	46	6dhuoxjzaghl	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-17 22:10:55.270552+00	2026-07-18 00:20:54.129899+00	cfnmaml2aksj	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	47	p2nxz2bsilzr	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-18 00:20:54.143594+00	2026-07-18 01:43:31.297379+00	6dhuoxjzaghl	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	48	bckgwip2foum	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-18 01:43:31.306998+00	2026-07-18 03:33:27.371058+00	p2nxz2bsilzr	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	38	uvf237lnafcr	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-07-14 22:55:34.218077+00	2026-07-18 03:53:53.562046+00	cx7ans42fcx4	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	50	ru2h5l2pxmfg	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-07-18 03:53:53.567458+00	2026-07-20 00:46:27.99547+00	uvf237lnafcr	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	39	qdnwd6kkvips	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-07-15 02:25:49.197543+00	2026-07-20 01:38:04.788618+00	kule2butftil	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	51	idoza5v5x5cq	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-07-20 00:46:28.01572+00	2026-07-21 00:16:05.546841+00	ru2h5l2pxmfg	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	41	7suq3adqi763	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-15 06:16:53.556048+00	2026-07-21 01:03:58.948593+00	3ggpaqiyuciw	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	54	th3h4exwc22v	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-21 01:03:58.953446+00	2026-07-21 02:43:55.791192+00	7suq3adqi763	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	52	tsujgfyjgsv6	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-07-20 01:38:04.793235+00	2026-07-21 03:39:20.445501+00	qdnwd6kkvips	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	55	3uh6mrzbyxu3	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-21 02:43:55.798658+00	2026-07-21 04:24:59.142822+00	th3h4exwc22v	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	57	gp5p3tjpgyrm	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-21 04:24:59.15346+00	2026-07-21 05:23:11.362017+00	3uh6mrzbyxu3	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	58	7ww6ik6sfkri	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-21 05:23:11.367374+00	2026-07-21 07:18:34.948515+00	gp5p3tjpgyrm	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	53	3mdj46irlxod	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-07-21 00:16:05.570641+00	2026-07-21 23:04:48.564968+00	idoza5v5x5cq	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	49	ra2bt2s4vwt5	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-18 03:33:27.37901+00	2026-07-24 03:13:54.777441+00	bckgwip2foum	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	61	u2o6xjmxry2x	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-24 03:13:54.798084+00	2026-07-24 04:12:11.825233+00	ra2bt2s4vwt5	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	62	3gwkx2ddp36h	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-24 04:12:11.832916+00	2026-07-24 06:03:29.658912+00	u2o6xjmxry2x	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	63	o6ze7cohu7lw	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-24 06:03:29.664305+00	2026-07-24 22:52:35.42168+00	3gwkx2ddp36h	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	136	ovjj2ien3apn	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-19 23:15:07.444297+00	2026-08-20 00:17:22.361003+00	z3ifo4auvhlz	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	65	uja2krncnmem	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-25 00:39:36.158487+00	2026-07-25 02:44:46.485408+00	aiqrczu4v6rc	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	68	dxtzw7wvaafh	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-07-27 05:08:45.071312+00	2026-07-28 01:32:33.493489+00	y3hwkadwxn4s	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	67	kadbtbtz24v2	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-07-27 00:44:54.860691+00	2026-07-28 02:51:13.183875+00	imf6fihj4ypa	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	71	charcujon7by	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-28 22:40:27.84472+00	2026-07-29 00:04:22.080737+00	f5fwybotur7q	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	69	xvdjfdmulqid	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-07-28 01:32:33.510986+00	2026-07-29 00:45:24.650297+00	dxtzw7wvaafh	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	72	pbg7g4qherti	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-29 00:04:22.086561+00	2026-07-29 01:02:47.861696+00	charcujon7by	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	70	v2kxdtludr57	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-07-28 02:51:13.188888+00	2026-07-29 03:08:46.612804+00	kadbtbtz24v2	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	74	uddbjnmdyqoi	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-29 01:02:47.869174+00	2026-07-29 04:38:50.388393+00	pbg7g4qherti	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	76	ua7sxxqny5kk	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-29 04:38:50.401429+00	2026-07-29 05:37:00.291963+00	uddbjnmdyqoi	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	73	naqtehcxs3ey	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-07-29 00:45:24.657958+00	2026-07-30 00:10:43.066988+00	xvdjfdmulqid	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	77	xnjk4imieuqg	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-29 05:37:00.297875+00	2026-07-30 01:26:33.933732+00	ua7sxxqny5kk	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	75	5f55afosggap	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-07-29 03:08:46.617609+00	2026-07-30 02:23:45.020826+00	v2kxdtludr57	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	79	d6dykbmoytoq	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-30 01:26:33.939515+00	2026-07-30 03:17:51.016901+00	xnjk4imieuqg	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	81	45d2s7wkiem3	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-30 03:17:51.021717+00	2026-07-30 04:16:04.972692+00	d6dykbmoytoq	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	80	x5cddws7rbyu	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-07-30 02:23:45.030083+00	2026-07-30 22:38:30.256716+00	5f55afosggap	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	78	msdmvdxhb43s	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-07-30 00:10:43.081044+00	2026-07-30 22:55:31.317564+00	naqtehcxs3ey	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	84	nupjjet7ijgz	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-07-30 22:55:31.321442+00	2026-07-30 23:53:57.358789+00	msdmvdxhb43s	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	82	ygn2xdbbovx2	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-30 04:16:04.977452+00	2026-08-01 05:55:25.659436+00	45d2s7wkiem3	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	86	d2rwphvj334o	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-01 05:55:25.669261+00	2026-08-01 07:08:18.801421+00	ygn2xdbbovx2	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	87	5s4wcsfppwpx	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-01 07:08:18.823132+00	2026-08-01 08:13:01.6532+00	d2rwphvj334o	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	88	nx4azp7v53ux	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-01 08:13:01.658747+00	2026-08-02 04:22:26.819074+00	5s4wcsfppwpx	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	89	aozo5roe3nqa	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-02 04:22:26.841733+00	2026-08-02 05:20:35.929147+00	nx4azp7v53ux	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	90	2vhdyk4nx7l7	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-02 05:20:35.934312+00	2026-08-02 06:18:56.541151+00	aozo5roe3nqa	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	91	3mhvocpae3ju	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-02 06:18:56.547039+00	2026-08-03 23:19:29.007762+00	2vhdyk4nx7l7	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	92	2zk3msmpsnpx	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-03 23:19:29.021302+00	2026-08-04 00:17:49.549608+00	3mhvocpae3ju	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	85	e2mfyw2apwdo	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-07-30 23:53:57.365901+00	2026-08-04 00:26:40.865458+00	nupjjet7ijgz	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	95	jqru2g5zpsom	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	f	2026-08-04 00:29:57.894762+00	2026-08-04 00:29:57.894762+00	\N	71c5c60e-0405-4c23-8fed-f3fd8694849d
00000000-0000-0000-0000-000000000000	93	una4yn3kpyex	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-04 00:17:49.559083+00	2026-08-04 01:16:05.987222+00	2zk3msmpsnpx	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	96	d54ufrk3r3sv	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-04 01:16:05.99836+00	2026-08-04 02:30:37.388256+00	una4yn3kpyex	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	83	awoonk3pdpfk	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-07-30 22:38:30.27104+00	2026-08-04 02:31:27.076007+00	x5cddws7rbyu	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	98	vh63r3gzkfvl	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-08-04 02:31:27.081898+00	2026-08-04 03:33:17.312624+00	awoonk3pdpfk	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	97	t5h4peof6fq4	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-04 02:30:37.392456+00	2026-08-04 04:49:19.122455+00	d54ufrk3r3sv	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	66	k6dphqvbudsh	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-07-25 02:44:46.491608+00	2026-08-05 00:48:38.346764+00	uja2krncnmem	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	101	yoijozwdn67u	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-05 00:48:38.363435+00	2026-08-05 01:46:40.126271+00	k6dphqvbudsh	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	102	u6oxudtxf6r6	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-05 01:46:40.130643+00	2026-08-05 02:44:51.744132+00	yoijozwdn67u	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	103	2usp7qtfmg3u	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-05 02:44:51.750038+00	2026-08-05 04:48:23.713516+00	u6oxudtxf6r6	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	104	7vnr77i4qgby	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-05 04:48:23.717866+00	2026-08-05 05:46:33.525988+00	2usp7qtfmg3u	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	105	6tizvcdel3vf	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-05 05:46:33.532964+00	2026-08-05 22:53:35.878231+00	7vnr77i4qgby	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	106	3sjsfyxg2mpa	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-05 22:53:35.891394+00	2026-08-06 21:47:45.167188+00	6tizvcdel3vf	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	107	6c42bdq27tlt	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-06 21:47:45.188499+00	2026-08-07 00:38:49.521586+00	3sjsfyxg2mpa	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	108	5tzjl2pxmlas	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-07 00:38:49.528228+00	2026-08-07 02:34:09.860687+00	6c42bdq27tlt	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	109	nrrafu36bcn6	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-07 02:34:09.865096+00	2026-08-07 04:05:12.614896+00	5tzjl2pxmlas	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	110	yhahfsykeyah	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-07 04:05:12.621305+00	2026-08-07 05:24:35.706243+00	nrrafu36bcn6	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	111	laj5cu6zbzbc	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-07 05:24:35.715721+00	2026-08-07 22:16:59.841524+00	yhahfsykeyah	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	112	tutejgih5xt3	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-07 22:16:59.851418+00	2026-08-07 23:52:06.495463+00	laj5cu6zbzbc	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	94	o32guhjpd3ir	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-08-04 00:26:40.8696+00	2026-08-09 23:58:51.04547+00	e2mfyw2apwdo	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	99	jjtti4nze5fo	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-08-04 03:33:17.321857+00	2026-08-10 02:05:27.036078+00	vh63r3gzkfvl	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	100	nfbkmtaj6etn	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-04 04:49:19.13611+00	2026-08-10 03:31:57.11687+00	t5h4peof6fq4	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	114	r6dchkrj6iu4	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-08-09 23:58:51.057139+00	2026-08-13 00:11:44.251841+00	o32guhjpd3ir	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	113	h5jnwkxk5prj	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-07 23:52:06.500751+00	2026-08-18 23:06:49.143615+00	tutejgih5xt3	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	134	z3ifo4auvhlz	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-19 21:52:25.952782+00	2026-08-19 23:15:07.437775+00	om7bxzdcmhhk	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	115	zzotnkddibss	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-08-10 02:05:27.053387+00	2026-08-10 03:15:48.045979+00	jjtti4nze5fo	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	237	fttarz7k7j2u	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-25 00:23:22.019348+00	2026-09-25 04:37:05.523037+00	2zj3vxrkdj2g	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	137	ee33vsmfubei	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-20 00:17:22.367474+00	2026-08-20 07:44:39.419989+00	ovjj2ien3apn	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	116	smhhvjhgqljv	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-08-10 03:15:48.054944+00	2026-08-11 01:19:19.716563+00	zzotnkddibss	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	138	ckuivfyhdyzf	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-20 07:44:39.441857+00	2026-08-20 22:32:48.468197+00	ee33vsmfubei	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	117	6kqes2lkw3d7	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-10 03:31:57.121093+00	2026-08-12 22:15:10.307916+00	nfbkmtaj6etn	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	119	uspit3ydmc7v	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-12 22:15:10.337805+00	2026-08-12 23:49:40.108726+00	6kqes2lkw3d7	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	127	cfeaoqwslcms	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-08-17 23:09:37.975055+00	2026-08-23 04:37:33.634382+00	od4zyq226ssg	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	139	xxw5r3anizkq	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-20 22:32:48.481301+00	2026-08-25 00:07:10.015271+00	ckuivfyhdyzf	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	120	eyvtuga4tfhb	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-12 23:49:40.114862+00	2026-08-13 00:57:11.385581+00	uspit3ydmc7v	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	121	zpbhxqdotmr5	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-08-13 00:11:44.256311+00	2026-08-13 04:13:31.196981+00	r6dchkrj6iu4	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	141	synbuvlbn2br	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-25 00:07:10.03836+00	2026-08-25 01:27:08.638589+00	xxw5r3anizkq	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	123	gwpe2q7wntgi	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-08-13 04:13:31.207431+00	2026-08-13 22:26:09.946174+00	zpbhxqdotmr5	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	124	5tcdapy3jmbc	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-08-13 22:26:09.966991+00	2026-08-13 23:24:11.151976+00	gwpe2q7wntgi	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	142	3zqpsaqdldvu	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-25 01:27:08.65321+00	2026-08-25 03:20:28.433161+00	synbuvlbn2br	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	125	772e2ohqvco6	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-08-13 23:24:11.160553+00	2026-08-17 00:48:53.526897+00	5tcdapy3jmbc	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	126	od4zyq226ssg	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-08-17 00:48:53.544096+00	2026-08-17 23:09:37.958623+00	772e2ohqvco6	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	122	7ji4gh5qnqlc	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-13 00:57:11.395113+00	2026-08-18 03:57:53.003128+00	eyvtuga4tfhb	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	128	kb4gx4dzfqvi	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-18 03:57:53.012286+00	2026-08-26 00:21:51.002219+00	7ji4gh5qnqlc	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	129	35er5zmmhdhj	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-18 23:06:49.157386+00	2026-08-19 01:00:47.054056+00	h5jnwkxk5prj	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	130	mgwcrvban6hp	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-19 01:00:47.061783+00	2026-08-19 02:16:41.515982+00	35er5zmmhdhj	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	135	ltmntf2uuxkw	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-08-19 22:53:06.24125+00	2026-08-26 01:01:47.764876+00	daw46cburnyo	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	118	z6dg2ggc7rlc	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-08-11 01:19:19.73686+00	2026-08-19 02:17:21.080848+00	smhhvjhgqljv	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	145	pxtpse2couni	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	f	2026-08-26 01:01:47.770139+00	2026-08-26 01:01:47.770139+00	ltmntf2uuxkw	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	131	c5ckk4ytmw4t	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-19 02:16:41.525121+00	2026-08-19 04:23:08.24332+00	mgwcrvban6hp	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	144	xcgvzav6m632	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-26 00:21:51.027574+00	2026-08-26 01:20:20.413607+00	kb4gx4dzfqvi	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	133	om7bxzdcmhhk	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-19 04:23:08.261035+00	2026-08-19 21:52:25.932307+00	c5ckk4ytmw4t	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	132	daw46cburnyo	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-08-19 02:17:21.08192+00	2026-08-19 22:53:06.2361+00	z6dg2ggc7rlc	1c3181be-21f7-4eae-831b-e6891e308bda
00000000-0000-0000-0000-000000000000	146	efrsi6j6dxct	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-26 01:20:20.419203+00	2026-08-26 04:03:29.096654+00	xcgvzav6m632	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	140	t23w6pv4xmgm	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-08-23 04:37:33.645253+00	2026-08-26 04:53:41.984809+00	cfeaoqwslcms	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	143	kl7an6ay7vy2	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-25 03:20:28.439191+00	2026-08-27 00:02:47.924411+00	3zqpsaqdldvu	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	149	cyrbxolp6ox4	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-27 00:02:47.942357+00	2026-08-27 01:39:19.22285+00	kl7an6ay7vy2	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	150	kp4zfgfr65ql	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-27 01:39:19.229388+00	2026-08-27 02:39:44.794757+00	cyrbxolp6ox4	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	151	55q7nd73pp74	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-27 02:39:44.80168+00	2026-08-27 21:49:52.135253+00	kp4zfgfr65ql	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	152	4g4mxijojffu	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-27 21:49:52.154034+00	2026-08-27 23:37:21.651889+00	55q7nd73pp74	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	153	7virix3iiy75	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-27 23:37:21.663293+00	2026-08-28 03:28:45.328535+00	4g4mxijojffu	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	154	x2w64uqmjzwt	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-28 03:28:45.343506+00	2026-08-28 05:03:52.73993+00	7virix3iiy75	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	155	a4rcraklxwji	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-28 05:03:52.744319+00	2026-08-29 00:38:38.925698+00	x2w64uqmjzwt	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	147	fkyrmmmzpwvg	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-26 04:03:29.111149+00	2026-08-30 20:32:13.189054+00	efrsi6j6dxct	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	148	dhm7cjk23zqq	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-08-26 04:53:41.99357+00	2026-08-31 04:27:58.896747+00	t23w6pv4xmgm	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	157	5d5ijobjbc2u	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-30 20:32:13.211371+00	2026-08-31 04:39:06.134784+00	fkyrmmmzpwvg	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	159	v72lh3slgv2f	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-31 04:39:06.140905+00	2026-08-31 05:44:19.413918+00	5d5ijobjbc2u	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	160	xe5hczb4oxvn	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-31 05:44:19.421421+00	2026-08-31 22:17:59.261707+00	v72lh3slgv2f	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	161	7f7tcghvlhch	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-31 22:17:59.284436+00	2026-08-31 23:58:53.27775+00	xe5hczb4oxvn	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	158	3wfptawhddcx	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-08-31 04:27:58.911155+00	2026-09-01 00:19:39.440854+00	dhm7cjk23zqq	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	162	jmsqffanhdyj	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-31 23:58:53.283794+00	2026-09-01 01:16:17.728029+00	7f7tcghvlhch	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	164	x7hwws6dp7am	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-01 01:16:17.735482+00	2026-09-01 02:14:23.454039+00	jmsqffanhdyj	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	165	chiizs2lqwyi	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-01 02:14:23.465455+00	2026-09-01 03:21:45.576761+00	x7hwws6dp7am	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	156	thd3btahuosq	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-08-29 00:38:38.947504+00	2026-09-03 00:58:01.159799+00	a4rcraklxwji	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	163	hodqo25oojtc	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-09-01 00:19:39.446593+00	2026-09-04 23:36:52.304663+00	3wfptawhddcx	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	240	s5tvadi3s64s	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-09-27 23:07:59.391581+00	2026-09-28 00:06:28.042428+00	bacybxvfoun2	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	167	isxmawy7kdz2	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-03 00:58:01.180189+00	2026-09-03 04:21:21.844333+00	thd3btahuosq	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	168	fkpgtnx5l46l	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-03 04:21:21.854398+00	2026-09-03 05:22:34.331729+00	isxmawy7kdz2	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	169	l5jxjx7din2q	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-03 05:22:34.336457+00	2026-09-04 02:09:58.254473+00	fkpgtnx5l46l	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	171	wr5xraltucq7	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-09-04 23:36:52.326057+00	2026-09-08 23:34:00.074284+00	hodqo25oojtc	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	172	5ud634zzhcrf	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-09-08 23:34:00.099337+00	2026-09-10 04:10:42.369691+00	wr5xraltucq7	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	174	dgmlk4goawgl	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	f	2026-09-10 22:10:48.247738+00	2026-09-10 22:10:48.247738+00	\N	2917488d-0b3e-42d7-a228-a0300abd93fc
00000000-0000-0000-0000-000000000000	166	igddi3h4wvba	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-01 03:21:45.584031+00	2026-09-11 00:33:24.548195+00	chiizs2lqwyi	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	176	rh33pdhynuhi	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	f	2026-09-11 00:35:07.298314+00	2026-09-11 00:35:07.298314+00	\N	3da6b85a-4c5d-46c0-9825-570416c2563e
00000000-0000-0000-0000-000000000000	177	tcgll2vrp34k	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	f	2026-09-11 00:35:38.23953+00	2026-09-11 00:35:38.23953+00	\N	d7481755-a235-4d58-a0a3-51b582936a6e
00000000-0000-0000-0000-000000000000	178	c32cf6lzppv4	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	f	2026-09-11 02:08:48.995378+00	2026-09-11 02:08:48.995378+00	\N	6e3d741b-1789-451d-8d9e-541fdac1f266
00000000-0000-0000-0000-000000000000	173	mszrme7ghbvw	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-09-10 04:10:42.391822+00	2026-09-11 05:18:44.030129+00	5ud634zzhcrf	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	170	pnlytsqbf6mx	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-04 02:09:58.282428+00	2026-09-13 22:20:15.580453+00	l5jxjx7din2q	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	180	36s6oxjfhvti	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-13 22:20:15.600622+00	2026-09-13 23:46:51.604047+00	pnlytsqbf6mx	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	181	ut7udfez7fv4	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-13 23:46:51.610341+00	2026-09-14 00:49:12.08206+00	36s6oxjfhvti	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	182	6krsa26oprrv	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-14 00:49:12.086451+00	2026-09-14 01:47:16.62461+00	ut7udfez7fv4	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	184	mwnjn5kb6d2p	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	f	2026-09-14 02:08:01.250817+00	2026-09-14 02:08:01.250817+00	\N	167cbde4-720a-4556-a2fb-5e377ab6c83b
00000000-0000-0000-0000-000000000000	183	m7epuwuqh2tk	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-14 01:47:16.634748+00	2026-09-14 02:49:29.953125+00	6krsa26oprrv	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	186	boukydyvvhqa	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	f	2026-09-14 03:06:31.332748+00	2026-09-14 03:06:31.332748+00	\N	e6f69ec6-b04c-4b99-9970-a2192d4698b7
00000000-0000-0000-0000-000000000000	185	s675ni2iuijp	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-14 02:49:29.95656+00	2026-09-14 03:47:47.327419+00	m7epuwuqh2tk	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	187	47dj3t5eupou	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-14 03:47:47.335174+00	2026-09-14 21:41:20.405431+00	s675ni2iuijp	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	188	gng5hnwnjujn	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-14 21:41:20.426335+00	2026-09-15 00:29:23.485662+00	47dj3t5eupou	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	189	aftfrijxlhz3	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-15 00:29:23.499019+00	2026-09-15 01:47:18.07491+00	gng5hnwnjujn	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	191	uyot4dmnjvvt	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-15 03:26:43.644854+00	2026-09-15 21:57:51.352566+00	\N	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	179	daiknvl5pcla	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-09-11 05:18:44.044854+00	2026-09-16 00:20:13.48203+00	mszrme7ghbvw	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	193	mzwfbgr4kkfz	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-15 21:57:51.371693+00	2026-09-16 01:41:34.592366+00	uyot4dmnjvvt	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	195	5grvm2xfhio2	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-16 01:41:34.598417+00	2026-09-16 02:50:22.010646+00	mzwfbgr4kkfz	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	175	iq4dc23ooxga	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-11 00:33:24.554298+00	2026-09-16 04:35:31.117396+00	igddi3h4wvba	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	197	3t657vw5uuwu	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-16 04:35:31.129888+00	2026-09-16 21:49:04.590696+00	iq4dc23ooxga	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	199	ispdjercov3f	db147fe6-92c2-40f9-8cea-ea3115d361ff	f	2026-09-16 22:29:59.258241+00	2026-09-16 22:29:59.258241+00	\N	8a6e29e9-5dd4-478f-8dc9-83bf2e624bd9
00000000-0000-0000-0000-000000000000	198	5cup4jfymo7s	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-16 21:49:04.609198+00	2026-09-17 01:35:51.443213+00	3t657vw5uuwu	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	196	pncdy64g2iko	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-16 02:50:22.015456+00	2026-09-17 01:42:50.073413+00	5grvm2xfhio2	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	200	g2muc6ujvsn5	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-17 01:35:51.454326+00	2026-09-17 02:34:26.352304+00	5cup4jfymo7s	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	201	ggotkhu7uxwu	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-17 01:42:50.079934+00	2026-09-17 04:26:36.380424+00	pncdy64g2iko	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	202	5truqyftvsq3	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-17 02:34:26.359567+00	2026-09-17 05:50:10.930655+00	g2muc6ujvsn5	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	192	byzjcxy3d6uq	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-15 03:37:49.080848+00	2026-09-17 08:07:01.088068+00	\N	a3dfaa81-5cb2-4110-9ca6-7587a4c025a8
00000000-0000-0000-0000-000000000000	190	valilhu4bxmg	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-15 01:47:18.079743+00	2026-09-17 20:53:33.610366+00	aftfrijxlhz3	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	203	66jduodckabs	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-17 04:26:36.387811+00	2026-09-17 21:53:13.94417+00	ggotkhu7uxwu	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	207	2fn27ocqjlub	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-17 21:53:13.957512+00	2026-09-17 23:09:33.216998+00	66jduodckabs	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	206	6h4wsl6bhod4	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-17 20:53:33.628353+00	2026-09-18 00:34:46.693319+00	valilhu4bxmg	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	209	3op3rpmioqet	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-18 00:34:46.703664+00	2026-09-18 01:37:59.403967+00	6h4wsl6bhod4	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	208	bya6crlaieli	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-17 23:09:33.228297+00	2026-09-18 01:44:43.005284+00	2fn27ocqjlub	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	210	fz7ewni4oktt	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-18 01:37:59.417758+00	2026-09-18 03:25:24.682176+00	3op3rpmioqet	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	212	vaoxiiardhet	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-18 03:25:24.689313+00	2026-09-18 04:50:54.710431+00	fz7ewni4oktt	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	213	32jlfwv4tlpu	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-18 04:50:54.73031+00	2026-09-18 21:15:59.415595+00	vaoxiiardhet	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	214	mph7ho3awecz	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-18 21:15:59.433014+00	2026-09-19 00:52:13.676685+00	32jlfwv4tlpu	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	194	fd4ytava5uja	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-09-16 00:20:13.491843+00	2026-09-19 01:30:44.313345+00	daiknvl5pcla	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	211	5qtkdvmaa2vt	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-18 01:44:43.010228+00	2026-09-20 22:22:08.927137+00	bya6crlaieli	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	204	wbrz24qvgvgi	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-17 05:50:10.939543+00	2026-09-21 04:01:10.276576+00	5truqyftvsq3	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	215	s7tnqeuad5uz	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-19 00:52:13.694301+00	2026-09-24 02:43:25.20336+00	mph7ho3awecz	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	205	7ryqnsusfd2v	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-17 08:07:01.097632+00	2026-09-24 08:56:38.618197+00	byzjcxy3d6uq	a3dfaa81-5cb2-4110-9ca6-7587a4c025a8
00000000-0000-0000-0000-000000000000	236	2zj3vxrkdj2g	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-24 23:25:18.132421+00	2026-09-25 00:23:22.014027+00	jx3ed2qxhddu	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	238	5n363lvc2fwo	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-25 04:37:05.543817+00	2026-09-25 21:51:13.628314+00	fttarz7k7j2u	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	216	sj4gb5ajquie	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-09-19 01:30:44.318577+00	2026-09-20 23:01:13.099039+00	fd4ytava5uja	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	218	mz2bw6v2nfr7	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-09-20 23:01:13.105055+00	2026-09-20 23:59:44.718953+00	sj4gb5ajquie	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	227	bacybxvfoun2	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-09-22 22:12:03.313783+00	2026-09-27 23:07:59.370663+00	sshgs6crhx3s	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	217	g3dzuw6rvgeq	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-20 22:22:08.948222+00	2026-09-21 00:46:30.610523+00	5qtkdvmaa2vt	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	235	z2ypt7umdxwt	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-24 22:50:55.638771+00	2026-09-28 01:16:20.540343+00	cwwlteucusaj	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	222	qtsdy2sxpds2	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	f	2026-09-21 17:49:11.929394+00	2026-09-21 17:49:11.929394+00	\N	8f5c2e2a-c686-4f37-bc46-70cd72492019
00000000-0000-0000-0000-000000000000	221	qf4sy7cbmgbb	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-21 04:01:10.283616+00	2026-09-21 21:54:36.455776+00	wbrz24qvgvgi	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	220	em5yqbcnjl42	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-21 00:46:30.61668+00	2026-09-21 22:34:02.396497+00	g3dzuw6rvgeq	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	242	i6skipnkustx	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-28 01:16:20.546266+00	2026-09-28 03:01:16.767759+00	z2ypt7umdxwt	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	224	4ywp5ebt5qxg	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-21 22:34:02.404364+00	2026-09-22 05:01:03.607259+00	em5yqbcnjl42	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	225	hmzebg4vc4cg	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-22 05:01:03.619064+00	2026-09-22 22:08:22.248332+00	4ywp5ebt5qxg	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	241	yg6oq7x4rzdb	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-09-28 00:06:28.055532+00	2026-09-28 03:18:05.711701+00	s5tvadi3s64s	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	219	sshgs6crhx3s	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-09-20 23:59:44.726353+00	2026-09-22 22:12:03.306419+00	mz2bw6v2nfr7	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	226	elghe2iql4yh	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-22 22:08:22.273047+00	2026-09-22 23:29:37.323777+00	hmzebg4vc4cg	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	223	eckeud4tlm2a	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-21 21:54:36.477394+00	2026-09-23 06:02:31.940912+00	qf4sy7cbmgbb	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	228	2uogtiwx2ovq	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-22 23:29:37.331038+00	2026-09-23 23:21:34.637937+00	elghe2iql4yh	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	229	mqa2ygjg6pta	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-23 06:02:31.954654+00	2026-09-28 06:48:32.388839+00	eckeud4tlm2a	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	230	zbpizk6adzfe	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-23 23:21:34.658222+00	2026-09-24 00:36:36.700592+00	2uogtiwx2ovq	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	243	monfwh3txk4g	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-28 03:01:16.788754+00	2026-09-28 20:48:38.901411+00	i6skipnkustx	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	232	xc7e3f6p7k4w	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-24 02:43:25.211819+00	2026-09-24 21:55:15.955431+00	s7tnqeuad5uz	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	231	cwwlteucusaj	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-24 00:36:36.711141+00	2026-09-24 22:50:55.633145+00	zbpizk6adzfe	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	234	jx3ed2qxhddu	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-24 21:55:15.979379+00	2026-09-24 23:25:18.123197+00	xc7e3f6p7k4w	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	246	hbrifhbq3egk	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-28 20:48:38.919278+00	2026-09-29 01:01:59.49627+00	monfwh3txk4g	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	245	coxb6wtlw3d4	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-28 06:48:32.404352+00	2026-09-29 01:47:51.585039+00	mqa2ygjg6pta	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	249	ev3v3nrjguff	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	f	2026-09-29 01:56:46.493563+00	2026-09-29 01:56:46.493563+00	\N	f7d86f9d-e949-4211-a9bd-de5429ef01a5
00000000-0000-0000-0000-000000000000	247	57eui66bdoso	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-29 01:01:59.512387+00	2026-09-29 02:00:04.569565+00	hbrifhbq3egk	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	248	lndk7zmvtgis	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-29 01:47:51.593545+00	2026-09-29 23:03:37.548181+00	coxb6wtlw3d4	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	251	rdm5wrjgb4q2	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-29 23:03:37.570469+00	2026-09-30 00:28:35.411697+00	lndk7zmvtgis	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	244	4kx3u2nho7iu	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-09-28 03:18:05.719833+00	2026-09-30 01:22:21.863836+00	yg6oq7x4rzdb	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	250	eztrv7uopp7v	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-29 02:00:04.576211+00	2026-09-30 03:22:12.493669+00	57eui66bdoso	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	254	hm4klpyhl5xw	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-30 03:22:12.50869+00	2026-09-30 21:14:17.9448+00	eztrv7uopp7v	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	255	wcghao2e4n4j	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-30 21:14:17.966949+00	2026-09-30 22:12:34.83497+00	hm4klpyhl5xw	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	256	tdqzmc5hxi5c	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-09-30 22:12:34.842305+00	2026-10-01 01:16:16.903415+00	wcghao2e4n4j	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	253	ahlqrozlppeo	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-09-30 01:22:21.876088+00	2026-10-01 01:19:08.959976+00	4kx3u2nho7iu	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	258	vhbezw4m3wdm	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-01 01:19:08.967934+00	2026-10-01 02:17:16.392296+00	ahlqrozlppeo	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	257	ean5lou3nown	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-10-01 01:16:16.916801+00	2026-10-01 03:06:35.352914+00	tdqzmc5hxi5c	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	233	sfx5y7zukfdv	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-24 08:56:38.627113+00	2026-10-01 03:22:54.048017+00	7ryqnsusfd2v	a3dfaa81-5cb2-4110-9ca6-7587a4c025a8
00000000-0000-0000-0000-000000000000	239	heriarpl76ac	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-25 21:51:13.650832+00	2026-10-01 21:28:30.681712+00	5n363lvc2fwo	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	260	mi5thqbo3hpz	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-10-01 03:06:35.359642+00	2026-10-01 21:33:55.076833+00	ean5lou3nown	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	262	y3e4twcb3xog	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-01 21:28:30.705328+00	2026-10-01 22:53:05.063957+00	heriarpl76ac	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	263	mbzi3utsay3l	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-10-01 21:33:55.085617+00	2026-10-02 01:42:51.834298+00	mi5thqbo3hpz	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	264	v5yyyd2msk3m	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-01 22:53:05.068915+00	2026-10-02 21:50:06.092595+00	y3e4twcb3xog	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	261	u37uc6z6ccuv	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-01 03:22:54.052485+00	2026-10-03 19:24:32.780476+00	sfx5y7zukfdv	a3dfaa81-5cb2-4110-9ca6-7587a4c025a8
00000000-0000-0000-0000-000000000000	252	jte2hjdl62kd	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-09-30 00:28:35.424342+00	2026-10-04 20:43:58.321965+00	rdm5wrjgb4q2	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	259	uyda34ypa6zm	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-01 02:17:16.410228+00	2026-10-04 22:08:05.263404+00	vhbezw4m3wdm	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	265	7zq33zhoyaha	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-10-02 01:42:51.848025+00	2026-10-04 22:46:19.795264+00	mbzi3utsay3l	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	266	wp67ondqo77f	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-02 21:50:06.110414+00	2026-10-06 21:19:59.502937+00	v5yyyd2msk3m	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	267	x4uhvt7oh5nl	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-03 19:24:32.80269+00	2026-10-07 06:47:20.125027+00	u37uc6z6ccuv	a3dfaa81-5cb2-4110-9ca6-7587a4c025a8
00000000-0000-0000-0000-000000000000	355	eyvy7o7h5qds	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-04 20:39:28.819132+00	2026-11-05 02:46:58.067389+00	mpqay7475qqg	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	270	wlnigxs5w53b	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-10-04 22:46:19.807368+00	2026-10-04 23:57:17.477721+00	7zq33zhoyaha	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	271	6rwtr6oknfnm	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-10-04 23:57:17.485314+00	2026-10-05 01:03:19.942235+00	wlnigxs5w53b	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	273	rgvz4bn54umj	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	f	2026-10-05 01:34:04.40744+00	2026-10-05 01:34:04.40744+00	\N	32772668-b495-4d51-b9c5-519084f76a55
00000000-0000-0000-0000-000000000000	269	hynlt4nkiwx2	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-04 22:08:05.271973+00	2026-10-05 02:12:40.466419+00	uyda34ypa6zm	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	272	i5ghdoal5f3c	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-10-05 01:03:19.956112+00	2026-10-05 02:31:38.140152+00	6rwtr6oknfnm	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	275	73zdr3gi745h	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-10-05 02:31:38.145907+00	2026-10-05 03:29:55.526183+00	i5ghdoal5f3c	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	277	frabhtn2bb54	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-06 21:19:59.522142+00	2026-10-07 00:29:24.56905+00	wp67ondqo77f	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	279	63oucmqk2t3j	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-07 06:47:20.142359+00	2026-10-09 00:36:24.215823+00	x4uhvt7oh5nl	a3dfaa81-5cb2-4110-9ca6-7587a4c025a8
00000000-0000-0000-0000-000000000000	278	jjg5lzn6jaua	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-07 00:29:24.581264+00	2026-10-10 21:30:52.547866+00	frabhtn2bb54	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	281	4i63elmtnebi	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-10 21:30:52.569416+00	2026-10-10 23:34:41.065184+00	jjg5lzn6jaua	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	282	4x73kqhool2o	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-10 23:34:41.078006+00	2026-10-11 00:32:54.682664+00	4i63elmtnebi	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	283	bxwe56kzlya5	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-11 00:32:54.688041+00	2026-10-11 03:13:46.701583+00	4x73kqhool2o	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	284	eo3jg24satyh	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-11 03:13:46.722015+00	2026-10-11 21:26:01.66338+00	bxwe56kzlya5	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	285	ywovouwfclys	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-11 21:26:01.684518+00	2026-10-11 23:05:10.193096+00	eo3jg24satyh	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	286	npil4367a7f6	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-11 23:05:10.197686+00	2026-10-12 00:30:13.432464+00	ywovouwfclys	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	276	dl6fhq4nikvu	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	t	2026-10-05 03:29:55.53521+00	2026-10-12 01:58:40.507756+00	73zdr3gi745h	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	288	hrzbopajwfyi	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	f	2026-10-12 01:58:40.519415+00	2026-10-12 01:58:40.519415+00	dl6fhq4nikvu	f2e5e9ed-0d51-4991-aedc-6b2848d5628a
00000000-0000-0000-0000-000000000000	287	wt3mcz25fffg	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-12 00:30:13.43966+00	2026-10-12 03:39:46.519585+00	npil4367a7f6	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	289	yinlwnysmhri	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-12 03:39:46.532892+00	2026-10-12 05:02:17.153788+00	wt3mcz25fffg	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	290	kpoe4f4zpu2f	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-12 05:02:17.160521+00	2026-10-12 20:24:00.67236+00	yinlwnysmhri	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	268	i44q7atl455n	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-04 20:43:58.338505+00	2026-10-14 05:16:18.066242+00	jte2hjdl62kd	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	292	vu2dknhpvb2h	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-14 05:16:18.090201+00	2026-10-14 23:03:43.456689+00	i44q7atl455n	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	274	u4lehyufn2wf	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-05 02:12:40.473761+00	2026-10-14 23:20:44.959315+00	hynlt4nkiwx2	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	294	m27t56vzr3a7	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-14 23:20:44.966195+00	2026-10-15 00:18:46.571975+00	u4lehyufn2wf	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	295	wbatz7weetsf	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-15 00:18:46.576987+00	2026-10-15 02:58:22.695822+00	m27t56vzr3a7	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	296	y3wkxqpz2m7d	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-15 02:58:22.711579+00	2026-10-15 21:23:46.543493+00	wbatz7weetsf	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	297	jbsqz3ovo7ks	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-15 21:23:46.564644+00	2026-10-15 22:21:47.451676+00	y3wkxqpz2m7d	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	293	2ofeyycj3blr	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-14 23:03:43.480092+00	2026-10-16 03:21:15.324052+00	vu2dknhpvb2h	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	298	aimrew6xngbl	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-15 22:21:47.458152+00	2026-10-16 23:06:32.350543+00	jbsqz3ovo7ks	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	291	fzubagqdxkah	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-12 20:24:00.696853+00	2026-10-17 21:39:28.647361+00	kpoe4f4zpu2f	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	301	bldkc4o6om7a	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-17 21:39:28.665316+00	2026-10-18 03:09:54.286634+00	fzubagqdxkah	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	302	lvxhg3lzekio	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-18 03:09:54.299378+00	2026-10-18 04:31:30.680376+00	bldkc4o6om7a	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	303	bt36ncntxski	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-18 04:31:30.688315+00	2026-10-18 20:23:53.355981+00	lvxhg3lzekio	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	304	qc7yj627ek3s	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-18 20:23:53.375902+00	2026-10-18 23:35:14.698021+00	bt36ncntxski	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	305	6s66g4v5nkyd	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-18 23:35:14.707184+00	2026-10-19 01:18:28.121122+00	qc7yj627ek3s	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	306	kntp2buwsz2d	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-19 01:18:28.127346+00	2026-10-19 02:16:38.87991+00	6s66g4v5nkyd	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	307	xsiqlr7rv2uk	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-19 02:16:38.887241+00	2026-10-19 20:56:38.612117+00	kntp2buwsz2d	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	300	ycbouch7nfgr	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-16 23:06:32.375321+00	2026-10-19 21:41:34.214087+00	aimrew6xngbl	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	280	6lzmioeawqum	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-09 00:36:24.23685+00	2026-10-20 02:41:56.773614+00	63oucmqk2t3j	a3dfaa81-5cb2-4110-9ca6-7587a4c025a8
00000000-0000-0000-0000-000000000000	308	gqconpt5d5l5	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-19 20:56:38.63335+00	2026-10-20 20:06:18.87898+00	xsiqlr7rv2uk	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	311	jxnetrs6uzyp	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-20 20:06:18.904256+00	2026-10-21 03:00:14.490638+00	gqconpt5d5l5	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	312	zehmlbsht3uu	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-21 03:00:14.507275+00	2026-10-21 20:53:52.572649+00	jxnetrs6uzyp	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	309	gw3uig3gb6ij	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-19 21:41:34.220774+00	2026-10-21 22:19:47.309004+00	ycbouch7nfgr	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	314	avqrkawszcjp	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-21 22:19:47.318523+00	2026-10-21 23:37:41.254844+00	gw3uig3gb6ij	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	315	3teiggnl5hmc	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-21 23:37:41.26271+00	2026-10-22 00:36:11.018591+00	avqrkawszcjp	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	299	3w7bvwiu4tfc	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-16 03:21:15.340363+00	2026-10-22 02:01:42.211776+00	2ofeyycj3blr	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	316	4v6x3hvazjxo	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-22 00:36:11.026134+00	2026-10-22 04:24:45.595395+00	3teiggnl5hmc	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	317	5o55sbjsqn7m	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-22 02:01:42.218819+00	2026-10-22 04:48:55.385965+00	3w7bvwiu4tfc	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	310	6x7eqkyjsnod	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-20 02:41:56.789083+00	2026-10-23 08:03:18.508509+00	6lzmioeawqum	a3dfaa81-5cb2-4110-9ca6-7587a4c025a8
00000000-0000-0000-0000-000000000000	313	vbofyh5buy4d	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-21 20:53:52.593399+00	2026-10-23 22:24:06.315431+00	zehmlbsht3uu	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	353	35q6svc52pf4	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-03 06:04:08.810029+00	2026-11-04 19:37:51.180655+00	i6vm2gwfuy7z	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	352	mpqay7475qqg	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-03 04:17:24.281458+00	2026-11-04 20:39:28.811275+00	4v36fln2pyqi	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	318	a5k5dmcijtlm	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-22 04:24:45.60552+00	2026-10-23 02:57:46.727661+00	4v6x3hvazjxo	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	333	tlxlvyinoktw	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-29 05:03:19.492812+00	2026-11-06 06:01:02.920875+00	hfnpu4t6aqkc	a3dfaa81-5cb2-4110-9ca6-7587a4c025a8
00000000-0000-0000-0000-000000000000	347	7qsqni2izhb4	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-02 01:52:47.479367+00	2026-11-07 23:11:39.001251+00	givvmyy5mni7	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	322	2dmb7nu6snbh	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-23 22:24:06.334435+00	2026-10-24 03:39:25.825476+00	vbofyh5buy4d	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	323	iv44iibeg2jb	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-24 03:39:25.841+00	2026-10-24 21:57:50.008022+00	2dmb7nu6snbh	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	358	7vacddew737b	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-07 23:11:39.029375+00	2026-11-08 00:09:56.913418+00	7qsqni2izhb4	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	324	ym42ir3ssdfo	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-24 21:57:50.029245+00	2026-10-25 00:18:25.059951+00	iv44iibeg2jb	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	319	feulh66cqucf	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-22 04:48:55.393783+00	2026-10-26 20:18:22.974514+00	5o55sbjsqn7m	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	359	s4eaxgnvjyoj	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-08 00:09:56.920186+00	2026-11-08 02:34:42.024572+00	7vacddew737b	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	327	idxq2qzafbmj	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	f	2026-10-26 22:50:01.895044+00	2026-10-26 22:50:01.895044+00	\N	0487b718-a77f-419e-8e5a-25b886ecab37
00000000-0000-0000-0000-000000000000	320	tkyx56hzdmue	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-23 02:57:46.749797+00	2026-10-27 22:56:00.307712+00	a5k5dmcijtlm	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	328	lccdrcf7k7jn	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-27 22:56:00.332114+00	2026-10-28 04:56:18.594145+00	tkyx56hzdmue	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	360	mzqyumxszrzo	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-08 02:34:42.035848+00	2026-11-08 04:25:54.603043+00	s4eaxgnvjyoj	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	329	lzcua7ovzqfy	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-28 04:56:18.60714+00	2026-10-28 23:08:26.965711+00	lccdrcf7k7jn	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	330	akm4t5h6aeei	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-28 23:08:26.986035+00	2026-10-29 00:06:58.543129+00	lzcua7ovzqfy	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	357	3ikewg4slmxt	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-06 06:01:02.946369+00	2026-11-08 17:58:33.231775+00	tlxlvyinoktw	a3dfaa81-5cb2-4110-9ca6-7587a4c025a8
00000000-0000-0000-0000-000000000000	326	m7yglnn7ofjr	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-26 20:18:22.997064+00	2026-10-29 01:11:36.278559+00	feulh66cqucf	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	321	hfnpu4t6aqkc	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-23 08:03:18.521275+00	2026-10-29 05:03:19.474161+00	6x7eqkyjsnod	a3dfaa81-5cb2-4110-9ca6-7587a4c025a8
00000000-0000-0000-0000-000000000000	331	ueq6s4grslsy	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-29 00:06:58.550234+00	2026-10-29 20:02:23.181631+00	akm4t5h6aeei	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	361	6kf2nwmd7c5q	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-08 04:25:54.620149+00	2026-11-08 20:28:47.980191+00	mzqyumxszrzo	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	334	dqbwcq7yfrhl	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-29 20:02:23.207975+00	2026-10-29 21:00:32.627621+00	ueq6s4grslsy	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	335	65eskqawrpas	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-29 21:00:32.636534+00	2026-10-29 21:59:03.806838+00	dqbwcq7yfrhl	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	363	2xhpuutl4pln	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-08 20:28:47.995447+00	2026-11-08 22:38:01.019624+00	6kf2nwmd7c5q	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	325	iinik3u6ozvf	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-25 00:18:25.078667+00	2026-10-29 22:56:04.867347+00	ym42ir3ssdfo	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	336	oko3eekwp6m4	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-29 21:59:03.812742+00	2026-10-29 23:11:00.214994+00	65eskqawrpas	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	364	hxpjmyi3qafu	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-08 22:38:01.033031+00	2026-11-08 23:54:09.372932+00	2xhpuutl4pln	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	338	aps2bj64anao	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-29 23:11:00.222868+00	2026-10-30 00:49:53.418771+00	oko3eekwp6m4	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	337	r62ffvrgwxos	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-29 22:56:04.875154+00	2026-10-30 00:50:47.967912+00	iinik3u6ozvf	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	356	yqno45drxpfi	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-05 02:46:58.085947+00	2026-11-11 19:57:24.210201+00	eyvy7o7h5qds	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	340	h4cx2b6dnd75	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-30 00:50:47.979011+00	2026-10-30 01:48:56.681504+00	r62ffvrgwxos	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	339	khongzifkjdn	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-30 00:49:53.430698+00	2026-10-30 02:51:57.3093+00	aps2bj64anao	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	366	vk7wg6yfuhtc	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-11 19:57:24.2314+00	2026-11-11 22:58:26.137044+00	yqno45drxpfi	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	341	axysywp5k7zg	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-30 01:48:56.69235+00	2026-10-30 22:29:36.714556+00	h4cx2b6dnd75	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	343	j23xhscj6ahp	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-30 22:29:36.742519+00	2026-10-30 23:37:49.854313+00	axysywp5k7zg	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	367	cjm23372zjx6	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-11 22:58:26.153764+00	2026-11-11 23:56:57.798254+00	vk7wg6yfuhtc	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	332	6ycpo7ncb643	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-29 01:11:36.289122+00	2026-11-01 22:06:44.300015+00	m7yglnn7ofjr	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	344	dw2ypag2di6o	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-10-30 23:37:49.86171+00	2026-11-01 22:22:03.99217+00	j23xhscj6ahp	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	368	kla6bomlfns6	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-11 23:56:57.806776+00	2026-11-12 22:20:26.678982+00	cjm23372zjx6	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	346	givvmyy5mni7	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-01 22:22:03.998294+00	2026-11-02 01:52:47.459755+00	dw2ypag2di6o	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	342	vpizbyuxsq4v	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-10-30 02:51:57.314662+00	2026-11-02 23:12:43.389728+00	khongzifkjdn	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	348	ktqkp6jepq57	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-02 23:12:43.417385+00	2026-11-03 00:10:45.01754+00	vpizbyuxsq4v	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	365	hsmebtlx2myz	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-08 23:54:09.386353+00	2026-11-14 21:16:13.083589+00	hxpjmyi3qafu	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	345	j3ksf7fthlax	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-01 22:06:44.326045+00	2026-11-03 02:16:34.56844+00	6ycpo7ncb643	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	350	t2nlq3zvk3in	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-03 02:16:34.589088+00	2026-11-03 03:15:05.076734+00	j3ksf7fthlax	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	370	qr6yyxa73ld2	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-14 21:16:13.107776+00	2026-11-14 22:36:01.810868+00	hsmebtlx2myz	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	349	4v36fln2pyqi	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-03 00:10:45.02425+00	2026-11-03 04:17:24.273525+00	ktqkp6jepq57	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	351	i6vm2gwfuy7z	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-03 03:15:05.087648+00	2026-11-03 06:04:08.798862+00	t2nlq3zvk3in	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	369	qvama67y6klp	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-12 22:20:26.708119+00	2026-11-16 21:09:17.565087+00	kla6bomlfns6	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	371	dz7k74kaerij	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-14 22:36:01.816075+00	2026-11-15 00:45:30.172272+00	qr6yyxa73ld2	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	372	jty7j6i5ma5w	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-15 00:45:30.184145+00	2026-11-15 01:43:35.428302+00	dz7k74kaerij	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	373	wutaygpyjyu5	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-15 01:43:35.444308+00	2026-11-15 20:30:44.337097+00	jty7j6i5ma5w	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	374	yvg4b4nzrgbl	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-15 20:30:44.36212+00	2026-11-15 22:16:36.701466+00	wutaygpyjyu5	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	376	vldrpqnv6oql	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-16 21:09:17.588568+00	2026-11-16 22:07:19.124547+00	qvama67y6klp	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	377	h6zrnyatvatq	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-16 22:07:19.135808+00	2026-11-17 04:27:12.507604+00	vldrpqnv6oql	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	378	g2tmklpx6khz	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-17 04:27:12.51914+00	2026-11-18 00:01:02.773024+00	h6zrnyatvatq	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	379	kupbczlcxyns	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-18 00:01:02.7873+00	2026-11-18 03:20:50.014631+00	g2tmklpx6khz	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	380	5droskrryo6w	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-18 03:20:50.029077+00	2026-11-18 22:39:58.941899+00	kupbczlcxyns	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	381	ss7ldxhcv5mz	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-18 22:39:58.968403+00	2026-11-18 23:46:16.197154+00	5droskrryo6w	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	375	hgdqzqfyzzei	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-15 22:16:36.707566+00	2026-11-22 22:11:12.328477+00	yvg4b4nzrgbl	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	383	vcivd22mipsk	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-22 22:11:12.352775+00	2026-11-22 23:15:01.886407+00	hgdqzqfyzzei	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	384	tnp2oczdacgw	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-22 23:15:01.899395+00	2026-11-23 00:13:10.914477+00	vcivd22mipsk	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	385	rx2oxogkmtlb	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-23 00:13:10.924554+00	2026-11-23 01:12:39.928476+00	tnp2oczdacgw	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	386	pujwyl332ie7	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-23 01:12:39.939993+00	2026-11-23 02:10:39.99052+00	rx2oxogkmtlb	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	387	ywwb4jexje2b	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-23 02:10:39.999506+00	2026-11-23 20:18:39.464988+00	pujwyl332ie7	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	382	kr2icl6khf6g	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-18 23:46:16.208166+00	2026-11-23 22:10:01.280941+00	ss7ldxhcv5mz	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	389	jt2wqkip76bx	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-23 22:10:01.291729+00	2026-11-24 03:59:27.932875+00	kr2icl6khf6g	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	388	gk5wjfcu7qr7	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-23 20:18:39.488561+00	2026-11-24 22:31:11.888456+00	ywwb4jexje2b	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	391	vcuaapbywdhm	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-24 22:31:11.910826+00	2026-11-25 01:44:13.888783+00	gk5wjfcu7qr7	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	392	dev63goli7ff	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-25 01:44:13.902752+00	2026-11-25 03:28:25.023449+00	vcuaapbywdhm	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	393	5nyc5y4o3gar	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-25 03:28:25.030655+00	2026-11-25 05:09:16.281893+00	dev63goli7ff	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	390	o6zh6gtimpmk	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-24 03:59:27.946286+00	2026-11-25 20:35:56.762033+00	jt2wqkip76bx	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	395	ckyjuux3qhyx	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-25 20:35:56.782903+00	2026-11-25 23:28:35.536874+00	o6zh6gtimpmk	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	396	ifciobtatsvw	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-25 23:28:35.547071+00	2026-11-26 00:27:01.694956+00	ckyjuux3qhyx	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	397	jqwgkp3q7qrt	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-26 00:27:01.706561+00	2026-11-26 01:43:35.353224+00	ifciobtatsvw	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	398	lyvjl5peyclg	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-26 01:43:35.359994+00	2026-11-26 23:06:55.651071+00	jqwgkp3q7qrt	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	399	3esyrlq6h5ix	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-26 23:06:55.67683+00	2026-11-27 02:38:54.077007+00	lyvjl5peyclg	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	400	d7sddh2e3hmk	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-27 02:38:54.095804+00	2026-11-27 04:21:11.799768+00	3esyrlq6h5ix	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	401	atplf4rvd57v	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-27 04:21:11.80638+00	2026-11-27 21:54:00.073007+00	d7sddh2e3hmk	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	354	6yqclz673vrl	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-04 19:37:51.196907+00	2026-11-28 02:39:36.051836+00	35q6svc52pf4	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	402	gxqnik3hmbui	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-27 21:54:00.098146+00	2026-11-28 21:01:41.643987+00	atplf4rvd57v	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	404	m6tjcttj2umz	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-28 21:01:41.667643+00	2026-11-28 22:00:07.386858+00	gxqnik3hmbui	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	403	rbtkdopblru6	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-28 02:39:36.075324+00	2026-11-30 23:57:32.833335+00	6yqclz673vrl	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	406	ofwtnu3pmbrr	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-30 23:57:32.85937+00	2026-12-01 01:10:35.075768+00	rbtkdopblru6	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	407	vr7bgrhtjbzi	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-01 01:10:35.082799+00	2026-12-01 02:08:44.903643+00	ofwtnu3pmbrr	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	405	kacjnmil647f	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-11-28 22:00:07.394272+00	2026-12-01 03:16:09.131215+00	m6tjcttj2umz	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	394	wt2f2mpvazzw	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-25 05:09:16.301998+00	2026-12-02 00:30:17.257991+00	5nyc5y4o3gar	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	410	35s4fosinuxh	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-02 00:30:17.282462+00	2026-12-02 01:28:58.875673+00	wt2f2mpvazzw	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	411	4fh6bn3or4sw	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-02 01:28:58.890705+00	2026-12-02 02:27:26.815477+00	35s4fosinuxh	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	412	d5nv6jq2pf7l	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-02 02:27:26.819475+00	2026-12-02 03:30:43.42551+00	4fh6bn3or4sw	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	413	nqoxx275xp62	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-02 03:30:43.431227+00	2026-12-02 20:33:51.280932+00	d5nv6jq2pf7l	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	409	nzwsip3goo64	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-01 03:16:09.141304+00	2026-12-02 23:40:46.594389+00	kacjnmil647f	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	415	kvzdmk4nilat	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-02 23:40:46.608438+00	2026-12-03 21:38:25.60359+00	nzwsip3goo64	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	416	q3zdfuyuxa73	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-03 21:38:25.631316+00	2026-12-03 23:12:29.635139+00	kvzdmk4nilat	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	408	37jmboxbvv6z	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-01 02:08:44.915334+00	2026-12-04 00:11:19.555698+00	vr7bgrhtjbzi	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	417	34jaqmfncj7u	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-03 23:12:29.651781+00	2026-12-04 23:01:57.104316+00	q3zdfuyuxa73	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	414	eirobtd4z3zf	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-02 20:33:51.29944+00	2026-12-04 23:02:58.009437+00	nqoxx275xp62	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	419	zv4un2mq5jp5	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-04 23:01:57.133277+00	2026-12-05 01:05:21.675514+00	34jaqmfncj7u	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	418	jy4q7nydjn6n	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-04 00:11:19.566587+00	2026-12-08 22:28:29.352672+00	37jmboxbvv6z	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	420	ia22wpvwi5my	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-04 23:02:58.013863+00	2026-12-05 00:01:01.784307+00	eirobtd4z3zf	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	421	aevcrg5edf7e	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-05 00:01:01.7896+00	2026-12-05 00:59:04.155349+00	ia22wpvwi5my	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	422	3nhn7r4aazu6	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-05 00:59:04.161766+00	2026-12-05 01:57:28.698134+00	aevcrg5edf7e	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	424	ekpcoxfq7pk4	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-05 01:57:28.709157+00	2026-12-05 21:11:08.766126+00	3nhn7r4aazu6	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	423	ntfg3ntwrixt	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-05 01:05:21.679818+00	2026-12-05 21:12:20.661487+00	zv4un2mq5jp5	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	426	ytc2omwesbho	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-05 21:12:20.669586+00	2026-12-05 22:10:22.567477+00	ntfg3ntwrixt	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	427	zx34mdmyzfpa	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-05 22:10:22.575065+00	2026-12-06 20:42:29.567452+00	ytc2omwesbho	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	425	lsluwfldsrfx	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-05 21:11:08.792759+00	2026-12-06 21:15:00.488083+00	ekpcoxfq7pk4	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	428	zcfhpxpynll7	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-06 20:42:29.591777+00	2026-12-06 23:07:06.684392+00	zx34mdmyzfpa	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	429	i63domjmor65	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-06 21:15:00.498355+00	2026-12-07 00:36:42.029455+00	lsluwfldsrfx	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	431	ufg4zre23qui	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-07 00:36:42.03766+00	2026-12-07 02:23:38.799612+00	i63domjmor65	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	430	63dbsh2vmqjr	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-06 23:07:06.693412+00	2026-12-07 04:11:26.328377+00	zcfhpxpynll7	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	433	ywkpfeianvfl	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-07 04:11:26.34874+00	2026-12-07 21:43:05.864153+00	63dbsh2vmqjr	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	434	tw2rbaxytyhe	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-07 21:43:05.890095+00	2026-12-07 23:22:09.939503+00	ywkpfeianvfl	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	435	boronrrs42ai	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-07 23:22:09.953102+00	2026-12-08 03:16:01.600373+00	tw2rbaxytyhe	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	436	nenbqtppbb22	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-08 03:16:01.621055+00	2026-12-08 22:55:46.299103+00	boronrrs42ai	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	438	nzv7w5b3zm6g	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-08 22:55:46.305067+00	2026-12-10 22:37:20.939553+00	nenbqtppbb22	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	439	uaqzlzey6gso	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-10 22:37:20.962712+00	2026-12-13 23:01:37.132343+00	nzv7w5b3zm6g	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	432	5wylq3tlc7al	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-07 02:23:38.80571+00	2026-12-15 23:00:55.160908+00	ufg4zre23qui	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	441	23kzbaruwdm2	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-15 23:00:55.175036+00	2026-12-16 02:55:57.409163+00	5wylq3tlc7al	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	437	ebe6iayvewlv	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-08 22:28:29.376771+00	2026-12-17 19:50:47.106157+00	jy4q7nydjn6n	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	440	wbraqvztdlif	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-13 23:01:37.159264+00	2026-12-18 04:26:43.327904+00	uaqzlzey6gso	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	444	mrzwx6fi3ups	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-18 04:26:43.348867+00	2026-12-23 03:00:25.711358+00	wbraqvztdlif	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	362	pdoelp32x5oy	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-11-08 17:58:33.255671+00	2026-12-24 00:45:27.451382+00	3ikewg4slmxt	a3dfaa81-5cb2-4110-9ca6-7587a4c025a8
00000000-0000-0000-0000-000000000000	442	sncqlpoh26w5	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-16 02:55:57.429521+00	2026-12-25 23:12:25.411026+00	23kzbaruwdm2	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	445	cdssi64wbfwd	2050fcad-2f14-4ee2-ab6e-570abce647a3	t	2026-12-23 03:00:25.737734+00	2026-12-30 22:48:21.970445+00	mrzwx6fi3ups	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	448	2bs3666jnsmv	2050fcad-2f14-4ee2-ab6e-570abce647a3	f	2026-12-30 22:48:21.99531+00	2026-12-30 22:48:21.99531+00	cdssi64wbfwd	a288011b-11b3-4bf2-93e9-1dd9e49e659e
00000000-0000-0000-0000-000000000000	443	spsppxusjnpc	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-17 19:50:47.135475+00	2027-01-01 20:39:26.084896+00	ebe6iayvewlv	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	449	xq2zl2iyx26g	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	f	2027-01-01 20:39:26.107947+00	2027-01-01 20:39:26.107947+00	spsppxusjnpc	663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d
00000000-0000-0000-0000-000000000000	447	tibha7hm7r5l	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-25 23:12:25.438944+00	2027-01-02 03:47:40.558564+00	sncqlpoh26w5	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	450	j2dxyqhbvnpc	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2027-01-02 03:47:40.569565+00	2027-01-02 05:18:35.674873+00	tibha7hm7r5l	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	451	uph6uynavoov	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	f	2027-01-02 05:18:35.691661+00	2027-01-02 05:18:35.691661+00	j2dxyqhbvnpc	ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3
00000000-0000-0000-0000-000000000000	446	ekxe5immd6qx	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	t	2026-12-24 00:45:27.475761+00	2027-01-02 07:16:26.79854+00	pdoelp32x5oy	a3dfaa81-5cb2-4110-9ca6-7587a4c025a8
00000000-0000-0000-0000-000000000000	452	bhsjvd2brtvh	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	f	2027-01-02 07:16:26.812247+00	2027-01-02 07:16:26.812247+00	ekxe5immd6qx	a3dfaa81-5cb2-4110-9ca6-7587a4c025a8
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.saml_providers (id, sso_provider_id, entity_id, metadata_xml, metadata_url, attribute_mapping, created_at, updated_at, name_id_format, dedicated_scope) FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.saml_relay_states (id, sso_provider_id, request_id, for_email, redirect_to, created_at, updated_at, flow_state_id) FROM stdin;
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.schema_migrations (version) FROM stdin;
20171026211738
20171026211808
20171026211834
20180103212743
20180108183307
20180119214651
20180125194653
00
20210710035447
20210722035447
20210730183235
20210909172000
20210927181326
20211122151130
20211124214934
20211202183645
20220114185221
20220114185340
20220224000811
20220323170000
20220429102000
20220531120530
20220614074223
20220811173540
20221003041349
20221003041400
20221011041400
20221020193600
20221021073300
20221021082433
20221027105023
20221114143122
20221114143410
20221125140132
20221208132122
20221215195500
20221215195800
20221215195900
20230116124310
20230116124412
20230131181311
20230322519590
20230402418590
20230411005111
20230508135423
20230523124323
20230818113222
20230914180801
20231027141322
20231114161723
20231117164230
20240115144230
20240214120130
20240306115329
20240314092811
20240427152123
20240612123726
20240729123726
20240802193726
20240806073726
20241009103726
20250717082212
20250731150234
20250804100000
20250901200500
20250903112500
20250904133000
20250925093508
20251007112900
20251104100000
20251111201300
20251201000000
20260115000000
20260121000000
20260219120000
20260302000000
20260625000000
20260821000000
20260821010000
20260824000000
20260824000001
20260831180000
20260911120000
20261030120000
20261116120000
\.


--
-- Data for Name: scim_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.scim_tokens (id, sso_provider_id, token_hash, prefix, created_at, expires_at, revoked_at, last_used_at) FROM stdin;
\.


--
-- Data for Name: scim_users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.scim_users (id, sso_provider_id, user_id, resource, created_at, updated_at, deleted_at) FROM stdin;
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sessions (id, user_id, created_at, updated_at, factor_id, aal, not_after, refreshed_at, user_agent, ip, tag, oauth_client_id, refresh_token_hmac_key, refresh_token_counter, scopes) FROM stdin;
0eaa571d-f420-4ad9-9c5d-eac983927d41	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	2026-07-02 00:09:54.236976+00	2026-07-02 00:09:54.236976+00	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36	125.239.26.180	\N	\N	\N	\N	\N
a0c8afb9-5002-4129-a144-10d64df89031	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	2026-07-02 02:58:15.628309+00	2026-07-02 02:58:15.628309+00	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36	125.239.26.180	\N	\N	\N	\N	\N
32772668-b495-4d51-b9c5-519084f76a55	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	2026-10-05 01:34:04.38805+00	2026-10-05 01:34:04.38805+00	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36	222.152.73.179	\N	\N	\N	\N	\N
2cf8b78f-75df-4b81-9a47-fdf6032f70a0	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	2026-07-02 03:04:12.95179+00	2026-07-02 03:04:12.95179+00	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36	125.239.26.180	\N	\N	\N	\N	\N
f2e5e9ed-0d51-4991-aedc-6b2848d5628a	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	2026-09-15 03:26:43.629774+00	2026-10-12 01:58:40.543118+00	\N	aal1	\N	2026-10-12 01:58:40.54301	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36	222.152.73.179	\N	\N	\N	\N	\N
1c3181be-21f7-4eae-831b-e6891e308bda	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	2026-07-13 02:51:59.928344+00	2026-08-26 01:01:47.782452+00	\N	aal1	\N	2026-08-26 01:01:47.782334	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36	222.152.73.179	\N	\N	\N	\N	\N
a288011b-11b3-4bf2-93e9-1dd9e49e659e	2050fcad-2f14-4ee2-ab6e-570abce647a3	2026-07-02 04:53:53.293904+00	2026-12-30 22:48:22.020457+00	\N	aal1	\N	2026-12-30 22:48:22.020355	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	125.238.206.163	\N	\N	\N	\N	\N
71c5c60e-0405-4c23-8fed-f3fd8694849d	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	2026-08-04 00:29:57.882925+00	2026-08-04 00:29:57.882925+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	222.152.85.156	\N	\N	\N	\N	\N
663a9c9f-53c1-4ff9-ab33-c3e6241ccd1d	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	2026-07-02 03:00:22.577473+00	2027-01-01 20:39:26.13501+00	\N	aal1	\N	2027-01-01 20:39:26.134909	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	125.239.79.159	\N	\N	\N	\N	\N
ac7caf59-7e5a-42af-9a16-5b2f1c3d0ff3	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	2026-07-03 00:29:05.428627+00	2027-01-02 05:18:35.711919+00	\N	aal1	\N	2027-01-02 05:18:35.711807	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	125.238.206.163	\N	\N	\N	\N	\N
8a6e29e9-5dd4-478f-8dc9-83bf2e624bd9	db147fe6-92c2-40f9-8cea-ea3115d361ff	2026-09-16 22:29:59.239518+00	2026-09-16 22:29:59.239518+00	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	222.152.73.179	\N	\N	\N	\N	\N
2917488d-0b3e-42d7-a228-a0300abd93fc	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	2026-09-10 22:10:48.209567+00	2026-09-10 22:10:48.209567+00	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	222.152.73.179	\N	\N	\N	\N	\N
a3dfaa81-5cb2-4110-9ca6-7587a4c025a8	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	2026-09-15 03:37:49.069759+00	2027-01-02 07:16:26.830564+00	\N	aal1	\N	2027-01-02 07:16:26.830466	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	125.238.206.163	\N	\N	\N	\N	\N
3da6b85a-4c5d-46c0-9825-570416c2563e	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	2026-09-11 00:35:07.280563+00	2026-09-11 00:35:07.280563+00	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	222.152.73.179	\N	\N	\N	\N	\N
d7481755-a235-4d58-a0a3-51b582936a6e	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	2026-09-11 00:35:38.236559+00	2026-09-11 00:35:38.236559+00	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	222.152.73.179	\N	\N	\N	\N	\N
6e3d741b-1789-451d-8d9e-541fdac1f266	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	2026-09-11 02:08:48.97543+00	2026-09-11 02:08:48.97543+00	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	222.152.73.179	\N	\N	\N	\N	\N
f7d86f9d-e949-4211-a9bd-de5429ef01a5	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	2026-09-29 01:56:46.473959+00	2026-09-29 01:56:46.473959+00	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36	222.152.73.179	\N	\N	\N	\N	\N
0487b718-a77f-419e-8e5a-25b886ecab37	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	2026-10-26 22:50:01.856452+00	2026-10-26 22:50:01.856452+00	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36	222.152.81.106	\N	\N	\N	\N	\N
167cbde4-720a-4556-a2fb-5e377ab6c83b	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	2026-09-14 02:08:01.233714+00	2026-09-14 02:08:01.233714+00	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	222.152.73.179	\N	\N	\N	\N	\N
e6f69ec6-b04c-4b99-9970-a2192d4698b7	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	2026-09-14 03:06:31.324693+00	2026-09-14 03:06:31.324693+00	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	222.152.73.179	\N	\N	\N	\N	\N
8f5c2e2a-c686-4f37-bc46-70cd72492019	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	2026-09-21 17:49:11.884547+00	2026-09-21 17:49:11.884547+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	222.152.85.156	\N	\N	\N	\N	\N
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sso_domains (id, sso_provider_id, domain, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sso_providers (id, resource_id, created_at, updated_at, disabled) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, invited_at, confirmation_token, confirmation_sent_at, recovery_token, recovery_sent_at, email_change_token_new, email_change, email_change_sent_at, last_sign_in_at, raw_app_meta_data, raw_user_meta_data, is_super_admin, created_at, updated_at, phone, phone_confirmed_at, phone_change, phone_change_token, phone_change_sent_at, email_change_token_current, email_change_confirm_status, banned_until, reauthentication_token, reauthentication_sent_at, is_sso_user, deleted_at, is_anonymous) FROM stdin;
00000000-0000-0000-0000-000000000000	7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	authenticated	authenticated	rachel@jamies.co.nz	$2a$10$6JdTepg1r2fQAT90/ocPNu5StslS/nWooKeRnMsIauMLnOIRMUT16	2026-07-02 00:05:22.533188+00	\N		\N		\N			\N	2026-10-26 22:50:01.855579+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-07-02 00:05:22.503484+00	2026-10-26 22:50:01.923357+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	2050fcad-2f14-4ee2-ab6e-570abce647a3	authenticated	authenticated	paula@jamies.co.nz	$2a$10$KCwIzjU0xT4DuLsLsGQoluarxTqOTJ1ngpJBQA5FHvw39t/ntd4wq	2026-07-01 04:46:22.484827+00	\N		\N		\N			\N	2026-07-02 04:53:53.293057+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-07-01 04:46:22.480465+00	2026-12-30 22:48:22.007713+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	db147fe6-92c2-40f9-8cea-ea3115d361ff	authenticated	authenticated	tina@jamies.co.nz	$2a$10$Z0/6JDEPw1Dos0r2E5b1c.Dj3z3s2l6FFd4xGdBc03Y62ApTHFbPC	2026-09-16 22:13:21.345476+00	\N		\N		\N			\N	2026-09-16 22:29:59.239408+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-09-16 22:13:21.332678+00	2026-09-16 22:29:59.26541+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	cf9e07b5-34a4-4fe8-88f9-0a6818df681d	authenticated	authenticated	gabrielle@jamies.co.nz	$2a$10$UIDk3soNtdrUDbSu0C2mm.pt3SK60aEmAJgDKFrO3f1FYnN75c94O	2026-07-01 04:47:51.41032+00	\N		\N		\N			\N	2026-09-21 17:49:11.884435+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-07-01 04:47:51.395529+00	2027-01-02 07:16:26.820329+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	e6c0d0c1-b88d-465f-be58-63a565dedef3	authenticated	authenticated	gabriellejl@gmail.com	$2a$10$PWclgOsUtR//G9pAdC6Qb.tPFQZ3.wXMGnUC7Sn8r1cHFBPyzWfc6	2026-07-01 21:55:42.192436+00	2026-07-01 21:20:41.85118+00		\N		\N			\N	2026-07-01 23:36:12.164667+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-07-01 21:20:41.816056+00	2026-07-01 23:36:34.819022+00	\N	\N			\N		0	\N		\N	f	\N	f
\.


--
-- Data for Name: webauthn_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.webauthn_challenges (id, user_id, challenge_type, session_data, created_at, expires_at) FROM stdin;
\.


--
-- Data for Name: webauthn_credentials; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.webauthn_credentials (id, user_id, credential_id, public_key, attestation_type, aaguid, sign_count, transports, backup_eligible, backed_up, friendly_name, created_at, updated_at, last_used_at) FROM stdin;
\.


--
-- Data for Name: billing_runs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.billing_runs (id, run_date, user_name, retailer_ids, packet_ids, status, created) FROM stdin;
mp4wn6pzbejwc	14 May 2026	gabby	1,2	moz6wt6nu4oza,moz6zvc6tdyci,moz77ix06i9sv,moz7igl8hq1en,moz7kzy24sk6h,moz7n9sundg6n,moz7o707cxwkh	completed	14 May 2026
mp4wntyhuqscm	14 May 2026	paula	1,2	moz6wt6nu4oza,moz6zvc6tdyci,moz71boglfxhy,moz72syh1uq4q,moz77ix06i9sv,moz7brblz5m7t,moz7d2eyt841f,moz7gnp4qtcph,moz7hppskqcsd,moz7kzy24sk6h,moz7lu6zjfg9a,moz7n9sundg6n,moz7o707cxwkh	completed	14 May 2026
mpj359lsv32ef	24 May 2026	paula	1,2	mp4wp5h76km34,mp4wpr9d6bvj1,mpaqdd6r0ugai,mpj1rdvb2aaz5,mpj1vfbpb3im9,mpj1xxhfmalm2,mpj22zvnejwt3,mpj256tgtwlqb,mpj26unn5a747,mpj2850b8oj01	completed	24 May 2026
mpuh6jimbyhd0	01 Jun 2026	paula	1,2	mpn7m1rcl6fpy,mprluky6094oh,mpt1gd57dbvz7,mpt26ajgnvx4q,mpugk0xnwdp83,mpugm9vpaqlad,mpugmys012a6x,mpugp2pbqjpfw,mpugrx2kzmb16,mpugsr1curnij	completed	01 Jun 2026
mpuhlcg3ripdw	01 Jun 2026	gabby	1,2	mpj2aby40he8w,mpqbei6pycqa3,mpqezio663wvh,mpqfxtmmxda0p,mpqgqk087ln3z,mpqhamsm7qisj,mprluky6094oh,mpt1gd57dbvz7,mpt26ajgnvx4q,mpt508j5zmqoz,mpugk0xnwdp83	completed	01 Jun 2026
mr1g8ef0jsmij	01 Jul 2026	paula	1	mq4luv5dh8ef0,mq4lwahr7u5nx,mq4qlnop9rbs5,mq4qmjvhqi0xj,mq4qskulr1hmy,mq4qvld2seu0r,mq8nb4mqfgqwt,mqopjc2dd1alz,mqoqfzn9ar9dn,mqosdjmmli3cj,mqosel7fq4gav,mqrcfrw7u2qg9,mqzyf101brrrs,mqzyglxtan1om,mqzyhpxdrmdrq,mqzyk1w155bzp,mqzyl9o0opun2	completed	01 Jul 2026
mr1gfc3l3kppg	01 Jul 2026	paula	2	mq4qkjogkwsjc,mq4qr8ekal6k7,mq4qwp9mnhj91,mq4qyzhs0tsts,mqbpegq676dmi,mqeqfilhk1jgt,mqk2mbiffsn6a,mqogj7o7j90h4,mqsq37f0lk58s,mqx3v5c1xcm8y	completed	01 Jul 2026
mr1guk6q3s1in	01 Jul 2026	gabby	1	mq4luv5dh8ef0,mq4lwahr7u5nx,mq4qlnop9rbs5,mq4qmjvhqi0xj,mq4qskulr1hmy,mq4qui5ys3g91,mq4qvld2seu0r,mq4r0sciq4w36,mq8nb4mqfgqwt,mqopjc2dd1alz,mqoqfzn9ar9dn,mqosdjmmli3cj,mqosel7fq4gav,mqosfgiequ4bc,mqrcfrw7u2qg9,mqzyf101brrrs,mqzyglxtan1om,mqzyhpxdrmdrq,mqzyk1w155bzp,mqzyl9o0opun2	completed	01 Jul 2026
mr1gv2ugkfv0j	01 Jul 2026	paula	1	mq4luv5dh8ef0,mq4lwahr7u5nx,mq4qlnop9rbs5,mq4qmjvhqi0xj,mq4qskulr1hmy,mq4qvld2seu0r,mq8nb4mqfgqwt,mqopjc2dd1alz,mqoqfzn9ar9dn,mqosdjmmli3cj,mqosel7fq4gav,mqrcfrw7u2qg9,mqzyf101brrrs,mqzyglxtan1om,mqzyhpxdrmdrq,mqzyk1w155bzp,mqzyl9o0opun2	completed	01 Jul 2026
mr1gwwcglx9xj	01 Jul 2026	gabby	2	mq4qkjogkwsjc,mq4qr8ekal6k7,mq4qwp9mnhj91,mq4qyzhs0tsts,mqbpe045n27xc,mqbpegq676dmi,mqeqfilhk1jgt,mqk2mbiffsn6a,mqogj7o7j90h4,mqsq37f0lk58s,mqwzmp2xu0gi3,mqx3v5c1xcm8y	completed	01 Jul 2026
mr1gxaq8ps22o	01 Jul 2026	paula	2	mq4qkjogkwsjc,mq4qr8ekal6k7,mq4qwp9mnhj91,mq4qyzhs0tsts,mqbpegq676dmi,mqeqfilhk1jgt,mqk2mbiffsn6a,mqogj7o7j90h4,mqsq37f0lk58s,mqx3v5c1xcm8y	completed	01 Jul 2026
msbf85nykdzqp	02 Aug 2026	gabby	2	mr4dmrr7hhh3q,mr4ecwp52kgcm,mr4hszniyal7s,mr5mqhl1i7718,mrct12e2hgcp0,mrfneqd55tfgi,mroh3gvifseup,mrsiczyyhp1lq,mrv9hub1txk5s,mrv9mqcb9xd7m,mrydatw29mt9e,ms3zhksmeegro,ms844mesr521t	completed	02 Aug 2026
msbf8qwrz2ibx	02 Aug 2026	gabby	1	mr3169xk3qvg3,mr3175syumw0c,mr474ryz3l32m,mr4dl9nmf960t,mr5qhkl68th39,mr5qied778ml9,mrbddb4v049b1,mrbdfkxqvizdj,mregb5wntofgd,mrfoznnh65taa,mrfqrav7z307y,mrl95pe2ahahq,mrog7fpk0272s,mroi33om7hpkl,mrpmh0645mpaw,mrsi9qebtaqp4,mrydbm91q8m80,mryennigsa21h,ms6riciinmciv,ms8785faz8btf	completed	02 Aug 2026
msbf940leojw8	02 Aug 2026	gabby	6	mrzn73i8c3xh6	completed	02 Aug 2026
msbf9ojfu5uro	02 Aug 2026	paula	1	mr3169xk3qvg3,mr3175syumw0c,mr474ryz3l32m,mr4dl9nmf960t,mrbddb4v049b1,mrbdfkxqvizdj,mregb5wntofgd,mrl95pe2ahahq,mroi33om7hpkl,mrsi9qebtaqp4,ms6riciinmciv,ms8785faz8btf	completed	02 Aug 2026
msbfa58a8lzi5	02 Aug 2026	paula	2	mr4dmrr7hhh3q,mr5mqhl1i7718,mrct12e2hgcp0,mrfneqd55tfgi,mroh3gvifseup,mrsiczyyhp1lq,mrv9hub1txk5s,mrv9mqcb9xd7m,mrydatw29mt9e,ms3zhksmeegro,ms844mesr521t	completed	02 Aug 2026
msbfail0nulwq	02 Aug 2026	paula	6	mrzn73i8c3xh6	completed	02 Aug 2026
mse1wzidqt7ks	04 Aug 2026	paula	3	mqojusc7umv9m,mqsq1qgua6gne	completed	04 Aug 2026
mse1xyec9qf7x	04 Aug 2026	paula	3	mr2x674vdn0aa,mr2x6wedew0j4,mrfm1z0pba2hm,mrfm2sgh5csy8,mrfm3otmkt3rh,mrl94e2adhowx,mrptbw1lcmdhk,mrptcvn63dult,mrsib0jva7s4x,mrsibtkon1wfp,mrtwv80kej5fm,mryjbmcst7rp6,mryjcb8k0ksbz,mrzrnvet0hxx6,ms3zfs2vaz0dx,ms3ziy4esct4s,ms5dc9ls5i30n,ms5dd6kp6o6k0,ms6rdf7hx2vmk,ms6rfjq9s7m7p,ms6rh6wp41xzk	completed	04 Aug 2026
mti0msxvt8jnk	01 Sep 2026	paula	3	msdx5asmry60j,msdx63s56h1wm,msdx6yx3gkbtb,msi7wwuqjnlkp,msi7xp6h9ftli,msmiduqu4eoor,mtc5ydhvqi2n2,mtgqo8gdy6l19	completed	01 Sep 2026
mti0r8yyiwz6c	01 Sep 2026	gabby	6	mt5bls996yt0b	completed	01 Sep 2026
mti0uvgamsxuj	01 Sep 2026	gabby	1	msif977yjzhuk,msif9mp8baq6b,msigax6d495a7,msii3mauk6n5y,msjlniqdsjjoz,msjmm15p4mg5j,msqrod0n9w3og,mss395lkr8rtz,mss3ak1s4eosl,msxukba536cw9,mt0rv3ifoug4i,mt17u7bodc1i5,mt17ut30b9tz4,mt17vfoioycry,mt5bk49gu70im,mt9me3z3yju5z,mt9ml85xpobuh,mtav361dmg3r6,mtchlqxhnq11h	completed	01 Sep 2026
mti0xh7uwhuli	01 Sep 2026	gabby	2	msdx863qkegfg,msfdtmkoajamq,msfmuskhdf6nd,msfnn9fr5rgqm,msqrkqi7bxz97,msqrqs2f7sniy,mswio2ft4owuo,mszn57spsc60k,mt7worh10uzy5,mt83l99oljqy2,mt9mg29rp10jt,mt9mhjri3t55u,mt9mj7e59er4y,mtarfsjxjhr17,mtdnmls8sc99t	completed	01 Sep 2026
mti0zgq47fvqg	01 Sep 2026	paula	1	msqrod0n9w3og,mss395lkr8rtz,mss3ak1s4eosl,msxukba536cw9,mt5bk49gu70im,mt9me3z3yju5z,mt9ml85xpobuh,mtchlqxhnq11h	completed	01 Sep 2026
mti0zxituzlix	01 Sep 2026	paula	2	msdx863qkegfg,msfdtmkoajamq,msfmuskhdf6nd,msqrkqi7bxz97,msqrqs2f7sniy,mswio2ft4owuo,mt9mg29rp10jt,mt9mhjri3t55u,mt9mj7e59er4y,mtdnmls8sc99t	completed	01 Sep 2026
mti10e215fybm	01 Sep 2026	paula	6	mt5bls996yt0b	completed	01 Sep 2026
mune30ldrmvb1	30 Sep 2026	gabby	2	mthxbsy8lgvek,mtkti598y7swn,mtl0qp6dwi8o2,mtnlg6yi944vw,mtv0h6jyo617x,mtwib6gymxir8,mu0do7s0ba43n,mu0lwcyjz0df6,muaf9bctzktp5	completed	30 Sep 2026
mune512i3j371	30 Sep 2026	gabby	1	mthx8udzm84ft,mthxalzrpfefd,mtkthi7qgkb16,mtmbh7pcxvj40,mttb4i1uzr7sd,mttb8ydejdy2s,mtv0ga2enll7u,mu20i2whuon70,mu6ai0dkrf8vs,mu6aiew07kqw9,mu6ebm6vh9tlk,mu6hdq87z1wix,mu6hmbcvrjdk8,mu7i56msr6ain,muafao8d41hcf,muexh1sum2ap0,mug5tvespyljw,mug5ugsmx6o49,mughesbkk3rrw,mukfnn5aigwdm,mukfr9lichke7	completed	30 Sep 2026
mune5g82zb5pr	30 Sep 2026	paula	1	mthx8udzm84ft,mthxalzrpfefd,mttb4i1uzr7sd,mttb8ydejdy2s,mtv0ga2enll7u,muafao8d41hcf,mukfnn5aigwdm,mukfr9lichke7	completed	30 Sep 2026
mune5v3yf1ot7	30 Sep 2026	paula	2	mthxbsy8lgvek,mtv0h6jyo617x,mtwib6gymxir8,mu0lwcyjz0df6,muaf9bctzktp5	completed	30 Sep 2026
muneix2fxqyjd	30 Sep 2026	paula	3	mtv0j3ryzy62d,mu3cukskzf2km,mu3cvg8lu76ix,mukfps6dnpsa8	completed	30 Sep 2026
mw0418vit12xt	03 Nov 2026	paula	3	munf9cqvn3zdj,muouqlzxcy72p,muouro9hzhauq,mv4fsmkqjapt1,mva1rals29qqw,mvir6bpy4kllr,mvracm0dw9owd,mvsq90l5lhogb,mvu0zhlcfi815	completed	03 Nov 2026
mw04cytcwphht	03 Nov 2026	paula	6	muudoi5vrclfo	completed	03 Nov 2026
mw04dmrk47aug	03 Nov 2026	paula	1	muudkwb8r1r4e,mv8qi5r8zn4wd,mvioe5lyhbwsr,mvj1nsjdflefg,mvkdrh01167vs,mvu5qqfmn1sry	completed	03 Nov 2026
mw04ek66f2kqy	03 Nov 2026	paula	2	mv4iny9ekc6no,mvj1otijxlix1	completed	03 Nov 2026
mw04iac5s6to8	03 Nov 2026	gabby	1	muq4rwjlt0q5z,murhyor3xg0dc,mv5pae04stbaq,mvd8zd3wexugf,mvdbwqotafr85,mvekfxkflnxju,mveli147jlsuo,mvem9n1bzvrff,mvhj13e3am56a,mvljfao51bkjf,mvlkkxcd95ruq	completed	03 Nov 2026
mw04ip15lfb9y	03 Nov 2026	gabby	2	mv4iny9ekc6no,mvluojopqjrxs,mvn2y54sjmdww	completed	03 Nov 2026
mx41snodeh5cy	01 Dec 2026	paula	3	mvvm4vzsgypu2,mvzvkmyl7d68m,mvzvlot9h9xge,mw2lit9r6aekj,mwcq2ad35u5hp,mwjrcizcagfy0,mwttkygpxmgmu,mwu62vsn7dw6n,mwwr9xucadqmc,mwwraw6qaom40,mwydj7pn5eqk5,mwyh623vkflzd,mwzis549obtno,mwzit8ax4b0um,mx0x9s498qs26,mx0xakubxn196,mx0xbjbshz7gq	completed	01 Dec 2026
mx42jhhpqwknt	01 Dec 2026	gabby	1	mw2y3t83884z0,mw2y4kftpaceb,mw7by9dfos78y,mw8eylyv76p7y,mw8fwnzz4ua00,mw8ho74nxp3lf,mwcq0wdf4z7qq,mwh65ktlspm93,mwse6b0r2s7ye,mwsgga9vtxjzv,mwwsiu56j1rvk,mwy5y5rag1242,mwydi1jodz5r5	completed	01 Dec 2026
mx42qel4hnbrc	01 Dec 2026	gabby	2	mwcjlzoqijlhw,mwcjmxe1x84im,mwcjnzsquk0ub,mwh4ghp2kqenb,mwmph2mw6hlmq,mwmpil5r0z9b5,mwmpjencqwuln,mwmpk1v4i6dx5,mwmrt61mdgprq	completed	01 Dec 2026
mx42qvcyljakd	01 Dec 2026	paula	2	mwcjlzoqijlhw,mwcjmxe1x84im,mwcjnzsquk0ub,mwmph2mw6hlmq,mwmpil5r0z9b5,mwmpjencqwuln,mwmpk1v4i6dx5,mwmrt61mdgprq	completed	01 Dec 2026
mx42r7tvds29u	01 Dec 2026	paula	1	mw2y3t83884z0,mw2y4kftpaceb,mwcq0wdf4z7qq,mwwsiu56j1rvk,mwy5y5rag1242,mwydi1jodz5r5	completed	01 Dec 2026
\.


--
-- Data for Name: billing_statuses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.billing_statuses (id, name, show_in_dashboard, show_in_reports) FROM stdin;
1	New	t	t
2	Hold from Billing	t	t
3	Billed	t	t
4	Archived	f	f
\.


--
-- Data for Name: id_reports; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.id_reports (id, created_at, updated_at, date_of_issue, identification, description, measurements, photo_path, report_number) FROM stdin;
e0e09b5e-dfb7-47bf-b18f-17d2c466e5b4	2026-06-03 00:41:39.480329	2026-06-03 00:41:39.480329	2026-06-02	Amethyst and 10k Gold	Amethyst pendant in 10k Gold on a plated chain.	Amethyst 15 x 13mm (Oval)	02-Campbell.jpg	CERT-20260603-822
01058148-48ca-4b8a-9bd2-50932c4f257f	2027-01-02 04:45:54.871681	2027-01-02 04:45:54.871681	2026-12-26	Topaz - Imperial (Natural)	Ref: #26. 0.63ct Oval shaped natural Imperial Topaz	0.63ct. 5.93 x 4.06 x 3.33mm	26-Santos 26.jpg	CERT-20270102-597
dc9b9c2e-cb9a-4173-86a9-fc1429bfdcb2	2027-01-02 04:49:11.894724	2027-01-02 04:49:11.894724	2026-12-26	Quartz - Citrine (Natural)	Ref: #28. 0.83ct Pear shaped natural citrine. Notes: Small chip on table facet.	0.83ct. 8.11 x 5.06 x 3.50.	26-Santos 28.jpg	CERT-20270102-295
b4c4283b-22dc-46d1-9374-5f5f149a0cf1	2026-06-03 00:38:21.747704	2026-06-03 01:06:01.622	2026-06-02	18k Gold	18k yellow and white gold diamond cluster ring\n	Width of band 2.05 widening to 5.23mm.\n	02-Campbell.jpg	CERT-20260603-909
5ce63362-9d2a-4261-bacf-dca8bdb8b5d3	2026-06-03 03:30:51.424163	2026-06-03 03:30:51.424163	2026-06-03	Unset gemstone	Oval peridot	6.47 x 5.08mm	03-Kilgour peridot.jpg	CERT-20260603-183
14ed8add-4186-4fa7-acf7-59324a3b2b9a	2026-06-03 03:31:56.254202	2026-06-03 03:31:56.254202	2026-06-03	Unset gemstone	Oval peridot	6.47 x 5.08mm	03-Kilgour peridot.jpg	CERT-20260603-826
cfd1a53f-3084-4a70-b675-819131717173	2026-06-03 03:38:36.30508	2026-06-03 03:38:36.30508	2026-06-03	Unset gemstone	Rectangular, step-cut zircon, .79ct	4.1 x 6.09mm 	03-Kilgour zircon.jpg	CERT-20260603-576
7e6d4c5a-7667-487f-bdbb-bc035bc08dea	2026-06-03 03:41:13.384143	2026-06-03 03:41:13.384143	2026-06-03	Unset gemstone	Round almandine-type garnet.  .63ct	5mm round.  Dark red	03-Kilgour Garnet 2.jpg	CERT-20260603-836
6be00d72-d03c-498e-9abc-e712c7f9dcc0	2026-06-03 03:44:35.898058	2026-06-03 03:44:35.898058	2026-06-03	Unset gemstone	Oval cabochon-cut solid opal   1.47ct;   grey background;  blue-green iridescence	18.86 x 7.34mm	03 Kilgour opal 1.jpg	CERT-20260603-032
894fbb02-ad27-4a1d-8cf0-f536059e96dc	2026-06-03 03:47:16.147417	2026-06-03 03:47:16.147417	2026-06-03	Unset gemstone	Oval boulder opal; blue opalescent vein through sandstone potch.  5.04ct	14.33 x 8.45mm	03-Kilgour opal 2.jpg	CERT-20260603-650
6b894d97-bbd2-467e-bafb-bb1a58ad4c53	2026-06-03 03:48:58.478519	2026-06-03 03:48:58.478519	2026-06-03	Unset gemstone	Oval peridot; green; .83ct	6.47 x 5.08mm	03-Kilgour peridot.jpg	CERT-20260603-747
78dc6091-eec3-43fe-a22c-36c708d63aef	2026-06-04 22:19:49.116705	2026-06-04 22:19:49.116705	2026-06-05	Gem Test report - delete	test	fesr	04-Smith 1a.jpg	CERT-20260605-538
46fe18d4-b9b2-4c8f-a45f-cc637f0836cc	2026-06-17 23:21:17.511026	2026-06-17 23:21:17.511026	2026-06-18	Unset sapphire	 Oval sapphire   4.08ct.\nColour: blue. GIA vB with greyish overtones. Variation in colour through the stone - very light to strong blue.\nClarity: moderately to heavily included.	10.93 x 7.37 x 5.11mm	17 Mackay VDW.jpg	CERT-20260618-213
a5643434-b3f9-4af2-bcb3-6c5291990ff1	2026-06-21 23:15:46.793838	2026-06-21 23:15:46.793838	2026-06-16	Pink Tourmaline	Unset gemstone trillion cut.	7.32 x 7.28 x 3.94mm	16-Worthington 01.jpg	CERT-20260622-810
d188654a-e684-4623-b55d-f96c3d335483	2026-06-21 23:19:29.497841	2026-06-21 23:19:29.497841	2026-06-16	Pink Tourmaline	Unset gemstone trillion cut.	6.96 x 6.95 x 3.86mm	16-Worthington 02.jpg	CERT-20260622-485
8a753ddd-3571-4839-b9db-4bc2af9fe108	2026-06-21 23:23:07.396021	2026-06-21 23:23:07.396021	2026-06-22	Pink Sapphire	Unset gemstone, pear cut.	6.27 x 4.92 x 2.7mm	16-Worthington 03.jpg	CERT-20260622-660
bd1e45ff-7303-4cd9-a2ea-c4ee4dea94f0	2026-06-21 23:27:25.040606	2026-06-21 23:27:25.040606	2026-06-22	Blue Sapphire	Unset gemstone, oval cut.	6.08 x 5.07 x 4.43mm	16-Worthington 04.jpg	CERT-20260622-293
71adcaa8-27fc-42af-b947-d2d40a71cae3	2026-06-21 23:33:26.224264	2026-06-21 23:33:26.224264	2026-06-22	Blue Sapphire	Unset gemstone, square cut.	6.12 x 5.95 x 4.01mm	16-Worthington 05.jpg	CERT-20260622-907
68eb7b14-5775-4f22-9e5a-191d40dfcc6e	2026-06-21 23:39:34.930647	2026-06-21 23:39:34.930647	2026-06-22	White Sapphire	Unset gemstone, oval cut.	3.99 x 3.05 x 2.25mm	16-Worthington 06.jpg	CERT-20260622-241
6b67e451-c701-4ee2-a07b-3c5c0ef5dacc	2026-06-21 23:43:15.257862	2026-06-21 23:43:15.257862	2026-06-22	White Sapphire	Unset gemstone, oval cut.	3.64 x 3.15 x 2.0mm	16-Worthington 07.jpg	CERT-20260622-176
921672d9-54c5-4b4a-954c-23d9a0490d30	2026-07-29 05:44:38.945374	2026-07-29 05:44:38.945374	2026-07-01	Sapphire (example cert)	Natural Blue Sapphire in oval, brilliant cut.	2.92mm x 2.25mm (0.78ct)	Sapphire.jpeg	CERT-20260729-333
d4250fdb-06c7-4aa3-bfe8-6088169e28a8	2026-08-10 00:21:14.875787	2026-08-10 00:21:14.875787	2026-08-10	Unset gem-stone.  Tourmaline	Emerald-cut, medium dark, blue Green Tourmaline.  GIA b/G;  eye clean (very small abrasions on several of the pavilion facets.  Brazilian origin.\n$4325.00\n	14.11 x 10.95 x 7.15	08-JD stock tourmaline.jpg	CERT-20260810-069
89fb012c-c1f1-4c26-a1d6-319e1c8a7624	2026-08-10 00:22:42.919194	2026-08-10 00:22:42.919194	2026-08-10	Unset gem-stone.  Tourmaline	Emerald-cut, medium dark, blue Green Tourmaline.  GIA b/G;  eye clean (very small abrasions on several of the pavilion facets).  Brazilian origin.  Weight 8.93ct.\n$4325.00\n	14.11 x 10.95 x 7.15	08-JD stock tourmaline.jpg	CERT-20260810-968
7b00c490-e0f6-4438-b7b6-b62e190b1198	2026-11-10 04:58:19.964145	2026-11-10 04:58:19.964145	2026-11-09	Spodumene-Kunzite Gemstone	Ref #87\nEmerald cut.	6.97 x 5.81 x 4.50 mm	UN-0553_ixgp9x6ectj_2026-11-10-16-54-35.jpg	CERT-20261110-993
74afda66-8efe-4060-8bfc-befab47296cd	2026-11-15 00:50:18.835515	2026-11-15 00:50:18.835515	2026-11-09	Spodumene-Kunzite Gemstone	Ref: #87, Emerald Cut	6.97 x 5.81 x 4.50mm. 1.77ct. 	UN-0553_ixgp9x6ectj_2026-11-10-16-54-35.jpg	CERT-20261115-896
187edf17-0b4f-4de4-bc8b-7f990873fa75	2026-11-28 21:24:55.245517	2026-11-28 21:24:55.245517	2026-11-29	Gemstone in 14k pendant with chain	 Emerald-cut; slightly purplish Pink\nHeat treated pink topaz	14.34 x 10.12 x 5.08mm	29-Bryce.jpg	CERT-20261129-340
40384889-6910-4585-9710-661e27013c04	2027-01-02 04:01:02.655027	2027-01-02 04:01:02.655027	2026-12-26	Quartz - Ametrine (Natural)	Ref: #13. 10.36ct Pear shaped natural Ametrine.	10.36 ct. 22.25 x 14.87 x 5.71 mm	26-Santos 13.jpg	CERT-20270102-527
8123a269-0cde-4c36-8504-afc333729477	2027-01-02 04:05:45.295693	2027-01-02 04:05:45.295693	2026-12-26	Quartz - Amethyst (Natural)	Ref: #16. 6.23 ct oval shaped natural Amethyst.	6.23 ct. 15.07 x 10.42 x 6.72 mm.	26-Santos 16.jpg	CERT-20270102-567
63071f78-6c9c-48c3-ac1a-f346b4ed09e7	2027-01-02 04:13:43.369141	2027-01-02 04:13:43.369141	2026-12-26	Quartz - Amethyst (Natural)	Ref: #17. 5.42ct Pear/Trillion shaped natural Amethyst.	5.42ct. 12.48 x 11.52 x 7.17 mm.	26-Santos 17.jpg	CERT-20270102-483
131d7609-4aa7-4762-9c73-622f4aa3ddcc	2027-01-02 04:16:34.573711	2027-01-02 04:16:34.573711	2026-12-26	Quartz - Amethyst (Natural)	Ref: #18. 1.81ct Pear/Trillion shaped Amethyst.	1.81ct. 8.47 x 7.62 x 4.97mm.	26-Santos 18.jpg	CERT-20270102-223
4d305f4f-6c09-4216-b691-2f79ac4a59a7	2027-01-02 04:22:51.422777	2027-01-02 04:22:51.422777	2026-12-26	Quartz - Amethyst (Natural)	Ref: #19. 4.52ct Pear shaped natural Amethyst.	4.52ct. 13.58 x 9.25 x 6.38mm.	26-Santos 19.jpg	CERT-20270102-113
bc896a80-61b0-416e-9cf0-3c60d42af971	2027-01-02 04:24:11.109802	2027-01-02 04:24:11.109802	2026-12-26	Topaz (Natural)	Ref: #30. 2.22ct Oval natural Topaz	2.22ct. 8.95 x 6.86 x 4.58mm.	26-Santos 30.jpg	CERT-20270102-850
fee9594f-674b-4b76-8247-9446f7cf13f9	2027-01-02 04:36:43.22228	2027-01-02 04:36:43.22228	2026-12-26	Topaz - Imperial (Natural)	Ref: #26. 0.63ct Oval natural Imperial Topaz.	0.63ct. 5.93 x 4.06 x 3.33mm	26-Santos 26.jpg	CERT-20270102-698
bd64c192-3ebc-433e-a806-2a6d1559343b	2027-01-02 04:43:48.279061	2027-01-02 04:43:48.279061	2026-12-26	Topaz (Natural)	Ref: #27. 1.98ct Pear shaped natural Topaz.	1.98ct. 9.24 x 7.30 x 4.18mm.	26-Santos 27.jpg	CERT-20270102-843
0d889a4c-6e1c-45b8-a037-18d7224244c8	2027-01-02 04:54:46.783458	2027-01-02 04:54:46.783458	2026-12-26	Quartz - Citrine (Natural)	Ref: #29. 1.01ct Pear shaped natural Citrine.	1.01ct. 7.94 x 5.30 x 4.14mm	26-Santos 29.jpg	CERT-20270102-544
9ab39db5-415d-4760-9292-eef8a4b15666	2027-01-02 05:03:49.734173	2027-01-02 05:03:49.734173	2026-12-26	Topaz - Blue (Natural)	Ref: #24. 10.04ct Square shaped Blue Topaz. 	10.04ct. 11.41 x 11.76 x 8.86mm.	26-Santos 24.jpg	CERT-20270102-687
962eff36-ac7b-4cbb-a264-d265d7026762	2027-01-02 05:05:40.480337	2027-01-02 05:05:40.480337	2026-12-26	Topaz - Blue (Natural)	Ref: #25. 6.26ct Emerald cut shaped Blue Topaz.	6.26ct. 10.99 x 9.32 x 6.22mm.	26-Santos 25.jpg	CERT-20270102-672
63a67f2d-4ccb-42f8-953e-51de79a120b9	2027-01-02 05:14:37.070122	2027-01-02 05:14:37.070122	2026-12-26	Opal (Natural)	Ref: #38. 1.0ct Pear shaped natural Opal	1.0ct. 10.68 x 6.77 x 2.68mm	26-Santos 38.jpg	CERT-20270102-191
\.


--
-- Data for Name: items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.items (name, display_order) FROM stdin;
Earrings	4
Pearls	2
Pendant	3
Ring	1
Brooch	9
Bracelet	5
Chain	6
Other	11
Necklace	8
Gemstone	9
Bangle	7
\.


--
-- Data for Name: job_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.job_types (id, name, cost, display_order) FROM stdin;
1	Standard - Stoneset	70.00	1
2	Standard - Plain Unset	50.00	2
4	Brief/Inventory - Stoneset	50.00	6
5	Brief/Inventory - Plain Unset	40.00	7
6	Pearl Threading	0.00	3
7	ID Only - Metal OR Gem	25.00	9
8	ID Only - Metal AND Gem	35.00	10
9	Stock Update	25.00	4
10	Customer Update	25.00	5
11	Stock - New	50.00	11
3	Complex (multi-stone/antique etc)	0.00	8
\.


--
-- Data for Name: nj_credit_notes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.nj_credit_notes (id, nj_statement_id, accounting_ref, subtotal, gst, total, issue_date, status, created, source_payment_id) FROM stdin;
mti0602ra8nhl	mti04spxyv46u	\N	82.43652173913046	12.365478260869565	94.80200000000002	2026-08-31	draft	01 Sep 2026	mti05y4x2rrg2
mundcj90ouylo	munde8kn6o2sp	\N	206.97391304347866	31.046086956521776	238.02000000000044	2026-09-30	draft	30 Sep 2026	mundcftk2c6e5
mw03fcr9sq2dz	mw03fxevcv91q	\N	86.51304347826088	12.976956521739126	99.49000000000001	2026-10-30	draft	03 Nov 2026	mw03f9anuqsmb
mx412usgdnd1b	mx41e4vn0fjvl	\N	161.46956521739136	24.22043478260869	185.69000000000005	2026-11-30	draft	01 Dec 2026	mx412jcz4y9q6
\.


--
-- Data for Name: nj_payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.nj_payments (id, amount, received_date, reference, nj_statement_id, status, created) FROM stdin;
mti05y4x2rrg2	1020.4	2026-08-31	July Payment	mti04spxyv46u	active	01 Sep 2026
mundcftk2c6e5	2562.18	2026-09-30	\N	munde8kn6o2sp	active	30 Sep 2026
mw03f9anuqsmb	1071.46	2026-10-30	\N	mw03fxevcv91q	active	03 Nov 2026
mx412jcz4y9q6	1998.56	2026-11-30	\N	mx41e4vn0fjvl	active	01 Dec 2026
\.


--
-- Data for Name: nj_statement_lines; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.nj_statement_lines (id, statement_id, line_type, tax_invoice_id, credit_note_id, payment_id, sub_customer_name, amount) FROM stdin;
mse1zdeaov4rr	msdw5fe8z6kxj	invoice	ms2iwre899es5	\N	\N	Van de Waters	168.14999999999998
mse1zdxzxvzmj	msdw5fe8z6kxj	invoice	mru4iisy3c4bb	\N	\N	GMW Jewellery	317.65
mse1zehlhhs82	msdw5fe8z6kxj	invoice	mru46zlibgavt	\N	\N	GMW Jewellery	329.15
mse1zezv49wra	msdw5fe8z6kxj	invoice	mrsk4a79g01fs	\N	\N	Van de Waters	64.65
mse1zfg34x1an	msdw5fe8z6kxj	invoice	mrlgnzrvspdio	\N	\N	Van de Waters	92.75
mse1zfyko1bb8	msdw5fe8z6kxj	invoice	mrin425h5pyqy	\N	\N	JDs	248
mse1zghbdi93m	msdw5fe8z6kxj	invoice	mqu2165imtctq	\N	\N	Van de Waters	31.501
mse1zh6gjcams	msdw5fe8z6kxj	invoice	a26cd551-ca62-424a-ab1b-be76654e6e44	\N	\N	Van de Waters	31.501
mw0409i80b9i8	mw03fxevcv91q	invoice	mvu103gootnv2	\N	\N	JDs	183.5
mw0409xs6v9ec	mw03fxevcv91q	invoice	mvsq9iiw08aah	\N	\N	JDs	91.5
mw040aau07onh	mw03fxevcv91q	invoice	mvradakd26djo	\N	\N	GMW Jewellery	103
mw040aq55k85q	mw03fxevcv91q	invoice	mvir6yanvb462	\N	\N	Van de Waters	91.5
mw040b2re4iju	mw03fxevcv91q	invoice	mvegrz8zaxu2p	\N	\N	JDs	172
mw040bh9zisft	mw03fxevcv91q	invoice	mva1vznprt8lg	\N	\N	Van de Waters	91.5
mw040bw4trot3	mw03fxevcv91q	invoice	mv4m81k472820	\N	\N	GMW Jewellery	333
mw040cd5qx6sg	mw03fxevcv91q	invoice	mv4ludesx71zj	\N	\N	JDs	304.25
mw040cqyl8ak6	mw03fxevcv91q	invoice	mv4pnop9p69jw	\N	\N	GMW Jewellery	287
mw040d3um7e2b	mw03fxevcv91q	invoice	muukrbcat7yn8	\N	\N	GMW Jewellery	91.5
mw040diiuvd25	mw03fxevcv91q	invoice	muumw7ys3lt7i	\N	\N	GMW Jewellery	91.5
mw040e0xv04r0	mw03fxevcv91q	invoice	muov5uyr5rxyt	\N	\N	Van de Waters	80.5
mw040ef7em666	mw03fxevcv91q	invoice	muourtp78mr27	\N	\N	JDs	172
mw040etdrkc98	mw03fxevcv91q	invoice	muoundck1f863	\N	\N	GMW Jewellery	91.5
mw040f7omeo9r	mw03fxevcv91q	credit	\N	mw03fcr9sq2dz	\N		-99.49000000000001
mw040fqyc6230	mw03fxevcv91q	payment	\N	\N	mw03f9anuqsmb		-1071.46
mx41rd7izwsg9	mx41e4vn0fjvl	invoice	mx0xbycd1zm86	\N	\N	GMW Jewellery	200.75
mx41rdlz8115h	mx41e4vn0fjvl	invoice	mwziu2zt884ea	\N	\N	JDs	338.75
mx41re1rhg2iy	mx41e4vn0fjvl	invoice	mwviczf4jyp60	\N	\N	GMW Jewellery	269.75
mx41reet7mjak	mx41e4vn0fjvl	invoice	mwwrbox1b54nb	\N	\N	JDs	172
mx41rf0z8a1rg	mx41e4vn0fjvl	invoice	mwvkdqigl9kfn	\N	\N	Van de Waters	91.5
mx41rfgnnyaqy	mx41e4vn0fjvl	invoice	mwu63f0l6smk8	\N	\N	GMW Jewellery	80
mx41rfw9mcjib	mx41e4vn0fjvl	invoice	mwttlxfp2k1bc	\N	\N	GMW Jewellery	172
mx41rgd9eg4zg	mx41e4vn0fjvl	invoice	mwsmljmqgmoaw	\N	\N	GMW Jewellery	91.5
mx41rgrs7n0u9	mx41e4vn0fjvl	invoice	mwshhsbyxuyfb	\N	\N	GMW Jewellery	91.5
mx41rh6ej5w1p	mx41e4vn0fjvl	invoice	mwjrgz1taz2f8	\N	\N	JDs	413.5
mx41rhkwkj578	mx41e4vn0fjvl	invoice	mwcq2nzrs134k	\N	\N	GMW Jewellery	91.5
mx41rhzkhp1d2	mx41e4vn0fjvl	invoice	mw8fnkqzemrfc	\N	\N	JDs	91.5
mti0f08gd5oqo	mti04spxyv46u	invoice	mtgthn5ezyd1r	\N	\N	JDs	229.5
mti0f0l75b9aq	mti04spxyv46u	invoice	mtgtet5a69c9j	\N	\N	GMW Jewellery	172
mti0f0xkn0c73	mti04spxyv46u	invoice	mtgth2ugtn260	\N	\N	JDs	344.5
mti0f1bxvj5iy	mti04spxyv46u	invoice	mszgpuk7ro0e2	\N	\N	JDs	91.5
mti0f1szr3qt8	mti04spxyv46u	invoice	mt0p3mgg9j2o7	\N	\N	GMW Jewellery	183.5
mti0f27l2w4m0	mti04spxyv46u	invoice	msnz7j915djed	\N	\N	JDs	172
mti0f2jm69k1l	mti04spxyv46u	invoice	msnz94j6qindq	\N	\N	JDs	281.25
mti0f2wv28oth	mti04spxyv46u	invoice	mse3xk0aqbhmq	\N	\N	JDs	172
mti0f3a6ca8zg	mti04spxyv46u	credit	\N	mti0602ra8nhl	\N		-94.80200000000002
mti0f3np1x5nm	mti04spxyv46u	payment	\N	\N	mti05y4x2rrg2		-1020.4
mx41ribcpqoiw	mx41e4vn0fjvl	invoice	mw2ljcsm5budd	\N	\N	JDs	91.5
mx41risnp57i1	mx41e4vn0fjvl	invoice	mvzvm9kn8x1fw	\N	\N	JDs	91.5
mx41rj4uruulo	mx41e4vn0fjvl	invoice	mvzvnakxan6rw	\N	\N	JDs	91.5
mx41rji76wklo	mx41e4vn0fjvl	invoice	mvyfmme4yrgcm	\N	\N	JDs	80.5
mx41rk64euh2f	mx41e4vn0fjvl	invoice	mvye0xpfw3lzw	\N	\N	GMW Jewellery	172
mx41rkl0f90ii	mx41e4vn0fjvl	invoice	mvyeckr0x71pw	\N	\N	JDs	361.75
mx41rkzhvrtgt	mx41e4vn0fjvl	credit	\N	mx412usgdnd1b	\N		-185.69000000000005
mx41rldzgpfeb	mx41e4vn0fjvl	payment	\N	\N	mx412jcz4y9q6		-1998.56
mse1zashufzz1	msdw5fe8z6kxj	invoice	ms9yq54n96o8z	\N	\N	GMW Jewellery	167.5
mse1zb814sm8c	msdw5fe8z6kxj	invoice	ms6wdjalene6w	\N	\N	Van de Waters	310
mse1zbwjc7003	msdw5fe8z6kxj	invoice	ms5ip3arq84ok	\N	\N	GMW Jewellery	252.5
mse1zcdbxq109	msdw5fe8z6kxj	invoice	ms43xj3bucgtt	\N	\N	JDs	168.14999999999998
mse1zctu62mca	msdw5fe8z6kxj	invoice	ms440u3jnoiee	\N	\N	GMW Jewellery	87.65
munei83osvwoo	munde8kn6o2sp	invoice	mukkh78v5biqv	\N	\N	Van de Waters	68.5
munei8knkuh5j	munde8kn6o2sp	invoice	mukk65fpsc8r8	\N	\N	GMW Jewellery	91.5
munei90tg6yr2	munde8kn6o2sp	invoice	muesxqqvd5l70	\N	\N	JDs	91.5
munei9d9xf91p	munde8kn6o2sp	invoice	mu3iciafajln4	\N	\N	GMW Jewellery	91.5
munei9rbua8i9	munde8kn6o2sp	invoice	mu3ihhzz63tt7	\N	\N	Van de Waters	88.2
muneia5n7tcj0	munde8kn6o2sp	invoice	mu247jheuniwx	\N	\N	GMW Jewellery	91.5
muneiahdlt5uf	munde8kn6o2sp	invoice	mu24brl610jlt	\N	\N	JDs	114.5
muneiasv7syrd	munde8kn6o2sp	invoice	mu24hadx3jfml	\N	\N	JDs	80.5
muneib6lzn43n	munde8kn6o2sp	invoice	mu0nygpt3xq7q	\N	\N	GMW Jewellery	281.25
muneibi5agi0u	munde8kn6o2sp	invoice	mtw86cgreaz13	\N	\N	GMW Jewellery	172
muneibz0q5s9v	munde8kn6o2sp	credit	\N	mundcj90ouylo	\N		-238.02000000000044
muneicd6wg5jp	munde8kn6o2sp	payment	\N	\N	mundcftk2c6e5		-2562.18
\.


--
-- Data for Name: nj_statements; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.nj_statements (id, period_start, period_end, generated_date, statement_date, subtotal, gst, total, opening_balance, aging_current, aging_30, aging_60, aging_90, accounting_ref, status, created, paid_date) FROM stdin;
msdw5fe8z6kxj	2026-06-22	2026-07-30	2026-08-03	2026-07-31	1973.175652173913	295.9763478260869	2269.1520000000005	0	2206.15	63.002	0	0	\N	final	04 Aug 2026	\N
mti04spxyv46u	2026-08-04	2026-08-31	2026-09-01	2026-08-31	328.68521739130404	202.36278260869565	531.0479999999999	2269.1520000000005	1646.25	1153.9499999999998	0	0	\N	final	01 Sep 2026	\N
munde8kn6o2sp	2026-09-11	2026-09-30	2026-09-30	2026-09-30	-1750.9365217391305	121.6865217391304	-1629.2500000000002	2800.2000000000003	1170.95	0	0	0	\N	final	30 Sep 2026	\N
mw03fxevcv91q	2026-10-01	2026-10-30	2026-11-03	2026-10-31	741.3747826086953	271.92521739130433	1013.3000000000002	1170.95	2184.25	0	0	0	\N	final	03 Nov 2026	\N
mx41e4vn0fjvl	2026-11-01	2026-11-30	2026-12-01	2026-11-30	442.57913043478266	366.17086956521734	808.75	2184.25	2993	0	0	0	\N	final	01 Dec 2026	\N
\.


--
-- Data for Name: packet_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.packet_items (id, packet_id, item, job_type_id, cost, paula_pct, gabrielle_pct) FROM stdin;
moz6wuih8emfh	moz6wt6nu4oza	Ring	1	70.00	20	80
moz6zwqearrjn	moz6zvc6tdyci	Ring	1	70.00	20	80
moz6zx1rbc8ub	moz6zvc6tdyci	Ring	1	70.00	20	80
moz73w7zuvmzh	moz72syh1uq4q	Necklace	6	73.00	100	0
moz74khabbn8a	moz71boglfxhy	Necklace	6	55.00	100	0
moz7bsa23djpu	moz7brblz5m7t	Ring	9	150.00	100	0
moz7d2qly3ym5	moz7d2eyt841f	Ring	1	70.00	100	0
moz7gobi8z5kr	moz7gnp4qtcph	Pendant	10	25.00	100	0
moz7ih6j2s0u6	moz7igl8hq1en	Ring	9	25.00	0	100
moz7l0ijlkq1x	moz7kzy24sk6h	Ring	1	70.00	20	80
moz7lujvdazj8	moz7lu6zjfg9a	Necklace	6	50.00	100	0
moz7na7uauek7	moz7n9sundg6n	Earrings	1	70.00	10	90
moz7o7bk4lf7u	moz7o707cxwkh	Ring	1	70.00	20	80
moz7tzlrpw9e6	moz77ix06i9sv	Pendant	2	50.00	10	90
moz889n8aqdig	moz7hppskqcsd	Ring	9	125.00	100	0
mp4wp5w1mz4o4	mp4wp5h76km34	Ring	1	70.00	100	0
mp4wp64txm9yh	mp4wp5h76km34	Bracelet	2	50.00	100	0
mp4wp6czhpi7w	mp4wp5h76km34	Earrings	1	70.00	100	0
mp4wprsnu21lv	mp4wpr9d6bvj1	Other	7	25.00	100	0
mpaqdf0uuts6c	mpaqdd6r0ugai	Ring	1	70.00	100	0
mpaqdfak9v6gj	mpaqdd6r0ugai	Ring	1	70.00	100	0
mpj1rf0prbx2s	mpj1rdvb2aaz5	Bracelet	2	50.00	100	0
mpj1vfzxy5bv1	mpj1vfbpb3im9	Other	7	20.00	100	0
mpj1xy08ozw36	mpj1xxhfmalm2	Ring	1	70.00	100	0
mpj1xy8u0vvut	mpj1xxhfmalm2	Ring	1	70.00	100	0
mpj230qg5zd6q	mpj22zvnejwt3	Ring	1	70.00	100	0
mpj230yw5f45v	mpj22zvnejwt3	Ring	1	70.00	100	0
mpj23172qihwr	mpj22zvnejwt3	Ring	1	70.00	100	0
mpj257btmd6wu	mpj256tgtwlqb	Pearls	6	30.00	100	0
mpj26ux7l9xvc	mpj26unn5a747	Pearls	6	70.00	100	0
mpj285ifv4pn9	mpj2850b8oj01	Ring	1	70.00	100	0
mpj2ac8ih30xy	mpj2aby40he8w	Necklace	2	50.00	0	100
mpn7m2d0vlmbc	mpn7m1rcl6fpy	Ring	10	25.00	100	0
mpn7m2ml92l9s	mpn7m1rcl6fpy	Ring	1	70.00	100	0
mpqezkdwmmgdf	mpqezio663wvh	Necklace	10	25.00	0	100
mpqezknvim482	mpqezio663wvh	Necklace	10	25.00	0	100
mpqfxv79ixwsa	mpqfxtmmxda0p	Necklace	10	25.00	0	100
mpqfxvg14toqs	mpqfxtmmxda0p	Necklace	10	25.00	0	100
mpqfxvo6t0tdg	mpqfxtmmxda0p	Necklace	10	25.00	0	100
mpqgqlluali1o	mpqgqk087ln3z	Bracelet	10	25.00	0	100
mpqgqlu9h9urh	mpqgqk087ln3z	Bracelet	10	25.00	0	100
mpqgqm29olusz	mpqgqk087ln3z	Bracelet	10	25.00	0	100
mpqhaoggl9zpq	mpqhamsm7qisj	Bracelet	10	25.00	0	100
mpqhd5u47zv45	mpqbei6pycqa3	Other	2	50.00	0	100
mpqhd62rnkkmd	mpqbei6pycqa3	Other	2	50.00	0	100
mpqhd6b3oc1ws	mpqbei6pycqa3	Necklace	2	50.00	0	100
mprlumq0m7uwg	mprluky6094oh	Earrings	10	25.00	50	50
mprlun01e881e	mprluky6094oh	Other	10	25.00	0	100
mprlun8hb265b	mprluky6094oh	Earrings	2	50.00	0	100
mpt1gf007j741	mpt1gd57dbvz7	Ring	9	25.00	50	50
mpt26c4do7l9r	mpt26ajgnvx4q	Ring	1	70.00	10	90
mpt50a6jjcf4k	mpt508j5zmqoz	Ring	7	25.00	0	100
mpt50aghg2ji1	mpt508j5zmqoz	Ring	7	25.00	0	100
mpt50aozxduvc	mpt508j5zmqoz	Ring	7	25.00	0	100
mpugk2lqauxkq	mpugk0xnwdp83	Ring	1	70.00	80	20
mpugk2x6m0efq	mpugk0xnwdp83	Bracelet	7	25.00	0	100
mpugmaaz5vxm3	mpugm9vpaqlad	Ring	9	25.00	100	0
mpugmaiyzdf56	mpugm9vpaqlad	Ring	9	25.00	100	0
mpugmaqx2hasv	mpugm9vpaqlad	Ring	9	25.00	100	0
mpugmz0lbtn0u	mpugmys012a6x	Ring	9	25.00	100	0
mpugp3b43zv4g	mpugp2pbqjpfw	Pearls	6	50.00	100	0
mpugrxvav9c99	mpugrx2kzmb16	Pendant	1	70.00	100	0
mpugsrb7ds5fa	mpugsr1curnij	Bracelet	1	70.00	100	0
mq4luw20rb8ln	mq4luv5dh8ef0	Ring	10	25.00	100	0
mq4luwbjazwca	mq4luv5dh8ef0	Ring	10	25.00	100	0
mq4lwb46bllwl	mq4lwahr7u5nx	Ring	7	25.00	100	0
mq4qkjztfn3y0	mq4qkjogkwsjc	Pendant	7	25.00	100	0
mq4qmk9azv9jk	mq4qmjvhqi0xj	Other	7	25.00	100	0
mq4qmkj012611	mq4qmjvhqi0xj	Other	7	25.00	100	0
mq4qpyuftzxqn	mq4qlnop9rbs5	Bracelet	2	50.00	100	0
mq4qpz29yw885	mq4qlnop9rbs5	Bracelet	2	50.00	100	0
mq4qr8re13ju9	mq4qr8ekal6k7	Ring	1	70.00	100	0
mq4qslxuekv37	mq4qskulr1hmy	Ring	10	25.00	100	0
mq4qsmgfjd5w5	mq4qskulr1hmy	Ring	10	25.00	0	100
mq4qsmo3gpafu	mq4qskulr1hmy	Pendant	10	25.00	0	100
mq4quiqbn9nzw	mq4qui5ys3g91	Necklace	10	25.00	0	100
mq4quj1n7ql7w	mq4qui5ys3g91	Bracelet	10	25.00	0	100
mq4qujacvrmax	mq4qui5ys3g91	Necklace	10	25.00	0	100
mq4qujlic1l7p	mq4qui5ys3g91	Bracelet	2	37.50	0	100
mq4qvm5mt7r63	mq4qvld2seu0r	Pendant	10	25.00	100	0
mq4qwpksnalte	mq4qwp9mnhj91	Ring	1	70.00	10	90
mq4qwptutlq7d	mq4qwp9mnhj91	Ring	1	70.00	20	80
mq4qwq22drjns	mq4qwp9mnhj91	Ring	1	70.00	10	90
mq4qzq5cnz1g7	mq4qyzhs0tsts	Earrings	1	70.00	10	90
mq4qzqdv5pjjt	mq4qyzhs0tsts	Other	2	37.50	0	100
mq4qzqlmfztwi	mq4qyzhs0tsts	Necklace	2	37.50	0	100
mq4r0sn6ipptn	mq4r0sciq4w36	Necklace	2	37.50	0	100
mq8nb58bwkv47	mq8nb4mqfgqwt	Pendant	1	70.00	100	0
mqbpe0eldcmoi	mqbpe045n27xc	Ring	11	50.00	0	100
mqbpegylxglct	mqbpegq676dmi	Ring	1	70.00	10	90
mqoqg18gszj2p	mqoqfzn9ar9dn	Ring	7	25.00	30	70
mqosdl9sl71w6	mqosdjmmli3cj	Ring	4	50.00	100	0
mqoselgj16ucb	mqosel7fq4gav	Ring	10	25.00	100	0
mqeqgmrur2ds5	mqeqfilhk1jgt	Ring	4	50.00	100	0
mqeqgn05828px	mqeqfilhk1jgt	Ring	4	50.00	100	0
mqeqgn81pic7p	mqeqfilhk1jgt	Ring	4	50.00	100	0
mqosfgx83q5w7	mqosfgiequ4bc	Pendant	2	37.50	0	100
mqrjrvwibpokp	mqrcfrw7u2qg9	Other	7	25.00	100	0
mqrjrw5qirrho	mqrcfrw7u2qg9	Other	7	25.00	100	0
mqrjrwdsc3cs5	mqrcfrw7u2qg9	Other	7	25.00	100	0
mqrjrwme1cgw2	mqrcfrw7u2qg9	Other	7	25.00	100	0
mqrjrwuoben34	mqrcfrw7u2qg9	Other	7	25.00	100	0
mqrjrx3bpojji	mqrcfrw7u2qg9	Other	7	25.00	100	0
mqrjrxbpxz89i	mqrcfrw7u2qg9	Other	7	25.00	100	0
mqopjdq85npq8	mqopjc2dd1alz	Ring	1	70.00	10	90
mqsq3spq5cp9l	mqsq37f0lk58s	Ring	1	70.00	100	0
mqwzmpimnp2s8	mqwzmp2xu0gi3	Ring	10	25.00	0	100
mqx3v73wz879z	mqx3v5c1xcm8y	Ring	1	70.00	10	90
mqx3v7dboivtm	mqx3v5c1xcm8y	Ring	2	37.50	0	100
mqojuu07mlorr	mqojusc7umv9m	Gemstone	7	21.74	100	0
mrfm1zb8irikr	mrfm1z0pba2hm	Ring	1	70.00	50	50
mqsq1qsuwzy27	mqsq1qgua6gne	Gemstone	1	21.74	100	0
mqoplqpqyns5x	mqogj7o7j90h4	Gemstone	7	25.00	50	50
mqoplqxrg90r8	mqogj7o7j90h4	Gemstone	7	25.00	50	50
mqoplr61dcn36	mqogj7o7j90h4	Gemstone	7	25.00	50	50
mqoplrecswift	mqogj7o7j90h4	Gemstone	7	25.00	50	50
mqoplrm7skjoz	mqogj7o7j90h4	Gemstone	7	25.00	50	50
mqoplru8n3w3k	mqogj7o7j90h4	Gemstone	7	25.00	50	50
mqopls35l0tz1	mqogj7o7j90h4	Gemstone	7	25.00	50	50
mqoplsb8o1lz8	mqogj7o7j90h4	Ring	1	100.00	100	0
mqoplsjcy1y8f	mqogj7o7j90h4	Bracelet	2	37.50	0	100
mqzyk28wbjmxq	mqzyk1w155bzp	Other	8	25.00	100	0
mr1crz8wjl4ev	mqk2mbiffsn6a	Pendant	1	70.00	100	0
mr1d2kqtq2uru	mqzyf101brrrs	Bracelet	2	70.00	100	0
mr1d2l0dd1mi6	mqzyf101brrrs	Bracelet	2	70.00	100	0
mr1d3udx270pf	mqzyhpxdrmdrq	Pendant	2	50.00	100	0
mr1ggzop0yigy	mqzyglxtan1om	Bracelet	2	50.00	100	0
mr1gift3yyy1f	mqzyl9o0opun2	Other	7	25.00	100	0
mr2x6wobnrvek	mr2x6wedew0j4	Ring	1	70.00	10	90
mr2x79j5cydpp	mr2x674vdn0aa	Ring	1	70.00	50	50
mr316acwepyyk	mr3169xk3qvg3	Other	6	50.00	100	0
mr317678pm5jy	mr3175syumw0c	Ring	4	50.00	100	0
mr474s9jgwlzd	mr474ryz3l32m	Bracelet	1	70.00	10	90
mr4dlaa1g0hic	mr4dl9nmf960t	Pearls	6	45.00	100	0
mr4dmscqxhw30	mr4dmrr7hhh3q	Pearls	6	65.00	100	0
mr4efkn9sohtx	mr4ecwp52kgcm	Necklace	2	50.00	0	100
mr4efkvdo7gv4	mr4ecwp52kgcm	Bracelet	3	70.00	0	100
mr4efl3nqvf7h	mr4ecwp52kgcm	Ring	5	40.00	0	100
mr4eflbv85keo	mr4ecwp52kgcm	Ring	4	50.00	0	100
mr4ht07bhmctg	mr4hszniyal7s	Ring	10	25.00	0	100
mr5mqi5xbbgdy	mr5mqhl1i7718	Ring	4	50.00	0	100
mr5mqig6q325w	mr5mqhl1i7718	Ring	5	40.00	0	100
mr5mqiomj2m04	mr5mqhl1i7718	Ring	4	50.00	20	80
mr5qhl9798uiw	mr5qhkl68th39	Ring	1	70.00	0	100
mr5qhljvqyga3	mr5qhkl68th39	Ring	1	70.00	0	100
mr5qienbt6o5p	mr5qied778ml9	Ring	4	50.00	0	100
mr5qievo2c0ch	mr5qied778ml9	Ring	4	50.00	0	100
mr5qif3w6si1k	mr5qied778ml9	Ring	4	50.00	0	100
mrbddbr1ir39x	mrbddb4v049b1	Other	10	25.00	100	0
mrbddc0ajo2q1	mrbddb4v049b1	Bracelet	10	25.00	100	0
mrbdflceaor0v	mrbdfkxqvizdj	Ring	4	50.00	100	0
mrbdfllb064zy	mrbdfkxqvizdj	Ring	4	50.00	100	0
mrbdfltoaoxmo	mrbdfkxqvizdj	Ring	5	40.00	100	0
mrct12p7nn260	mrct12e2hgcp0	Ring	1	70.00	100	0
mregb68lvzv9q	mregb5wntofgd	Pendant	1	70.00	10	90
mregb6i4cifbq	mregb5wntofgd	Ring	1	70.00	0	100
mregb6qqm7hqj	mregb5wntofgd	Ring	1	70.00	0	100
mregb6z4i75vq	mregb5wntofgd	Ring	2	50.00	0	100
mrfm2t3f69jgf	mrfm2sgh5csy8	Ring	1	70.00	10	90
mrfm3pcvbwalq	mrfm3otmkt3rh	Ring	1	70.00	50	50
mrfneqn4tsz1r	mrfneqd55tfgi	Ring	1	70.00	10	90
mrfneqvcn8aqd	mrfneqd55tfgi	Ring	1	70.00	10	90
mrfoznxacus9z	mrfoznnh65taa	Ring	2	50.00	0	100
mrfqrbex6mv0v	mrfqrav7z307y	Pendant	10	50.00	0	100
mrfqrbn4ky65c	mrfqrav7z307y	Bracelet	10	25.00	0	100
mrl94ekid71j6	mrl94e2adhowx	Ring	1	75.00	100	0
mro9ko35ef4nf	mro9kmtncvkxn	Ring	1	50.00	0	100
mrog7ghy4ead3	mrog7fpk0272s	Bracelet	2	50.00	0	100
mrog7gsg9n8ys	mrog7fpk0272s	Necklace	2	50.00	0	100
mroh3iifxav6h	mroh3gvifseup	Ring	1	91.00	100	0
mroh3ir9w6uwz	mroh3gvifseup	Pendant	1	91.00	100	0
mroh3izqda85k	mroh3gvifseup	Earrings	1	91.00	100	0
mroi3v1x1u7uy	mroi33om7hpkl	Ring	10	25.00	0	100
mroi3va3cb3dy	mroi33om7hpkl	Brooch	10	25.00	50	50
mroi3viej8dy6	mroi33om7hpkl	Ring	10	25.00	0	100
mroi3vqkusqd6	mroi33om7hpkl	Ring	1	70.00	0	100
mrphsrtt6b87q	mrphsr5xh0u0b	Ring	1	70.00	0	100
mrpmh0w6v2rzb	mrpmh0645mpaw	Necklace	2	50.00	0	100
mrpmh17aqw8bx	mrpmh0645mpaw	Necklace	2	50.00	0	100
mrpmh1fr0lspz	mrpmh0645mpaw	Necklace	2	50.00	0	100
mrpmh1o3252kv	mrpmh0645mpaw	Bracelet	2	50.00	0	100
mrptbwr9f7vol	mrptbw1lcmdhk	Ring	1	70.00	10	90
mrptcw1xp8aqj	mrptcvn63dult	Ring	1	70.00	25	75
mrsi9qukbhsmv	mrsi9qebtaqp4	Pendant	4	50.00	100	0
mrsib15uq5zgj	mrsib0jva7s4x	Ring	1	70.00	100	0
mrsibtu7een63	mrsibtkon1wfp	Ring	1	70.00	100	0
mrsid0975wkx1	mrsiczyyhp1lq	Ring	7	10.00	100	0
mrtwv8c3yh9le	mrtwv80kej5fm	Ring	1	100.00	100	0
mrtwv8levb84u	mrtwv80kej5fm	Ring	1	100.00	100	0
mrv9hulkwxjbz	mrv9hub1txk5s	Ring	1	70.00	100	0
mrv9mqms4vwy9	mrv9mqcb9xd7m	Ring	2	50.00	100	0
mrydaum2liecw	mrydatw29mt9e	Bracelet	1	70.00	0	100
mrydauwbt1zfd	mrydatw29mt9e	Earrings	1	70.00	0	100
mrydav40x4yr6	mrydatw29mt9e	Bracelet	2	50.00	0	100
mrydavc8w90q6	mrydatw29mt9e	Ring	1	70.00	20	80
mrydavkk1eysk	mrydatw29mt9e	Earrings	1	70.00	20	80
mrydbmi7gohef	mrydbm91q8m80	Ring	1	70.00	0	100
mryenp5v7n98r	mryennigsa21h	Ring	10	25.00	0	100
mryjbmyv3t7um	mryjbmcst7rp6	Ring	1	70.00	10	90
mryjcbu928213	mryjcb8k0ksbz	Ring	1	70.00	10	90
mrzn74ax4zmzp	mrzn73i8c3xh6	Ring	1	70.00	10	90
mrzrnw6lq99z2	mrzrnvet0hxx6	Bracelet	1	70.00	10	90
ms3zfsyfgc71e	ms3zfs2vaz0dx	Ring	1	70.00	100	0
ms3zhlhommyvc	ms3zhksmeegro	Necklace	2	50.00	100	0
ms3ziydy60qcs	ms3ziy4esct4s	Bracelet	1	70.00	100	0
ms5dca9nt9rds	ms5dc9ls5i30n	Ring	1	70.00	100	0
ms5dcaij7w0lf	ms5dc9ls5i30n	Ring	1	70.00	100	0
ms5dd6tzucmjl	ms5dd6kp6o6k0	Ring	1	70.00	100	0
ms5ddt2v96016	mrl95pe2ahahq	Necklace	5	40.00	100	0
ms6rdfyx6ap7e	ms6rdf7hx2vmk	Ring	1	70.00	100	0
ms6rfkd3lzwpb	ms6rfjq9s7m7p	Bracelet	2	50.00	100	0
ms6rfklgrjenk	ms6rfjq9s7m7p	Ring	1	70.00	100	0
ms6rh7futr2fe	ms6rh6wp41xzk	Ring	1	70.00	100	0
ms6rid593wjlp	ms6riciinmciv	Ring	10	50.00	100	0
ms844mqzopqhz	ms844mesr521t	Ring	1	70.00	100	0
ms878768txri6	ms8785faz8btf	Ring	1	70.00	100	0
msdx5b5cifrqo	msdx5asmry60j	Ring	1	70.00	100	0
msdx641u5k6s3	msdx63s56h1wm	Ring	1	70.00	100	0
msdx6zfy80r58	msdx6yx3gkbtb	Ring	1	70.00	100	0
msdx86dqd5x6b	msdx863qkegfg	Necklace	2	50.00	100	0
msfmuubrcvh83	msfmuskhdf6nd	Pearls	6	30.00	100	0
msfnnazx5n9h2	msfnn9fr5rgqm	Pendant	2	50.00	0	100
msi7vvbw7o54y	msfdtmkoajamq	Bracelet	3	85.00	50	50
msi7vvl62v2w4	msfdtmkoajamq	Bracelet	3	85.00	60	40
msi7vvte16c3y	msfdtmkoajamq	Earrings	3	85.00	0	100
msi7vw1ron0pj	msfdtmkoajamq	Pendant	3	85.00	0	100
msi7wx5aua1da	msi7wwuqjnlkp	Ring	1	70.00	10	90
msi7xpgpbykc7	msi7xp6h9ftli	Earrings	1	70.00	20	80
msic13ramelnq	msic132y8nuit	Ring	1	70.00	0	100
msic142ef26mi	msic132y8nuit	Ring	1	70.00	0	100
msif97wsnknhl	msif977yjzhuk	Ring	2	50.00	0	100
msif9my0hvb01	msif9mp8baq6b	Ring	1	70.00	0	100
msigaymopykio	msigax6d495a7	Ring	1	70.00	0	100
msii3nacos9wt	msii3mauk6n5y	Other	2	50.00	0	100
msii3njqgk741	msii3mauk6n5y	Other	2	50.00	0	100
msii3ns30zt0o	msii3mauk6n5y	Other	5	40.00	0	100
msii3nzzp3ibv	msii3mauk6n5y	Other	5	40.00	0	100
msjlnjd879qst	msjlniqdsjjoz	Ring	1	70.00	0	100
msjmm2up3opoj	msjmm15p4mg5j	Ring	1	70.00	0	100
msqrkqtlms1fa	msqrkqi7bxz97	Ring	1	70.00	100	0
msqrodqly7org	msqrod0n9w3og	Ring	2	50.00	100	0
msqrodzqcpost	msqrod0n9w3og	Ring	1	70.00	100	0
msqroe8rnp6te	msqrod0n9w3og	Ring	3	140.00	100	0
msqrqsij9nxwt	msqrqs2f7sniy	Necklace	2	70.00	100	0
msqrs7j90laxj	msmiduqu4eoor	Gemstone	7	25.00	100	0
mss395woyyvsn	mss395lkr8rtz	Bracelet	2	50.00	100	0
mss3alg6675vq	mss3ak1s4eosl	Ring	7	10.00	100	0
mswio2qrjewyx	mswio2ft4owuo	Ring	1	70.00	100	0
mswio31jj9mmg	mswio2ft4owuo	Ring	1	70.00	100	0
msxukbwgcvqrq	msxukba536cw9	Ring	1	70.00	100	0
msxukc7dqkfg2	msxukba536cw9	Earrings	1	70.00	100	0
mszdyhhorm2e4	mszdyh6m4i677	Ring	1	70.00	0	100
mszgnti5n20ho	mszgns9iyq3rk	Ring	1	70.00	0	100
mszl6o8wus14m	mszl6muvkaa4h	Ring	3	80.00	0	100
mszn59f8idme8	mszn57spsc60k	Ring	9	25.00	0	100
mt0rv45zm8nbg	mt0rv3ifoug4i	Ring	1	70.00	0	100
mt0rv4t3b9yui	mt0rv3ifoug4i	Ring	1	70.00	0	100
mt0rv51qzkphd	mt0rv3ifoug4i	Ring	10	25.00	0	100
mt0rv5mo8v8yn	mt0rv3ifoug4i	Ring	5	40.00	0	100
mt0rv5v935tp7	mt0rv3ifoug4i	Ring	5	40.00	0	100
mt17u81bsngc9	mt17u7bodc1i5	Ring	1	70.00	0	100
mt17u8p024jo8	mt17u7bodc1i5	Ring	1	70.00	0	100
mt17utc0hsqvx	mt17ut30b9tz4	Ring	1	70.00	0	100
mt17utkhoug7m	mt17ut30b9tz4	Ring	1	70.00	0	100
mt17vg2g6vc8e	mt17vfoioycry	Bracelet	1	70.00	0	100
mt17vgawju4ej	mt17vfoioycry	Necklace	2	50.00	0	100
mt5bk53sqcntk	mt5bk49gu70im	Ring	1	70.00	100	0
mt5bk5eq81qm9	mt5bk49gu70im	Ring	1	70.00	100	0
mt5blsn2zjs7e	mt5bls996yt0b	Ring	11	50.00	100	0
mt7worw7tep32	mt7worh10uzy5	Ring	10	25.00	0	100
mt83lazcepfe3	mt83l99oljqy2	Pendant	1	85.00	0	100
mt9me4l8bl1oz	mt9me3z3yju5z	Ring	1	70.00	100	0
mt9me58ghs7ke	mt9me3z3yju5z	Ring	1	70.00	100	0
mt9mg2wia3ljp	mt9mg29rp10jt	Necklace	2	50.00	100	0
mt9mhk15vq7ew	mt9mhjri3t55u	Ring	4	50.00	100	0
mt9ml8h2e1jnu	mt9ml85xpobuh	Bracelet	10	25.00	100	0
mtarft26movzd	mtarfsjxjhr17	Ring	1	93.00	0	100
mtav37xmm9jrn	mtav361dmg3r6	Ring	1	80.00	0	100
mtc3avgbxfjg0	mt9mj7e59er4y	Necklace	1	90.00	50	50
mtc5yet2uaumz	mtc5ydhvqi2n2	Ring	3	80.00	0	100
mtc5yfgehlqtu	mtc5ydhvqi2n2	Ring	1	70.00	10	90
mtc5yfoocuq1t	mtc5ydhvqi2n2	Ring	1	70.00	0	100
mtc5yfvrextl3	mtc5ydhvqi2n2	Ring	1	70.00	10	90
mtce7gqxsqysa	mtce7fdtdl7nf	Ring	1	70.00	0	100
mtce7h03lhm9t	mtce7fdtdl7nf	Ring	1	70.00	0	100
mtce7h8t2qdda	mtce7fdtdl7nf	Bracelet	2	50.00	0	100
mtchlrks8ac83	mtchlqxhnq11h	Pendant	6	65.00	100	0
mtdnnuoh78uiw	mtdnmls8sc99t	Gemstone	5	30.00	10	90
mtdnnuvhm1aj9	mtdnmls8sc99t	Gemstone	5	30.00	10	90
mtdnnv2h19l1r	mtdnmls8sc99t	Gemstone	5	30.00	10	90
mtdnnv8yvo95i	mtdnmls8sc99t	Gemstone	5	30.00	10	90
mtdnnvfei4wq4	mtdnmls8sc99t	Gemstone	5	30.00	10	90
mtgqo8q0eo8zz	mtgqo8gdy6l19	Ring	1	70.00	100	0
mtgqo8ym4y3i4	mtgqo8gdy6l19	Ring	1	70.00	100	0
mthx8v9vubule	mthx8udzm84ft	Ring	1	70.00	100	0
mthx8viennk2k	mthx8udzm84ft	Ring	1	70.00	100	0
mthxamhzydjvq	mthxalzrpfefd	Bracelet	1	70.00	100	0
mthxbte05sjiq	mthxbsy8lgvek	Chain	2	50.00	100	0
mtkti5gfjj6n7	mtkti598y7swn	Ring	3	105.00	0	100
mtl0qqcjz1ndr	mtl0qp6dwi8o2	Ring	1	70.00	0	100
mtl0qqt3jnvjx	mtl0qp6dwi8o2	Bracelet	3	70.00	0	100
mtl0qr85e6rr4	mtl0qp6dwi8o2	Chain	2	50.00	0	100
mtl0rabd8grag	mtkthi7qgkb16	Bangle	2	50.00	0	100
mtl0rahnnh78u	mtkthi7qgkb16	Bracelet	2	50.00	0	100
mtmbh8sgkkgp0	mtmbh7pcxvj40	Ring	3	140.00	0	100
mtmbh91cl6x2u	mtmbh7pcxvj40	Ring	1	70.00	0	100
mtmbh9f9s1x85	mtmbh7pcxvj40	Ring	1	70.00	0	100
mtnlg7ah89tt1	mtnlg6yi944vw	Bangle	2	50.00	0	100
mttb4ibpasvod	mttb4i1uzr7sd	Pendant	1	70.00	100	0
mttb8yx3fh0pc	mttb8ydejdy2s	Ring	1	70.00	100	0
mttb8z3fv7zai	mttb8ydejdy2s	Ring	1	70.00	100	0
mttb8z9wsdlty	mttb8ydejdy2s	Necklace	2	60.00	100	0
mttb8zg0ieapm	mttb8ydejdy2s	Ring	1	70.00	100	0
mttb8zm3i14d1	mttb8ydejdy2s	Brooch	3	70.00	100	0
mtv0gavvr45ys	mtv0ga2enll7u	Ring	1	70.00	100	0
mtv0gb4l4zfxb	mtv0ga2enll7u	Ring	1	70.00	100	0
mtv0h6yu477bi	mtv0h6jyo617x	Ring	1	70.00	100	0
mtv0j444a2jvg	mtv0j3ryzy62d	Ring	3	140.00	100	0
mtwib7357aah3	mtwib6gymxir8	Earrings	1	70.00	100	0
mu0do8173u1bl	mu0do7s0ba43n	Ring	9	25.00	0	100
mu0j0180zy1dh	mu0j00ailicnz	Ring	10	25.00	0	100
mu0j01v6x5icb	mu0j00ailicnz	Ring	1	70.00	0	100
mu0j02ad6a794	mu0j00ailicnz	Ring	1	70.00	0	100
mu0j02h24fbq0	mu0j00ailicnz	Ring	1	70.00	0	100
mu0lwe5b7e824	mu0lwcyjz0df6	Gemstone	5	40.00	50	50
mu1rqr1jx9yst	mu1rqqj1rhqtd	Ring	3	90.00	0	100
mu1xpurod6a6x	mu1xpu55qxup5	Ring	1	70.00	0	100
mu20i3icj7zze	mu20i2whuon70	Ring	11	50.00	0	100
mu24g658kqyrc	mu0oxr0v2oext	Bangle	1	70.00	0	100
mu3cul20ong4f	mu3cukskzf2km	Ring	1	70.00	100	0
mu3cvggvxpr80	mu3cvg8lu76ix	Ring	1	70.00	100	0
mu6ai0mlszki8	mu6ai0dkrf8vs	Ring	1	70.00	0	100
mu6aif6fav44g	mu6aiew07kqw9	Ring	1	70.00	0	100
mu6ebmufv0kf0	mu6ebm6vh9tlk	Ring	1	70.00	0	100
mu6hdr64r985z	mu6hdq87z1wix	Necklace	3	85.00	0	100
mu6hmolnrjgq1	mu6hmbcvrjdk8	Other	3	60.00	0	100
mu7i5869fdwes	mu7i56msr6ain	Ring	1	70.00	0	100
mu7poplnbom9o	mu7popat7ytd9	Ring	1	70.00	0	100
muaf9c4h8ig8f	muaf9bctzktp5	Pearls	6	50.00	100	0
muafaofhmxp6x	muafao8d41hcf	Pearls	6	30.00	100	0
muexh20yazk84	muexh1sum2ap0	Ring	1	70.00	0	100
mug5twi46lx8v	mug5tvespyljw	Ring	1	70.00	0	100
mug5ugz95dvy3	mug5ugsmx6o49	Ring	1	70.00	0	100
mug5uh5r660re	mug5ugsmx6o49	Ring	4	50.00	0	100
mug5uhbteuaos	mug5ugsmx6o49	Ring	4	50.00	0	100
muggyz8o4jcwc	muggyy20rc6e0	Pendant	1	70.00	0	100
mughetjfryksk	mughesbkk3rrw	Chain	2	50.00	0	100
mukfnngs5hgn2	mukfnn5aigwdm	Other	7	10.00	100	0
mukfpt21mag0f	mukfps6dnpsa8	Other	2	50.00	100	0
mukfra6y0q27f	mukfr9lichke7	Ring	1	70.00	100	0
muoujyh3mamkh	munf9cqvn3zdj	Ring	1	70.00	100	0
muouqmtwjm4it	muouqlzxcy72p	Ring	1	70.00	100	0
muouqn0dg3bwz	muouqlzxcy72p	Ring	1	70.00	100	0
muouroglxpu3j	muouro9hzhauq	Ring	1	70.00	100	0
muq4rwso3pnsl	muq4rwjlt0q5z	Ring	4	50.00	0	100
muq5a4q893hd6	muq5a3dzo0hbl	Ring	1	70.00	0	100
murhyozfxup82	murhyor3xg0dc	Ring	10	10.00	0	100
muudkx2glkswe	muudkwb8r1r4e	Pearls	5	40.00	100	0
muudoj45b7150	muudoi5vrclfo	Ring	7	25.00	100	0
muum8b734mg45	muum8ath5aezd	Ring	1	70.00	0	100
muxdeq5rg0m3x	muxdep2ypts9x	Ring	1	70.00	0	100
muxdfcy27zgo1	muxdfchl318jh	Chain	2	50.00	0	100
mv31qu4t5zzp4	mv31qsozswkhw	Ring	1	140.00	0	100
mv4c24wwo2cmf	mv4c23tlg4sbp	Ring	1	70.00	0	100
mv4fljqmc6tmg	mv4flijuja1bg	Ring	1	70.00	0	100
mv4ft9bizph7b	mv4fsmkqjapt1	Pendant	3	85.00	100	0
mv4ft9hmua9gx	mv4fsmkqjapt1	Bracelet	2	50.00	100	0
mv4inzqtfhjh9	mv4iny9ekc6no	Bracelet	7	15.00	20	80
mv4io00rz9eot	mv4iny9ekc6no	Ring	7	10.00	0	100
mv4pgm332lb0k	mv4pglm3g9c5b	Ring	3	85.00	0	100
mv4pgmcdaeowy	mv4pglm3g9c5b	Ring	3	85.00	0	100
mv4phk2eljc77	mv4phju1wiqtf	Ring	1	70.00	0	100
mv5paenvjdioo	mv5pae04stbaq	Gemstone	7	25.00	0	100
mv8qi68a0euhe	mv8qi5r8zn4wd	Pearls	6	70.00	100	0
mva1rb05d7tju	mva1rals29qqw	Ring	1	70.00	100	0
mvd8zdttqqdp0	mvd8zd3wexugf	Chain	2	50.00	0	100
mvdbwrsz36sk7	mvdbwqotafr85	Ring	3	140.00	0	100
mvdbws2sb4uta	mvdbwqotafr85	Bangle	2	50.00	0	100
mvegrhq7q6rzu	mvegrgiv4s3vu	Ring	3	140.00	0	100
mvekfyp41ic6c	mvekfxkflnxju	Ring	3	140.00	0	100
mveli2fqk7z84	mveli147jlsuo	Ring	4	50.00	0	100
mveli2nk892cx	mveli147jlsuo	Ring	4	50.00	0	100
mvem9ob4u6yki	mvem9n1bzvrff	Ring	5	40.00	0	100
mvhj151g0tvra	mvhj13e3am56a	Ring	9	25.00	0	100
mvioe62umc3lk	mvioe5lyhbwsr	Ring	1	70.00	100	0
mvir6cwf2zc81	mvir6bpy4kllr	Ring	1	70.00	100	0
mvj1p82mexdm0	mvj1otijxlix1	Bracelet	6	25.00	100	0
mvj1pu6yb1kbk	mvj1nsjdflefg	Pearls	6	45.00	100	0
mvkdrhcrnhbh2	mvkdrh01167vs	Ring	1	70.00	100	0
mvljfaymy72fy	mvljfao51bkjf	Ring	1	70.00	0	100
mvlkkyo5ti70s	mvlkkxcd95ruq	Ring	1	70.00	0	100
mvluokcra187b	mvluojopqjrxs	Ring	1	70.00	0	100
mvluokl7249ia	mvluojopqjrxs	Ring	1	70.00	0	100
mvn2y5wtb33n3	mvn2y54sjmdww	Ring	1	70.00	0	100
mvn2y69xkmnrp	mvn2y54sjmdww	Ring	1	70.00	0	100
mvn2y6mata1dn	mvn2y54sjmdww	Pendant	1	70.00	0	100
mvracmjbjp68q	mvracm0dw9owd	Bracelet	3	80.00	100	0
mvsq9165q7emv	mvsq90l5lhogb	Ring	1	70.00	100	0
mvu0zhv7zcz1z	mvu0zhlcfi815	Pendant	3	150.00	100	0
mvu5qr2h7ytkw	mvu5qqfmn1sry	Pearls	6	40.00	100	0
mvvm5do1uqruo	mvvm4vzsgypu2	Ring	3	140.00	20	80
mvydww815tqhr	mvu9avfecfggi	Ring	1	70.00	0	100
mvydx5x745aj1	mvuastz5bjkax	Ring	1	70.00	0	100
mvydxgqi1knlt	mvvjpigztc24f	Pendant	3	140.00	0	100
mvydxh00q7xge	mvvjpigztc24f	Chain	2	25.00	0	100
mvyfm6id45ych	mvyfm57hnz8hg	Ring	1	70.00	0	100
mvzvknc7xke4n	mvzvkmyl7d68m	Ring	1	70.00	100	0
mvzvlp1rd4p3k	mvzvlot9h9xge	Ring	1	70.00	100	0
mw2liuoh0eil4	mw2lit9r6aekj	Pendant	1	70.00	100	0
mw2y3to9fqf5k	mw2y3t83884z0	Ring	1	70.00	100	0
mw2y4knp8f068	mw2y4kftpaceb	Ring	1	70.00	100	0
mw70qehpxwdir	mw70qe8zk1lfc	Ring	1	70.00	0	100
mw7bya2n7xbxw	mw7by9dfos78y	Ring	1	70.00	0	100
mw7byacyk14qx	mw7by9dfos78y	Ring	3	85.00	0	100
mw8eymnoxs1oi	mw8eylyv76p7y	Ring	1	70.00	0	100
mw8eymx2nkhtr	mw8eylyv76p7y	Ring	3	80.00	0	100
mw8fwpgxkiy78	mw8fwnzz4ua00	Chain	2	50.00	0	100
mw8ho7rsfle53	mw8ho74nxp3lf	Ring	1	70.00	0	100
mwcjm0fzi68uz	mwcjlzoqijlhw	Ring	10	25.00	100	0
mwcjmxlbzdxum	mwcjmxe1x84im	Ring	1	70.00	100	0
mwcjo0652dmdk	mwcjnzsquk0ub	Chain	2	50.00	100	0
mwcq0wt6ufayl	mwcq0wdf4z7qq	Ring	1	70.00	100	0
mwcq2aloo8m1x	mwcq2ad35u5hp	Ring	1	70.00	100	0
mwgzj2m68hzev	mwgzj1zgxuxnk	Ring	1	70.00	0	100
mwgzj2v7a1bc7	mwgzj1zgxuxnk	Ring	1	70.00	0	100
mwh1dpm1gnd80	mwh1dobhp4t32	Ring	1	70.00	0	100
mwh4gikcykdki	mwh4ghp2kqenb	Gemstone	5	30.00	0	100
mwh4gitj1iwii	mwh4ghp2kqenb	Gemstone	5	30.00	0	100
mwh4gj03xjxb3	mwh4ghp2kqenb	Gemstone	5	30.00	0	100
mwh4gj7ll4e6r	mwh4ghp2kqenb	Gemstone	5	30.00	0	100
mwh4gje48rtad	mwh4ghp2kqenb	Gemstone	5	30.00	0	100
mwh4gjkuaea7q	mwh4ghp2kqenb	Gemstone	5	30.00	0	100
mwh4gjrntpq0z	mwh4ghp2kqenb	Gemstone	5	30.00	0	100
mwh4gjyjpsg76	mwh4ghp2kqenb	Gemstone	5	30.00	0	100
mwh4gk5hnok8f	mwh4ghp2kqenb	Gemstone	5	30.00	0	100
mwh4gkc36dy4w	mwh4ghp2kqenb	Gemstone	5	30.00	0	100
mwh4gkjgt0cvx	mwh4ghp2kqenb	Gemstone	5	30.00	0	100
mwh4gkqdig6ud	mwh4ghp2kqenb	Gemstone	7	17.50	0	100
mwh65m2xui8mg	mwh65ktlspm93	Ring	1	70.00	0	100
mwjrcj9em84c2	mwjrcizcagfy0	Earrings	1	70.00	100	0
mwjrcjhikzc8s	mwjrcizcagfy0	Earrings	1	70.00	100	0
mwmph35dtucz0	mwmph2mw6hlmq	Ring	1	70.00	100	0
mwmpillqg0mfp	mwmpil5r0z9b5	Other	7	25.00	100	0
mwmpjey7bjhmo	mwmpjencqwuln	Ring	1	70.00	100	0
mwmpk229hd36m	mwmpk1v4i6dx5	Ring	1	70.00	100	0
mwmrt6upx0fwn	mwmrt61mdgprq	Bracelet	1	70.00	100	0
mwse6ba8q16i2	mwse6b0r2s7ye	Chain	2	50.00	0	100
mwsggajq1jgir	mwsgga9vtxjzv	Chain	2	50.00	0	100
mwsggas45ylqq	mwsgga9vtxjzv	Bracelet	2	50.00	0	100
mwshhj75obwuz	mwshhhx5b6d75	Ring	1	70.00	0	100
mwsml8srplv3n	mwsml79fo1dri	Ring	1	70.00	0	100
mwttkyqyybmsc	mwttkygpxmgmu	Ring	1	70.00	100	0
mwttkz01nt6i7	mwttkygpxmgmu	Ring	1	70.00	100	0
mwu62w2nfj2cx	mwu62vsn7dw6n	Ring	4	60.00	100	0
mwvgo1la1rjo6	mwvgo10v0jmm6	Ring	1	70.00	0	100
mwvgo1u6inh2h	mwvgo10v0jmm6	Ring	3	85.00	0	100
mwvicp45lyxfa	mwvicnqdwvpoi	Ring	1	70.00	0	100
mwvkdhm6rf0xo	mwvkdh19gu1ws	Ring	1	70.00	0	100
mwwr9yc8yav8l	mwwr9xucadqmc	Pendant	1	70.00	100	0
mwwraweb5t4zi	mwwraw6qaom40	Ring	1	70.00	100	0
mwwsivqdh0szc	mwwsiu56j1rvk	Chain	2	50.00	100	0
mwy5y6ntmxrvq	mwy5y5rag1242	Chain	2	50.00	100	0
mwy5y6wpdi7c7	mwy5y5rag1242	Ring	1	70.00	100	0
mwydi23vkjiym	mwydi1jodz5r5	Ring	10	25.00	100	0
mwydj8302k6co	mwydj7pn5eqk5	Ring	1	70.00	100	0
mwyh6ixr9le41	mwyh623vkflzd	Ring	3	75.00	100	0
mwzis5e5qo2u3	mwzis549obtno	Pendant	1	70.00	100	0
mwzit8subvgdu	mwzit8ax4b0um	Ring	1	70.00	100	0
mx0x9sehr977k	mx0x9s498qs26	Ring	1	70.00	100	0
mx0xal1s5v7f8	mx0xakubxn196	Ring	1	70.00	100	0
mx0xbjvmgh65q	mx0xbjbshz7gq	Gemstone	7	25.00	100	0
mx44mcdpjuzoc	mx44mc3rf9mxr	Necklace	5	35.00	100	0
mx5e3wtcfvht7	mx5e3w1tw4yfj	Ring	1	70.00	0	100
mx5e3x1tns3ee	mx5e3w1tw4yfj	Ring	1	70.00	0	100
mx5e3x8lfxggb	mx5e3w1tw4yfj	Ring	4	50.00	0	100
mx5fq8nmtlw7c	mx5fq76tjdi2h	Ring	1	70.00	0	100
mx5gddgervbmd	mx5gdcg2byn8s	Bangle	2	50.00	0	100
mx5kjghn3axdo	mx5kjfteabryn	Ring	1	70.00	0	100
mx5kjgr9fii0a	mx5kjfteabryn	Ring	1	70.00	0	100
mx5kjh8023p67	mx5kjfteabryn	Ring	1	70.00	0	100
mx5lzxfx51je8	mx5lzw2q3zidl	Pendant	2	50.00	0	100
mx5lzxn8yphis	mx5lzw2q3zidl	Bracelet	2	50.00	0	100
mx82uojirq0fa	mx82uo9xbns5f	Ring	1	70.00	100	0
mx82uoskwg94b	mx82uo9xbns5f	Ring	1	70.00	100	0
mx82wb3j9rsc3	mx82wamfknlzt	Pearls	2	50.00	100	0
mx82x42kagb16	mx82x3v1h39qb	Ring	2	50.00	100	0
mx82yk922zy7r	mx82yjkcq2zmv	Necklace	3	100.00	100	0
mx867oi3h9ya9	mx867o8bupjqh	Ring	1	70.00	100	0
mx868i9gpcgka	mx868hp7oa6hy	Ring	1	70.00	100	0
mx9la13wshgn3	mx9la0gct5qzi	Ring	10	25.00	100	0
mx9la1cfbpxw7	mx9la0gct5qzi	Ring	1	70.00	100	0
mx9m6dqdjiutw	mx9m6ccrtdykp	Ring	2	50.00	0	100
mx9r5k6sdz8dx	mx9r5ivei81tw	Ring	1	70.00	0	100
mxaxachxb0ld2	mxaxabebgvgvh	Ring	3	105.00	0	100
mxcjjl1esmrky	mxcjjkcvcz9t1	Ring	11	50.00	0	100
mxcjklgxjx9jk	mxcjkl7qxoe67	Ring	1	70.00	0	100
mxcjklnfkzw6u	mxcjkl7qxoe67	Pendant	1	50.00	0	100
mxcndm3va6gh6	mxcndlh9kbi79	Ring	3	140.00	0	100
mxdss5udgi24v	mxdss5d80xd4v	Ring	1	70.00	100	0
mxdss633yekgd	mxdss5d80xd4v	Ring	1	70.00	100	0
mxdwbdvrvqt8v	mxdwbd67vvmfb	Bracelet	1	70.00	100	0
mxe6idxqrwgno	mxe6icg340u0l	Pendant	1	70.00	100	0
mxfatd89ow5cq	mxfatcy1mhrru	Ring	1	70.00	100	0
mxfaul0x40gei	mxfaukqh4vw04	Ring	1	70.00	100	0
mxfbythofytk4	mxfbyt7sbbe5j	Pendant	4	50.00	100	0
mxi51p9vqf9g2	mxi51ozetbos5	Ring	1	70.00	100	0
mxi51pifdv77q	mxi51ozetbos5	Ring	1	70.00	100	0
mxmg8l6x0o2nn	mxmg8kxccumt2	Necklace	3	100.00	100	0
mxpjgwfk9ju0a	mxpjgvpw10gxk	Ring	11	50.00	0	100
mxpjgwozy6xor	mxpjgvpw10gxk	Ring	11	50.00	0	100
mxpjgww56mwyc	mxpjgvpw10gxk	Ring	11	50.00	0	100
mxshljm8kzm6a	mxshljcoobu17	Ring	1	70.00	100	0
mxshmifeutn39	mxshmhwfn3ow1	Pendant	9	25.00	100	0
mxzjq8br23ew0	mxzjq81judgdy	Bracelet	10	25.00	100	0
mxzjrv9p77410	mxzjruny1j5v8	Pendant	10	25.00	100	0
myaq8tnuurmjt	myaq8tdz6f04a	Ring	5	40.00	100	0
myaq9qnardiaw	myaq9q7rmu193	Ring	4	50.00	100	0
myaqb3ofrrdkx	myaqb393f2av9	Earrings	10	25.00	100	0
mydz4isajiqm1	mydz4hshtdzye	Gemstone	5	30.00	0	100
mydz4j1dcg5qg	mydz4hshtdzye	Gemstone	5	30.00	0	100
mydz4j8m0x00s	mydz4hshtdzye	Gemstone	5	30.00	0	100
mydz4jg3tz03t	mydz4hshtdzye	Gemstone	7	243.75	0	100
\.


--
-- Data for Name: packets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.packets (id, date, retailer_id, customer_ref, surname, created, modified, status_id, paula_billed, gabby_billed, sub_customer, shipping_run_id, sub_customer_id) FROM stdin;
mp4wpr9d6bvj1	14 May 2026	2	002-47994	Fisher	14 May 2026	24 May 2026	3	t	f	\N	\N	\N
mpn7m1rcl6fpy	27 May 2026	1	001-19882	Bosman	27 May 2026	01 Jun 2026	3	t	f	\N	\N	\N
mpj2850b8oj01	18 May 2026	2	002-45408	Bell	24 May 2026	24 May 2026	3	t	f	\N	\N	\N
moz6wt6nu4oza	01 May 2026	1	001-198301	Mckinlay	10 May 2026	14 May 2026	3	t	t	\N	\N	\N
moz7igl8hq1en	08 May 2026	2	002-99999	Stock Update	10 May 2026	14 May 2026	3	f	t	\N	\N	\N
moz77ix06i9sv	02 May 2026	1	001-198125	Macinnes	10 May 2026	14 May 2026	3	t	t	\N	\N	\N
moz7d2eyt841f	10 May 2026	1	001-198447	Wilson	10 May 2026	14 May 2026	3	t	f	\N	\N	\N
moz7n9sundg6n	09 May 2026	1	001-198364	Weaver	10 May 2026	14 May 2026	3	t	t	\N	\N	\N
mpt26ajgnvx4q	31 May 2026	2	002-48262	Campbell	31 May 2026	01 Jun 2026	3	t	t	\N	\N	\N
moz6zvc6tdyci	01 May 2026	2	002-47692	Pile	10 May 2026	14 May 2026	3	t	t	\N	\N	\N
moz71boglfxhy	01 May 2026	1	001-19836	Van Zijl	10 May 2026	14 May 2026	3	t	f	\N	\N	\N
moz72syh1uq4q	01 May 2026	2	002-47570	Huitt	10 May 2026	14 May 2026	3	t	f	\N	\N	\N
mpt508j5zmqoz	31 May 2026	2	002-48261	Campbell	31 May 2026	01 Jun 2026	3	f	t	\N	\N	\N
moz7brblz5m7t	04 May 2026	2	002-99999	Customer Updates (multiple Sales)	10 May 2026	14 May 2026	3	t	f	\N	\N	\N
moz7gnp4qtcph	06 May 2026	1	001-99999	Clouston	10 May 2026	14 May 2026	3	t	f	\N	\N	\N
moz7hppskqcsd	07 May 2026	2	002-99999	Stock Updates (5)	10 May 2026	14 May 2026	3	t	f	\N	\N	\N
moz7kzy24sk6h	08 May 2026	2	002-47933	Stock New	10 May 2026	14 May 2026	3	t	t	\N	\N	\N
moz7lu6zjfg9a	08 May 2026	1	001-19852	Schuck	10 May 2026	14 May 2026	3	t	f	\N	\N	\N
moz7o707cxwkh	10 May 2026	2	002-47907	Hamilton	10 May 2026	14 May 2026	3	t	t	\N	\N	\N
mp4wp5h76km34	12 May 2026	1	001-128575	Brass	14 May 2026	24 May 2026	3	t	f	\N	\N	\N
mpaqdd6r0ugai	14 May 2026	1	001-198675	Kats	18 May 2026	24 May 2026	3	t	f	\N	\N	\N
mpj1rdvb2aaz5	14 May 2026	1	001-198571	Andrews	24 May 2026	24 May 2026	3	t	f	\N	\N	\N
mpj1vfbpb3im9	15 May 2026	1	001-198698	Marshall	24 May 2026	24 May 2026	3	t	f	\N	\N	\N
mpj1xxhfmalm2	15 May 2026	1	001-198679	Lawrence	24 May 2026	24 May 2026	3	t	f	\N	\N	\N
mpj22zvnejwt3	15 May 2026	1	001-198674	Tohill	24 May 2026	24 May 2026	3	t	f	\N	\N	\N
mpugm9vpaqlad	26 May 2026	2	002-99999	Stock	01 Jun 2026	01 Jun 2026	3	t	f	\N	\N	\N
mpj256tgtwlqb	16 May 2026	1	001-198676	Marshall	24 May 2026	24 May 2026	3	t	f	\N	\N	\N
mpj26unn5a747	17 May 2026	1	001-198034	Pollock	24 May 2026	24 May 2026	3	t	f	\N	\N	\N
mpugk0xnwdp83	25 May 2026	2	002-48152	Hocklin	01 Jun 2026	01 Jun 2026	3	t	t	\N	\N	\N
mpugmys012a6x	26 May 2026	2	002-999999	Stock	01 Jun 2026	01 Jun 2026	3	t	f	\N	\N	\N
mpugp2pbqjpfw	27 May 2026	2	002-48159	Wood	01 Jun 2026	01 Jun 2026	3	t	f	\N	\N	\N
mpugrx2kzmb16	28 May 2026	1	001-198672	Arthur	01 Jun 2026	01 Jun 2026	3	t	f	\N	\N	\N
mpugsr1curnij	28 May 2026	1	001-198672	Johns	01 Jun 2026	01 Jun 2026	3	t	f	\N	\N	\N
mpj2aby40he8w	24 May 2026	1	001-198073	Smith	24 May 2026	01 Jun 2026	3	f	t	\N	\N	\N
mpqbei6pycqa3	29 May 2026	1	001-198905	Kilgour	29 May 2026	01 Jun 2026	3	f	t	\N	\N	\N
mpqezio663wvh	29 May 2026	1	001-198890	Kilgour	29 May 2026	01 Jun 2026	3	f	t	\N	\N	\N
mpqfxtmmxda0p	29 May 2026	1	001-198894	Kilgour	29 May 2026	01 Jun 2026	3	f	t	\N	\N	\N
mpqgqk087ln3z	29 May 2026	1	001-198904	Kilgour	29 May 2026	01 Jun 2026	3	f	t	\N	\N	\N
mpqhamsm7qisj	29 May 2026	1	001-198891	Kilgour	29 May 2026	01 Jun 2026	3	f	t	\N	\N	\N
mprluky6094oh	30 May 2026	1	001-198893	Kilgour	30 May 2026	01 Jun 2026	3	t	t	\N	\N	\N
mpt1gd57dbvz7	31 May 2026	2	002-99999	Green	31 May 2026	01 Jun 2026	3	t	t	\N	\N	\N
mq4luv5dh8ef0	02 Jun 2026	1	001-198921	Joyce	08 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mqogj7o7j90h4	22 Jun 2026	2	002-48580	Worthington	22 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mq4qkjogkwsjc	02 Jun 2026	2	002-48260	Campbell	08 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mq4lwahr7u5nx	02 Jun 2026	1	001-198932	De Koning	08 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mq4qr8ekal6k7	04 Jun 2026	2	002-48259	Anderson	08 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mq4qvld2seu0r	04 Jun 2026	1	001-199027	Jephson	08 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mq4qyzhs0tsts	06 Jun 2026	2	002-48312	Blee - Estate Of	08 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mq4qskulr1hmy	04 Jun 2026	1	001-198985	Smith	08 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mqbpegq676dmi	13 Jun 2026	2	002-48453	Murray	13 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mq4qui5ys3g91	05 Jun 2026	1	001-198987	Smith	08 Jun 2026	01 Jul 2026	3	f	t	\N	\N	\N
mqk2mbiffsn6a	19 Jun 2026	2	002-48545	O'donnell	19 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mq4qwp9mnhj91	05 Jun 2026	2	002-48311	Hickey	08 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mq4qlnop9rbs5	03 Jun 2026	1	001-198933	Maloney	08 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mq4qmjvhqi0xj	03 Jun 2026	1	001-198906	Kilgour	08 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mq4r0sciq4w36	08 Jun 2026	1	001-199031	Hewitt	08 Jun 2026	01 Jul 2026	3	f	t	\N	\N	\N
mqbpe045n27xc	13 Jun 2026	2	002-999999	Stock	13 Jun 2026	01 Jul 2026	3	f	t	\N	\N	\N
mqoqfzn9ar9dn	22 Jun 2026	1	001-199284	Cover	22 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mq8nb4mqfgqwt	11 Jun 2026	1	001-198877	Moloney	11 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mqopjc2dd1alz	22 Jun 2026	1	001-199279	Brown	22 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mqeqfilhk1jgt	15 Jun 2026	2	002-48313	Blee	15 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mqwzmp2xu0gi3	28 Jun 2026	2	002-999999	Hughes	28 Jun 2026	01 Jul 2026	3	f	t	\N	\N	\N
mrzrnvet0hxx6	25 Jul 2026	3	207252	Stock	25 Jul 2026	04 Aug 2026	3	t	t	\N	ms43xhg3ewv3x	sc_jds
mqsq37f0lk58s	25 Jun 2026	2	002-48395	Gray	25 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mqx3v5c1xcm8y	28 Jun 2026	2	002-48667	Watson	28 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mr5mqhl1i7718	04 Jul 2026	2	002-48864	Arbuckle	04 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mr4hszniyal7s	03 Jul 2026	2	002-999999	Brooks	03 Jul 2026	02 Aug 2026	3	f	t	\N	\N	\N
mqosfgiequ4bc	22 Jun 2026	1	001-199056	Kilgour	22 Jun 2026	01 Jul 2026	3	f	t	\N	\N	\N
mrfm2sgh5csy8	11 Jul 2026	3	1-4808	Stock - Chocolate Diamond	11 Jul 2026	04 Aug 2026	3	t	t	\N	mrin41vdi136h	sc_jds
mqsq1qgua6gne	25 Jun 2026	3	135056	Mackay	25 Jun 2026	04 Aug 2026	3	t	t	Van de Waters	mqu215igg6t2h	sc_vandewater
mrfm1z0pba2hm	11 Jul 2026	3	2-3856	Stock - Emerald Pear	11 Jul 2026	04 Aug 2026	3	t	t	\N	mrin41vdi136h	sc_jds
mqosdjmmli3cj	10 Jun 2026	1	001-198521	Mcgray	22 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mqosel7fq4gav	11 Jun 2026	1	001-9999	Mcdermott	22 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mqrcfrw7u2qg9	24 Jun 2026	1	001-199317	Norris	24 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mqzyf101brrrs	30 Jun 2026	1	001-199432	Robertson	30 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mqzyglxtan1om	30 Jun 2026	1	001-199427	Holgate	30 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mqzyhpxdrmdrq	30 Jun 2026	1	001-199427	Robertson	30 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mqzyk1w155bzp	30 Jun 2026	1	001-199430	Chambers	30 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mqzyl9o0opun2	30 Jun 2026	1	001-199421	Brogan	30 Jun 2026	01 Jul 2026	3	t	t	\N	\N	\N
mrfm3otmkt3rh	11 Jul 2026	3	2-3979	Stock - Tanzanite	11 Jul 2026	04 Aug 2026	3	t	t	\N	mrin41vdi136h	sc_jds
mrptcvn63dult	18 Jul 2026	3	8030408	Sutherland	18 Jul 2026	04 Aug 2026	3	t	t	\N	mru46ydjwrqu6	sc_gmw
mrpmh0645mpaw	18 Jul 2026	1	001-199726	Meehan	18 Jul 2026	02 Aug 2026	3	f	t	\N	\N	\N
mrl94e2adhowx	15 Jul 2026	3	135188	Johanson	15 Jul 2026	04 Aug 2026	3	t	t	\N	mrlgnz36kkd0a	sc_vandewater
mrsib0jva7s4x	20 Jul 2026	3	8030406	Mcmillan	20 Jul 2026	04 Aug 2026	3	t	t	\N	mru46ydjwrqu6	sc_gmw
mro9kmtncvkxn	17 Jul 2026	3	135212	Symons	17 Jul 2026	04 Aug 2026	1	f	t	\N	mrsk49mw14vty	sc_vandewater
mrptbw1lcmdhk	18 Jul 2026	3	8030409	Sutherland	18 Jul 2026	04 Aug 2026	3	t	t	\N	mru46ydjwrqu6	sc_gmw
mrphsr5xh0u0b	18 Jul 2026	3	8030401	Weaver	18 Jul 2026	04 Aug 2026	1	f	t	\N	mru46ydjwrqu6	sc_gmw
mrtwv80kej5fm	21 Jul 2026	3	004000	Johnson	21 Jul 2026	04 Aug 2026	3	t	t	\N	mru4ihjy2f6jg	sc_gmw
mrsibtkon1wfp	20 Jul 2026	3	8030407	Bruick	20 Jul 2026	04 Aug 2026	3	t	t	\N	mru4ihjy2f6jg	sc_gmw
mryjbmcst7rp6	24 Jul 2026	3	135239	Marrable	24 Jul 2026	04 Aug 2026	3	t	t	\N	ms2iwr2vy22s8	sc_vandewater
ms3zfs2vaz0dx	28 Jul 2026	3	8030417	Mcleod	28 Jul 2026	04 Aug 2026	3	t	t	\N	ms440t8qbid48	sc_gmw
mryjcb8k0ksbz	24 Jul 2026	3	135240	Marrable	24 Jul 2026	04 Aug 2026	3	t	t	\N	ms2iwr2vy22s8	sc_vandewater
mr2x6wedew0j4	01 Jul 2026	3	3975	Forbes	02 Jul 2026	04 Aug 2026	3	t	t	\N	ms9yq3xn4fp41	sc_gmw
mrog7fpk0272s	17 Jul 2026	1	001-199713	Hargreaves	17 Jul 2026	02 Aug 2026	3	f	t	\N	\N	\N
mr2x674vdn0aa	01 Jul 2026	3	3979	Boock	02 Jul 2026	04 Aug 2026	3	t	t	\N	ms9yq3xn4fp41	sc_gmw
mr4ecwp52kgcm	03 Jul 2026	2	002-48853	Arbuckle	03 Jul 2026	02 Aug 2026	3	f	t	\N	\N	\N
mrct12e2hgcp0	09 Jul 2026	2	002-48924	Spicer	09 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mrfneqd55tfgi	11 Jul 2026	2	002-48776	Smith	11 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mrsiczyyhp1lq	20 Jul 2026	2	002-49111	Mellor	20 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mrv9hub1txk5s	22 Jul 2026	2	002-48865	Arbuckle	22 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mrv9mqcb9xd7m	22 Jul 2026	2	002-48967	Busst	22 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mrydatw29mt9e	24 Jul 2026	2	002-49181	Edwards	24 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
ms3zhksmeegro	27 Jul 2026	2	002-44093	Edwards	28 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mr3175syumw0c	02 Jul 2026	1	001-48285	Mellor	02 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mr474ryz3l32m	03 Jul 2026	1	001-199210	Toikey	03 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mr4dl9nmf960t	03 Jul 2026	1	001-197135	Bishop	03 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mrbddb4v049b1	08 Jul 2026	1	001-199511	Wearing	08 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mr5qhkl68th39	04 Jul 2026	1	001-199467	Clark	04 Jul 2026	02 Aug 2026	3	f	t	\N	\N	\N
mr5qied778ml9	04 Jul 2026	1	001-199463	Clark	04 Jul 2026	02 Aug 2026	3	f	t	\N	\N	\N
mrbdfkxqvizdj	08 Jul 2026	1	001-48937	Landeck	08 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mregb5wntofgd	10 Jul 2026	1	001-199606	Smith	10 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mrl95pe2ahahq	15 Jul 2026	1	001-199604	Gibb	15 Jul 2026	02 Aug 2026	3	t	t	\N	\N	sc_vandewater
mrfoznnh65taa	11 Jul 2026	1	001-199604	Gibb	11 Jul 2026	02 Aug 2026	3	f	t	\N	\N	\N
mrfqrav7z307y	11 Jul 2026	1	001-199634	Reid	11 Jul 2026	02 Aug 2026	3	f	t	\N	\N	\N
mroi33om7hpkl	17 Jul 2026	1	001-199640	Reid	17 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mrsi9qebtaqp4	14 Jul 2026	1	001-199315	Quayle	20 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mr4dmrr7hhh3q	03 Jul 2026	2	002-48883	Clarice	03 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mrydbm91q8m80	24 Jul 2026	1	001-199461	Clark	24 Jul 2026	02 Aug 2026	3	f	t	\N	\N	\N
mryennigsa21h	24 Jul 2026	1	001-199638	Reid	24 Jul 2026	02 Aug 2026	3	f	t	\N	\N	\N
mr3169xk3qvg3	02 Jul 2026	1	001-199424	Robb	02 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mszgns9iyq3rk	19 Aug 2026	3	8030438	Stevens	19 Aug 2026	01 Sep 2026	1	f	t	\N	mt0p3l4kghzwz	sc_gmw
msmiduqu4eoor	10 Aug 2026	3	28-4111	Stock	10 Aug 2026	01 Sep 2026	3	t	t	\N	msnz9398r4uny	sc_jds
ms6riciinmciv	30 Jul 2026	1	001-199641	Reid	30 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
ms8785faz8btf	31 Jul 2026	1	001-199960	Blackler	31 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mroh3gvifseup	17 Jul 2026	2	002-49092	Edwards	17 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
ms844mesr521t	31 Jul 2026	2	002-49055	Rorrison	31 Jul 2026	02 Aug 2026	3	t	t	\N	\N	\N
mrzn73i8c3xh6	25 Jul 2026	6	Emerald	Stock - Emerald & Diamond Ring	25 Jul 2026	02 Aug 2026	3	t	t	\N	ms429p2rwau28	sc_jewelcraft
ms6rdf7hx2vmk	30 Jul 2026	3	135276	Crooks	30 Jul 2026	04 Aug 2026	3	t	t	\N	ms6wdi25x08yt	sc_vandewater
ms6rfjq9s7m7p	30 Jul 2026	3	135277	Crooks	30 Jul 2026	04 Aug 2026	3	t	t	\N	ms6wdi25x08yt	sc_vandewater
ms6rh6wp41xzk	30 Jul 2026	3	135265	Young	30 Jul 2026	04 Aug 2026	3	t	t	\N	ms6wdi25x08yt	sc_vandewater
ms5dc9ls5i30n	29 Jul 2026	3	8030421	Sutherland	29 Jul 2026	04 Aug 2026	3	t	t	\N	ms5ip22sfb0sm	sc_gmw
ms5dd6kp6o6k0	29 Jul 2026	3	8030422	Wilson	29 Jul 2026	04 Aug 2026	3	t	t	\N	ms5ip22sfb0sm	sc_gmw
ms3ziy4esct4s	28 Jul 2026	3	206910	Butcher	28 Jul 2026	04 Aug 2026	3	t	t	\N	ms43xhg3ewv3x	sc_jds
mqojusc7umv9m	22 Jun 2026	3	13556	Mackay	22 Jun 2026	04 Aug 2026	3	t	t	Van de Waters	mqon3qjdnytoo	sc_vandewater
msdx6yx3gkbtb	04 Aug 2026	3	207155	Olson	04 Aug 2026	01 Sep 2026	3	t	t	\N	msnz7hz4xhmou	sc_jds
msdx5asmry60j	04 Aug 2026	3	207155	Olson	04 Aug 2026	01 Sep 2026	3	t	t	\N	mse3xizbb24y8	sc_jds
msi7wwuqjnlkp	07 Aug 2026	3	5264	Stock	07 Aug 2026	01 Sep 2026	3	t	t	\N	msnz9398r4uny	sc_jds
msqrkqi7bxz97	13 Aug 2026	2	002-49553	Banks	13 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
mtc5ydhvqi2n2	28 Aug 2026	3	207441	Smythe	28 Aug 2026	01 Sep 2026	3	t	t	\N	mtgth1yx9ng1o	sc_jds
msdx63s56h1wm	04 Aug 2026	3	206863	Palmer	04 Aug 2026	01 Sep 2026	3	t	t	\N	mse3xizbb24y8	sc_jds
msic132y8nuit	07 Aug 2026	3	207270	Whitehead	07 Aug 2026	01 Sep 2026	1	f	t	\N	msnz9398r4uny	sc_jds
msi7xp6h9ftli	07 Aug 2026	3	206089	Currin	07 Aug 2026	01 Sep 2026	3	t	t	\N	msnz7hz4xhmou	sc_jds
mszl6muvkaa4h	19 Aug 2026	3	8030442	Stock	19 Aug 2026	01 Sep 2026	1	f	t	\N	mt0p3l4kghzwz	sc_gmw
msif977yjzhuk	07 Aug 2026	1	001-200028	Vickery	07 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
mtarfsjxjhr17	27 Aug 2026	2	002-9999	Mellor (urgent)	27 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
msqrod0n9w3og	13 Aug 2026	1	001-200088	Sinnamon	13 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
mtgqo8gdy6l19	31 Aug 2026	3	8030456	Thom	31 Aug 2026	01 Sep 2026	3	t	t	\N	mtgteryvlegen	sc_gmw
mszdyh6m4i677	19 Aug 2026	3	206350	Fulton	19 Aug 2026	01 Sep 2026	1	f	t	\N	mszgpsyajq5ga	sc_jds
msif9mp8baq6b	07 Aug 2026	1	001-199715	Begg	07 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
msigax6d495a7	07 Aug 2026	1	001-2000068	Ryan	07 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
msii3mauk6n5y	07 Aug 2026	1	001-199833	Wearing	07 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
msjlniqdsjjoz	08 Aug 2026	1	001-199906	Lee	08 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
msjmm15p4mg5j	08 Aug 2026	1	001-2000090	Mckinlay	08 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
mss395lkr8rtz	14 Aug 2026	1	001-200138	Grieve	14 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
mss3ak1s4eosl	14 Aug 2026	1	001-200136	Parker	14 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
msxukba536cw9	18 Aug 2026	1	001-200194	Clements	18 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
mt5bk49gu70im	23 Aug 2026	1	001-200294	Cleugh	23 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
mt0rv3ifoug4i	20 Aug 2026	1	001-200195	Carey	20 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
mt17u7bodc1i5	20 Aug 2026	1	001-200262	Armstrong	20 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
mt17ut30b9tz4	20 Aug 2026	1	001-200261	Armstrong	20 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
mt17vfoioycry	20 Aug 2026	1	001-200263	Armstrong	20 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
mt9me3z3yju5z	26 Aug 2026	1	001-200351	Knowles	26 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
mt9ml85xpobuh	26 Aug 2026	1	001-12345	Mc George	26 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
mtchlqxhnq11h	28 Aug 2026	1	001-200417	White	28 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
mtav361dmg3r6	27 Aug 2026	1	001-199494	Norman	27 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
msdx863qkegfg	04 Aug 2026	2	002-48401	Tompson	04 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
msfdtmkoajamq	05 Aug 2026	2	002-49278	Edwards	05 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
msfmuskhdf6nd	05 Aug 2026	2	002-49398	Clarke	05 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
msfnn9fr5rgqm	05 Aug 2026	2	002-49344	Howden	05 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
msqrqs2f7sniy	13 Aug 2026	2	002-49311	Edwards	13 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
mswio2ft4owuo	17 Aug 2026	2	002-49472	Hogg	17 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
mt9mg29rp10jt	26 Aug 2026	2	002-49366	Waller	26 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
mszn57spsc60k	19 Aug 2026	2	002-99999	Carr	19 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
mt7worh10uzy5	25 Aug 2026	2	002-49270	Edwards	25 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
mt9mhjri3t55u	26 Aug 2026	2	002-49213	Brundell	26 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
mt9mj7e59er4y	26 Aug 2026	2	002-49689	Edwards	26 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
mtdnmls8sc99t	29 Aug 2026	2	002-49124	Santos, Batch 1 (62, 63, 64, 65, 66)	29 Aug 2026	01 Sep 2026	3	t	t	\N	\N	\N
mt5bls996yt0b	23 Aug 2026	6	Stock	Glen	23 Aug 2026	01 Sep 2026	3	t	t	\N	mt9ebmd71ktx0	sc_jewelcraft
mthx8udzm84ft	01 Sep 2026	1	001-208191	Clements	01 Sep 2026	30 Sep 2026	3	t	t	\N	\N	\N
mtce7fdtdl7nf	28 Aug 2026	3	207436	Smythe	28 Aug 2026	01 Sep 2026	1	f	t	\N	mtgthmxgmvmb0	sc_jds
mt83l99oljqy2	25 Aug 2026	2	002-49690	Edwards	25 Aug 2026	01 Sep 2026	3	f	t	\N	\N	\N
mu6hdq87z1wix	18 Sep 2026	1	001-200780	Thompson	18 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
mtl0qp6dwi8o2	03 Sep 2026	2	002-49877	Mcgowan	03 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
mtnlg6yi944vw	05 Sep 2026	2	002-49918	Ryan	05 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
mtv0j3ryzy62d	10 Sep 2026	3	8030462	Noad	10 Sep 2026	30 Sep 2026	3	t	t	\N	mtw86c1eaoqyf	sc_gmw
mu3cukskzf2km	16 Sep 2026	3	135519	Smith	16 Sep 2026	30 Sep 2026	3	t	t	\N	mu3ihh2wis7sm	sc_vandewater
mu3cvg8lu76ix	16 Sep 2026	3	8030480	Petaera	16 Sep 2026	30 Sep 2026	3	t	t	\N	mu3icgjdy6ux2	sc_gmw
mukfps6dnpsa8	28 Sep 2026	3	135567	Irvine	28 Sep 2026	30 Sep 2026	3	t	t	\N	mukkh64ujofgy	sc_vandewater
mukfr9lichke7	23 Sep 2026	1	001-200524	Cairns	28 Sep 2026	30 Sep 2026	3	t	t	\N	\N	\N
munf9cqvn3zdj	01 Oct 2026	3	8030493	Johns	30 Sep 2026	03 Nov 2026	3	t	t	\N	muouncuuzphwi	sc_gmw
mv4c23tlg4sbp	12 Oct 2026	3	8030266	Anderson	12 Oct 2026	03 Nov 2026	1	f	t	\N	mv4m7zkilfg2f	sc_gmw
mtkti598y7swn	03 Sep 2026	2	002-49837	Mckenna	03 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
mu0do7s0ba43n	14 Sep 2026	2	002-99999	Kidner	14 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
muouqlzxcy72p	01 Oct 2026	3	206097/8	Kinney	01 Oct 2026	03 Nov 2026	3	t	t	\N	muourtalt4u3l	sc_jds
muouro9hzhauq	01 Oct 2026	3	135600	Greene	01 Oct 2026	03 Nov 2026	3	t	t	\N	muov5ufkjuk6o	sc_vandewater
mthxbsy8lgvek	01 Sep 2026	2	002-49701	Woods	01 Sep 2026	30 Sep 2026	3	t	t	\N	\N	\N
mtkthi7qgkb16	02 Sep 2026	1	001-200526	Renwick	03 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
mtmbh7pcxvj40	04 Sep 2026	1	001-200525	Renwick	04 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
mtv0h6jyo617x	10 Sep 2026	2	002-200636	Casey	10 Sep 2026	30 Sep 2026	3	t	t	\N	\N	\N
mtwib6gymxir8	11 Sep 2026	2	002-4967	Rorrson	11 Sep 2026	30 Sep 2026	3	t	t	\N	\N	\N
mu0lwcyjz0df6	14 Sep 2026	2	002-99999	Rorrison	14 Sep 2026	30 Sep 2026	3	t	t	\N	\N	\N
mu20i2whuon70	15 Sep 2026	1	001-9999	Stock - Triology Ring	15 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
mu6ai0dkrf8vs	18 Sep 2026	1	001-200316	Adamson	18 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
mu6aiew07kqw9	18 Sep 2026	1	001-200774	Clark	18 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
mu6ebm6vh9tlk	18 Sep 2026	1	001-200781	Thompson	18 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
mu6hmbcvrjdk8	18 Sep 2026	1	001-200778	Thompson	18 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
mu7i56msr6ain	19 Sep 2026	1	001-200517	Renwick	19 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
muaf9bctzktp5	21 Sep 2026	2	002-49968	Pryde	21 Sep 2026	30 Sep 2026	3	t	t	\N	\N	\N
muexh1sum2ap0	24 Sep 2026	1	001-200865	Mcleod	24 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
mug5tvespyljw	25 Sep 2026	1	001-200912	Rutherford	25 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
mug5ugsmx6o49	25 Sep 2026	1	001-200911	Rutherford	25 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
mughesbkk3rrw	25 Sep 2026	1	001-200968	Chisholm	25 Sep 2026	30 Sep 2026	3	f	t	\N	\N	\N
mthxalzrpfefd	01 Sep 2026	1	001-700758	Clements	01 Sep 2026	30 Sep 2026	3	t	t	\N	\N	\N
mttb4i1uzr7sd	09 Sep 2026	1	001-200668	Mc Arthur	09 Sep 2026	30 Sep 2026	3	t	t	\N	\N	\N
mttb8ydejdy2s	09 Sep 2026	1	001-200567	Cairns	09 Sep 2026	30 Sep 2026	3	t	t	\N	\N	\N
mtv0ga2enll7u	10 Sep 2026	1	001-200635	Rutherford	10 Sep 2026	30 Sep 2026	3	t	t	\N	\N	\N
muafao8d41hcf	21 Sep 2026	1	001-200834	White	21 Sep 2026	30 Sep 2026	3	t	t	\N	\N	\N
mukfnn5aigwdm	28 Sep 2026	1	001-200966	Wilson	28 Sep 2026	30 Sep 2026	3	t	t	\N	\N	\N
muggyy20rc6e0	25 Sep 2026	3	8030485	Noad	25 Sep 2026	30 Sep 2026	1	f	t	\N	mukk64qnjwd0d	sc_gmw
mu7popat7ytd9	19 Sep 2026	3	5297	Stock	19 Sep 2026	30 Sep 2026	1	f	t	\N	muesxp8d7wxwm	sc_jds
muum8ath5aezd	05 Oct 2026	3	8030500	Stevens	05 Oct 2026	03 Nov 2026	1	f	t	\N	muumw7jgqyh3f	sc_gmw
mu1xpu55qxup5	15 Sep 2026	3	803471	Barron	15 Sep 2026	30 Sep 2026	1	f	t	\N	mu247i6p9dfm7	sc_gmw
mu1rqqj1rhqtd	15 Sep 2026	3	207274	Redfern	15 Sep 2026	30 Sep 2026	1	f	t	\N	mu24bqneg3ryh	sc_jds
mu0oxr0v2oext	14 Sep 2026	3	207033	Magnussen	14 Sep 2026	30 Sep 2026	1	f	t	\N	mu24h9xybzsk8	sc_jds
mu0j00ailicnz	14 Sep 2026	3	8030470	Brownlee	14 Sep 2026	30 Sep 2026	1	f	t	\N	mu0nyf7p4c7wn	sc_gmw
mv4fsmkqjapt1	06 Oct 2026	3	206843	Stevens - Kelly	12 Oct 2026	03 Nov 2026	3	t	t	\N	mv4lubqq9ftth	sc_jds
muxdep2ypts9x	07 Oct 2026	3	206904	Fulton	07 Oct 2026	03 Nov 2026	1	f	t	\N	mv4lubqq9ftth	sc_jds
muxdfchl318jh	07 Oct 2026	3	207689	Liebig	07 Oct 2026	03 Nov 2026	1	f	t	\N	mv4lubqq9ftth	sc_jds
mv4pglm3g9c5b	12 Oct 2026	3	8030267	Standish	12 Oct 2026	03 Nov 2026	1	f	t	\N	mv4pnn6j4wwnc	sc_gmw
mv4flijuja1bg	12 Oct 2026	3	8030265	Anderson	12 Oct 2026	03 Nov 2026	1	f	t	\N	mv4m7zkilfg2f	sc_gmw
mv31qsozswkhw	11 Oct 2026	3	8030261	Koerner	11 Oct 2026	03 Nov 2026	1	f	t	\N	mv4m7zkilfg2f	sc_gmw
muudoi5vrclfo	05 Oct 2026	6	Glen	Patterson	05 Oct 2026	03 Nov 2026	3	t	f	\N	mv5pbeesnd2hm	sc_jewelcraft
muq5a3dzo0hbl	02 Oct 2026	3	8030499	Dunlop	02 Oct 2026	03 Nov 2026	1	f	t	\N	muukr9i6kcgiy	sc_gmw
muudkwb8r1r4e	05 Oct 2026	1	001-200996	Cairns	05 Oct 2026	03 Nov 2026	3	t	f	\N	\N	\N
muq4rwjlt0q5z	02 Oct 2026	1	001-200996	Cairns	02 Oct 2026	03 Nov 2026	3	f	t	\N	\N	\N
murhyor3xg0dc	03 Oct 2026	1	001-200524	Cairns	03 Oct 2026	03 Nov 2026	3	f	t	\N	\N	\N
mv4iny9ekc6no	12 Oct 2026	2	002-50402	Mathieson	12 Oct 2026	03 Nov 2026	3	t	t	\N	\N	\N
mv4phju1wiqtf	12 Oct 2026	3	8030269	Freeth	12 Oct 2026	03 Nov 2026	1	f	t	\N	mv4pnn6j4wwnc	sc_gmw
mva1rals29qqw	16 Oct 2026	3	135687	Topp	16 Oct 2026	03 Nov 2026	3	t	t	\N	mva1vymyiftne	sc_vandewater
mvir6bpy4kllr	22 Oct 2026	3	155730	Anderson	22 Oct 2026	03 Nov 2026	3	t	t	\N	mvir6xs97kilf	sc_vandewater
mvracm0dw9owd	28 Oct 2026	3	8030286	Witheridge	28 Oct 2026	03 Nov 2026	3	t	t	\N	mvrada1i1x2z7	sc_gmw
mvsq90l5lhogb	29 Oct 2026	3	207294	Walsh	29 Oct 2026	03 Nov 2026	3	t	t	\N	mvsq9i2ausc1m	sc_jds
mvu0zhlcfi815	30 Oct 2026	3	207413	Amesbury	30 Oct 2026	03 Nov 2026	3	t	t	\N	mvu102tdyrax7	sc_jds
mv8qi5r8zn4wd	15 Oct 2026	1	001-201255	Campbell	15 Oct 2026	03 Nov 2026	3	t	f	\N	\N	\N
mvioe5lyhbwsr	22 Oct 2026	1	001-200594	Clouston	22 Oct 2026	03 Nov 2026	3	t	f	\N	\N	\N
mvj1nsjdflefg	22 Oct 2026	1	001-201379	Dobson	22 Oct 2026	03 Nov 2026	3	t	f	\N	\N	\N
mvkdrh01167vs	23 Oct 2026	1	001-201155	Parker	23 Oct 2026	03 Nov 2026	3	t	f	\N	\N	\N
mvu5qqfmn1sry	30 Oct 2026	1	001-201388	Harris	30 Oct 2026	03 Nov 2026	3	t	f	\N	\N	\N
mvzvkmyl7d68m	03 Nov 2026	3	207783	Stephen	03 Nov 2026	01 Dec 2026	3	t	t	\N	mvzvna3p5379b	sc_jds
mvuastz5bjkax	01 Nov 2026	3	8030290	Noad	30 Oct 2026	01 Dec 2026	1	f	t	\N	mvye0vj5prnsf	sc_gmw
mvvm4vzsgypu2	01 Nov 2026	3	207686	Foster	31 Oct 2026	01 Dec 2026	3	t	t	\N	mvyecjomwk6m7	sc_jds
mvvjpigztc24f	01 Nov 2026	3	206941	Olsen	31 Oct 2026	01 Dec 2026	1	f	t	\N	mvyecjomwk6m7	sc_jds
mvu9avfecfggi	01 Nov 2026	3	830291	Barron	30 Oct 2026	01 Dec 2026	1	f	t	\N	mvye0vj5prnsf	sc_gmw
mvzvlot9h9xge	03 Nov 2026	3	207739	Reed	03 Nov 2026	01 Dec 2026	3	t	t	\N	mvzvm8ta2reri	sc_jds
mvyfm57hnz8hg	02 Nov 2026	3	207739	Shepherd	02 Nov 2026	01 Dec 2026	1	f	t	\N	mvyfmlstr4jh1	sc_jds
mwcq2ad35u5hp	12 Nov 2026	3	7908255	Mcintyre	12 Nov 2026	01 Dec 2026	3	t	t	\N	mwcq2nk0bmxa9	sc_gmw
mvegrgiv4s3vu	19 Oct 2026	3	207665	Eastwood-Macpherson	19 Oct 2026	03 Nov 2026	1	f	t	\N	mvegrysp9lxvp	sc_jds
mvj1otijxlix1	22 Oct 2026	2	002-50603	Sim	22 Oct 2026	03 Nov 2026	3	t	f	\N	\N	\N
mv5pae04stbaq	13 Oct 2026	1	001-201155	Parker	13 Oct 2026	03 Nov 2026	3	f	t	\N	\N	\N
mvd8zd3wexugf	18 Oct 2026	1	001-200910	Stanton	18 Oct 2026	03 Nov 2026	3	f	t	\N	\N	\N
mvdbwqotafr85	18 Oct 2026	1	001-201807	Armstrong	18 Oct 2026	03 Nov 2026	3	f	t	\N	\N	\N
mvekfxkflnxju	19 Oct 2026	1	001-201258	King	19 Oct 2026	03 Nov 2026	3	f	t	\N	\N	\N
mveli147jlsuo	19 Oct 2026	1	001-201256	King	19 Oct 2026	03 Nov 2026	3	f	t	\N	\N	\N
mvem9n1bzvrff	19 Oct 2026	1	001-201257	Ramsay	19 Oct 2026	03 Nov 2026	3	f	t	\N	\N	\N
mvhj13e3am56a	21 Oct 2026	1	001-201356	Town	21 Oct 2026	03 Nov 2026	3	f	t	\N	\N	\N
mvljfao51bkjf	24 Oct 2026	1	001-201141	Cairns	24 Oct 2026	03 Nov 2026	3	f	t	\N	\N	\N
mvlkkxcd95ruq	24 Oct 2026	1	001-202259	Griffin	24 Oct 2026	03 Nov 2026	3	f	t	\N	\N	\N
mvluojopqjrxs	24 Oct 2026	2	002-50646	Toomer	24 Oct 2026	03 Nov 2026	3	f	t	\N	\N	\N
mvn2y54sjmdww	25 Oct 2026	2	002-50711	Dyason	25 Oct 2026	03 Nov 2026	3	f	t	\N	\N	\N
mw2lit9r6aekj	05 Nov 2026	3	207482	Craven Fulton	05 Nov 2026	01 Dec 2026	3	t	t	\N	mw2ljcchba17k	sc_jds
mw70qe8zk1lfc	08 Nov 2026	3	207810	Watt	08 Nov 2026	01 Dec 2026	1	f	t	\N	mw8fnizzljnb5	sc_jds
mwh1dobhp4t32	15 Nov 2026	3	STK5353	Stock	15 Nov 2026	01 Dec 2026	1	f	t	\N	mwjrgxlz8q7fo	sc_jds
mwjrcizcagfy0	17 Nov 2026	3	207919	Sherman	17 Nov 2026	01 Dec 2026	3	t	t	\N	mwjrgxlz8q7fo	sc_jds
mwgzj1zgxuxnk	15 Nov 2026	3	207172	Robertson	15 Nov 2026	01 Dec 2026	1	f	t	\N	mwjrgxlz8q7fo	sc_jds
mwttkygpxmgmu	24 Nov 2026	3	7908292	Murray	24 Nov 2026	01 Dec 2026	3	t	t	\N	mwttlwp6mxj0f	sc_gmw
mwshhhx5b6d75	23 Nov 2026	3	7908278	Wadsworth	23 Nov 2026	01 Dec 2026	1	f	t	\N	mwshhrvlc703h	sc_gmw
mwsml79fo1dri	23 Nov 2026	3	7908284	Jacobson	23 Nov 2026	01 Dec 2026	1	f	t	\N	mwsmlj5gvjtme	sc_gmw
mwu62vsn7dw6n	25 Nov 2026	3	7908294	Sampson	24 Nov 2026	01 Dec 2026	3	t	t	\N	mwu63ejz1u2wc	sc_gmw
mw2y4kftpaceb	05 Nov 2026	1	001-201571	Saladino	05 Nov 2026	01 Dec 2026	3	t	t	\N	\N	\N
mwcq0wdf4z7qq	12 Nov 2026	1	001-201671	Jefferson	12 Nov 2026	01 Dec 2026	3	t	t	\N	\N	\N
mw7by9dfos78y	08 Nov 2026	1	001-201621	Brown	08 Nov 2026	01 Dec 2026	3	f	t	\N	\N	\N
mw8eylyv76p7y	09 Nov 2026	1	001-201643	David	09 Nov 2026	01 Dec 2026	3	f	t	\N	\N	\N
mw8fwnzz4ua00	09 Nov 2026	1	001-201642	Mcdonald	09 Nov 2026	01 Dec 2026	3	f	t	\N	\N	\N
mw8ho74nxp3lf	09 Nov 2026	1	001-9999	Hutton	09 Nov 2026	01 Dec 2026	3	f	t	\N	\N	\N
mwh65ktlspm93	15 Nov 2026	1	001-201703	David	15 Nov 2026	01 Dec 2026	3	f	t	\N	\N	\N
mwse6b0r2s7ye	23 Nov 2026	1	001-201848	Bastiaansen	23 Nov 2026	01 Dec 2026	3	f	t	\N	\N	\N
mwsgga9vtxjzv	23 Nov 2026	1	001-201871	David	23 Nov 2026	01 Dec 2026	3	f	t	\N	\N	\N
mwcjmxe1x84im	12 Nov 2026	2	002-51051	Fowke	12 Nov 2026	01 Dec 2026	3	t	t	\N	\N	\N
mwcjnzsquk0ub	12 Nov 2026	2	002-50983	Ward	12 Nov 2026	01 Dec 2026	3	t	t	\N	\N	\N
mwmph2mw6hlmq	19 Nov 2026	2	002-50744	Edwards	19 Nov 2026	01 Dec 2026	3	t	t	\N	\N	\N
mwmpil5r0z9b5	19 Nov 2026	2	002-51179	Glascher	19 Nov 2026	01 Dec 2026	3	t	t	\N	\N	\N
mwmpjencqwuln	19 Nov 2026	2	002-51032	Flora	19 Nov 2026	01 Dec 2026	3	t	t	\N	\N	\N
mwmpk1v4i6dx5	19 Nov 2026	2	002-51029	Andrew	19 Nov 2026	01 Dec 2026	3	t	t	\N	\N	\N
mwmrt61mdgprq	19 Nov 2026	2	002-51054	Ward	19 Nov 2026	01 Dec 2026	3	t	t	\N	\N	\N
mw2y3t83884z0	05 Nov 2026	1	001-201570	Yuile	05 Nov 2026	01 Dec 2026	3	t	t	\N	\N	\N
mwcjlzoqijlhw	12 Nov 2026	2	002-00010	Tayler	12 Nov 2026	01 Dec 2026	3	t	t	\N	\N	\N
mx44mc3rf9mxr	01 Dec 2026	1	001-201981	Andrews	01 Dec 2026	01 Dec 2026	1	f	f	\N	\N	\N
mx5e3w1tw4yfj	02 Dec 2026	1	001-202081	Dennison	02 Dec 2026	02 Dec 2026	1	f	f	\N	\N	\N
mx5gdcg2byn8s	02 Dec 2026	3	135916	Anderson	02 Dec 2026	02 Dec 2026	1	f	f	\N	mx5gdroy1g611	sc_vandewater
mx5fq76tjdi2h	02 Dec 2026	3	135929	Sewel	02 Dec 2026	02 Dec 2026	1	f	f	\N	mx5gdroy1g611	sc_vandewater
mx5kjfteabryn	02 Dec 2026	1	001-202136	Hamilton	02 Dec 2026	02 Dec 2026	1	f	f	\N	\N	\N
mx5lzw2q3zidl	02 Dec 2026	1	001-202139	Hamilton	02 Dec 2026	02 Dec 2026	1	f	f	\N	\N	\N
mx82uo9xbns5f	04 Dec 2026	1	001-202135	Parker	04 Dec 2026	04 Dec 2026	1	f	f	\N	\N	\N
mx82wamfknlzt	04 Dec 2026	1	001-202140	Hamilton	04 Dec 2026	04 Dec 2026	1	f	f	\N	\N	\N
mx82x3v1h39qb	04 Dec 2026	2	002-51437	Hodgson	04 Dec 2026	04 Dec 2026	1	f	f	\N	\N	\N
mx867o8bupjqh	04 Dec 2026	1	001-7396	Stock	04 Dec 2026	04 Dec 2026	1	f	f	\N	\N	\N
mx868hp7oa6hy	04 Dec 2026	1	001-202268	Ishikawa	04 Dec 2026	04 Dec 2026	1	f	f	\N	\N	\N
mx9la0gct5qzi	05 Dec 2026	1	001-202268	Ishikawa	05 Dec 2026	05 Dec 2026	1	f	f	\N	\N	\N
mx9m6ccrtdykp	05 Dec 2026	3	207472	Rogers	05 Dec 2026	05 Dec 2026	1	f	f	\N	mxawquvnpatxm	sc_jds
mwvicnqdwvpoi	25 Nov 2026	3	7908296	Stock	25 Nov 2026	01 Dec 2026	1	f	t	\N	mwvicypa0aily	sc_gmw
mwvgo10v0jmm6	25 Nov 2026	3	7908293	Hurndell	25 Nov 2026	01 Dec 2026	1	f	t	\N	mwvicypa0aily	sc_gmw
mx9r5ivei81tw	05 Dec 2026	3	208032	Hamilton	05 Dec 2026	05 Dec 2026	1	f	f	\N	mxawquvnpatxm	sc_jds
mwvkdh19gu1ws	25 Nov 2026	3	135901	Harris	25 Nov 2026	01 Dec 2026	1	f	t	\N	mwvkdq3gs7buo	sc_vandewater
mwwr9xucadqmc	26 Nov 2026	3	208012	Hatchard	26 Nov 2026	01 Dec 2026	3	t	t	\N	mwwrbo7wirepu	sc_jds
mwwraw6qaom40	26 Nov 2026	3	207842	Barnes	26 Nov 2026	01 Dec 2026	3	t	t	\N	mwwrbo7wirepu	sc_jds
mwydj7pn5eqk5	27 Nov 2026	3	207081	Mcdonald Mctavish	27 Nov 2026	01 Dec 2026	3	t	t	\N	mwziu1shvfjl2	sc_jds
mwyh623vkflzd	27 Nov 2026	3	207473	Rogers	27 Nov 2026	01 Dec 2026	3	t	t	\N	mwziu1shvfjl2	sc_jds
mwzis549obtno	28 Nov 2026	3	206707	Hill	28 Nov 2026	01 Dec 2026	3	t	t	\N	mwziu1shvfjl2	sc_jds
mwzit8ax4b0um	28 Nov 2026	3	206636	Mitchell	28 Nov 2026	01 Dec 2026	3	t	t	\N	mwziu1shvfjl2	sc_jds
mx0x9s498qs26	29 Nov 2026	3	8030302	Pecchenino	29 Nov 2026	01 Dec 2026	3	t	t	\N	mx0xbxg1jcycz	sc_gmw
mx0xakubxn196	29 Nov 2026	3	7908299	Pask	29 Nov 2026	01 Dec 2026	3	t	t	\N	mx0xbxg1jcycz	sc_gmw
mx0xbjbshz7gq	29 Nov 2026	3	8030303	Bryce	29 Nov 2026	01 Dec 2026	3	t	t	\N	mx0xbxg1jcycz	sc_gmw
mxaxabebgvgvh	06 Dec 2026	3	207215	Kenny - Lawn	06 Dec 2026	06 Dec 2026	1	f	f	\N	mxaxba77icqjz	sc_jds
mx82yjkcq2zmv	04 Dec 2026	3	207452	Rogers	04 Dec 2026	04 Dec 2026	1	f	f	\N	mxaxba77icqjz	sc_jds
mxcjjkcvcz9t1	07 Dec 2026	1	001-0000	Stock - L17709d	07 Dec 2026	07 Dec 2026	1	f	f	\N	\N	\N
mwh4ghp2kqenb	15 Nov 2026	2	002-9999	Santos Batch 1 (67,71,73,70a,70b,95,12,84,85,83,88,87)	15 Nov 2026	01 Dec 2026	3	f	t	\N	\N	\N
mwwsiu56j1rvk	26 Nov 2026	1	001-201845	Tomlin	26 Nov 2026	01 Dec 2026	3	t	t	\N	\N	\N
mwy5y5rag1242	27 Nov 2026	1	001-202008	Cooney	27 Nov 2026	01 Dec 2026	3	t	t	\N	\N	\N
mwydi1jodz5r5	27 Nov 2026	1	001-1234	Mara	27 Nov 2026	01 Dec 2026	3	t	t	\N	\N	\N
mxcjkl7qxoe67	07 Dec 2026	3	20864	Hatchard	07 Dec 2026	07 Dec 2026	1	f	f	\N	mxcr785o1ib23	sc_jds
mxcndlh9kbi79	07 Dec 2026	3	207876	Noble	07 Dec 2026	07 Dec 2026	1	f	f	\N	mxcr785o1ib23	sc_jds
mxdss5d80xd4v	08 Dec 2026	1	001-202012	Cooney	08 Dec 2026	08 Dec 2026	1	f	f	\N	\N	\N
mxe6icg340u0l	08 Dec 2026	3	208065	Hatchard	08 Dec 2026	08 Dec 2026	1	f	f	\N	mxe6iy173lsg6	sc_jds
mxdwbd67vvmfb	08 Dec 2026	3	207819	Marshall Bradley	08 Dec 2026	08 Dec 2026	1	f	f	\N	mxe6iy173lsg6	sc_jds
mxfatcy1mhrru	09 Dec 2026	3	207875	Noble	09 Dec 2026	09 Dec 2026	1	f	f	\N	mxfaux2a2l3zp	sc_jds
mxfaukqh4vw04	09 Dec 2026	3	207876	Jd Manufacturing	09 Dec 2026	09 Dec 2026	1	f	f	\N	mxfaux2a2l3zp	sc_jds
mxfbyt7sbbe5j	09 Dec 2026	1	001-201952	Adamson	09 Dec 2026	09 Dec 2026	1	f	f	\N	\N	\N
mxi51ozetbos5	11 Dec 2026	3	8030319	Murray	11 Dec 2026	11 Dec 2026	1	f	f	\N	mxi52hiy15u6e	sc_gmw
mxmg8kxccumt2	14 Dec 2026	1	001-200495	Mc Crostie	14 Dec 2026	14 Dec 2026	1	f	f	\N	\N	\N
mxpjgvpw10gxk	16 Dec 2026	1	001-9999	Stock - Landau 	16 Dec 2026	16 Dec 2026	1	f	f	\N	\N	\N
mxshljcoobu17	18 Dec 2026	2	002-51803	Hollis	18 Dec 2026	18 Dec 2026	1	f	f	\N	\N	\N
mxshmhwfn3ow1	18 Dec 2026	2	002-0000	Taylor	18 Dec 2026	18 Dec 2026	1	f	f	\N	\N	\N
mxzjq81judgdy	23 Dec 2026	2	002-21309	Reid	23 Dec 2026	23 Dec 2026	1	f	f	\N	\N	\N
mxzjruny1j5v8	23 Dec 2026	2	002-24023	Pullar	23 Dec 2026	23 Dec 2026	1	f	f	\N	\N	\N
myaq8tdz6f04a	31 Dec 2026	1	001-202437	Brown	31 Dec 2026	31 Dec 2026	1	f	f	\N	\N	\N
myaq9q7rmu193	31 Dec 2026	1	001-2022434	Brown	31 Dec 2026	31 Dec 2026	1	f	f	\N	\N	\N
myaqb393f2av9	31 Dec 2026	2	002-12300	O' Reilly	31 Dec 2026	31 Dec 2026	1	f	f	\N	\N	\N
mydz4hshtdzye	26 Dec 2026	2	002-05451	Santos (batch 2)	02 Jan 2027	02 Jan 2027	1	f	f	\N	\N	\N
\.


--
-- Data for Name: profiles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.profiles (id, full_name, appraiser_id, created_at) FROM stdin;
cf9e07b5-34a4-4fe8-88f9-0a6818df681d	Gabby	1	2026-07-01 04:49:49.746412+00
2050fcad-2f14-4ee2-ab6e-570abce647a3	Paula	2	2026-07-01 04:49:49.746412+00
7c66f4eb-c3b9-4773-ad14-dd7be65de9b7	Rachel	\N	2026-07-02 00:05:45.500938+00
db147fe6-92c2-40f9-8cea-ea3115d361ff	Tina	\N	2026-09-16 22:14:05.563079+00
\.


--
-- Data for Name: retailer_job_type_costs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.retailer_job_type_costs (retailer_id, job_type_id, cost) FROM stdin;
\.


--
-- Data for Name: retailers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.retailers (id, name, code, discount_pct, combined_billing, requires_shipping) FROM stdin;
1	Alexandra	1	0	f	f
2	Queenstown	2	0	f	f
3	Nationwide Jewellers	3	8.5	t	t
6	Direct	4	0	f	t
\.


--
-- Data for Name: shipping_runs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.shipping_runs (id, ship_date, shipping_cost, tracking_last4, retailer_id, sub_customer_name, invoice_number, created, packing_slip_number, sub_customer_id, shipping_cost_billed, status) FROM stdin;
mqu215igg6t2h	2026-06-25	6.5	3191	3	Van de Waters	INV-0002	2026-06-25	\N	sc_vandewater	\N	active
mqon3qjdnytoo	2026-06-22	6.5	9932	3	Van de Waters	INV-0001	2026-06-22	\N	sc_vandewater	\N	active
mrin41vdi136h	2026-07-13	6.5	3165	3	JDs	INV-0003	2026-07-13	\N	sc_jds	\N	active
mrlgnz36kkd0a	2026-07-15	6.5	0950	3	Van de Waters	INV-0004	2026-07-15	\N	sc_vandewater	\N	active
mrsk49mw14vty	2026-07-20	6.5	1940	3	Van de Waters	INV-0005	2026-07-20	\N	sc_vandewater	7.15	active
mru46ydjwrqu6	2026-07-21	6.5	7764	3	GMW Jewellery	INV-0006	2026-07-21	\N	sc_gmw	7.15	active
mru4ihjy2f6jg	2026-07-21	6.5	6339	3	GMW Jewellery	INV-0007	2026-07-21	\N	sc_gmw	7.15	active
ms2iwr2vy22s8	2026-07-27	6.5	0159	3	Van de Waters	INV-0008	2026-07-27	\N	sc_vandewater	7.15	active
ms429p2rwau28	2026-07-28	6.5	2072	6	Jewelcraft	\N	2026-07-28	PS-0001	sc_jewelcraft	6.5	active
ms43xhg3ewv3x	2026-07-28	6.5	2963	3	JDs	INV-0009	2026-07-28	\N	sc_jds	7.15	active
ms440t8qbid48	2026-07-28	6.5	6640	3	GMW Jewellery	INV-0010	2026-07-28	\N	sc_gmw	7.15	active
ms5ip22sfb0sm	2026-07-29	10	7912	3	GMW Jewellery	INV-0011	2026-07-29	\N	sc_gmw	11	active
ms6wdi25x08yt	2026-07-30	10	2443	3	Van de Waters	INV-0012	2026-07-30	\N	sc_vandewater	11	active
ms9yq3xn4fp41	2026-07-06	6.5	9999	3	GMW Jewellery	INV-0013	2026-08-01	\N	sc_gmw	6.5	active
mse3xizbb24y8	2026-08-04	10	4273	3	JDs	INV-0014	2026-08-04	\N	sc_jds	11	active
msnz7hz4xhmou	2026-08-11	10	6997	3	JDs	INV-0015	2026-08-11	\N	sc_jds	11	active
msnz9398r4uny	2026-08-11	10	7203	3	JDs	INV-0016	2026-08-11	\N	sc_jds	11	active
mszgpsyajq5ga	2026-08-19	10	7161	3	JDs	INV-0017	2026-08-19	\N	sc_jds	11	active
mt0p3l4kghzwz	2026-08-19	10	0302	3	GMW Jewellery	INV-0018	2026-08-19	\N	sc_gmw	11	active
mt9ebmd71ktx0	2026-08-26	6.5	3380	6	Jewelcraft	\N	2026-08-26	PS-0002	sc_jewelcraft	6.5	active
mtgteryvlegen	2026-08-31	10	9999	3	GMW Jewellery	INV-0019	2026-08-31	\N	sc_gmw	11	active
mtgth1yx9ng1o	2026-08-31	10	9999	3	JDs	INV-0020	2026-08-31	\N	sc_jds	11	active
mtgthmxgmvmb0	2026-08-31	10	9999	3	JDs	INV-0021	2026-08-31	\N	sc_jds	11	active
mtw86c1eaoqyf	2026-09-14	10	8545	3	GMW Jewellery	INV-0022	2026-09-11	\N	sc_gmw	11	active
mu0nyf7p4c7wn	2026-09-14	10	8506	3	GMW Jewellery	INV-0023	2026-09-14	\N	sc_gmw	11	active
mu247i6p9dfm7	2026-09-15	10	6264	3	GMW Jewellery	INV-0024	2026-09-15	\N	sc_gmw	11	active
mu24bqneg3ryh	2026-09-15	10	4604	3	JDs	INV-0025	2026-09-15	\N	sc_jds	11	active
mu24h9xybzsk8	2026-09-15	0	4604	3	JDs	INV-0026	2026-09-15	\N	sc_jds	0	active
mu3icgjdy6ux2	2026-09-16	10	9157	3	GMW Jewellery	INV-0027	2026-09-16	\N	sc_gmw	11	active
mu3ihh2wis7sm	2026-09-16	7	2386	3	Van de Waters	INV-0028	2026-09-16	\N	sc_vandewater	7.7	active
mukk64qnjwd0d	2026-09-28	10	2293	3	GMW Jewellery	INV-0030	2026-09-28	\N	sc_gmw	11	active
mukkh64ujofgy	2026-09-28	10	7419	3	Van de Waters	INV-0031	2026-09-28	\N	sc_vandewater	11	active
muesxp8d7wxwm	2026-09-24	10	9999	3	JDs	INV-0029	2026-09-24	\N	sc_jds	11	active
muouncuuzphwi	2026-10-01	10	3600	3	GMW Jewellery	INV-0032	2026-10-01	\N	sc_gmw	11	active
muouom4vrz1sz	2026-10-01	0	6397	3	Van de Waters	INV-0033	2026-10-01	\N	sc_vandewater	11	void
muourtalt4u3l	2026-10-01	10	5559	3	JDs	INV-0034	2026-10-01	\N	sc_jds	11	active
muov5ufkjuk6o	2026-10-01	0	7973	3	Van de Waters	INV-0035	2026-10-01	\N	sc_vandewater	0	active
muukr9i6kcgiy	2026-10-05	10	1296	3	GMW Jewellery	INV-0036	2026-10-05	\N	sc_gmw	11	active
muumw7jgqyh3f	2026-10-05	10	3590	3	GMW Jewellery	INV-0037	2026-10-05	\N	sc_gmw	11	active
mv4m7zkilfg2f	2026-10-12	10	3793	3	GMW Jewellery	INV-0039	2026-10-12	\N	sc_gmw	11	active
mv4pnn6j4wwnc	2026-10-12	10	9999	3	GMW Jewellery	INV-0040	2026-10-12	\N	sc_gmw	11	active
mv5pbeesnd2hm	2026-10-12	0	9999	6	Jewelcraft	\N	2026-10-12	PS-0003	sc_jewelcraft	0	active
mv4lubqq9ftth	2026-10-14	10	9999	3	JDs	INV-0038	2026-10-12	\N	sc_jds	11	active
mva1vymyiftne	2026-10-15	10	1234	3	Van de Waters	INV-0041	2026-10-15	\N	sc_vandewater	11	active
mvegrysp9lxvp	2026-10-19	10	9999	3	JDs	INV-0042	2026-10-18	\N	sc_jds	11	active
mvir6xs97kilf	2026-10-21	10	0001	3	Van de Waters	INV-0043	2026-10-21	\N	sc_vandewater	11	active
mvrada1i1x2z7	2026-10-27	10	0002	3	GMW Jewellery	INV-0044	2026-10-27	\N	sc_gmw	11	active
mvsq9i2ausc1m	2026-10-28	10	0003	3	JDs	INV-0045	2026-10-28	\N	sc_jds	11	active
mvu102tdyrax7	2026-10-29	10	0004	3	JDs	INV-0046	2026-10-29	\N	sc_jds	11	active
mvye0vj5prnsf	2026-11-01	10	9999	3	GMW Jewellery	INV-0047	2026-11-01	\N	sc_gmw	11	active
mvyecjomwk6m7	2026-11-01	10	9999	3	JDs	INV-0048	2026-11-01	\N	sc_jds	11	active
mvyfmlstr4jh1	2026-11-02	0	9999	3	JDs	INV-0049	2026-11-01	\N	sc_jds	0	active
mvzvm8ta2reri	2026-11-02	10	0006	3	JDs	INV-0050	2026-11-02	\N	sc_jds	11	active
mvzvna3p5379b	2026-11-02	10	0007	3	JDs	INV-0051	2026-11-02	\N	sc_jds	11	active
mw2ljcchba17k	2026-11-04	10	0007	3	JDs	INV-0052	2026-11-04	\N	sc_jds	11	active
mw8fnizzljnb5	2026-11-09	10	9999	3	JDs	INV-0053	2026-11-08	\N	sc_jds	11	active
mwcq2nk0bmxa9	2026-11-11	10	0012	3	GMW Jewellery	INV-0054	2026-11-11	\N	sc_gmw	11	active
mwjrgxlz8q7fo	2026-11-16	10	0013	3	JDs	INV-0055	2026-11-16	\N	sc_jds	11	active
mwshhrvlc703h	2026-11-23	10	9999	3	GMW Jewellery	INV-0056	2026-11-22	\N	sc_gmw	11	active
mwsmlj5gvjtme	2026-11-23	10	9999	3	GMW Jewellery	INV-0057	2026-11-23	\N	sc_gmw	11	active
mwttlwp6mxj0f	2026-11-23	10	0010	3	GMW Jewellery	INV-0058	2026-11-23	\N	sc_gmw	11	active
mwu63ejz1u2wc	2026-11-24	10	0110	3	GMW Jewellery	INV-0059	2026-11-24	\N	sc_gmw	11	active
mwvicypa0aily	2026-11-25	10	9999	3	GMW Jewellery	INV-0060	2026-11-25	\N	sc_gmw	11	active
mwvkdq3gs7buo	2026-11-25	10	9999	3	Van de Waters	INV-0061	2026-11-25	\N	sc_vandewater	11	active
mwwrbo7wirepu	2026-11-25	10	0012	3	JDs	INV-0062	2026-11-25	\N	sc_jds	11	active
mwziu1shvfjl2	2026-11-28	10	9999	3	JDs	INV-0063	2026-11-27	\N	sc_jds	11	active
mx0xbxg1jcycz	2026-11-28	10	0130	3	GMW Jewellery	INV-0064	2026-11-28	\N	sc_gmw	11	active
mx5gdroy1g611	2026-12-02	10	9999	3	Van de Waters	INV-0065	2026-12-02	\N	sc_vandewater	11	active
mxaxba77icqjz	2026-12-05	10	9999	3	JDs	INV-0067	2026-12-05	\N	sc_jds	11	active
mxcr785o1ib23	2026-12-07	10	1245	3	JDs	INV-0068	2026-12-07	\N	sc_jds	11	active
mxe6iy173lsg6	2026-12-08	10	1235	3	JDs	INV-0069	2026-12-08	\N	sc_jds	11	active
mxfaux2a2l3zp	2026-12-08	10	1235	3	JDs	INV-0070	2026-12-08	\N	sc_jds	11	active
mxi52hiy15u6e	2026-12-10	10	1234	3	GMW Jewellery	INV-0071	2026-12-10	\N	sc_gmw	11	active
mxawquvnpatxm	2027-01-01	10	9999	3	JDs	INV-0066	2026-12-05	\N	sc_jds	11	active
\.


--
-- Data for Name: sub_customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sub_customers (id, retailer_id, name, display_order, address_line1, suburb, city, postcode, bill_to_line) FROM stdin;
sc_jewelcraft	6	Jewelcraft	1	\N	\N	\N	\N	\N
sc_jds	3	JDs	2	42 Western Hills Drive 	Kensington	Whangarei	0112	Nationwide Jewellers – JEW495
sc_vandewater	3	Van de Waters	3	86 Main Street	\N	Gore	9710	Nationwide Jewellers – VAN486
sc_gmw	3	GMW Jewellery	1	91 Weld Street	Redwoodtown	Blenheim	7201	Nationwide Jewellers – GMW433
sc_eversons	3	Eversons	5	\N	\N	\N	\N	Nationwide Jewellers – EVE326
sc_rocks_diamonds	3	Rocks & Diamonds	4	\N	\N	\N	\N	Nationwide Jewellers – ROC432
\.


--
-- Data for Name: tax_invoices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tax_invoices (id, invoice_number, shipping_run_id, issue_date, retailer_id, sub_customer_name, status, created, sub_customer_id, nj_statement_id, paid_date, paid_via_payment_id) FROM stdin;
a26cd551-ca62-424a-ab1b-be76654e6e44	INV-0001	mqon3qjdnytoo	2026-06-22	3	Van de Waters	active	2026-06-22	sc_vandewater	msdw5fe8z6kxj	2026-08-31	mti05y4x2rrg2
mqu2165imtctq	INV-0002	mqu215igg6t2h	2026-06-25	3	Van de Waters	active	2026-06-25	sc_vandewater	msdw5fe8z6kxj	2026-08-31	mti05y4x2rrg2
mrin425h5pyqy	INV-0003	mrin41vdi136h	2026-07-13	3	JDs	active	2026-07-13	sc_jds	msdw5fe8z6kxj	2026-08-31	mti05y4x2rrg2
mrlgnzrvspdio	INV-0004	mrlgnz36kkd0a	2026-07-15	3	Van de Waters	active	2026-07-15	sc_vandewater	msdw5fe8z6kxj	2026-08-31	mti05y4x2rrg2
mrsk4a79g01fs	INV-0005	mrsk49mw14vty	2026-07-20	3	Van de Waters	active	2026-07-20	sc_vandewater	msdw5fe8z6kxj	2026-08-31	mti05y4x2rrg2
mru46zlibgavt	INV-0006	mru46ydjwrqu6	2026-07-21	3	GMW Jewellery	active	2026-07-21	sc_gmw	msdw5fe8z6kxj	2026-08-31	mti05y4x2rrg2
mru4iisy3c4bb	INV-0007	mru4ihjy2f6jg	2026-07-21	3	GMW Jewellery	active	2026-07-21	sc_gmw	msdw5fe8z6kxj	2026-08-31	mti05y4x2rrg2
NULL	INV-0033	muouom4vrz1sz	2026-10-01	3	Van de Waters	void	2026-10-01	sc_vandewater	\N	\N	\N
ms43xj3bucgtt	INV-0009	ms43xhg3ewv3x	2026-07-28	3	JDs	active	2026-07-28	sc_jds	msdw5fe8z6kxj	2026-09-30	mundcftk2c6e5
ms440u3jnoiee	INV-0010	ms440t8qbid48	2026-07-28	3	GMW Jewellery	active	2026-07-28	sc_gmw	msdw5fe8z6kxj	2026-09-30	mundcftk2c6e5
mvyfmme4yrgcm	INV-0049	mvyfmlstr4jh1	2026-11-01	3	JDs	active	2026-11-01	sc_jds	mx41e4vn0fjvl	\N	\N
mvradakd26djo	INV-0044	mvrada1i1x2z7	2026-10-27	3	GMW Jewellery	active	2026-10-27	sc_gmw	mw03fxevcv91q	2026-11-30	mx412jcz4y9q6
mvsq9iiw08aah	INV-0045	mvsq9i2ausc1m	2026-10-28	3	JDs	active	2026-10-28	sc_jds	mw03fxevcv91q	2026-11-30	mx412jcz4y9q6
mv4ludesx71zj	INV-0038	mv4lubqq9ftth	2026-10-12	3	JDs	active	2026-10-12	sc_jds	mw03fxevcv91q	2026-11-30	mx412jcz4y9q6
mtgtet5a69c9j	INV-0019	mtgteryvlegen	2026-08-31	3	GMW Jewellery	active	2026-08-31	sc_gmw	mti04spxyv46u	2026-09-30	mundcftk2c6e5
mtgthn5ezyd1r	INV-0021	mtgthmxgmvmb0	2026-08-31	3	JDs	active	2026-08-31	sc_jds	mti04spxyv46u	2026-09-30	mundcftk2c6e5
mtgth2ugtn260	INV-0020	mtgth1yx9ng1o	2026-08-31	3	JDs	active	2026-08-31	sc_jds	mti04spxyv46u	2026-09-30	mundcftk2c6e5
mt0p3mgg9j2o7	INV-0018	mt0p3l4kghzwz	2026-08-19	3	GMW Jewellery	active	2026-08-19	sc_gmw	mti04spxyv46u	2026-09-30	mundcftk2c6e5
mszgpuk7ro0e2	INV-0017	mszgpsyajq5ga	2026-08-19	3	JDs	active	2026-08-19	sc_jds	mti04spxyv46u	2026-09-30	mundcftk2c6e5
msnz7j915djed	INV-0015	msnz7hz4xhmou	2026-08-11	3	JDs	active	2026-08-11	sc_jds	mti04spxyv46u	2026-09-30	mundcftk2c6e5
msnz94j6qindq	INV-0016	msnz9398r4uny	2026-08-11	3	JDs	active	2026-08-11	sc_jds	mti04spxyv46u	2026-09-30	mundcftk2c6e5
mse3xk0aqbhmq	INV-0014	mse3xizbb24y8	2026-08-04	3	JDs	active	2026-08-04	sc_jds	mti04spxyv46u	2026-09-30	mundcftk2c6e5
ms2iwre899es5	INV-0008	ms2iwr2vy22s8	2026-07-27	3	Van de Waters	active	2026-07-27	sc_vandewater	msdw5fe8z6kxj	2026-09-30	mundcftk2c6e5
ms9yq54n96o8z	INV-0013	ms9yq3xn4fp41	2026-07-06	3	GMW Jewellery	active	2026-07-31	sc_gmw	msdw5fe8z6kxj	2026-09-30	mundcftk2c6e5
mvye0xpfw3lzw	INV-0047	mvye0vj5prnsf	2026-11-01	3	GMW Jewellery	active	2026-11-01	sc_gmw	mx41e4vn0fjvl	\N	\N
ms6wdjalene6w	INV-0012	ms6wdi25x08yt	2026-07-30	3	Van de Waters	active	2026-07-30	sc_vandewater	msdw5fe8z6kxj	2026-09-30	mundcftk2c6e5
ms5ip3arq84ok	INV-0011	ms5ip22sfb0sm	2026-07-29	3	GMW Jewellery	active	2026-07-29	sc_gmw	msdw5fe8z6kxj	2026-09-30	mundcftk2c6e5
mvegrz8zaxu2p	INV-0042	mvegrysp9lxvp	2026-10-18	3	JDs	active	2026-10-18	sc_jds	mw03fxevcv91q	2026-11-30	mx412jcz4y9q6
mva1vznprt8lg	INV-0041	mva1vymyiftne	2026-10-15	3	Van de Waters	active	2026-10-15	sc_vandewater	mw03fxevcv91q	2026-11-30	mx412jcz4y9q6
mvir6yanvb462	INV-0043	mvir6xs97kilf	2026-10-21	3	Van de Waters	active	2026-10-21	sc_vandewater	mw03fxevcv91q	2026-11-30	mx412jcz4y9q6
mukkh78v5biqv	INV-0031	mukkh64ujofgy	2026-09-28	3	Van de Waters	active	2026-09-28	sc_vandewater	munde8kn6o2sp	2026-10-30	mw03f9anuqsmb
mukk65fpsc8r8	INV-0030	mukk64qnjwd0d	2026-09-28	3	GMW Jewellery	active	2026-09-28	sc_gmw	munde8kn6o2sp	2026-10-30	mw03f9anuqsmb
muesxqqvd5l70	INV-0029	muesxp8d7wxwm	2026-09-24	3	JDs	active	2026-09-24	sc_jds	munde8kn6o2sp	2026-10-30	mw03f9anuqsmb
mu3iciafajln4	INV-0027	mu3icgjdy6ux2	2026-09-16	3	GMW Jewellery	active	2026-09-16	sc_gmw	munde8kn6o2sp	2026-10-30	mw03f9anuqsmb
mu3ihhzz63tt7	INV-0028	mu3ihh2wis7sm	2026-09-16	3	Van de Waters	active	2026-09-16	sc_vandewater	munde8kn6o2sp	2026-10-30	mw03f9anuqsmb
mu247jheuniwx	INV-0024	mu247i6p9dfm7	2026-09-15	3	GMW Jewellery	active	2026-09-15	sc_gmw	munde8kn6o2sp	2026-10-30	mw03f9anuqsmb
mu24brl610jlt	INV-0025	mu24bqneg3ryh	2026-09-15	3	JDs	active	2026-09-15	sc_jds	munde8kn6o2sp	2026-10-30	mw03f9anuqsmb
mu24hadx3jfml	INV-0026	mu24h9xybzsk8	2026-09-15	3	JDs	active	2026-09-15	sc_jds	munde8kn6o2sp	2026-10-30	mw03f9anuqsmb
mu0nygpt3xq7q	INV-0023	mu0nyf7p4c7wn	2026-09-14	3	GMW Jewellery	active	2026-09-14	sc_gmw	munde8kn6o2sp	2026-10-30	mw03f9anuqsmb
muoundck1f863	INV-0032	muouncuuzphwi	2026-10-01	3	GMW Jewellery	active	2026-10-01	sc_gmw	mw03fxevcv91q	2026-11-30	mx412jcz4y9q6
muourtp78mr27	INV-0034	muourtalt4u3l	2026-10-01	3	JDs	active	2026-10-01	sc_jds	mw03fxevcv91q	2026-11-30	mx412jcz4y9q6
muumw7ys3lt7i	INV-0037	muumw7jgqyh3f	2026-10-05	3	GMW Jewellery	active	2026-10-05	sc_gmw	mw03fxevcv91q	2026-11-30	mx412jcz4y9q6
muukrbcat7yn8	INV-0036	muukr9i6kcgiy	2026-10-05	3	GMW Jewellery	active	2026-10-05	sc_gmw	mw03fxevcv91q	2026-11-30	mx412jcz4y9q6
mv4pnop9p69jw	INV-0040	mv4pnn6j4wwnc	2026-10-12	3	GMW Jewellery	active	2026-10-12	sc_gmw	mw03fxevcv91q	2026-11-30	mx412jcz4y9q6
mvyeckr0x71pw	INV-0048	mvyecjomwk6m7	2026-11-01	3	JDs	active	2026-11-01	sc_jds	mx41e4vn0fjvl	\N	\N
mvzvnakxan6rw	INV-0051	mvzvna3p5379b	2026-11-02	3	JDs	active	2026-11-02	sc_jds	mx41e4vn0fjvl	\N	\N
mvzvm9kn8x1fw	INV-0050	mvzvm8ta2reri	2026-11-02	3	JDs	active	2026-11-02	sc_jds	mx41e4vn0fjvl	\N	\N
mtw86cgreaz13	INV-0022	mtw86c1eaoqyf	2026-09-11	3	GMW Jewellery	active	2026-09-11	sc_gmw	munde8kn6o2sp	2026-10-30	mw03f9anuqsmb
muov5uyr5rxyt	INV-0035	muov5ufkjuk6o	2026-10-01	3	Van de Waters	active	2026-10-01	sc_vandewater	mw03fxevcv91q	2026-11-30	mx412jcz4y9q6
mwwrbox1b54nb	INV-0062	mwwrbo7wirepu	2026-11-25	3	JDs	active	2026-11-25	sc_jds	mx41e4vn0fjvl	\N	\N
mwvkdqigl9kfn	INV-0061	mwvkdq3gs7buo	2026-11-25	3	Van de Waters	active	2026-11-25	sc_vandewater	mx41e4vn0fjvl	\N	\N
mwu63f0l6smk8	INV-0059	mwu63ejz1u2wc	2026-11-24	3	GMW Jewellery	active	2026-11-24	sc_gmw	mx41e4vn0fjvl	\N	\N
mwttlxfp2k1bc	INV-0058	mwttlwp6mxj0f	2026-11-23	3	GMW Jewellery	active	2026-11-23	sc_gmw	mx41e4vn0fjvl	\N	\N
mwsmljmqgmoaw	INV-0057	mwsmlj5gvjtme	2026-11-23	3	GMW Jewellery	active	2026-11-23	sc_gmw	mx41e4vn0fjvl	\N	\N
mwshhsbyxuyfb	INV-0056	mwshhrvlc703h	2026-11-22	3	GMW Jewellery	active	2026-11-22	sc_gmw	mx41e4vn0fjvl	\N	\N
mwjrgz1taz2f8	INV-0055	mwjrgxlz8q7fo	2026-11-16	3	JDs	active	2026-11-16	sc_jds	mx41e4vn0fjvl	\N	\N
mwcq2nzrs134k	INV-0054	mwcq2nk0bmxa9	2026-11-11	3	GMW Jewellery	active	2026-11-11	sc_gmw	mx41e4vn0fjvl	\N	\N
mw8fnkqzemrfc	INV-0053	mw8fnizzljnb5	2026-11-08	3	JDs	active	2026-11-08	sc_jds	mx41e4vn0fjvl	\N	\N
mw2ljcsm5budd	INV-0052	mw2ljcchba17k	2026-11-04	3	JDs	active	2026-11-04	sc_jds	mx41e4vn0fjvl	\N	\N
mx5gdsdu9200k	INV-0065	mx5gdroy1g611	2026-12-02	3	Van de Waters	active	2026-12-02	sc_vandewater	\N	\N	\N
mv4m81k472820	INV-0039	mv4m7zkilfg2f	2026-10-12	3	GMW Jewellery	active	2026-10-12	sc_gmw	mw03fxevcv91q	2026-11-30	mx412jcz4y9q6
mvu103gootnv2	INV-0046	mvu102tdyrax7	2026-10-29	3	JDs	active	2026-10-29	sc_jds	mw03fxevcv91q	2026-11-30	mx412jcz4y9q6
mxaxbb5sdp11a	INV-0067	mxaxba77icqjz	2026-12-05	3	JDs	active	2026-12-05	sc_jds	\N	\N	\N
mxcr78zjxoii3	INV-0068	mxcr785o1ib23	2026-12-07	3	JDs	active	2026-12-07	sc_jds	\N	\N	\N
mxe6iyrza6ex2	INV-0069	mxe6iy173lsg6	2026-12-08	3	JDs	active	2026-12-08	sc_jds	\N	\N	\N
mxfauxsc3qmsz	INV-0070	mxfaux2a2l3zp	2026-12-08	3	JDs	active	2026-12-08	sc_jds	\N	\N	\N
mxi52i1hjshn6	INV-0071	mxi52hiy15u6e	2026-12-10	3	GMW Jewellery	active	2026-12-10	sc_gmw	\N	\N	\N
mxawqw5jkpe50	INV-0066	mxawquvnpatxm	2026-12-05	3	JDs	active	2026-12-05	sc_jds	\N	\N	\N
mx0xbycd1zm86	INV-0064	mx0xbxg1jcycz	2026-11-28	3	GMW Jewellery	active	2026-11-28	sc_gmw	mx41e4vn0fjvl	\N	\N
mwziu2zt884ea	INV-0063	mwziu1shvfjl2	2026-11-27	3	JDs	active	2026-11-27	sc_jds	mx41e4vn0fjvl	\N	\N
mwviczf4jyp60	INV-0060	mwvicypa0aily	2026-11-25	3	GMW Jewellery	active	2026-11-25	sc_gmw	mx41e4vn0fjvl	\N	\N
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, name, slug, colour, gst_registered, gst_rate, income_tax_rate, active) FROM stdin;
1	Gabby	gabby	#5C7A6B	t	15.00	33.00	t
2	Paula	paula	#6E4B5E	f	0.00	17.50	t
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.schema_migrations (version, inserted_at) FROM stdin;
20211116024918	2026-04-17 02:08:30
20211116045059	2026-04-17 02:08:31
20211116050929	2026-04-17 02:08:31
20211116051442	2026-04-17 02:08:32
20211116212300	2026-04-17 02:08:33
20211116213355	2026-04-17 02:08:33
20211116213934	2026-04-17 02:08:34
20211116214523	2026-04-17 02:08:35
20211122062447	2026-04-17 02:08:36
20211124070109	2026-04-17 02:08:36
20211202204204	2026-04-17 02:08:37
20211202204605	2026-04-17 02:08:38
20211210212804	2026-04-17 02:08:40
20211228014915	2026-04-17 02:08:41
20220107221237	2026-04-17 02:08:41
20220228202821	2026-04-17 02:08:42
20220312004840	2026-04-17 02:08:43
20220603231003	2026-04-17 02:08:44
20220603232444	2026-04-17 02:08:44
20220615214548	2026-04-17 02:08:45
20220712093339	2026-04-17 02:08:46
20220908172859	2026-04-17 02:08:47
20220916233421	2026-04-17 02:08:47
20230119133233	2026-04-17 02:08:48
20230128025114	2026-04-17 02:08:49
20230128025212	2026-04-17 02:08:49
20230227211149	2026-04-17 02:08:50
20230228184745	2026-04-17 02:08:51
20230308225145	2026-04-17 02:08:51
20230328144023	2026-04-17 02:08:52
20231018144023	2026-04-17 02:08:53
20231204144023	2026-04-17 02:08:54
20231204144024	2026-04-17 02:08:55
20231204144025	2026-04-17 02:08:55
20240108234812	2026-04-17 02:08:56
20240109165339	2026-04-17 02:08:57
20240227174441	2026-04-17 02:08:58
20240311171622	2026-04-17 02:08:59
20240321100241	2026-04-17 02:09:00
20240401105812	2026-04-17 02:09:02
20240418121054	2026-04-17 02:09:03
20240523004032	2026-04-17 02:09:06
20240618124746	2026-04-17 02:09:06
20240801235015	2026-04-17 02:09:07
20240805133720	2026-04-17 02:09:08
20240827160934	2026-04-17 02:09:08
20240919163303	2026-04-17 02:09:09
20240919163305	2026-04-17 02:09:10
20241019105805	2026-04-17 02:09:10
20241030150047	2026-04-17 02:09:13
20241108114728	2026-04-17 02:09:14
20241121104152	2026-04-17 02:09:15
20241130184212	2026-04-17 02:09:15
20241220035512	2026-04-17 02:09:16
20241220123912	2026-04-17 02:09:17
20241224161212	2026-04-17 02:09:17
20250107150512	2026-04-17 02:09:18
20250110162412	2026-04-17 02:09:19
20250123174212	2026-04-17 02:09:19
20250128220012	2026-04-17 02:09:20
20250506224012	2026-04-17 02:09:21
20250523164012	2026-04-17 02:09:21
20250714121412	2026-04-17 02:09:22
20250905041441	2026-04-17 02:09:23
20251103001201	2026-04-17 02:09:23
20251120212548	2026-04-17 02:09:24
20251120215549	2026-04-17 02:09:25
20260218120000	2026-04-17 02:09:26
20260326120000	2026-04-17 02:09:26
20260514120000	2026-07-01 04:02:52
20260527120000	2026-07-01 04:02:53
20260528120000	2026-07-01 04:02:54
20260603120000	2026-07-01 04:02:55
20260605120000	2026-07-01 04:02:56
20260606110000	2026-07-01 04:02:57
20260616120000	2026-07-01 04:02:59
20260624120000	2026-07-01 04:03:00
20260626120000	2026-07-21 03:06:16
20260706120000	2026-07-21 03:06:17
20260707120000	2026-07-21 03:06:21
20260709120000	2026-07-21 03:06:22
20260714120000	2026-09-11 00:33:04
\.


--
-- Data for Name: subscription; Type: TABLE DATA; Schema: realtime; Owner: supabase_realtime_admin
--

COPY realtime.subscription (id, subscription_id, entity, filters, claims, created_at, action_filter, selected_columns) FROM stdin;
\.


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets (id, name, owner, created_at, updated_at, public, avif_autodetection, file_size_limit, allowed_mime_types, owner_id, type, versioning_status) FROM stdin;
\.


--
-- Data for Name: buckets_analytics; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets_analytics (name, type, format, created_at, updated_at, id, deleted_at) FROM stdin;
\.


--
-- Data for Name: buckets_vectors; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets_vectors (id, type, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.migrations (id, name, hash, executed_at) FROM stdin;
0	create-migrations-table	e18db593bcde2aca2a408c4d1100f6abba2195df	2026-04-16 13:33:04.983515
1	initialmigration	6ab16121fbaa08bbd11b712d05f358f9b555d777	2026-04-16 13:33:05.019141
2	storage-schema	f6a1fa2c93cbcd16d4e487b362e45fca157a8dbd	2026-04-16 13:33:05.027573
3	pathtoken-column	2cb1b0004b817b29d5b0a971af16bafeede4b70d	2026-04-16 13:33:05.053209
4	add-migrations-rls	427c5b63fe1c5937495d9c635c263ee7a5905058	2026-04-16 13:33:05.066693
5	add-size-functions	79e081a1455b63666c1294a440f8ad4b1e6a7f84	2026-04-16 13:33:05.073519
6	change-column-name-in-get-size	ded78e2f1b5d7e616117897e6443a925965b30d2	2026-04-16 13:33:05.081464
7	add-rls-to-buckets	e7e7f86adbc51049f341dfe8d30256c1abca17aa	2026-04-16 13:33:05.089376
8	add-public-to-buckets	fd670db39ed65f9d08b01db09d6202503ca2bab3	2026-04-16 13:33:05.09636
9	fix-search-function	af597a1b590c70519b464a4ab3be54490712796b	2026-04-16 13:33:05.103682
10	search-files-search-function	b595f05e92f7e91211af1bbfe9c6a13bb3391e16	2026-04-16 13:33:05.110307
11	add-trigger-to-auto-update-updated_at-column	7425bdb14366d1739fa8a18c83100636d74dcaa2	2026-04-16 13:33:05.117348
12	add-automatic-avif-detection-flag	8e92e1266eb29518b6a4c5313ab8f29dd0d08df9	2026-04-16 13:33:05.124335
13	add-bucket-custom-limits	cce962054138135cd9a8c4bcd531598684b25e7d	2026-04-16 13:33:05.130919
14	use-bytes-for-max-size	941c41b346f9802b411f06f30e972ad4744dad27	2026-04-16 13:33:05.138462
15	add-can-insert-object-function	934146bc38ead475f4ef4b555c524ee5d66799e5	2026-04-16 13:33:05.165272
16	add-version	76debf38d3fd07dcfc747ca49096457d95b1221b	2026-04-16 13:33:05.172688
17	drop-owner-foreign-key	f1cbb288f1b7a4c1eb8c38504b80ae2a0153d101	2026-04-16 13:33:05.17969
18	add_owner_id_column_deprecate_owner	e7a511b379110b08e2f214be852c35414749fe66	2026-04-16 13:33:05.186671
19	alter-default-value-objects-id	02e5e22a78626187e00d173dc45f58fa66a4f043	2026-04-16 13:33:05.195591
20	list-objects-with-delimiter	cd694ae708e51ba82bf012bba00caf4f3b6393b7	2026-04-16 13:33:05.202563
21	s3-multipart-uploads	8c804d4a566c40cd1e4cc5b3725a664a9303657f	2026-04-16 13:33:05.210953
22	s3-multipart-uploads-big-ints	9737dc258d2397953c9953d9b86920b8be0cdb73	2026-04-16 13:33:05.227901
23	optimize-search-function	9d7e604cddc4b56a5422dc68c9313f4a1b6f132c	2026-04-16 13:33:05.240072
24	operation-function	8312e37c2bf9e76bbe841aa5fda889206d2bf8aa	2026-04-16 13:33:05.247087
25	custom-metadata	d974c6057c3db1c1f847afa0e291e6165693b990	2026-04-16 13:33:05.253974
26	objects-prefixes	215cabcb7f78121892a5a2037a09fedf9a1ae322	2026-04-16 13:33:05.261016
27	search-v2	859ba38092ac96eb3964d83bf53ccc0b141663a6	2026-04-16 13:33:05.267469
28	object-bucket-name-sorting	c73a2b5b5d4041e39705814fd3a1b95502d38ce4	2026-04-16 13:33:05.27405
29	create-prefixes	ad2c1207f76703d11a9f9007f821620017a66c21	2026-04-16 13:33:05.280596
30	update-object-levels	2be814ff05c8252fdfdc7cfb4b7f5c7e17f0bed6	2026-04-16 13:33:05.287441
31	objects-level-index	b40367c14c3440ec75f19bbce2d71e914ddd3da0	2026-04-16 13:33:05.293845
32	backward-compatible-index-on-objects	e0c37182b0f7aee3efd823298fb3c76f1042c0f7	2026-04-16 13:33:05.301011
33	backward-compatible-index-on-prefixes	b480e99ed951e0900f033ec4eb34b5bdcb4e3d49	2026-04-16 13:33:05.307336
34	optimize-search-function-v1	ca80a3dc7bfef894df17108785ce29a7fc8ee456	2026-04-16 13:33:05.313366
35	add-insert-trigger-prefixes	458fe0ffd07ec53f5e3ce9df51bfdf4861929ccc	2026-04-16 13:33:05.319953
36	optimise-existing-functions	6ae5fca6af5c55abe95369cd4f93985d1814ca8f	2026-04-16 13:33:05.326208
37	add-bucket-name-length-trigger	3944135b4e3e8b22d6d4cbb568fe3b0b51df15c1	2026-04-16 13:33:05.332377
38	iceberg-catalog-flag-on-buckets	02716b81ceec9705aed84aa1501657095b32e5c5	2026-04-16 13:33:05.340643
39	add-search-v2-sort-support	6706c5f2928846abee18461279799ad12b279b78	2026-04-16 13:33:05.354143
40	fix-prefix-race-conditions-optimized	7ad69982ae2d372b21f48fc4829ae9752c518f6b	2026-04-16 13:33:05.359987
41	add-object-level-update-trigger	07fcf1a22165849b7a029deed059ffcde08d1ae0	2026-04-16 13:33:05.365887
42	rollback-prefix-triggers	771479077764adc09e2ea2043eb627503c034cd4	2026-04-16 13:33:05.372695
43	fix-object-level	84b35d6caca9d937478ad8a797491f38b8c2979f	2026-04-16 13:33:05.379
44	vector-bucket-type	99c20c0ffd52bb1ff1f32fb992f3b351e3ef8fb3	2026-04-16 13:33:05.385139
45	vector-buckets	049e27196d77a7cb76497a85afae669d8b230953	2026-04-16 13:33:05.392471
46	buckets-objects-grants	fedeb96d60fefd8e02ab3ded9fbde05632f84aed	2026-04-16 13:33:05.404774
47	iceberg-table-metadata	649df56855c24d8b36dd4cc1aeb8251aa9ad42c2	2026-04-16 13:33:05.412285
48	iceberg-catalog-ids	e0e8b460c609b9999ccd0df9ad14294613eed939	2026-04-16 13:33:05.419395
49	buckets-objects-grants-postgres	072b1195d0d5a2f888af6b2302a1938dd94b8b3d	2026-04-16 13:33:05.437832
50	search-v2-optimised	6323ac4f850aa14e7387eb32102869578b5bd478	2026-04-16 13:33:05.445006
51	index-backward-compatible-search	2ee395d433f76e38bcd3856debaf6e0e5b674011	2026-04-16 13:33:05.547233
52	drop-not-used-indexes-and-functions	5cc44c8696749ac11dd0dc37f2a3802075f3a171	2026-04-16 13:33:05.549628
53	drop-index-lower-name	d0cb18777d9e2a98ebe0bc5cc7a42e57ebe41854	2026-04-16 13:33:05.562693
54	drop-index-object-level	6289e048b1472da17c31a7eba1ded625a6457e67	2026-04-16 13:33:05.566672
55	prevent-direct-deletes	262a4798d5e0f2e7c8970232e03ce8be695d5819	2026-04-16 13:33:05.569189
57	s3-multipart-uploads-metadata	f127886e00d1b374fadbc7c6b31e09336aad5287	2026-04-16 13:33:05.584618
58	operation-ergonomics	00ca5d483b3fe0d522133d9002ccc5df98365120	2026-04-16 13:33:05.591789
56	fix-optimized-search-function	b823ed1e418101032fa01374edc9a436e54e3ed4	2026-04-16 13:33:05.576784
59	drop-unused-functions	38456f13e39691c2bbb4b5151d0d1cdbabd4a8c4	2026-04-29 01:58:06.641415
60	optimize-existing-functions-again	db35e1c91a9201e59f4fef8d972c2f277d68b157	2026-05-05 04:47:43.17795
61	mark-filename-immutable	fe0096517ae9d60aaec1d110172ba9036dc66bb7	2026-09-11 00:33:08.565088
62	object-versioning-core	0b855f00ff3be0bfca91efee02a9858912491a9a	2026-09-11 00:33:08.575359
63	fix-search-name-relative-to-prefix	c7485e417624f795ce8bb2da21927f48e088904d	2026-09-11 00:33:08.588091
64	fix-search-by-timestamp-sqli	0af424ecd388a39bb1645184b222185a12149675	2026-09-11 00:33:08.592915
65	objects-key-version-index	603c1c55658e982d35839001e2c2b59a50703904	2026-09-11 00:33:08.613393
66	objects-current-version-index	191466c93aa2c46a00e36505577c5fcab8d7cb4b	2026-09-11 00:33:09.580272
67	objects-null-version-index	15bfe8c35b66642b6c78ba60060fa8793bd2207a	2026-09-11 00:33:09.585361
\.


--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.objects (id, bucket_id, name, owner, created_at, updated_at, last_accessed_at, metadata, version, owner_id, user_metadata, archived_at, is_delete_marker, is_versioned) FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.s3_multipart_uploads (id, in_progress_size, upload_signature, bucket_id, key, version, owner_id, created_at, user_metadata, metadata) FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.s3_multipart_uploads_parts (id, upload_id, size, part_number, bucket_id, key, etag, owner_id, version, created_at) FROM stdin;
\.


--
-- Data for Name: vector_indexes; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.vector_indexes (id, name, bucket_id, data_type, dimension, distance_metric, metadata_configuration, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: secrets; Type: TABLE DATA; Schema: vault; Owner: supabase_admin
--

COPY vault.secrets (id, name, description, secret, key_id, nonce, created_at, updated_at) FROM stdin;
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: supabase_auth_admin
--

SELECT pg_catalog.setval('auth.refresh_tokens_id_seq', 452, true);


--
-- Name: billing_statuses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.billing_statuses_id_seq', 4, true);


--
-- Name: job_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.job_types_id_seq', 11, true);


--
-- Name: retailers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.retailers_id_seq', 6, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 2, true);


--
-- Name: subscription_id_seq; Type: SEQUENCE SET; Schema: realtime; Owner: supabase_realtime_admin
--

SELECT pg_catalog.setval('realtime.subscription_id_seq', 1, false);


--
-- Name: mfa_amr_claims amr_id_pk; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT amr_id_pk PRIMARY KEY (id);


--
-- Name: audit_log_entries audit_log_entries_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.audit_log_entries
    ADD CONSTRAINT audit_log_entries_pkey PRIMARY KEY (id);


--
-- Name: custom_oauth_providers custom_oauth_providers_identifier_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_identifier_key UNIQUE (identifier);


--
-- Name: custom_oauth_providers custom_oauth_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_pkey PRIMARY KEY (id);


--
-- Name: flow_state flow_state_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.flow_state
    ADD CONSTRAINT flow_state_pkey PRIMARY KEY (id);


--
-- Name: identities identities_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_pkey PRIMARY KEY (id);


--
-- Name: identities identities_provider_id_provider_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_provider_id_provider_unique UNIQUE (provider_id, provider);


--
-- Name: instances instances_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.instances
    ADD CONSTRAINT instances_pkey PRIMARY KEY (id);


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_authentication_method_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_authentication_method_pkey UNIQUE (session_id, authentication_method);


--
-- Name: mfa_challenges mfa_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_pkey PRIMARY KEY (id);


--
-- Name: mfa_factors mfa_factors_last_challenged_at_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_last_challenged_at_key UNIQUE (last_challenged_at);


--
-- Name: mfa_factors mfa_factors_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_pkey PRIMARY KEY (id);


--
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_mfa_factor_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_mfa_factor_id_key UNIQUE (mfa_factor_id);


--
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_pkey PRIMARY KEY (id);


--
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_user_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_user_id_key UNIQUE (user_id);


--
-- Name: mfa_recovery_codes mfa_recovery_codes_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_recovery_codes
    ADD CONSTRAINT mfa_recovery_codes_pkey PRIMARY KEY (id);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_code_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_code_key UNIQUE (authorization_code);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_id_key UNIQUE (authorization_id);


--
-- Name: oauth_authorizations oauth_authorizations_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_pkey PRIMARY KEY (id);


--
-- Name: oauth_client_states oauth_client_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_client_states
    ADD CONSTRAINT oauth_client_states_pkey PRIMARY KEY (id);


--
-- Name: oauth_clients oauth_clients_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_clients
    ADD CONSTRAINT oauth_clients_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_user_client_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_client_unique UNIQUE (user_id, client_id);


--
-- Name: one_time_tokens one_time_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_token_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_token_unique UNIQUE (token);


--
-- Name: saml_providers saml_providers_entity_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_entity_id_key UNIQUE (entity_id);


--
-- Name: saml_providers saml_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_pkey PRIMARY KEY (id);


--
-- Name: saml_relay_states saml_relay_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: scim_tokens scim_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.scim_tokens
    ADD CONSTRAINT scim_tokens_pkey PRIMARY KEY (id);


--
-- Name: scim_users scim_users_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.scim_users
    ADD CONSTRAINT scim_users_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: sso_domains sso_domains_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_pkey PRIMARY KEY (id);


--
-- Name: sso_providers sso_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_providers
    ADD CONSTRAINT sso_providers_pkey PRIMARY KEY (id);


--
-- Name: users users_phone_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_phone_key UNIQUE (phone);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: webauthn_challenges webauthn_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_pkey PRIMARY KEY (id);


--
-- Name: webauthn_credentials webauthn_credentials_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_pkey PRIMARY KEY (id);


--
-- Name: billing_runs billing_runs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.billing_runs
    ADD CONSTRAINT billing_runs_pkey PRIMARY KEY (id);


--
-- Name: billing_statuses billing_statuses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.billing_statuses
    ADD CONSTRAINT billing_statuses_pkey PRIMARY KEY (id);


--
-- Name: items items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.items
    ADD CONSTRAINT items_pkey PRIMARY KEY (name);


--
-- Name: job_types job_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_types
    ADD CONSTRAINT job_types_pkey PRIMARY KEY (id);


--
-- Name: nj_credit_notes nj_credit_notes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nj_credit_notes
    ADD CONSTRAINT nj_credit_notes_pkey PRIMARY KEY (id);


--
-- Name: nj_payments nj_payments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nj_payments
    ADD CONSTRAINT nj_payments_pkey PRIMARY KEY (id);


--
-- Name: nj_statement_lines nj_statement_lines_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nj_statement_lines
    ADD CONSTRAINT nj_statement_lines_pkey PRIMARY KEY (id);


--
-- Name: nj_statements nj_statements_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nj_statements
    ADD CONSTRAINT nj_statements_pkey PRIMARY KEY (id);


--
-- Name: packet_items packet_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.packet_items
    ADD CONSTRAINT packet_items_pkey PRIMARY KEY (id);


--
-- Name: packets packets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.packets
    ADD CONSTRAINT packets_pkey PRIMARY KEY (id);


--
-- Name: profiles profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_pkey PRIMARY KEY (id);


--
-- Name: id_reports reports_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.id_reports
    ADD CONSTRAINT reports_pkey PRIMARY KEY (id);


--
-- Name: id_reports reports_report_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.id_reports
    ADD CONSTRAINT reports_report_number_key UNIQUE (report_number);


--
-- Name: retailer_job_type_costs retailer_job_type_costs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.retailer_job_type_costs
    ADD CONSTRAINT retailer_job_type_costs_pkey PRIMARY KEY (retailer_id, job_type_id);


--
-- Name: retailers retailers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.retailers
    ADD CONSTRAINT retailers_pkey PRIMARY KEY (id);


--
-- Name: shipping_runs shipping_runs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shipping_runs
    ADD CONSTRAINT shipping_runs_pkey PRIMARY KEY (id);


--
-- Name: sub_customers sub_customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sub_customers
    ADD CONSTRAINT sub_customers_pkey PRIMARY KEY (id);


--
-- Name: tax_invoices tax_invoices_invoice_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_invoices
    ADD CONSTRAINT tax_invoices_invoice_number_key UNIQUE (invoice_number);


--
-- Name: tax_invoices tax_invoices_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_invoices
    ADD CONSTRAINT tax_invoices_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_slug_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_slug_key UNIQUE (slug);


--
-- Name: messages messages_payload_exclusive; Type: CHECK CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.messages
    ADD CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL))) NOT VALID;


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: subscription pk_subscription; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.subscription
    ADD CONSTRAINT pk_subscription PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: buckets_analytics buckets_analytics_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets_analytics
    ADD CONSTRAINT buckets_analytics_pkey PRIMARY KEY (id);


--
-- Name: buckets buckets_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets
    ADD CONSTRAINT buckets_pkey PRIMARY KEY (id);


--
-- Name: buckets_vectors buckets_vectors_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets_vectors
    ADD CONSTRAINT buckets_vectors_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_name_key; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_name_key UNIQUE (name);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: objects objects_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT objects_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_pkey PRIMARY KEY (id);


--
-- Name: vector_indexes vector_indexes_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_pkey PRIMARY KEY (id);


--
-- Name: audit_logs_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX audit_logs_instance_id_idx ON auth.audit_log_entries USING btree (instance_id);


--
-- Name: confirmation_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX confirmation_token_idx ON auth.users USING btree (confirmation_token) WHERE ((confirmation_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: custom_oauth_providers_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_created_at_idx ON auth.custom_oauth_providers USING btree (created_at);


--
-- Name: custom_oauth_providers_enabled_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_enabled_idx ON auth.custom_oauth_providers USING btree (enabled);


--
-- Name: custom_oauth_providers_identifier_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_identifier_idx ON auth.custom_oauth_providers USING btree (identifier);


--
-- Name: custom_oauth_providers_provider_type_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_provider_type_idx ON auth.custom_oauth_providers USING btree (provider_type);


--
-- Name: email_change_token_current_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_current_idx ON auth.users USING btree (email_change_token_current) WHERE ((email_change_token_current)::text !~ '^[0-9 ]*$'::text);


--
-- Name: email_change_token_new_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_new_idx ON auth.users USING btree (email_change_token_new) WHERE ((email_change_token_new)::text !~ '^[0-9 ]*$'::text);


--
-- Name: factor_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX factor_id_created_at_idx ON auth.mfa_factors USING btree (user_id, created_at);


--
-- Name: flow_state_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX flow_state_created_at_idx ON auth.flow_state USING btree (created_at DESC);


--
-- Name: identities_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_email_idx ON auth.identities USING btree (email text_pattern_ops);


--
-- Name: INDEX identities_email_idx; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.identities_email_idx IS 'Auth: Ensures indexed queries on the email column';


--
-- Name: identities_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_user_id_idx ON auth.identities USING btree (user_id);


--
-- Name: idx_auth_code; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_auth_code ON auth.flow_state USING btree (auth_code);


--
-- Name: idx_oauth_client_states_created_at; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_oauth_client_states_created_at ON auth.oauth_client_states USING btree (created_at);


--
-- Name: idx_user_id_auth_method; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_user_id_auth_method ON auth.flow_state USING btree (user_id, authentication_method);


--
-- Name: idx_users_created_at_desc; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_created_at_desc ON auth.users USING btree (created_at DESC);


--
-- Name: idx_users_email; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_email ON auth.users USING btree (email);


--
-- Name: idx_users_last_sign_in_at_desc; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_last_sign_in_at_desc ON auth.users USING btree (last_sign_in_at DESC);


--
-- Name: idx_users_name; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_name ON auth.users USING btree (((raw_user_meta_data ->> 'name'::text))) WHERE ((raw_user_meta_data ->> 'name'::text) IS NOT NULL);


--
-- Name: mfa_challenge_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_challenge_created_at_idx ON auth.mfa_challenges USING btree (created_at DESC);


--
-- Name: mfa_factors_user_friendly_name_unique; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX mfa_factors_user_friendly_name_unique ON auth.mfa_factors USING btree (friendly_name, user_id) WHERE (TRIM(BOTH FROM friendly_name) <> ''::text);


--
-- Name: mfa_factors_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_factors_user_id_idx ON auth.mfa_factors USING btree (user_id);


--
-- Name: mfa_recovery_codes_set_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_recovery_codes_set_id_idx ON auth.mfa_recovery_codes USING btree (mfa_recovery_code_set_id);


--
-- Name: oauth_auth_pending_exp_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_auth_pending_exp_idx ON auth.oauth_authorizations USING btree (expires_at) WHERE (status = 'pending'::auth.oauth_authorization_status);


--
-- Name: oauth_clients_deleted_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_clients_deleted_at_idx ON auth.oauth_clients USING btree (deleted_at);


--
-- Name: oauth_consents_active_client_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_active_client_idx ON auth.oauth_consents USING btree (client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_active_user_client_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_active_user_client_idx ON auth.oauth_consents USING btree (user_id, client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_user_order_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_user_order_idx ON auth.oauth_consents USING btree (user_id, granted_at DESC);


--
-- Name: one_time_tokens_link_token_hash_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_link_token_hash_hash_idx ON auth.one_time_tokens USING hash (link_token_hash);


--
-- Name: one_time_tokens_relates_to_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_relates_to_hash_idx ON auth.one_time_tokens USING hash (relates_to);


--
-- Name: one_time_tokens_token_hash_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_token_hash_hash_idx ON auth.one_time_tokens USING hash (token_hash);


--
-- Name: one_time_tokens_user_id_token_type_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX one_time_tokens_user_id_token_type_key ON auth.one_time_tokens USING btree (user_id, token_type);


--
-- Name: reauthentication_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX reauthentication_token_idx ON auth.users USING btree (reauthentication_token) WHERE ((reauthentication_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: recovery_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX recovery_token_idx ON auth.users USING btree (recovery_token) WHERE ((recovery_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: refresh_tokens_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_idx ON auth.refresh_tokens USING btree (instance_id);


--
-- Name: refresh_tokens_instance_id_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_user_id_idx ON auth.refresh_tokens USING btree (instance_id, user_id);


--
-- Name: refresh_tokens_parent_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_parent_idx ON auth.refresh_tokens USING btree (parent);


--
-- Name: refresh_tokens_session_id_revoked_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_session_id_revoked_idx ON auth.refresh_tokens USING btree (session_id, revoked);


--
-- Name: refresh_tokens_updated_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_updated_at_idx ON auth.refresh_tokens USING btree (updated_at DESC);


--
-- Name: saml_providers_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_providers_sso_provider_id_idx ON auth.saml_providers USING btree (sso_provider_id);


--
-- Name: saml_relay_states_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_created_at_idx ON auth.saml_relay_states USING btree (created_at DESC);


--
-- Name: saml_relay_states_for_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_for_email_idx ON auth.saml_relay_states USING btree (for_email);


--
-- Name: saml_relay_states_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_sso_provider_id_idx ON auth.saml_relay_states USING btree (sso_provider_id);


--
-- Name: scim_tokens_expires_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_tokens_expires_at_idx ON auth.scim_tokens USING btree (expires_at);


--
-- Name: scim_tokens_revoked_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_tokens_revoked_at_idx ON auth.scim_tokens USING btree (revoked_at);


--
-- Name: scim_tokens_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_tokens_sso_provider_id_idx ON auth.scim_tokens USING btree (sso_provider_id);


--
-- Name: scim_tokens_token_hash_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX scim_tokens_token_hash_key ON auth.scim_tokens USING btree (token_hash);


--
-- Name: scim_users_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_users_created_at_idx ON auth.scim_users USING btree (sso_provider_id, created_at, id) WHERE (deleted_at IS NULL);


--
-- Name: scim_users_deleted_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_users_deleted_at_idx ON auth.scim_users USING btree (deleted_at);


--
-- Name: scim_users_external_id_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX scim_users_external_id_key ON auth.scim_users USING btree (sso_provider_id, external_id) WHERE ((external_id IS NOT NULL) AND (deleted_at IS NULL));


--
-- Name: scim_users_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_users_id_idx ON auth.scim_users USING btree (sso_provider_id, id) WHERE (deleted_at IS NULL);


--
-- Name: scim_users_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_users_sso_provider_id_idx ON auth.scim_users USING btree (sso_provider_id);


--
-- Name: scim_users_updated_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_users_updated_at_idx ON auth.scim_users USING btree (sso_provider_id, updated_at, id) WHERE (deleted_at IS NULL);


--
-- Name: scim_users_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_users_user_id_idx ON auth.scim_users USING btree (user_id);


--
-- Name: scim_users_user_name_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_users_user_name_idx ON auth.scim_users USING btree (sso_provider_id, user_name COLLATE "C", id) WHERE (deleted_at IS NULL);


--
-- Name: scim_users_user_name_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX scim_users_user_name_key ON auth.scim_users USING btree (sso_provider_id, user_name) WHERE (deleted_at IS NULL);


--
-- Name: sessions_not_after_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_not_after_idx ON auth.sessions USING btree (not_after DESC);


--
-- Name: sessions_oauth_client_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_oauth_client_id_idx ON auth.sessions USING btree (oauth_client_id);


--
-- Name: sessions_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_user_id_idx ON auth.sessions USING btree (user_id);


--
-- Name: sso_domains_domain_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_domains_domain_idx ON auth.sso_domains USING btree (lower(domain));


--
-- Name: sso_domains_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_domains_sso_provider_id_idx ON auth.sso_domains USING btree (sso_provider_id);


--
-- Name: sso_providers_resource_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_providers_resource_id_idx ON auth.sso_providers USING btree (lower(resource_id));


--
-- Name: sso_providers_resource_id_pattern_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_providers_resource_id_pattern_idx ON auth.sso_providers USING btree (resource_id text_pattern_ops);


--
-- Name: unique_phone_factor_per_user; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX unique_phone_factor_per_user ON auth.mfa_factors USING btree (user_id, phone);


--
-- Name: user_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX user_id_created_at_idx ON auth.sessions USING btree (user_id, created_at);


--
-- Name: users_email_partial_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX users_email_partial_key ON auth.users USING btree (email) WHERE (is_sso_user = false);


--
-- Name: INDEX users_email_partial_key; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.users_email_partial_key IS 'Auth: A partial unique index that applies only when is_sso_user is false';


--
-- Name: users_instance_id_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_email_idx ON auth.users USING btree (instance_id, lower((email)::text));


--
-- Name: users_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_idx ON auth.users USING btree (instance_id);


--
-- Name: users_is_anonymous_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_is_anonymous_idx ON auth.users USING btree (is_anonymous);


--
-- Name: webauthn_challenges_expires_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_challenges_expires_at_idx ON auth.webauthn_challenges USING btree (expires_at);


--
-- Name: webauthn_challenges_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_challenges_user_id_idx ON auth.webauthn_challenges USING btree (user_id);


--
-- Name: webauthn_credentials_credential_id_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX webauthn_credentials_credential_id_key ON auth.webauthn_credentials USING btree (credential_id);


--
-- Name: webauthn_credentials_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_credentials_user_id_idx ON auth.webauthn_credentials USING btree (user_id);


--
-- Name: ix_realtime_subscription_entity; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX ix_realtime_subscription_entity ON realtime.subscription USING btree (entity);


--
-- Name: messages_inserted_at_topic_index; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_inserted_at_topic_index ON ONLY realtime.messages USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: subscription_subscription_id_entity_filters_action_filter_selec; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE UNIQUE INDEX subscription_subscription_id_entity_filters_action_filter_selec ON realtime.subscription USING btree (subscription_id, entity, filters, action_filter, COALESCE(selected_columns, '{}'::text[]));


--
-- Name: bname; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX bname ON storage.buckets USING btree (name);


--
-- Name: bucketid_objname; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX bucketid_objname ON storage.objects USING btree (bucket_id, name);


--
-- Name: buckets_analytics_unique_name_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX buckets_analytics_unique_name_idx ON storage.buckets_analytics USING btree (name) WHERE (deleted_at IS NULL);


--
-- Name: idx_multipart_uploads_list; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_multipart_uploads_list ON storage.s3_multipart_uploads USING btree (bucket_id, key, created_at);


--
-- Name: idx_objects_bucket_id_name; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_bucket_id_name ON storage.objects USING btree (bucket_id, name COLLATE "C");


--
-- Name: idx_objects_bucket_id_name_lower; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_bucket_id_name_lower ON storage.objects USING btree (bucket_id, lower(name) COLLATE "C");


--
-- Name: idx_objects_current_version; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX idx_objects_current_version ON storage.objects USING btree (bucket_id, name COLLATE "C") WHERE (archived_at IS NULL);


--
-- Name: idx_objects_null_version; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX idx_objects_null_version ON storage.objects USING btree (bucket_id, name COLLATE "C") WHERE (NOT is_versioned);


--
-- Name: name_prefix_search; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX name_prefix_search ON storage.objects USING btree (name text_pattern_ops);


--
-- Name: objects_bucket_id_name_version_key; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX objects_bucket_id_name_version_key ON storage.objects USING btree (bucket_id, name COLLATE "C", version) NULLS NOT DISTINCT;


--
-- Name: vector_indexes_name_bucket_id_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX vector_indexes_name_bucket_id_idx ON storage.vector_indexes USING btree (name, bucket_id);


--
-- Name: subscription tr_check_filters; Type: TRIGGER; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TRIGGER tr_check_filters BEFORE INSERT OR UPDATE ON realtime.subscription FOR EACH ROW EXECUTE FUNCTION realtime.subscription_check_filters();


--
-- Name: buckets enforce_bucket_name_length_trigger; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER enforce_bucket_name_length_trigger BEFORE INSERT OR UPDATE OF name ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.enforce_bucket_name_length();


--
-- Name: buckets protect_buckets_delete; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_buckets_delete BEFORE DELETE ON storage.buckets FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- Name: objects protect_objects_delete; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_objects_delete BEFORE DELETE ON storage.objects FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- Name: objects update_objects_updated_at; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER update_objects_updated_at BEFORE UPDATE ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.update_updated_at_column();


--
-- Name: identities identities_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: mfa_challenges mfa_challenges_auth_factor_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_auth_factor_id_fkey FOREIGN KEY (factor_id) REFERENCES auth.mfa_factors(id) ON DELETE CASCADE;


--
-- Name: mfa_factors mfa_factors_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_mfa_factor_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_mfa_factor_id_fkey FOREIGN KEY (mfa_factor_id) REFERENCES auth.mfa_factors(id) ON DELETE CASCADE;


--
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_recovery_codes mfa_recovery_codes_mfa_recovery_code_set_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_recovery_codes
    ADD CONSTRAINT mfa_recovery_codes_mfa_recovery_code_set_id_fkey FOREIGN KEY (mfa_recovery_code_set_id) REFERENCES auth.mfa_recovery_code_sets(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: one_time_tokens one_time_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: refresh_tokens refresh_tokens_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: saml_providers saml_providers_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_flow_state_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_flow_state_id_fkey FOREIGN KEY (flow_state_id) REFERENCES auth.flow_state(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: scim_tokens scim_tokens_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.scim_tokens
    ADD CONSTRAINT scim_tokens_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: scim_users scim_users_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.scim_users
    ADD CONSTRAINT scim_users_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: scim_users scim_users_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.scim_users
    ADD CONSTRAINT scim_users_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- Name: sessions sessions_oauth_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_oauth_client_id_fkey FOREIGN KEY (oauth_client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: sso_domains sso_domains_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: webauthn_challenges webauthn_challenges_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: webauthn_credentials webauthn_credentials_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: nj_credit_notes nj_credit_notes_nj_statement_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nj_credit_notes
    ADD CONSTRAINT nj_credit_notes_nj_statement_id_fkey FOREIGN KEY (nj_statement_id) REFERENCES public.nj_statements(id);


--
-- Name: nj_statement_lines nj_statement_lines_credit_note_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nj_statement_lines
    ADD CONSTRAINT nj_statement_lines_credit_note_id_fkey FOREIGN KEY (credit_note_id) REFERENCES public.nj_credit_notes(id);


--
-- Name: nj_statement_lines nj_statement_lines_statement_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nj_statement_lines
    ADD CONSTRAINT nj_statement_lines_statement_id_fkey FOREIGN KEY (statement_id) REFERENCES public.nj_statements(id);


--
-- Name: nj_statement_lines nj_statement_lines_tax_invoice_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nj_statement_lines
    ADD CONSTRAINT nj_statement_lines_tax_invoice_id_fkey FOREIGN KEY (tax_invoice_id) REFERENCES public.tax_invoices(id);


--
-- Name: packet_items packet_items_job_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.packet_items
    ADD CONSTRAINT packet_items_job_type_id_fkey FOREIGN KEY (job_type_id) REFERENCES public.job_types(id);


--
-- Name: packet_items packet_items_packet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.packet_items
    ADD CONSTRAINT packet_items_packet_id_fkey FOREIGN KEY (packet_id) REFERENCES public.packets(id);


--
-- Name: packets packets_retailer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.packets
    ADD CONSTRAINT packets_retailer_id_fkey FOREIGN KEY (retailer_id) REFERENCES public.retailers(id);


--
-- Name: packets packets_shipping_run_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.packets
    ADD CONSTRAINT packets_shipping_run_id_fkey FOREIGN KEY (shipping_run_id) REFERENCES public.shipping_runs(id);


--
-- Name: packets packets_status_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.packets
    ADD CONSTRAINT packets_status_id_fkey FOREIGN KEY (status_id) REFERENCES public.billing_statuses(id);


--
-- Name: packets packets_sub_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.packets
    ADD CONSTRAINT packets_sub_customer_id_fkey FOREIGN KEY (sub_customer_id) REFERENCES public.sub_customers(id);


--
-- Name: profiles profiles_appraiser_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_appraiser_id_fkey FOREIGN KEY (appraiser_id) REFERENCES public.users(id);


--
-- Name: profiles profiles_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_id_fkey FOREIGN KEY (id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: retailer_job_type_costs retailer_job_type_costs_job_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.retailer_job_type_costs
    ADD CONSTRAINT retailer_job_type_costs_job_type_id_fkey FOREIGN KEY (job_type_id) REFERENCES public.job_types(id);


--
-- Name: retailer_job_type_costs retailer_job_type_costs_retailer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.retailer_job_type_costs
    ADD CONSTRAINT retailer_job_type_costs_retailer_id_fkey FOREIGN KEY (retailer_id) REFERENCES public.retailers(id);


--
-- Name: shipping_runs shipping_runs_retailer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shipping_runs
    ADD CONSTRAINT shipping_runs_retailer_id_fkey FOREIGN KEY (retailer_id) REFERENCES public.retailers(id);


--
-- Name: shipping_runs shipping_runs_sub_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shipping_runs
    ADD CONSTRAINT shipping_runs_sub_customer_id_fkey FOREIGN KEY (sub_customer_id) REFERENCES public.sub_customers(id);


--
-- Name: sub_customers sub_customers_retailer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sub_customers
    ADD CONSTRAINT sub_customers_retailer_id_fkey FOREIGN KEY (retailer_id) REFERENCES public.retailers(id);


--
-- Name: tax_invoices tax_invoices_nj_statement_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_invoices
    ADD CONSTRAINT tax_invoices_nj_statement_id_fkey FOREIGN KEY (nj_statement_id) REFERENCES public.nj_statements(id);


--
-- Name: tax_invoices tax_invoices_retailer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_invoices
    ADD CONSTRAINT tax_invoices_retailer_id_fkey FOREIGN KEY (retailer_id) REFERENCES public.retailers(id);


--
-- Name: tax_invoices tax_invoices_shipping_run_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_invoices
    ADD CONSTRAINT tax_invoices_shipping_run_id_fkey FOREIGN KEY (shipping_run_id) REFERENCES public.shipping_runs(id);


--
-- Name: tax_invoices tax_invoices_sub_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_invoices
    ADD CONSTRAINT tax_invoices_sub_customer_id_fkey FOREIGN KEY (sub_customer_id) REFERENCES public.sub_customers(id);


--
-- Name: objects objects_bucketId_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT "objects_bucketId_fkey" FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_upload_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_upload_id_fkey FOREIGN KEY (upload_id) REFERENCES storage.s3_multipart_uploads(id) ON DELETE CASCADE;


--
-- Name: vector_indexes vector_indexes_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets_vectors(id);


--
-- Name: audit_log_entries; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.audit_log_entries ENABLE ROW LEVEL SECURITY;

--
-- Name: flow_state; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.flow_state ENABLE ROW LEVEL SECURITY;

--
-- Name: identities; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.identities ENABLE ROW LEVEL SECURITY;

--
-- Name: instances; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.instances ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_amr_claims; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_amr_claims ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_challenges; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_challenges ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_factors; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_factors ENABLE ROW LEVEL SECURITY;

--
-- Name: one_time_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.one_time_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: refresh_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.refresh_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_relay_states; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_relay_states ENABLE ROW LEVEL SECURITY;

--
-- Name: schema_migrations; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.schema_migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: sessions; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sessions ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_domains; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_domains ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: users; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.users ENABLE ROW LEVEL SECURITY;

--
-- Name: id_reports Allow anonymous access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Allow anonymous access" ON public.id_reports USING (true) WITH CHECK (true);


--
-- Name: billing_runs Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.billing_runs TO authenticated USING (true) WITH CHECK (true);


--
-- Name: billing_statuses Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.billing_statuses TO authenticated USING (true) WITH CHECK (true);


--
-- Name: id_reports Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.id_reports TO authenticated USING (true) WITH CHECK (true);


--
-- Name: items Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.items TO authenticated USING (true) WITH CHECK (true);


--
-- Name: job_types Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.job_types TO authenticated USING (true) WITH CHECK (true);


--
-- Name: nj_credit_notes Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.nj_credit_notes TO authenticated USING (true) WITH CHECK (true);


--
-- Name: nj_payments Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.nj_payments TO authenticated USING (true) WITH CHECK (true);


--
-- Name: nj_statement_lines Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.nj_statement_lines TO authenticated USING (true) WITH CHECK (true);


--
-- Name: nj_statements Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.nj_statements TO authenticated USING (true) WITH CHECK (true);


--
-- Name: packet_items Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.packet_items TO authenticated USING (true) WITH CHECK (true);


--
-- Name: packets Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.packets TO authenticated USING (true) WITH CHECK (true);


--
-- Name: profiles Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.profiles TO authenticated USING (true) WITH CHECK (true);


--
-- Name: retailer_job_type_costs Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.retailer_job_type_costs TO authenticated USING (true) WITH CHECK (true);


--
-- Name: retailers Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.retailers TO authenticated USING (true) WITH CHECK (true);


--
-- Name: shipping_runs Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.shipping_runs TO authenticated USING (true) WITH CHECK (true);


--
-- Name: sub_customers Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.sub_customers TO authenticated USING (true) WITH CHECK (true);


--
-- Name: tax_invoices Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.tax_invoices TO authenticated USING (true) WITH CHECK (true);


--
-- Name: users Authenticated staff access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated staff access" ON public.users TO authenticated USING (true) WITH CHECK (true);


--
-- Name: billing_runs; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.billing_runs ENABLE ROW LEVEL SECURITY;

--
-- Name: billing_statuses; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.billing_statuses ENABLE ROW LEVEL SECURITY;

--
-- Name: id_reports; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.id_reports ENABLE ROW LEVEL SECURITY;

--
-- Name: items; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.items ENABLE ROW LEVEL SECURITY;

--
-- Name: job_types; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.job_types ENABLE ROW LEVEL SECURITY;

--
-- Name: nj_credit_notes; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.nj_credit_notes ENABLE ROW LEVEL SECURITY;

--
-- Name: nj_payments; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.nj_payments ENABLE ROW LEVEL SECURITY;

--
-- Name: nj_statement_lines; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.nj_statement_lines ENABLE ROW LEVEL SECURITY;

--
-- Name: nj_statements; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.nj_statements ENABLE ROW LEVEL SECURITY;

--
-- Name: packet_items; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.packet_items ENABLE ROW LEVEL SECURITY;

--
-- Name: packets; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.packets ENABLE ROW LEVEL SECURITY;

--
-- Name: profiles; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

--
-- Name: retailer_job_type_costs; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.retailer_job_type_costs ENABLE ROW LEVEL SECURITY;

--
-- Name: retailers; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.retailers ENABLE ROW LEVEL SECURITY;

--
-- Name: shipping_runs; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.shipping_runs ENABLE ROW LEVEL SECURITY;

--
-- Name: sub_customers; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.sub_customers ENABLE ROW LEVEL SECURITY;

--
-- Name: tax_invoices; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.tax_invoices ENABLE ROW LEVEL SECURITY;

--
-- Name: users; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;

--
-- Name: messages; Type: ROW SECURITY; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.messages ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_analytics; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets_analytics ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_vectors; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets_vectors ENABLE ROW LEVEL SECURITY;

--
-- Name: migrations; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: objects; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads_parts; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads_parts ENABLE ROW LEVEL SECURITY;

--
-- Name: vector_indexes; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.vector_indexes ENABLE ROW LEVEL SECURITY;

--
-- Name: supabase_realtime; Type: PUBLICATION; Schema: -; Owner: postgres
--

CREATE PUBLICATION supabase_realtime WITH (publish = 'insert, update, delete, truncate');


ALTER PUBLICATION supabase_realtime OWNER TO postgres;

--
-- Name: SCHEMA auth; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA auth TO anon;
GRANT USAGE ON SCHEMA auth TO authenticated;
GRANT USAGE ON SCHEMA auth TO service_role;
GRANT ALL ON SCHEMA auth TO supabase_auth_admin;
GRANT ALL ON SCHEMA auth TO dashboard_user;
GRANT USAGE ON SCHEMA auth TO postgres;


--
-- Name: SCHEMA extensions; Type: ACL; Schema: -; Owner: postgres
--

GRANT USAGE ON SCHEMA extensions TO anon;
GRANT USAGE ON SCHEMA extensions TO authenticated;
GRANT USAGE ON SCHEMA extensions TO service_role;
GRANT ALL ON SCHEMA extensions TO dashboard_user;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT USAGE ON SCHEMA public TO postgres;
GRANT USAGE ON SCHEMA public TO anon;
GRANT USAGE ON SCHEMA public TO authenticated;
GRANT USAGE ON SCHEMA public TO service_role;


--
-- Name: SCHEMA realtime; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA realtime TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA realtime TO anon;
GRANT USAGE ON SCHEMA realtime TO authenticated;
GRANT USAGE ON SCHEMA realtime TO service_role;
GRANT ALL ON SCHEMA realtime TO supabase_realtime_admin;


--
-- Name: SCHEMA storage; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA storage TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA storage TO anon;
GRANT USAGE ON SCHEMA storage TO authenticated;
GRANT USAGE ON SCHEMA storage TO service_role;
GRANT ALL ON SCHEMA storage TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON SCHEMA storage TO dashboard_user;


--
-- Name: SCHEMA vault; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA vault TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA vault TO service_role;


--
-- Name: FUNCTION email(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.email() TO dashboard_user;


--
-- Name: FUNCTION jwt(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.jwt() TO postgres;
GRANT ALL ON FUNCTION auth.jwt() TO dashboard_user;


--
-- Name: FUNCTION role(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.role() TO dashboard_user;


--
-- Name: FUNCTION uid(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.uid() TO dashboard_user;


--
-- Name: FUNCTION armor(bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.armor(bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.armor(bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.armor(bytea) TO dashboard_user;


--
-- Name: FUNCTION armor(bytea, text[], text[]); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.armor(bytea, text[], text[]) FROM postgres;
GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO dashboard_user;


--
-- Name: FUNCTION crypt(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.crypt(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.crypt(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.crypt(text, text) TO dashboard_user;


--
-- Name: FUNCTION dearmor(text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.dearmor(text) FROM postgres;
GRANT ALL ON FUNCTION extensions.dearmor(text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.dearmor(text) TO dashboard_user;


--
-- Name: FUNCTION decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION decrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION digest(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.digest(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION digest(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.digest(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.digest(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.digest(text, text) TO dashboard_user;


--
-- Name: FUNCTION encrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION encrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION gen_random_bytes(integer); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_random_bytes(integer) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO dashboard_user;


--
-- Name: FUNCTION gen_random_uuid(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_random_uuid() FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO dashboard_user;


--
-- Name: FUNCTION gen_salt(text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_salt(text) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_salt(text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_salt(text) TO dashboard_user;


--
-- Name: FUNCTION gen_salt(text, integer); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_salt(text, integer) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO dashboard_user;


--
-- Name: FUNCTION grant_pg_cron_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_cron_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO dashboard_user;


--
-- Name: FUNCTION grant_pg_graphql_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.grant_pg_graphql_access() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION grant_pg_net_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_net_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO dashboard_user;


--
-- Name: FUNCTION hmac(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.hmac(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION hmac(text, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.hmac(text, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) TO dashboard_user;


--
-- Name: FUNCTION pgp_armor_headers(text, OUT key text, OUT value text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO dashboard_user;


--
-- Name: FUNCTION pgp_key_id(bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_key_id(bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt(text, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt(text, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt(text, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgrst_ddl_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_ddl_watch() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgrst_drop_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_drop_watch() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION set_graphql_placeholder(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.set_graphql_placeholder() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_generate_v1(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v1() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v1mc(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v1mc() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v3(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v4(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v4() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v5(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO dashboard_user;


--
-- Name: FUNCTION uuid_nil(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_nil() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_nil() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_nil() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_dns(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_dns() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_oid(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_oid() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_url(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_url() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_x500(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_x500() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO dashboard_user;


--
-- Name: FUNCTION graphql("operationName" text, query text, variables jsonb, extensions jsonb); Type: ACL; Schema: graphql_public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO postgres;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO anon;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO authenticated;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO service_role;


--
-- Name: FUNCTION pg_reload_conf(); Type: ACL; Schema: pg_catalog; Owner: supabase_admin
--

GRANT ALL ON FUNCTION pg_catalog.pg_reload_conf() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION get_auth(p_usename text); Type: ACL; Schema: pgbouncer; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION pgbouncer.get_auth(p_usename text) FROM PUBLIC;
GRANT ALL ON FUNCTION pgbouncer.get_auth(p_usename text) TO pgbouncer;


--
-- Name: FUNCTION apply_rls(wal jsonb, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO anon;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO authenticated;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO service_role;


--
-- Name: FUNCTION broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO postgres;
GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO dashboard_user;


--
-- Name: FUNCTION build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO postgres;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO anon;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO service_role;


--
-- Name: FUNCTION "cast"(val text, type_ regtype); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO postgres;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO dashboard_user;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO anon;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO authenticated;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO service_role;


--
-- Name: FUNCTION check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO postgres;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO anon;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO authenticated;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO service_role;


--
-- Name: FUNCTION check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO anon;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO authenticated;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO service_role;


--
-- Name: FUNCTION is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO postgres;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO anon;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO service_role;


--
-- Name: FUNCTION list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO dashboard_user;


--
-- Name: FUNCTION quote_wal2json(entity regclass); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO postgres;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO anon;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO authenticated;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO service_role;


--
-- Name: FUNCTION send(payload jsonb, event text, topic text, private boolean); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO dashboard_user;


--
-- Name: FUNCTION send_binary(payload bytea, event text, topic text, private boolean); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean) TO dashboard_user;


--
-- Name: FUNCTION subscription_check_filters(); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO postgres;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO dashboard_user;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO anon;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO authenticated;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO service_role;


--
-- Name: FUNCTION to_regrole(role_name text); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO postgres;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO anon;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO authenticated;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO service_role;


--
-- Name: FUNCTION topic(); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.topic() TO postgres;
GRANT ALL ON FUNCTION realtime.topic() TO dashboard_user;


--
-- Name: FUNCTION wal2json_escape_identifier(name text); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.wal2json_escape_identifier(name text) TO postgres;
GRANT ALL ON FUNCTION realtime.wal2json_escape_identifier(name text) TO dashboard_user;


--
-- Name: FUNCTION _crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO service_role;


--
-- Name: FUNCTION create_secret(new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- Name: FUNCTION update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- Name: TABLE audit_log_entries; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.audit_log_entries TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.audit_log_entries TO postgres;
GRANT SELECT ON TABLE auth.audit_log_entries TO postgres WITH GRANT OPTION;


--
-- Name: TABLE custom_oauth_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.custom_oauth_providers TO postgres;
GRANT ALL ON TABLE auth.custom_oauth_providers TO dashboard_user;


--
-- Name: TABLE flow_state; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.flow_state TO postgres;
GRANT SELECT ON TABLE auth.flow_state TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.flow_state TO dashboard_user;


--
-- Name: TABLE identities; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.identities TO postgres;
GRANT SELECT ON TABLE auth.identities TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.identities TO dashboard_user;


--
-- Name: TABLE instances; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.instances TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.instances TO postgres;
GRANT SELECT ON TABLE auth.instances TO postgres WITH GRANT OPTION;


--
-- Name: TABLE mfa_amr_claims; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_amr_claims TO postgres;
GRANT SELECT ON TABLE auth.mfa_amr_claims TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_amr_claims TO dashboard_user;


--
-- Name: TABLE mfa_challenges; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_challenges TO postgres;
GRANT SELECT ON TABLE auth.mfa_challenges TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_challenges TO dashboard_user;


--
-- Name: TABLE mfa_factors; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_factors TO postgres;
GRANT SELECT ON TABLE auth.mfa_factors TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_factors TO dashboard_user;


--
-- Name: TABLE mfa_recovery_code_sets; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.mfa_recovery_code_sets TO postgres;
GRANT ALL ON TABLE auth.mfa_recovery_code_sets TO dashboard_user;


--
-- Name: TABLE mfa_recovery_codes; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.mfa_recovery_codes TO postgres;
GRANT ALL ON TABLE auth.mfa_recovery_codes TO dashboard_user;


--
-- Name: TABLE oauth_authorizations; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_authorizations TO postgres;
GRANT ALL ON TABLE auth.oauth_authorizations TO dashboard_user;


--
-- Name: TABLE oauth_client_states; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_client_states TO postgres;
GRANT ALL ON TABLE auth.oauth_client_states TO dashboard_user;


--
-- Name: TABLE oauth_clients; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_clients TO postgres;
GRANT ALL ON TABLE auth.oauth_clients TO dashboard_user;


--
-- Name: TABLE oauth_consents; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_consents TO postgres;
GRANT ALL ON TABLE auth.oauth_consents TO dashboard_user;


--
-- Name: TABLE one_time_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.one_time_tokens TO postgres;
GRANT SELECT ON TABLE auth.one_time_tokens TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.one_time_tokens TO dashboard_user;


--
-- Name: TABLE refresh_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.refresh_tokens TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.refresh_tokens TO postgres;
GRANT SELECT ON TABLE auth.refresh_tokens TO postgres WITH GRANT OPTION;


--
-- Name: SEQUENCE refresh_tokens_id_seq; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO dashboard_user;
GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO postgres;


--
-- Name: TABLE saml_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_providers TO postgres;
GRANT SELECT ON TABLE auth.saml_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_providers TO dashboard_user;


--
-- Name: TABLE saml_relay_states; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_relay_states TO postgres;
GRANT SELECT ON TABLE auth.saml_relay_states TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_relay_states TO dashboard_user;


--
-- Name: TABLE schema_migrations; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT SELECT ON TABLE auth.schema_migrations TO postgres WITH GRANT OPTION;


--
-- Name: TABLE scim_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.scim_tokens TO postgres;
GRANT ALL ON TABLE auth.scim_tokens TO dashboard_user;


--
-- Name: TABLE scim_users; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.scim_users TO postgres;
GRANT ALL ON TABLE auth.scim_users TO dashboard_user;


--
-- Name: TABLE sessions; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sessions TO postgres;
GRANT SELECT ON TABLE auth.sessions TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sessions TO dashboard_user;


--
-- Name: TABLE sso_domains; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_domains TO postgres;
GRANT SELECT ON TABLE auth.sso_domains TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_domains TO dashboard_user;


--
-- Name: TABLE sso_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_providers TO postgres;
GRANT SELECT ON TABLE auth.sso_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_providers TO dashboard_user;


--
-- Name: TABLE users; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.users TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.users TO postgres;
GRANT SELECT ON TABLE auth.users TO postgres WITH GRANT OPTION;


--
-- Name: TABLE webauthn_challenges; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.webauthn_challenges TO postgres;
GRANT ALL ON TABLE auth.webauthn_challenges TO dashboard_user;


--
-- Name: TABLE webauthn_credentials; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.webauthn_credentials TO postgres;
GRANT ALL ON TABLE auth.webauthn_credentials TO dashboard_user;


--
-- Name: TABLE pg_stat_statements; Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON TABLE extensions.pg_stat_statements FROM postgres;
GRANT ALL ON TABLE extensions.pg_stat_statements TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE extensions.pg_stat_statements TO dashboard_user;


--
-- Name: TABLE pg_stat_statements_info; Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON TABLE extensions.pg_stat_statements_info FROM postgres;
GRANT ALL ON TABLE extensions.pg_stat_statements_info TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE extensions.pg_stat_statements_info TO dashboard_user;


--
-- Name: TABLE billing_runs; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.billing_runs TO anon;
GRANT ALL ON TABLE public.billing_runs TO authenticated;
GRANT ALL ON TABLE public.billing_runs TO service_role;


--
-- Name: TABLE billing_statuses; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.billing_statuses TO anon;
GRANT ALL ON TABLE public.billing_statuses TO authenticated;
GRANT ALL ON TABLE public.billing_statuses TO service_role;


--
-- Name: SEQUENCE billing_statuses_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.billing_statuses_id_seq TO anon;
GRANT ALL ON SEQUENCE public.billing_statuses_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.billing_statuses_id_seq TO service_role;


--
-- Name: TABLE id_reports; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,REFERENCES,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE public.id_reports TO anon;
GRANT ALL ON TABLE public.id_reports TO authenticated;
GRANT ALL ON TABLE public.id_reports TO service_role;


--
-- Name: TABLE items; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.items TO anon;
GRANT ALL ON TABLE public.items TO authenticated;
GRANT ALL ON TABLE public.items TO service_role;


--
-- Name: TABLE job_types; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.job_types TO anon;
GRANT ALL ON TABLE public.job_types TO authenticated;
GRANT ALL ON TABLE public.job_types TO service_role;


--
-- Name: SEQUENCE job_types_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.job_types_id_seq TO anon;
GRANT ALL ON SEQUENCE public.job_types_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.job_types_id_seq TO service_role;


--
-- Name: TABLE nj_credit_notes; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.nj_credit_notes TO anon;
GRANT ALL ON TABLE public.nj_credit_notes TO authenticated;
GRANT ALL ON TABLE public.nj_credit_notes TO service_role;


--
-- Name: TABLE nj_payments; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.nj_payments TO anon;
GRANT ALL ON TABLE public.nj_payments TO authenticated;
GRANT ALL ON TABLE public.nj_payments TO service_role;


--
-- Name: TABLE nj_statement_lines; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.nj_statement_lines TO anon;
GRANT ALL ON TABLE public.nj_statement_lines TO authenticated;
GRANT ALL ON TABLE public.nj_statement_lines TO service_role;


--
-- Name: TABLE nj_statements; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.nj_statements TO anon;
GRANT ALL ON TABLE public.nj_statements TO authenticated;
GRANT ALL ON TABLE public.nj_statements TO service_role;


--
-- Name: TABLE packet_items; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.packet_items TO anon;
GRANT ALL ON TABLE public.packet_items TO authenticated;
GRANT ALL ON TABLE public.packet_items TO service_role;


--
-- Name: TABLE packets; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.packets TO anon;
GRANT ALL ON TABLE public.packets TO authenticated;
GRANT ALL ON TABLE public.packets TO service_role;


--
-- Name: TABLE profiles; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.profiles TO anon;
GRANT ALL ON TABLE public.profiles TO authenticated;
GRANT ALL ON TABLE public.profiles TO service_role;


--
-- Name: TABLE retailer_job_type_costs; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.retailer_job_type_costs TO anon;
GRANT ALL ON TABLE public.retailer_job_type_costs TO authenticated;
GRANT ALL ON TABLE public.retailer_job_type_costs TO service_role;


--
-- Name: TABLE retailers; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.retailers TO anon;
GRANT ALL ON TABLE public.retailers TO authenticated;
GRANT ALL ON TABLE public.retailers TO service_role;


--
-- Name: SEQUENCE retailers_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.retailers_id_seq TO anon;
GRANT ALL ON SEQUENCE public.retailers_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.retailers_id_seq TO service_role;


--
-- Name: TABLE shipping_runs; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.shipping_runs TO anon;
GRANT ALL ON TABLE public.shipping_runs TO authenticated;
GRANT ALL ON TABLE public.shipping_runs TO service_role;


--
-- Name: TABLE sub_customers; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.sub_customers TO anon;
GRANT ALL ON TABLE public.sub_customers TO authenticated;
GRANT ALL ON TABLE public.sub_customers TO service_role;


--
-- Name: TABLE tax_invoices; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.tax_invoices TO anon;
GRANT ALL ON TABLE public.tax_invoices TO authenticated;
GRANT ALL ON TABLE public.tax_invoices TO service_role;


--
-- Name: TABLE users; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.users TO anon;
GRANT ALL ON TABLE public.users TO authenticated;
GRANT ALL ON TABLE public.users TO service_role;


--
-- Name: SEQUENCE users_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.users_id_seq TO anon;
GRANT ALL ON SEQUENCE public.users_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.users_id_seq TO service_role;


--
-- Name: TABLE messages; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages TO postgres;
GRANT ALL ON TABLE realtime.messages TO dashboard_user;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO anon;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO authenticated;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO service_role;


--
-- Name: TABLE subscription; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.subscription TO postgres;
GRANT ALL ON TABLE realtime.subscription TO dashboard_user;
GRANT SELECT ON TABLE realtime.subscription TO anon;
GRANT SELECT ON TABLE realtime.subscription TO authenticated;
GRANT SELECT ON TABLE realtime.subscription TO service_role;


--
-- Name: SEQUENCE subscription_id_seq; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO postgres;
GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO dashboard_user;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO anon;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO authenticated;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO service_role;


--
-- Name: TABLE buckets; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON TABLE storage.buckets FROM supabase_storage_admin;
GRANT ALL ON TABLE storage.buckets TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON TABLE storage.buckets TO service_role;
GRANT ALL ON TABLE storage.buckets TO authenticated;
GRANT ALL ON TABLE storage.buckets TO anon;
GRANT ALL ON TABLE storage.buckets TO postgres WITH GRANT OPTION;


--
-- Name: TABLE buckets_analytics; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.buckets_analytics TO service_role;
GRANT ALL ON TABLE storage.buckets_analytics TO authenticated;
GRANT ALL ON TABLE storage.buckets_analytics TO anon;


--
-- Name: TABLE buckets_vectors; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT SELECT ON TABLE storage.buckets_vectors TO service_role;
GRANT SELECT ON TABLE storage.buckets_vectors TO authenticated;
GRANT SELECT ON TABLE storage.buckets_vectors TO anon;


--
-- Name: TABLE objects; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON TABLE storage.objects FROM supabase_storage_admin;
GRANT ALL ON TABLE storage.objects TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON TABLE storage.objects TO service_role;
GRANT ALL ON TABLE storage.objects TO authenticated;
GRANT ALL ON TABLE storage.objects TO anon;
GRANT ALL ON TABLE storage.objects TO postgres WITH GRANT OPTION;


--
-- Name: TABLE s3_multipart_uploads; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO anon;


--
-- Name: TABLE s3_multipart_uploads_parts; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads_parts TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO anon;


--
-- Name: TABLE vector_indexes; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT SELECT ON TABLE storage.vector_indexes TO service_role;
GRANT SELECT ON TABLE storage.vector_indexes TO authenticated;
GRANT SELECT ON TABLE storage.vector_indexes TO anon;


--
-- Name: TABLE secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.secrets TO service_role;


--
-- Name: TABLE decrypted_secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.decrypted_secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.decrypted_secrets TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON SEQUENCES TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON FUNCTIONS TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON TABLES TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON TABLES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO service_role;


--
-- Name: issue_graphql_placeholder; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_graphql_placeholder ON sql_drop
         WHEN TAG IN ('DROP EXTENSION')
   EXECUTE FUNCTION extensions.set_graphql_placeholder();


ALTER EVENT TRIGGER issue_graphql_placeholder OWNER TO supabase_admin;

--
-- Name: issue_pg_cron_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_cron_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_cron_access();


ALTER EVENT TRIGGER issue_pg_cron_access OWNER TO supabase_admin;

--
-- Name: issue_pg_graphql_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_graphql_access ON ddl_command_end
         WHEN TAG IN ('CREATE FUNCTION')
   EXECUTE FUNCTION extensions.grant_pg_graphql_access();


ALTER EVENT TRIGGER issue_pg_graphql_access OWNER TO supabase_admin;

--
-- Name: issue_pg_net_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_net_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_net_access();


ALTER EVENT TRIGGER issue_pg_net_access OWNER TO supabase_admin;

--
-- Name: pgrst_ddl_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_ddl_watch ON ddl_command_end
   EXECUTE FUNCTION extensions.pgrst_ddl_watch();


ALTER EVENT TRIGGER pgrst_ddl_watch OWNER TO supabase_admin;

--
-- Name: pgrst_drop_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_drop_watch ON sql_drop
   EXECUTE FUNCTION extensions.pgrst_drop_watch();


ALTER EVENT TRIGGER pgrst_drop_watch OWNER TO supabase_admin;

--
-- PostgreSQL database dump complete
--

\unrestrict M3p0huUJvcrGl48NfD8bN9WNSejIcQ3mE8j9sNHJAtxswcwsHsKVtCAIOViBuLu

