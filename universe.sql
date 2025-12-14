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
    age_in_millions_of_years integer,
    distance_from_earth numeric(10,4),
    description text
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
    name character varying(50),
    age_in_millions_of_years integer,
    distance_from_earth numeric(10,4),
    description text,
    planet_id integer NOT NULL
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
-- Name: nebulae; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.nebulae (
    nebulae_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text NOT NULL,
    distance_from_earth numeric(10,2),
    galaxy_id integer
);


ALTER TABLE public.nebulae OWNER TO freecodecamp;

--
-- Name: nebulae_nebulae_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.nebulae_nebulae_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.nebulae_nebulae_id_seq OWNER TO freecodecamp;

--
-- Name: nebulae_nebulae_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.nebulae_nebulae_id_seq OWNED BY public.nebulae.nebulae_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50),
    age_in_millions_of_years integer,
    distance_from_earth numeric(10,4),
    description text,
    has_life boolean,
    is_spherical boolean,
    star_id integer NOT NULL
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
    name character varying(50) NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth numeric(10,4),
    description text,
    galaxy_id integer NOT NULL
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
-- Name: nebulae nebulae_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebulae ALTER COLUMN nebulae_id SET DEFAULT nextval('public.nebulae_nebulae_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way Galaxy', 13600, 0.0000, 'Our home galaxy is a barred spiral galaxy containing an estimated 100-400 billion stars. It forms part of the Local Group and is thought to be one of the oldest galaxies, rotating around a supermassive black hole at its center.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda Galaxy (M31)', 10000, 2.5400, 'The closest large spiral galaxy to the Milky Way, it is also the largest in the Local Group. It is approaching us at $\sim 110 \text{ km/s}$ and is predicted to collide with the Milky Way in about 4.5 billion years, eventually merging into a single galaxy.');
INSERT INTO public.galaxy VALUES (3, 'Triangulum Galaxy (M33)', 10000, 3.2000, 'A spiral galaxy and the third-largest member of the Local Group, smaller than both the Milky Way and Andromeda. It is characterized by active star-forming regions and is possibly a gravitational companion to the larger Andromeda Galaxy.');
INSERT INTO public.galaxy VALUES (4, 'Whirlpool Galaxy (M51)', 400, 37.0000, 'A classic example of a grand design spiral galaxy, it is famous for its distinct, well-defined spiral arms. It is currently interacting with its smaller companion, NGC 5195, a process that is enhancing its star formation.');
INSERT INTO public.galaxy VALUES (5, 'Sombrero Galaxy (M104)', 12000, 31.0000, 'A beautiful, bright spiral galaxy known for its large, bright central bulge and a prominent dust lane that obscures part of its disk, giving it the appearance of a wide-brimmed hat. It contains a supermassive black hole at its core.');
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud (LMC)', 13600, 0.1600, 'A dwarf irregular galaxy orbiting the Milky Way, making it one of our closest galactic neighbors. It is home to the Tarantula Nebula, one of the most active star-forming regions in the Local Group.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 4510, 0.0026, 'Earth''s only natural satellite, responsible for ocean tides and stabilizing our planet''s axial tilt.', 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 4500, 0.0004, 'The inner and larger of Mars''s two small, irregularly shaped moons. It orbits extremely close to the planet.', 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 4500, 0.0004, 'The outer and smaller of Mars''s two moons. It is heavily cratered and has a smoother appearance due to infilling dust.', 2);
INSERT INTO public.moon VALUES (4, 'Io', 4500, 0.0042, 'The most volcanically active world in the Solar System due to intense tidal heating from Jupiter and other Galilean moons.', 13);
INSERT INTO public.moon VALUES (5, 'Europa', 4500, 0.0044, 'A world covered in a thick shell of ice, believed to harbor a vast, salty, subsurface ocean with potential for extraterrestrial life.', 13);
INSERT INTO public.moon VALUES (6, 'Ganymede', 4500, 0.0048, 'The largest moon in the Solar System (bigger than Mercury). It is the only moon known to possess its own magnetic field.', 13);
INSERT INTO public.moon VALUES (7, 'Callisto', 4500, 0.0058, 'The third-largest moon and the most heavily cratered of the Galilean moons, suggesting low geological activity since its formation.', 13);
INSERT INTO public.moon VALUES (8, 'Amalthea', 4500, 0.0041, 'The largest of Jupiter''s inner satellites. It has an irregular, reddish shape and likely consists of porous water ice.', 13);
INSERT INTO public.moon VALUES (9, 'Thebe', 4500, 0.0042, 'Located near the edge of Jupiter''s ring system, this moon acts as a source for the dust that forms Jupiter''s outer gossamer ring.', 13);
INSERT INTO public.moon VALUES (10, 'Metis', 4500, 0.0041, 'The innermost known moon of Jupiter. It is locked in an orbital resonance with the main ring system, clearing a gap in the ring.', 13);
INSERT INTO public.moon VALUES (11, 'Adrastea', 4500, 0.0040, 'A tiny, irregularly shaped moon that is the second innermost of Jupiter''s known satellites. It is the smallest of the four inner moons.', 13);
INSERT INTO public.moon VALUES (12, 'Himalia', 4500, 0.3550, 'The largest member of the Himalia group of prograde irregular satellites, thought to be fragments of a captured asteroid.', 13);
INSERT INTO public.moon VALUES (13, 'Elara', 4500, 0.3580, 'A small, prograde irregular satellite belonging to the Himalia group, known for its dark, low-albedo surface.', 13);
INSERT INTO public.moon VALUES (14, 'Pasiphae', 4500, 0.5250, 'The largest moon in the Pasiphae group of retrograde irregular satellites, likely captured by Jupiters gravity.', 13);
INSERT INTO public.moon VALUES (15, 'Carme', 4500, 0.5200, 'The namesake of the Carme group of retrograde irregular satellites, believed to be the breakup fragments of a single object.', 13);
INSERT INTO public.moon VALUES (16, 'Ananke', 4500, 0.5000, 'The namesake of the Ananke group, another set of small, retrograde satellites captured into orbit around Jupiter.', 13);
INSERT INTO public.moon VALUES (17, 'Leda', 4500, 0.3540, 'A small, prograde irregular moon belonging to the Himalia group. It has a reddish, water-ice-free surface.', 13);
INSERT INTO public.moon VALUES (18, 'Lysithea', 4500, 0.3560, 'A tiny, irregular moon from the Himalia group. It is one of the smallest moons that can be studied individually.', 13);
INSERT INTO public.moon VALUES (19, 'Sinope', 4500, 0.5300, 'A distant, dark, retrograde irregular moon from the Pasiphae group, orbiting far from the planet.', 13);
INSERT INTO public.moon VALUES (20, 'Themisto', 4500, 0.0310, 'A unique small irregular moon that orbits alone, not belonging to any recognized group of Jupiter''s satellites.', 13);


