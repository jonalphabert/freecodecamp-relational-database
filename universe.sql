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
    type character varying(50) NOT NULL,
    description text,
    num_stars integer NOT NULL,
    distance_from_earth numeric(14,2),
    is_spiral boolean DEFAULT false NOT NULL,
    discovered_year integer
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    radius_km numeric(12,3) NOT NULL,
    is_geologically_active boolean DEFAULT false NOT NULL,
    discovered_by character varying(100),
    orbital_period_days integer NOT NULL,
    notes text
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
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    planet_type_id integer,
    mass numeric(14,8) NOT NULL,
    radius_km numeric(12,3) NOT NULL,
    has_life boolean DEFAULT false NOT NULL,
    orbital_period_days integer NOT NULL,
    atmosphere text,
    distance_from_earth numeric(14,2),
    description text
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
-- Name: planet_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_type (
    planet_type_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    is_gas_giant boolean NOT NULL
);


ALTER TABLE public.planet_type OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_type_planet_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_type_planet_type_id_seq OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_type_planet_type_id_seq OWNED BY public.planet_type.planet_type_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    spectral_type character varying(10) NOT NULL,
    mass numeric(14,6) NOT NULL,
    age_million_years integer NOT NULL,
    is_variable boolean DEFAULT false NOT NULL,
    luminosity numeric(14,6)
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
-- Name: planet_type planet_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type ALTER COLUMN planet_type_id SET DEFAULT nextval('public.planet_type_planet_type_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred Spiral', 'Our home galaxy', 100000000, 0.00, true, 1924);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 'Nearest large spiral', 200000000, 2537000.00, true, 1764);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 'Smaller neighbor', 40000000, 3000000.00, true, 1654);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Unbarred Spiral', 'Bright bulge', 80000000, 29000000.00, false, 1781);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Grand-design Spiral', 'Interacting galaxy', 50000000, 23000000.00, true, 1773);
INSERT INTO public.galaxy VALUES (6, 'Messier87', 'Elliptical', 'Supergiant elliptical', 1000000000, 53000000.00, false, 1781);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 3, 1737.100, false, 'Antiquity', 27, 'Earth moon');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 11.267, false, 'Asaph Hall', 0, 'Mars inner moon');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 6.200, false, 'Asaph Hall', 1, 'Mars outer moon');
INSERT INTO public.moon VALUES (4, 'Europa', 8, 1560.800, true, 'Galileo', 4, 'Icy, subsurface ocean');
INSERT INTO public.moon VALUES (5, 'Ganymede', 8, 2634.100, true, 'Galileo', 7, 'Largest moon');
INSERT INTO public.moon VALUES (6, 'Callisto', 8, 2410.300, false, 'Galileo', 17, 'Heavily cratered');
INSERT INTO public.moon VALUES (7, 'Io', 8, 1821.600, true, 'Galileo', 2, 'Volcanically active');
INSERT INTO public.moon VALUES (8, 'Titan', 9, 2575.500, true, 'Huygens', 16, 'Thick atmosphere');
INSERT INTO public.moon VALUES (9, 'Enceladus', 11, 252.100, true, 'William Herschel', 1, 'Cryovolcanism');
INSERT INTO public.moon VALUES (10, 'Mimas', 11, 198.200, false, 'William Herschel', 1, 'Herschel crater');
INSERT INTO public.moon VALUES (11, 'Rhea', 9, 763.800, false, 'Giovanni Cassini', 5, '');
INSERT INTO public.moon VALUES (12, 'Iapetus', 9, 734.500, false, 'Giovanni Cassini', 79, 'Equatorial ridge');
INSERT INTO public.moon VALUES (13, 'Moon-A', 1, 50.000, false, 'Surveyor', 10, 'Example moon A');
INSERT INTO public.moon VALUES (14, 'Moon-B', 1, 45.000, false, 'Surveyor', 12, 'Example moon B');
INSERT INTO public.moon VALUES (15, 'Proxima-m1', 5, 30.000, false, 'Telescope', 5, '');
INSERT INTO public.moon VALUES (16, 'Alpha-m1', 6, 120.000, false, 'Observer', 50, '');
INSERT INTO public.moon VALUES (17, 'Andro-m1', 7, 80.000, false, 'Survey', 20, '');
INSERT INTO public.moon VALUES (18, 'Tri-m1', 8, 60.000, false, 'Survey', 15, '');
INSERT INTO public.moon VALUES (19, 'Sombr-m1', 9, 90.000, false, 'Survey', 25, '');
INSERT INTO public.moon VALUES (20, 'Dwarf-m1', 12, 5.000, false, 'Telescope', 2, '');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (12, 'Dwarf-1', 5, 4, 0.00200000, 500.000, false, 120, 'None', NULL, NULL);
INSERT INTO public.planet VALUES (6, 'AlphaCenAb', 3, 2, 317.80000000, 69911.000, false, 4333, 'H2-He', 4.37, NULL);
INSERT INTO public.planet VALUES (7, 'Andro-Planet1', 4, 1, 0.50000000, 5000.000, false, 400, 'Thin', 2537.00, NULL);
INSERT INTO public.planet VALUES (9, 'Sombr-Planet1', 6, 1, 2.50000000, 9000.000, false, 900, 'CO2', 29000.00, NULL);
INSERT INTO public.planet VALUES (10, 'Gas-Neighbor', 3, 2, 150.00000000, 50000.000, false, 2000, 'H2-He', 4.37, NULL);
INSERT INTO public.planet VALUES (1, 'Mercury-1', 1, 1, 0.05530000, 2439.700, false, 88, 'Thin', 57.91, 'Smallest planet, closest to the star');
INSERT INTO public.planet VALUES (2, 'Venus-1', 1, 1, 0.81500000, 6051.800, false, 225, 'Thick CO2', 108.21, 'Hot and toxic atmosphere');
INSERT INTO public.planet VALUES (3, 'Earth-1', 1, 1, 1.00000000, 6371.000, true, 365, 'N2-O2', 149.60, 'Blue planet with life and water');
INSERT INTO public.planet VALUES (4, 'Mars-1', 1, 1, 0.10700000, 3389.500, false, 687, 'Thin CO2', 227.92, 'Red planet with massive volcano');
INSERT INTO public.planet VALUES (5, 'Proxima-b', 2, 1, 1.27000000, 7000.000, false, 11, 'Unknown', 4.24, 'Potentially habitable exoplanet');
INSERT INTO public.planet VALUES (8, 'Tri-Planet1', 5, 2, 95.00000000, 60000.000, false, 1200, 'H2-He', 3000.00, 'Ancient gas giant system');
INSERT INTO public.planet VALUES (11, 'Ice-Body-1', 4, 3, 14.00000000, 25000.000, false, 600, 'CH4-N2', 4.37, 'Ice giant with many moons');


