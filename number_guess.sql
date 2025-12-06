--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: players; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.players (
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer
);


ALTER TABLE public.players OWNER TO freecodecamp;

--
-- Data for Name: players; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.players VALUES ('user_1764936712685', 0, NULL);
INSERT INTO public.players VALUES ('user_1764936712684', 0, NULL);
INSERT INTO public.players VALUES ('hshs', 0, NULL);
INSERT INTO public.players VALUES ('user_1764949109707', 0, NULL);
INSERT INTO public.players VALUES ('0', 0, NULL);
INSERT INTO public.players VALUES ('user_1764949109706', 0, NULL);
INSERT INTO public.players VALUES ('1', 0, NULL);
INSERT INTO public.players VALUES ('user_1764941474358', 2, 467);
INSERT INTO public.players VALUES ('a', 0, NULL);
INSERT INTO public.players VALUES ('user_1764941474359', 5, 13);
INSERT INTO public.players VALUES ('user_1764941636525', 2, 638);
INSERT INTO public.players VALUES ('user_1764949131006', 2, 63);
INSERT INTO public.players VALUES ('user_1764941636526', 5, 188);
INSERT INTO public.players VALUES ('user_1764949131007', 5, 241);
INSERT INTO public.players VALUES ('user_1764942311733', 2, 102);
INSERT INTO public.players VALUES ('user_1764942311734', 5, 266);
INSERT INTO public.players VALUES ('Hafsa', 1, 16);
INSERT INTO public.players VALUES ('Halo', 0, NULL);
INSERT INTO public.players VALUES ('user_1764949171067', 2, 45);
INSERT INTO public.players VALUES ('user_1764942570914', 2, 162);
INSERT INTO public.players VALUES ('user_1764942570915', 5, 208);
INSERT INTO public.players VALUES ('user_1764949171068', 5, 136);
INSERT INTO public.players VALUES ('user_1764942796965', 2, 316);
INSERT INTO public.players VALUES ('user_1764942796966', 5, 32);
INSERT INTO public.players VALUES ('user_1764949182038', 2, 45);
INSERT INTO public.players VALUES ('user_1764949182039', 5, 75);
INSERT INTO public.players VALUES ('Abdu', 4, 25);
INSERT INTO public.players VALUES ('user_1765005568362', 2, 413);
INSERT INTO public.players VALUES ('user_1765005568363', 5, 96);
INSERT INTO public.players VALUES ('user_1765005664488', 2, 151);
INSERT INTO public.players VALUES ('user_1765005664489', 5, 323);
INSERT INTO public.players VALUES ('user_1765005768430', 2, 173);
INSERT INTO public.players VALUES ('user_1765005768431', 5, 35);


--
-- Name: players players_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.players
    ADD CONSTRAINT players_pkey PRIMARY KEY (username);


--
-- PostgreSQL database dump complete
--