--
-- Data for Name: nebulae; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.nebulae VALUES (1, 'Orion Nebula (M42)', 'The closest massive star-forming region to Earth and one of the brightest nebulae. Its intense light is emitted by hot, young stars at its core.', 0.00, 1);
INSERT INTO public.nebulae VALUES (2, 'NGC 206', 'A vast, luminous, star-forming cloud complex within one of the spiral arms of Andromeda. It is composed of numerous young, hot, blue stars embedded in gas and dust.', 2.54, 2);
INSERT INTO public.nebulae VALUES (3, 'NGC 604', 'An enormous Emission Nebula in the Triangulum Galaxy, making it one of the largest star-forming regions in the entire Local Group of galaxies. It is significantly larger than the Orion Nebula.', 2.73, 3);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 4540, 0.0000, 'The only known world with liquid water oceans and confirmed life, located in the habitable zone.', true, true, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 4540, 0.0000, 'A cold, dusty terrestrial planet with a thin atmosphere and potential for subsurface water ice.', false, true, 1);
INSERT INTO public.planet VALUES (3, 'PSR B1620-26 b', 13000, 0.0000, 'The only confirmed planet in a globular cluster (M4). A giant planet orbiting a pulsar and a white dwarf star.', false, true, 5);
INSERT INTO public.planet VALUES (4, 'Hypothetical M4 Planet 2', 13000, 0.0000, 'A second hypothetical gas giant in the M4 cluster, potentially orbiting a single old red dwarf star.', false, true, 5);
INSERT INTO public.planet VALUES (5, 'Hypothetical SN 2011dh Survivor', 10, 23.0000, 'A gas giant that was orbiting far from the progenitor star and was ejected into interstellar space upon the supernova explosion.', false, true, 4);
INSERT INTO public.planet VALUES (6, 'Hypothetical SN 2011dh Dust Planet', 10, 23.0000, 'A hypothetical small rocky body formed from the residual dust of the supernova remnant long after the initial blast.', false, true, 4);
INSERT INTO public.planet VALUES (7, 'Hypothetical M31-RV Inner', 10, 2.5400, 'A hypothetical inner planet destroyed by the massive radiation and extreme outbursts of this highly unstable Luminous Blue Variable star.', false, true, 2);
INSERT INTO public.planet VALUES (8, 'Hypothetical M31-RV Outer', 10, 2.5400, 'A distant gas giant that may have survived the star''s massive stellar wind and atmospheric mass-loss events.', false, true, 2);
INSERT INTO public.planet VALUES (9, 'Hypothetical M33 X-7 Planet 1', 15, 3.0000, 'A hypothetical planet orbiting the massive companion star. It would face intense X-ray radiation from the nearby black hole accretion disk.', false, true, 3);
INSERT INTO public.planet VALUES (10, 'Hypothetical M33 X-7 Planet 2', 15, 3.0000, 'A hypothetical planet with an unstable orbit around the entire black hole binary system, likely to be ejected or disrupted.', false, true, 3);
INSERT INTO public.planet VALUES (11, 'Hypothetical WOH G64 Core Planet', 5, 160000.0000, 'A small planet that was engulfed by the red supergiant atmosphere as the star expanded, but whose core may have survived temporarily.', false, true, 6);
INSERT INTO public.planet VALUES (12, 'Hypothetical WOH G64 Outer Giant', 5, 160000.0000, 'A distant gas giant orbiting outside the star''s expanded radius, but subjected to extreme heating and atmospheric stripping.', false, true, 6);
INSERT INTO public.planet VALUES (13, 'Jupiter', 4600, 0.0004, 'The largest gas giant in the Solar System, primarily composed of hydrogen and helium, famous for its Great Red Spot.', false, true, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun (Sol)', 4600, 0.0000, 'Yellow dwarf, G2V type. It is the center of our solar system and the main sequence star supporting life on Earth.', 1);
INSERT INTO public.star VALUES (2, 'S Doradus Variable (M31-RV)', 74, 2.5400, 'An extremely luminous, rare, massive variable star observed during an outburst in 1907.', 2);
INSERT INTO public.star VALUES (3, 'M33 X-7 (Black Hole)', 4, 3.2000, 'A massive star binary system where an O-type star orbits a black hole, one of the most massive known stellar-mass black holes.', 3);
INSERT INTO public.star VALUES (4, 'SN 2011dh (Supernova)', 10, 23.0000, 'A Type II supernova from the explosion of a massive yellow supergiant star. Its light helped confirm stellar evolution models', 4);
INSERT INTO public.star VALUES (5, 'Globular Cluster Population', 10000, 0.0000, 'M104 has nearly 2,000 old globular clusters, about 10 times more than the Milky Way, located in its expansive halo.', 5);
INSERT INTO public.star VALUES (6, 'WOH G64', 5, 163000.0000, 'One of the largest known red supergiant stars. If placed at the center of our Solar System, its enormous atmosphere would extend past Jupiter.', 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: nebulae_nebulae_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.nebulae_nebulae_id_seq', 3, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: nebulae nebulae_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebulae
    ADD CONSTRAINT nebulae_pkey PRIMARY KEY (nebulae_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy uq_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT uq_galaxy_name UNIQUE (name);


--
-- Name: moon uq_moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT uq_moon_name UNIQUE (name);


--
-- Name: nebulae uq_nebulae_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebulae
    ADD CONSTRAINT uq_nebulae_name UNIQUE (name);


--
-- Name: planet uq_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT uq_planet_name UNIQUE (name);


--
-- Name: star uq_star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT uq_star_name UNIQUE (name);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: nebulae nebulae_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebulae
    ADD CONSTRAINT nebulae_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

