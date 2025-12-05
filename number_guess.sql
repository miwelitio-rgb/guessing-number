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
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer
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
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'miguel', 1, 12);
INSERT INTO public.users VALUES (3, 'user_1764971175986', 2, 534);
INSERT INTO public.users VALUES (2, 'user_1764971175987', 5, 508);
INSERT INTO public.users VALUES (19, 'user_1764971856401', 2, 587);
INSERT INTO public.users VALUES (5, 'user_1764971266415', 2, 485);
INSERT INTO public.users VALUES (18, 'user_1764971856402', 5, 195);
INSERT INTO public.users VALUES (4, 'user_1764971266416', 5, 251);
INSERT INTO public.users VALUES (7, 'user_1764971391657', 2, 497);
INSERT INTO public.users VALUES (21, 'user_1764971946240', 2, 480);
INSERT INTO public.users VALUES (6, 'user_1764971391658', 5, 4);
INSERT INTO public.users VALUES (20, 'user_1764971946241', 5, 23);
INSERT INTO public.users VALUES (9, 'user_1764971436115', 2, 93);
INSERT INTO public.users VALUES (8, 'user_1764971436116', 5, 132);
INSERT INTO public.users VALUES (11, 'user_1764971484000', 2, 296);
INSERT INTO public.users VALUES (23, 'user_1764971985362', 2, 280);
INSERT INTO public.users VALUES (10, 'user_1764971484001', 5, 72);
INSERT INTO public.users VALUES (22, 'user_1764971985363', 5, 700);
INSERT INTO public.users VALUES (13, 'user_1764971651242', 2, 267);
INSERT INTO public.users VALUES (12, 'user_1764971651243', 5, 294);
INSERT INTO public.users VALUES (25, 'user_1764972041253', 2, 516);
INSERT INTO public.users VALUES (15, 'user_1764971692334', 2, 37);
INSERT INTO public.users VALUES (14, 'user_1764971692336', 5, 188);
INSERT INTO public.users VALUES (24, 'user_1764972041254', 5, 351);
INSERT INTO public.users VALUES (17, 'user_1764971782952', 2, 39);
INSERT INTO public.users VALUES (16, 'user_1764971782953', 5, 231);
INSERT INTO public.users VALUES (27, 'user_1764972098904', 2, 5);
INSERT INTO public.users VALUES (26, 'user_1764972098905', 5, 108);
INSERT INTO public.users VALUES (29, 'user_1764972227241', 2, 220);
INSERT INTO public.users VALUES (28, 'user_1764972227242', 5, 218);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 29, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