--
-- Data for Name: planet_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_type VALUES (1, 'Terrestrial', 'Rocky, small', false);
INSERT INTO public.planet_type VALUES (2, 'Gas Giant', 'Large, gaseous', true);
INSERT INTO public.planet_type VALUES (3, 'Ice Giant', 'Icy large', true);
INSERT INTO public.planet_type VALUES (4, 'Dwarf', 'Small icy/rocky', false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 1, 'G2V', 1.000000, 4600, false, 1.000000);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'M5V', 0.122100, 4500, true, 0.001700);
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 1, 'G2V', 1.100000, 5000, false, 1.519000);
INSERT INTO public.star VALUES (4, 'Andromeda-1', 2, 'K3V', 0.800000, 3000, false, 0.200000);
INSERT INTO public.star VALUES (5, 'Triangulum-1', 3, 'F8V', 1.300000, 2000, false, 3.000000);
INSERT INTO public.star VALUES (6, 'Sombrero-1', 4, 'G0V', 0.950000, 6000, false, 0.900000);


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
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_type_planet_type_id_seq', 4, true);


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
-- Name: planet_type planet_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_name_key UNIQUE (name);


--
-- Name: planet_type planet_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_pkey PRIMARY KEY (planet_type_id);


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
-- Name: planet planet_planet_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_type_id_fkey FOREIGN KEY (planet_type_id) REFERENCES public.planet_type(planet_type_id);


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

