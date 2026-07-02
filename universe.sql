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
-- Name: blackhole; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.blackhole (
    blackhole_id integer NOT NULL,
    name character varying(30) NOT NULL,
    type character varying(60),
    distance_from_earth_lightyears numeric,
    supermassive boolean
);


ALTER TABLE public.blackhole OWNER TO freecodecamp;

--
-- Name: blackhole_blackhole_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.blackhole_blackhole_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.blackhole_blackhole_id_seq OWNER TO freecodecamp;

--
-- Name: blackhole_blackhole_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.blackhole_blackhole_id_seq OWNED BY public.blackhole.blackhole_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_type character varying(30),
    age_in_billions_of_years numeric,
    has_smb boolean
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
    name character varying(30) NOT NULL,
    age_in_millions_of_years numeric,
    orbit_type character varying(60),
    planet_id integer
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
    name character varying(30) NOT NULL,
    planet_type character varying(60),
    description text,
    star_id integer,
    num_moons integer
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
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    star_type character varying(60),
    num_planets integer,
    galaxy_id integer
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
-- Name: blackhole blackhole_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole ALTER COLUMN blackhole_id SET DEFAULT nextval('public.blackhole_blackhole_id_seq'::regclass);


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
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: blackhole; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.blackhole VALUES (1, 'Sagittarius A*', 'Supermassive', 0.026, true);
INSERT INTO public.blackhole VALUES (2, 'M87*', 'Supermassive', 53.5, true);
INSERT INTO public.blackhole VALUES (3, 'Centaurus A*', 'Supermassive', 12.0, true);
INSERT INTO public.blackhole VALUES (4, 'M33-X7', 'Stellar-Mass Binary', 3.0, false);
INSERT INTO public.blackhole VALUES (5, 'Cygnus X-1', 'Stellar-Mass', 0.006, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred Spiral', 13.61, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 10.00, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 12.00, false);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'Ellipical', 13.20, true);
INSERT INTO public.galaxy VALUES (5, 'Large Magellantic Cloud', 'Maggelantic spiral', 13.01, false);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 'Lenticular', 13.00, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 4425, 'Prograde', 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 4500, 'Tidally Locked Prograde', 1);
INSERT INTO public.moon VALUES (3, 'Deimos', 4500, 'Prograde Circular', 4);
INSERT INTO public.moon VALUES (4, 'Io', 4503, 'Synchronous', 5);
INSERT INTO public.moon VALUES (5, 'Europa', 4503, 'Synchronous', 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 4503, 'Synchronous', 2);
INSERT INTO public.moon VALUES (7, 'Callisto', 4503, 'Synchronous', 5);
INSERT INTO public.moon VALUES (8, 'Titan', 4500, 'Prograde Elliptical', 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 4500, 'Prograde Coplanar', 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 4500, 'Resonant', 6);
INSERT INTO public.moon VALUES (11, 'Ariel', 4513, 'Prograde Circular', 7);
INSERT INTO public.moon VALUES (12, 'Umbriel', 4513, 'Prograde Circular', 7);
INSERT INTO public.moon VALUES (13, 'Triton', 4500, 'Retrograde Inclined', 8);
INSERT INTO public.moon VALUES (14, 'Proteus', 4500, 'Prograde Equatorial', 8);
INSERT INTO public.moon VALUES (15, 'Neri', 4000, 'Highly Eccentric Retrograde', 9);
INSERT INTO public.moon VALUES (16, 'Vandor', 3500, 'Prograde Circular', 9);
INSERT INTO public.moon VALUES (17, 'Krypton-Prime', 2500, 'Tidally Locked Prograde', 10);
INSERT INTO public.moon VALUES (18, 'Aethel', 1200, 'Highly Inclined Polar', 11);
INSERT INTO public.moon VALUES (19, 'Erebos', 4100, 'Chaotic Elliptical', 12);
INSERT INTO public.moon VALUES (20, 'Nyx-Minor', 3800, 'Prograde Circular', 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Terrestrial', 'The smallest and closest planet to the Sun.', 1, 0);
INSERT INTO public.planet VALUES (2, 'Venus', 'Terrestrial', 'Has a thick, toxic atmosphere trapping intense heat.', 1, 0);
INSERT INTO public.planet VALUES (3, 'Earth', 'Terrestrial', 'Our home planet and the only known world with life.', 1, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Terrestrial', 'A dusty, cold desert world with a very thin atmosphere.', 1, 2);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas Giant', 'The largest planet in our solar system with a Great Red Spot.', 1, 95);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas Giant', 'Adorned with a dazzling, complex system of icy rings.', 1, 146);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice Giant', 'An ice giant that rotates completely on its side.', 1, 28);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Ice Giant', 'A dark, cold world whipped by supersonic winds.', 1, 16);
INSERT INTO public.planet VALUES (9, 'PA-99-N2 b', 'Gas Giant / Rogue Candidate', 'A massive exoplanet candidate detected via pixel-lensing.', 2, 0);
INSERT INTO public.planet VALUES (10, 'M33-X7 b', 'Chthonian / Hypothetical', 'A scorched planetary remnant close to a massive binary system.', 3, 0);
INSERT INTO public.planet VALUES (11, 'M87-Exo1', 'Super-Jupiter', 'A massive gas giant surviving extreme radiation fields.', 4, 0);
INSERT INTO public.planet VALUES (12, 'CenA-Proto1', 'Protoplanet', 'A young world forming inside a dense starburst dust lane.', 5, 0);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'The Sun', 'Yellow Dwarf', 8, 1);
INSERT INTO public.star VALUES (2, 'PA 99', 'Red Giant', 1, 2);
INSERT INTO public.star VALUES (3, 'M33 Companion', 'Blue o-type star', 0, 3);
INSERT INTO public.star VALUES (4, 'M87-Hyperstar', 'Blue Supergiant', 4, 4);
INSERT INTO public.star VALUES (5, 'NGC 5212-8S', 'Red Supergiant', 3, 5);
INSERT INTO public.star VALUES (6, 'WOH G64', 'Red Supergiant', 0, 6);


--
-- Name: blackhole_blackhole_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.blackhole_blackhole_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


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
-- Name: blackhole blackhole_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_name_key UNIQUE (name);


--
-- Name: blackhole blackhole_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_pkey PRIMARY KEY (blackhole_id);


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

