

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

DROP DATABASE worldcup;

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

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


CREATE TABLE public.games (
    game_id integer NOT NULL,
    year integer NOT NULL,
    round character varying(100) NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;


CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;


ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;



CREATE TABLE public.teams (
    team_id integer NOT NULL,
    name character varying(100) NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;


CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;


ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;



ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);



ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);



INSERT INTO public.games VALUES (1, 2018, 'Final', 14, 7, 4, 2);
INSERT INTO public.games VALUES (2, 2018, 'Third Place', 16, 17, 2, 0);
INSERT INTO public.games VALUES (3, 2018, 'Semi-Final', 7, 17, 2, 1);
INSERT INTO public.games VALUES (4, 2018, 'Semi-Final', 14, 16, 1, 0);
INSERT INTO public.games VALUES (5, 2018, 'Quarter-Final', 7, 19, 3, 2);
INSERT INTO public.games VALUES (6, 2018, 'Quarter-Final', 17, 9, 2, 0);
INSERT INTO public.games VALUES (7, 2018, 'Quarter-Final', 16, 20, 2, 1);
INSERT INTO public.games VALUES (8, 2018, 'Quarter-Final', 14, 3, 2, 0);
INSERT INTO public.games VALUES (9, 2018, 'Eighth-Final', 17, 2, 2, 1);
INSERT INTO public.games VALUES (10, 2018, 'Eighth-Final', 9, 6, 1, 0);
INSERT INTO public.games VALUES (11, 2018, 'Eighth-Final', 16, 22, 3, 2);
INSERT INTO public.games VALUES (12, 2018, 'Eighth-Final', 20, 13, 2, 0);
INSERT INTO public.games VALUES (13, 2018, 'Eighth-Final', 7, 15, 2, 1);
INSERT INTO public.games VALUES (14, 2018, 'Eighth-Final', 19, 24, 2, 1);
INSERT INTO public.games VALUES (15, 2018, 'Eighth-Final', 3, 1, 2, 1);
INSERT INTO public.games VALUES (16, 2018, 'Eighth-Final', 14, 5, 4, 3);
INSERT INTO public.games VALUES (17, 2014, 'Final', 11, 5, 1, 0);
INSERT INTO public.games VALUES (18, 2014, 'Third Place', 23, 20, 3, 0);
INSERT INTO public.games VALUES (19, 2014, 'Semi-Final', 5, 23, 1, 0);
INSERT INTO public.games VALUES (20, 2014, 'Semi-Final', 11, 20, 7, 1);
INSERT INTO public.games VALUES (21, 2014, 'Quarter-Final', 23, 8, 1, 0);
INSERT INTO public.games VALUES (22, 2014, 'Quarter-Final', 5, 16, 1, 0);
INSERT INTO public.games VALUES (23, 2014, 'Quarter-Final', 20, 2, 2, 1);
INSERT INTO public.games VALUES (24, 2014, 'Quarter-Final', 11, 14, 1, 0);
INSERT INTO public.games VALUES (25, 2014, 'Eighth-Final', 20, 18, 2, 1);
INSERT INTO public.games VALUES (26, 2014, 'Eighth-Final', 2, 3, 2, 0);
INSERT INTO public.games VALUES (27, 2014, 'Eighth-Final', 14, 10, 2, 0);
INSERT INTO public.games VALUES (28, 2014, 'Eighth-Final', 11, 21, 2, 1);
INSERT INTO public.games VALUES (29, 2014, 'Eighth-Final', 23, 13, 2, 1);
INSERT INTO public.games VALUES (30, 2014, 'Eighth-Final', 8, 12, 2, 1);
INSERT INTO public.games VALUES (31, 2014, 'Eighth-Final', 5, 6, 1, 0);
INSERT INTO public.games VALUES (32, 2014, 'Eighth-Final', 16, 4, 2, 1);



INSERT INTO public.teams VALUES (1, 'Portugal');
INSERT INTO public.teams VALUES (2, 'Colombia');
INSERT INTO public.teams VALUES (3, 'Uruguay');
INSERT INTO public.teams VALUES (4, 'United States');
INSERT INTO public.teams VALUES (5, 'Argentina');
INSERT INTO public.teams VALUES (6, 'Switzerland');
INSERT INTO public.teams VALUES (7, 'Croatia');
INSERT INTO public.teams VALUES (8, 'Costa Rica');
INSERT INTO public.teams VALUES (9, 'Sweden');
INSERT INTO public.teams VALUES (10, 'Nigeria');
INSERT INTO public.teams VALUES (11, 'Germany');
INSERT INTO public.teams VALUES (12, 'Greece');
INSERT INTO public.teams VALUES (13, 'Mexico');
INSERT INTO public.teams VALUES (14, 'France');
INSERT INTO public.teams VALUES (15, 'Denmark');
INSERT INTO public.teams VALUES (16, 'Belgium');
INSERT INTO public.teams VALUES (17, 'England');
INSERT INTO public.teams VALUES (18, 'Chile');
INSERT INTO public.teams VALUES (19, 'Russia');
INSERT INTO public.teams VALUES (20, 'Brazil');
INSERT INTO public.teams VALUES (21, 'Algeria');
INSERT INTO public.teams VALUES (22, 'Japan');
INSERT INTO public.teams VALUES (23, 'Netherlands');
INSERT INTO public.teams VALUES (24, 'Spain');




SELECT pg_catalog.setval('public.games_game_id_seq', 32, true);



SELECT pg_catalog.setval('public.teams_team_id_seq', 24, true);



ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);




ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_name_key UNIQUE (name);




ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);



ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_opponent_id_fkey FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);




ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_winner_id_fkey FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);




