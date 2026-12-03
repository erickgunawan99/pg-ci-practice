\restrict dbmate

-- Dumped from database version 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: dim_player; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dim_player (
    player_id integer NOT NULL,
    player_name text NOT NULL,
    average_points numeric DEFAULT 0.0 NOT NULL
);


--
-- Name: dim_team; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dim_team (
    team_id integer NOT NULL,
    team_name text NOT NULL,
    players integer[] DEFAULT '{}'::integer[] NOT NULL
);


--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.schema_migrations (
    version character varying NOT NULL
);


--
-- Name: v_player_team; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_player_team AS
 SELECT t.team_id,
    t.team_name,
    p.player_id,
    p.player_name,
    p.average_points
   FROM (public.dim_team t
     LEFT JOIN public.dim_player p ON ((p.player_id = ANY (t.players))));


--
-- Name: dim_player dim_player_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dim_player
    ADD CONSTRAINT dim_player_pkey PRIMARY KEY (player_id);


--
-- Name: dim_team dim_team_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dim_team
    ADD CONSTRAINT dim_team_pkey PRIMARY KEY (team_id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: idx_player_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_player_id ON public.dim_player USING btree (player_id);


--
-- PostgreSQL database dump complete
--

\unrestrict dbmate


--
-- Dbmate schema migrations
--

INSERT INTO public.schema_migrations (version) VALUES
    ('20261127145333'),
    ('20261127145341'),
    ('20261127145752'),
    ('20261127145836');
