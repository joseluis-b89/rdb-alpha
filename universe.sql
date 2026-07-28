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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    amm_celestial_corpses numeric,
    amm_moons integer,
    amm_planets integer,
    has_planets boolean NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    has_planet boolean,
    planet_id integer NOT NULL,
    lunita text
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    has_moon boolean,
    star_id integer NOT NULL,
    numero_planeta smallint
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: space_stations; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.space_stations (
    name character varying(50) NOT NULL,
    space_stations_id integer NOT NULL,
    prueba text NOT NULL
);


ALTER TABLE public.space_stations OWNER TO freecodecamp;

--
-- Name: space_stations_ss_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.space_stations_ss_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.space_stations_ss_id_seq OWNER TO freecodecamp;

--
-- Name: space_stations_ss_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.space_stations_ss_id_seq OWNED BY public.space_stations.space_stations_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_id integer NOT NULL,
    prueba_star text,
    numeric_star numeric
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: space_stations space_stations_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_stations ALTER COLUMN space_stations_id SET DEFAULT nextval('public.space_stations_ss_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'galaxy 1', NULL, NULL, NULL, true);
INSERT INTO public.galaxy VALUES (2, 'Galexy 2', NULL, NULL, NULL, true);
INSERT INTO public.galaxy VALUES (3, 'Galexon 3', NULL, NULL, NULL, true);
INSERT INTO public.galaxy VALUES (4, 'pepi', NULL, NULL, NULL, true);
INSERT INTO public.galaxy VALUES (5, 'popi', NULL, NULL, NULL, true);
INSERT INTO public.galaxy VALUES (6, 'pupi zanetti', NULL, NULL, NULL, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna 1', NULL, 3, NULL);
INSERT INTO public.moon VALUES (2, 'Luna 2', NULL, 3, NULL);
INSERT INTO public.moon VALUES (3, 'Luna 3', NULL, 3, NULL);
INSERT INTO public.moon VALUES (4, 'depi', NULL, 3, NULL);
INSERT INTO public.moon VALUES (5, 'dopi', NULL, 3, NULL);
INSERT INTO public.moon VALUES (6, 'dupi fanetti', NULL, 3, NULL);
INSERT INTO public.moon VALUES (7, 'sosi', NULL, 3, NULL);
INSERT INTO public.moon VALUES (8, 'supi', NULL, 3, NULL);
INSERT INTO public.moon VALUES (9, 'gachi', NULL, 3, NULL);
INSERT INTO public.moon VALUES (10, 'pachi', NULL, 3, NULL);
INSERT INTO public.moon VALUES (11, 'sochi', NULL, 3, NULL);
INSERT INTO public.moon VALUES (12, 'sole', NULL, 3, NULL);
INSERT INTO public.moon VALUES (13, 'silveyra', NULL, 3, NULL);
INSERT INTO public.moon VALUES (14, 'y uno', NULL, 3, NULL);
INSERT INTO public.moon VALUES (15, 'mas', NULL, 3, NULL);
INSERT INTO public.moon VALUES (16, 'creo', NULL, 3, NULL);
INSERT INTO public.moon VALUES (17, 'que ya esta', NULL, 3, NULL);
INSERT INTO public.moon VALUES (18, 'aca', NULL, 3, NULL);
INSERT INTO public.moon VALUES (19, 'sigo', NULL, 3, NULL);
INSERT INTO public.moon VALUES (20, 'inventando', NULL, 3, NULL);
INSERT INTO public.moon VALUES (21, 'nombres', NULL, 3, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Planeta 1', NULL, 2, NULL);
INSERT INTO public.planet VALUES (2, 'Planeta 2', NULL, 2, NULL);
INSERT INTO public.planet VALUES (3, 'Planeta 3', NULL, 2, NULL);
INSERT INTO public.planet VALUES (4, 'depi', NULL, 2, NULL);
INSERT INTO public.planet VALUES (5, 'dopi', NULL, 2, NULL);
INSERT INTO public.planet VALUES (6, 'dupi fanetti', NULL, 2, NULL);
INSERT INTO public.planet VALUES (7, 'sosi', NULL, 2, NULL);
INSERT INTO public.planet VALUES (8, 'supi', NULL, 2, NULL);
INSERT INTO public.planet VALUES (9, 'gachi', NULL, 2, NULL);
INSERT INTO public.planet VALUES (10, 'pachi', NULL, 2, NULL);
INSERT INTO public.planet VALUES (11, 'sochi', NULL, 2, NULL);
INSERT INTO public.planet VALUES (12, 'sole', NULL, 2, NULL);
INSERT INTO public.planet VALUES (13, 'silveyra', NULL, 2, NULL);
INSERT INTO public.planet VALUES (14, 'y uno', NULL, 2, NULL);
INSERT INTO public.planet VALUES (15, 'mas', NULL, 2, NULL);
INSERT INTO public.planet VALUES (16, 'creo', NULL, 2, NULL);
INSERT INTO public.planet VALUES (17, 'que ya esta', NULL, 2, NULL);


--
-- Data for Name: space_stations; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.space_stations VALUES ('pi 1', 1, 'Esto es una estacion espacial');
INSERT INTO public.space_stations VALUES ('wi 2', 2, 'Esto es una estacion espacial');
INSERT INTO public.space_stations VALUES ('Gi 3', 3, 'Esto es una estacion espacial');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Star 1', 1, NULL, NULL);
INSERT INTO public.star VALUES (2, 'Star 2', 1, NULL, NULL);
INSERT INTO public.star VALUES (3, 'Star 3', 1, NULL, NULL);
INSERT INTO public.star VALUES (4, 'fepi', 1, NULL, NULL);
INSERT INTO public.star VALUES (5, 'fopi', 1, NULL, NULL);
INSERT INTO public.star VALUES (6, 'fupi fanetti', 1, NULL, NULL);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 17, true);


--
-- Name: space_stations_ss_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.space_stations_ss_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: space_stations space_stations_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_stations
    ADD CONSTRAINT space_stations_name_key UNIQUE (name);


--
-- Name: space_stations space_stations_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_stations
    ADD CONSTRAINT space_stations_pkey PRIMARY KEY (space_stations_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

