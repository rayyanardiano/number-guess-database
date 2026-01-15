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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES ('user_1768481751445', 0, NULL);
INSERT INTO public.users VALUES ('user_1768481751444', 0, NULL);
INSERT INTO public.users VALUES ('user_1768480395795', 2, 23);
INSERT INTO public.users VALUES ('1', 0, NULL);
INSERT INTO public.users VALUES ('user_1768480395796', 5, 4);
INSERT INTO public.users VALUES ('user_1768482109773', 0, NULL);
INSERT INTO public.users VALUES ('user_1768480830369', 2, 4);
INSERT INTO public.users VALUES ('user_1768482109772', 0, NULL);
INSERT INTO public.users VALUES ('user_1768480416665', 2, 99);
INSERT INTO public.users VALUES ('user_1768482113071', 0, NULL);
INSERT INTO public.users VALUES ('user_1768480830370', 5, 2);
INSERT INTO public.users VALUES ('user_1768480416666', 5, 20);
INSERT INTO public.users VALUES ('user_1768480509863', 0, NULL);
INSERT INTO public.users VALUES ('user_1768480509862', 0, NULL);
INSERT INTO public.users VALUES ('user_1768480543085', 0, NULL);
INSERT INTO public.users VALUES ('user_1768480543084', 0, NULL);
INSERT INTO public.users VALUES ('Ray', 0, NULL);
INSERT INTO public.users VALUES ('user_1768482113070', 0, NULL);
INSERT INTO public.users VALUES ('user_1768480868591', 0, NULL);
INSERT INTO public.users VALUES ('user_1768480868590', 0, NULL);
INSERT INTO public.users VALUES ('user_1768480872574', 0, NULL);
INSERT INTO public.users VALUES ('user_1768480768178', 2, 4);
INSERT INTO public.users VALUES ('user_1768480872573', 0, NULL);
INSERT INTO public.users VALUES ('user_1768480879143', 0, NULL);
INSERT INTO public.users VALUES ('user_1768480768179', 5, 1);
INSERT INTO public.users VALUES ('user_1768480879142', 0, NULL);
INSERT INTO public.users VALUES ('user_1768480770880', 2, 8);
INSERT INTO public.users VALUES ('user_1768480770881', 5, 2);
INSERT INTO public.users VALUES ('user_1768480898970', 2, 2);
INSERT INTO public.users VALUES ('user_1768480773273', 2, 3);
INSERT INTO public.users VALUES ('user_1768480898971', 5, 1);
INSERT INTO public.users VALUES ('user_1768480773274', 5, 2);
INSERT INTO public.users VALUES ('user_1768482485565', 2, 4);
INSERT INTO public.users VALUES ('user_1768482408570', 2, 2);
INSERT INTO public.users VALUES ('user_1768480776162', 2, 9);
INSERT INTO public.users VALUES ('user_1768482529042', 2, 4);
INSERT INTO public.users VALUES ('user_1768480776163', 5, 2);
INSERT INTO public.users VALUES ('user_1768480933463', 2, 5);
INSERT INTO public.users VALUES ('user_1768482408571', 5, 1);
INSERT INTO public.users VALUES ('user_1768480784270', 2, 2);
INSERT INTO public.users VALUES ('user_1768480933464', 5, 2);
INSERT INTO public.users VALUES ('user_1768480784271', 5, 4);
INSERT INTO public.users VALUES ('user_1768482485566', 5, 4);
INSERT INTO public.users VALUES ('user_1768480809977', 2, 2);
INSERT INTO public.users VALUES ('user_1768483902765', 2, 250);
INSERT INTO public.users VALUES ('user_1768480809978', 5, 3);
INSERT INTO public.users VALUES ('user_1768481165269', 2, 8);
INSERT INTO public.users VALUES ('user_1768482529043', 5, 3);
INSERT INTO public.users VALUES ('user_1768482423932', 2, 2);
INSERT INTO public.users VALUES ('user_1768481165270', 5, 5);
INSERT INTO public.users VALUES ('Sipularang', 0, NULL);
INSERT INTO public.users VALUES ('user_1768482423933', 5, 4);
INSERT INTO public.users VALUES ('user_1768481254350', 2, 8);
INSERT INTO public.users VALUES ('user_1768482492281', 2, 8);
INSERT INTO public.users VALUES ('user_1768481254351', 5, 6);
INSERT INTO public.users VALUES ('user_1768483083919', 0, NULL);
INSERT INTO public.users VALUES ('user_1768483083918', 0, NULL);
INSERT INTO public.users VALUES ('user_1768481258165', 2, 6);
INSERT INTO public.users VALUES ('user_1768482429084', 2, 6);
INSERT INTO public.users VALUES ('user_1768482492282', 5, 8);
INSERT INTO public.users VALUES ('user_1768481258166', 5, 8);
INSERT INTO public.users VALUES ('user_1768482429085', 5, 1);
INSERT INTO public.users VALUES ('user_1768481260498', 2, 2);
INSERT INTO public.users VALUES ('user_1768483223115', 0, NULL);
INSERT INTO public.users VALUES ('user_1768483223114', 0, NULL);
INSERT INTO public.users VALUES ('user_1768481260499', 5, 2);
INSERT INTO public.users VALUES ('user_1768482431021', 2, 5);
INSERT INTO public.users VALUES ('user_1768481680282', 2, 258);
INSERT INTO public.users VALUES ('user_1768483228574', 0, NULL);
INSERT INTO public.users VALUES ('user_1768482494468', 2, 7);
INSERT INTO public.users VALUES ('user_1768481680283', 5, 18);
INSERT INTO public.users VALUES ('user_1768482431022', 5, 2);
INSERT INTO public.users VALUES ('user_1768483228573', 0, NULL);
INSERT INTO public.users VALUES ('user_1768482494469', 5, 5);
INSERT INTO public.users VALUES ('user_1768482476822', 2, 7);
INSERT INTO public.users VALUES ('Yan', 1, 3);
INSERT INTO public.users VALUES ('user_1768482476823', 5, 2);
INSERT INTO public.users VALUES ('user_1768483312563', 0, NULL);
INSERT INTO public.users VALUES ('user_1768483312562', 0, NULL);
INSERT INTO public.users VALUES ('user_1768482478758', 2, 4);
INSERT INTO public.users VALUES ('user_1768483377626', 0, NULL);
INSERT INTO public.users VALUES ('user_1768482478759', 5, 4);
INSERT INTO public.users VALUES ('user_1768482510622', 2, 7);
INSERT INTO public.users VALUES ('user_1768483377625', 0, NULL);
INSERT INTO public.users VALUES ('', 0, NULL);
INSERT INTO public.users VALUES ('user_1768482480760', 2, 5);
INSERT INTO public.users VALUES ('user_1768482510623', 5, 2);
INSERT INTO public.users VALUES ('user_1768482480761', 5, 1);
INSERT INTO public.users VALUES ('user_1768483607664', 0, NULL);
INSERT INTO public.users VALUES ('user_1768483607663', 0, NULL);
INSERT INTO public.users VALUES ('user_1768482483695', 2, 9);
INSERT INTO public.users VALUES ('user_1768483643930', 0, NULL);
INSERT INTO public.users VALUES ('user_1768482525386', 2, 6);
INSERT INTO public.users VALUES ('user_1768482483696', 5, 4);
INSERT INTO public.users VALUES ('user_1768483643929', 0, NULL);
INSERT INTO public.users VALUES ('user_1768483902766', 5, 116);
INSERT INTO public.users VALUES ('user_1768482525387', 5, 3);
INSERT INTO public.users VALUES ('user_1768482527253', 2, 2);
INSERT INTO public.users VALUES ('user_1768483794928', 2, 761);
INSERT INTO public.users VALUES ('user_1768482527254', 5, 6);
INSERT INTO public.users VALUES ('user_1768483794929', 5, 177);
INSERT INTO public.users VALUES ('user_1768483834056', 2, 419);
INSERT INTO public.users VALUES ('user_1768483834057', 5, 73);
INSERT INTO public.users VALUES ('Rayyan', 8, 5);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (username);


--
-- PostgreSQL database dump complete
--

