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
-- Name: game_info; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.game_info (
    user_id integer,
    times_played integer,
    number_of_guesses integer
);


ALTER TABLE public.game_info OWNER TO freecodecamp;

--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    name character varying(22) NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: game_info; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.game_info VALUES (4, 1, 808);
INSERT INTO public.game_info VALUES (4, 1, 262);
INSERT INTO public.game_info VALUES (5, 1, 722);
INSERT INTO public.game_info VALUES (5, 1, 930);
INSERT INTO public.game_info VALUES (4, 1, 860);
INSERT INTO public.game_info VALUES (4, 1, 447);
INSERT INTO public.game_info VALUES (4, 1, 403);
INSERT INTO public.game_info VALUES (6, 1, 496);
INSERT INTO public.game_info VALUES (6, 1, 418);
INSERT INTO public.game_info VALUES (7, 1, 427);
INSERT INTO public.game_info VALUES (7, 1, 821);
INSERT INTO public.game_info VALUES (6, 1, 172);
INSERT INTO public.game_info VALUES (6, 1, 562);
INSERT INTO public.game_info VALUES (6, 1, 658);
INSERT INTO public.game_info VALUES (8, 1, 800);
INSERT INTO public.game_info VALUES (8, 1, 772);
INSERT INTO public.game_info VALUES (9, 1, 92);
INSERT INTO public.game_info VALUES (9, 1, 717);
INSERT INTO public.game_info VALUES (8, 1, 86);
INSERT INTO public.game_info VALUES (8, 1, 858);
INSERT INTO public.game_info VALUES (8, 1, 312);
INSERT INTO public.game_info VALUES (10, 1, 11);
INSERT INTO public.game_info VALUES (10, 1, 33);
INSERT INTO public.game_info VALUES (11, 1, 911);
INSERT INTO public.game_info VALUES (11, 1, 356);
INSERT INTO public.game_info VALUES (12, 1, 164);
INSERT INTO public.game_info VALUES (12, 1, 286);
INSERT INTO public.game_info VALUES (11, 1, 713);
INSERT INTO public.game_info VALUES (11, 1, 912);
INSERT INTO public.game_info VALUES (11, 1, 254);
INSERT INTO public.game_info VALUES (13, NULL, 141);
INSERT INTO public.game_info VALUES (13, NULL, 915);
INSERT INTO public.game_info VALUES (14, NULL, 350);
INSERT INTO public.game_info VALUES (14, NULL, 435);
INSERT INTO public.game_info VALUES (13, NULL, 276);
INSERT INTO public.game_info VALUES (13, NULL, 286);
INSERT INTO public.game_info VALUES (13, NULL, 959);
INSERT INTO public.game_info VALUES (15, NULL, 306);
INSERT INTO public.game_info VALUES (15, NULL, 873);
INSERT INTO public.game_info VALUES (16, NULL, 476);
INSERT INTO public.game_info VALUES (16, NULL, 641);
INSERT INTO public.game_info VALUES (15, NULL, 280);
INSERT INTO public.game_info VALUES (15, NULL, 740);
INSERT INTO public.game_info VALUES (15, NULL, 230);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES ('user_1783694221424', 4);
INSERT INTO public.users VALUES ('user_1783694221423', 5);
INSERT INTO public.users VALUES ('user_1783694592814', 6);
INSERT INTO public.users VALUES ('user_1783694592813', 7);
INSERT INTO public.users VALUES ('user_1783694616343', 8);
INSERT INTO public.users VALUES ('user_1783694616342', 9);
INSERT INTO public.users VALUES ('vansh', 10);
INSERT INTO public.users VALUES ('user_1783694999871', 11);
INSERT INTO public.users VALUES ('user_1783694999870', 12);
INSERT INTO public.users VALUES ('user_1783695153396', 13);
INSERT INTO public.users VALUES ('user_1783695153395', 14);
INSERT INTO public.users VALUES ('user_1783695381153', 15);
INSERT INTO public.users VALUES ('user_1783695381152', 16);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 16, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: game_info game_info_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.game_info
    ADD CONSTRAINT game_info_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

