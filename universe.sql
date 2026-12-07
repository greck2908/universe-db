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
    name character varying(100) NOT NULL,
    galaxy_type text NOT NULL,
    distance_ly numeric(12,2) NOT NULL,
    is_visible boolean DEFAULT false NOT NULL,
    discovered_year integer NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.galaxy ALTER COLUMN galaxy_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.galaxy_galaxy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: mission; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.mission (
    mission_id integer NOT NULL,
    name character varying(100) NOT NULL,
    agency text NOT NULL,
    launch_year integer NOT NULL,
    is_active boolean NOT NULL
);


ALTER TABLE public.mission OWNER TO freecodecamp;

--
-- Name: mission_mission_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.mission ALTER COLUMN mission_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.mission_mission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km integer NOT NULL,
    is_spherical boolean NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.moon ALTER COLUMN moon_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.moon_moon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    planet_type text NOT NULL,
    orbital_period_days numeric(10,2) NOT NULL,
    has_rings boolean DEFAULT false NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.planet ALTER COLUMN planet_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.planet_planet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    spectral_type character varying(10) NOT NULL,
    mass_solar numeric(8,3) NOT NULL,
    is_variable boolean DEFAULT false NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.star ALTER COLUMN star_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.star_star_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (1, 'Milky Way', 'Spiral', 0.00, true, 1610);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (2, 'Andromeda', 'Spiral', 2537000.00, true, 964);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (3, 'Triangulum', 'Spiral', 2730000.00, true, 1654);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (4, 'Sombrero', 'Lenticular', 29350000.00, true, 1781);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (5, 'Whirlpool', 'Spiral', 23000000.00, true, 1773);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (6, 'Pinwheel', 'Spiral', 21000000.00, true, 1781);


--
-- Data for Name: mission; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.mission OVERRIDING SYSTEM VALUE VALUES (1, 'Aurora', 'Asteria Agency', 2024, true);
INSERT INTO public.mission OVERRIDING SYSTEM VALUE VALUES (2, 'Farpoint', 'Cosmos Research', 2020, false);
INSERT INTO public.mission OVERRIDING SYSTEM VALUE VALUES (3, 'Blue Horizon', 'Orbital Science', 2026, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (1, 'Deimos', 1, 12, false);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (2, 'Phobos', 1, 22, false);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (3, 'Luna', 2, 3474, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (4, 'Eris', 3, 1800, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (5, 'Thalos', 3, 2100, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (6, 'Mira', 4, 600, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (7, 'Ione', 4, 900, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (8, 'Cress', 5, 1700, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (9, 'Aster', 5, 2500, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (10, 'Numa', 6, 500, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (11, 'Pella', 6, 700, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (12, 'Silex', 7, 1200, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (13, 'Varda', 7, 1900, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (14, 'Moss', 8, 300, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (15, 'Tarin', 8, 400, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (16, 'Nix', 9, 950, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (17, 'Oru', 10, 800, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (18, 'Tess', 11, 400, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (19, 'Rill', 11, 550, true);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (20, 'Eon', 12, 650, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (1, 'Ares', 1, 'Terrestrial', 687.00, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (2, 'Terra', 1, 'Terrestrial', 365.25, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (3, 'Neris', 2, 'Gas giant', 900.00, true);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (4, 'Lyra', 2, 'Terrestrial', 120.00, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (5, 'Pavo', 3, 'Gas giant', 700.00, true);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (6, 'Orin', 3, 'Terrestrial', 80.00, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (7, 'Dionea', 4, 'Gas giant', 500.00, true);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (8, 'Ceto', 4, 'Terrestrial', 45.00, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (9, 'Vela', 5, 'Gas giant', 800.00, true);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (10, 'Koru', 5, 'Terrestrial', 200.00, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (11, 'Mero', 6, 'Gas giant', 600.00, true);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (12, 'Sora', 6, 'Terrestrial', 30.00, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (1, 'Sol', 1, 'G2V', 1.000, false);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (2, 'Sirius', 2, 'A1V', 2.063, false);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (3, 'Vega', 3, 'A0V', 2.135, true);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (4, 'Rigel', 4, 'B8Ia', 21.000, true);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (5, 'Polaris', 5, 'F7Ib', 5.400, true);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (6, 'Altair', 6, 'A7V', 1.790, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: mission_mission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.mission_mission_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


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
-- Name: mission mission_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_name_key UNIQUE (name);


--
-- Name: mission mission_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_pkey PRIMARY KEY (mission_id);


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

