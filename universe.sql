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
-- Name: asteroide; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroide (
    asteroide_id integer NOT NULL,
    name character varying(20) NOT NULL,
    diameter_km numeric(6,2),
    is_potentially_hazardous boolean NOT NULL,
    composition_notes text
);


ALTER TABLE public.asteroide OWNER TO freecodecamp;

--
-- Name: asteroide_id_asteroid_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroide_id_asteroid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroide_id_asteroid_seq OWNER TO freecodecamp;

--
-- Name: asteroide_id_asteroid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroide_id_asteroid_seq OWNED BY public.asteroide.asteroide_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(20),
    number_starts integer,
    distance_earth_mly integer,
    redshift numeric(6,4),
    descripcion text,
    is_active_starburst boolean NOT NULL,
    has_supermassive_black_hole boolean NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_galaxy_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_galaxy_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_galaxy_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_galaxy_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_galaxy_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(20),
    orbital_period_hours integer,
    mean_radius_km integer,
    orbital_eccentricity numeric(4,3),
    discovery_notes text,
    is_tidally_locked boolean NOT NULL,
    has_subsurface_ocean boolean NOT NULL,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_moon_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_moon_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_moon_seq OWNER TO freecodecamp;

--
-- Name: moon_id_moon_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_moon_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(20),
    orbital_period_days integer,
    mean_temperature_c integer,
    gravity_ms2 numeric(4,2),
    atmosphere_composition text,
    is_habitable boolean NOT NULL,
    has_ring_system boolean NOT NULL,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_planet_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_planet_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_planet_seq OWNER TO freecodecamp;

--
-- Name: planet_id_planet_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_planet_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(20),
    surface_temperature_k integer,
    mass_percentage integer,
    spectral_notes text,
    is_variable boolean NOT NULL,
    has_exoplanets boolean NOT NULL,
    galaxy_id integer NOT NULL,
    mass_solar_masses numeric(5,2)
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_star_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_star_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_star_seq OWNER TO freecodecamp;

--
-- Name: star_id_star_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_star_seq OWNED BY public.star.star_id;


--
-- Name: asteroide asteroide_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroide ALTER COLUMN asteroide_id SET DEFAULT nextval('public.asteroide_id_asteroid_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_galaxy_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_moon_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_planet_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_star_seq'::regclass);


--
-- Data for Name: asteroide; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroide VALUES (1, 'Ceres', 939.40, false, 'El objeto mas grande del cinturon de asteroides principal, clasificado como planeta enano; rico en hielo de agua y minerales arcillosos.');
INSERT INTO public.asteroide VALUES (2, 'Apophis', 0.37, true, 'Asteroide cercano a la Tierra de tipo S, compuesto principalmente de silicatos y niquel-hierro, famoso por sus acercamientos orbitales.');
INSERT INTO public.asteroide VALUES (3, 'Vesta', 525.40, false, 'Uno de los cuerpos mas grandes del cinturon de asteroides, con una corteza basaltica diferenciada y un enorme crater de impacto en el polo sur.');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Vía Lactea', 400000, 0, 0.0000, 'Nuestra galaxia nodriza, una espiral barrada que contiene nuestro sistema solar.', false, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 1000000, 2, 0.0010, 'La galaxia espiral más cercana a la nuestra, visible a simple vista en el hemisferio norte.', false, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulo', 40000, 3, 0.0006, 'Tercera galaxia más grande del Grupo Local, conocida por sus extensas regiones de formación estelar.', true, false);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 800000, 29, 0.0034, 'Galaxia lenticular famosa por su brillante núcleo blanco y una prominente banda de polvo oscuro.', false, true);
INSERT INTO public.galaxy VALUES (5, 'Gran Nube Magallanes', 30000, 0, 0.0009, 'Galaxia enana satélite de la Vía Láctea, rica en gas y viveros estelares activos.', true, true);
INSERT INTO public.galaxy VALUES (6, 'Remolino', 300000, 23, 0.0026, 'Galaxia espiral clásica famosa por su interacción gravitacional con una galaxia vecina menor.', true, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 655, 1737, 0.055, 'Satelite natural de la Tierra, conocido desde la prehistoria.', true, false, 3);
INSERT INTO public.moon VALUES (2, 'Fobos', 8, 11, 0.015, 'Descubierto por Asaph Hall en 1877, orbita muy cerca de Marte.', true, false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 30, 6, 0.000, 'La mas pequeña y externa de las lunas marcianas, hallada en 1877.', true, false, 4);
INSERT INTO public.moon VALUES (4, 'Io', 42, 1821, 0.004, 'Galileo Galilei la descubrio en 1610; cuerpo con mayor actividad volcanica.', true, true, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 85, 1560, 0.009, 'Descubierta en 1610 por Galileo; posee una corteza de hielo y oceano interno.', true, true, 5);
INSERT INTO public.moon VALUES (6, 'Ganimedes', 172, 2634, 0.001, 'La luna mas grande del sistema solar, observada por primera vez por Galileo en 1610.', true, true, 5);
INSERT INTO public.moon VALUES (7, 'Calisto', 400, 2410, 0.007, 'Cuerpo fuertemente craterizado descubierto por Galileo en 1610.', true, true, 5);
INSERT INTO public.moon VALUES (8, 'Mimas', 23, 198, 0.020, 'William Herschel la descubrio en 1789; famosa por su enorme crater Herschel.', true, false, 6);
INSERT INTO public.moon VALUES (9, 'Encelado', 33, 252, 0.005, 'William Herschel la encontro en 1789; famosa por sus geiseres de agua.', true, true, 6);
INSERT INTO public.moon VALUES (10, 'Titan', 382, 2575, 0.029, 'Christiaan Huygens la descubrio en 1655; unica luna con atmosfera densa.', true, true, 6);
INSERT INTO public.moon VALUES (11, 'Rea', 108, 764, 0.001, 'Giovanni Cassini la descubrio en 1672; compuesta principalmente de hielo.', true, false, 6);
INSERT INTO public.moon VALUES (12, 'Titania', 216, 788, 0.001, 'William Herschel la descubrio en 1787, siendo la mayor luna de Urano.', true, false, 7);
INSERT INTO public.moon VALUES (13, 'Oberon', 329, 761, 0.001, 'Hallada por William Herschel en 1787, ubicada en la parte exterior de Urano.', true, false, 7);
INSERT INTO public.moon VALUES (14, 'Triton', 141, 1353, 0.000, 'William Lassell la descubrio en 1846; orbita retrograda alrededor de Neptuno.', true, true, 8);
INSERT INTO public.moon VALUES (15, 'Proteo', 26, 210, 0.000, 'Detectada por la sonda Voyager 2 en 1989, de forma marcadamente irregular.', true, false, 8);
INSERT INTO public.moon VALUES (16, 'Nereida', 8760, 170, 0.751, 'Gerard Kuiper la descubrio en 1949 con una orbita extremadamente excentrica.', true, false, 8);
INSERT INTO public.moon VALUES (17, 'Proxima b-I', 72, 600, 0.010, 'Hipotetica luna analizada en simulaciones dinamicas del exoplaneta.', true, false, 9);
INSERT INTO public.moon VALUES (18, 'Kepler-22b-I', 150, 1200, 0.004, 'Satelite con potencial de retencion hidrica en modelos teóricos.', true, true, 10);
INSERT INTO public.moon VALUES (19, 'Sirio b-P1-a', 20, 300, 0.002, 'Resto capturado de pequeno cuerpo rocoso.', true, false, 11);
INSERT INTO public.moon VALUES (20, 'Betel-P1-a', 90, 950, 0.030, 'Satelite masivo sometido a intensa radiacion estelar.', true, false, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercurio', 88, 167, 3.70, 'Exosfera tenue compuesta de oxigeno, sodio, hidrogeno y helio.', false, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 225, 464, 8.87, 'Densa atmosfera de dioxido de carbono con nubes espesas de acido sulfurico.', false, false, 1);
INSERT INTO public.planet VALUES (3, 'Tierra', 365, 15, 9.81, 'Predominio de nitrogeno y oxigeno, con vapor de agua y trazas de argon.', true, false, 1);
INSERT INTO public.planet VALUES (4, 'Marte', 687, -65, 3.72, 'Dioxido de carbono predominante, con nitrogeno y argon.', false, false, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 4333, -110, 24.79, 'Hidrogeno y helio molecular, con trazas de metano, amoniaco y vapor de agua.', false, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturno', 10759, -140, 10.44, 'Principalmente hidrogeno y helio, acompañado de hielos de metano y amoniaco.', false, true, 1);
INSERT INTO public.planet VALUES (7, 'Urano', 30687, -195, 8.69, 'Hidrogeno, helio y metano, este ultimo responsable de su tono azulado.', false, true, 1);
INSERT INTO public.planet VALUES (8, 'Neptuno', 60190, -200, 11.15, 'Hidrogeno, helio y metano gaseoso con alta presion interna.', false, true, 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', 11, -40, 10.50, 'Posible atmosfera retenida, aunque sujeta a la actividad de llamaradas estelares.', true, false, 4);
INSERT INTO public.planet VALUES (10, 'Kepler-22b', 290, 22, 11.20, 'Teoricamente densa con opcion a efectos de efecto invernadero moderados.', true, false, 5);
INSERT INTO public.planet VALUES (11, 'Sirio b-P1', 450, -50, 12.00, 'Atropellada por fuertes vientos estelares, escasa retencion gaseosa.', false, false, 2);
INSERT INTO public.planet VALUES (12, 'Betel-P1', 1200, 300, 15.40, 'Vapores metalicos y gases densos producto de la proximidad a una supergigante.', false, false, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 5778, 100, 'Estrella enana amarilla de tipo espectral G2V, fuente de vida para la Tierra.', false, true, 1, 1.00);
INSERT INTO public.star VALUES (2, 'Sirio', 9940, 202, 'Estrella binaria y la mas brillante del cielo nocturno terrestre, de tipo A1V.', false, true, 1, 2.02);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 3500, 1650, 'Supergigante roja moribunda con un radio masivo y alta variabilidad de brillo.', true, false, 2, 16.50);
INSERT INTO public.star VALUES (4, 'Alfa Centauri A', 5790, 110, 'Estrella similar al Sol que forma parte de un sistema estelar triple cercano.', false, true, 3, 1.10);
INSERT INTO public.star VALUES (5, 'Vega', 9602, 213, 'Estrella blanca de secuencia principal rodeada por un disco circunestelar de polvo.', true, true, 4, 2.13);
INSERT INTO public.star VALUES (6, 'Polaris', 6015, 540, 'Supergigante amarilla utilizada historicamente como estrella polar de navegacion.', true, false, 6, 5.40);


--
-- Name: asteroide_id_asteroid_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroide_id_asteroid_seq', 3, true);


--
-- Name: galaxy_id_galaxy_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_galaxy_seq', 6, true);


--
-- Name: moon_id_moon_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_moon_seq', 20, true);


--
-- Name: planet_id_planet_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_planet_seq', 12, true);


--
-- Name: star_id_star_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_star_seq', 6, true);


--
-- Name: asteroide asteroide_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroide
    ADD CONSTRAINT asteroide_id_key UNIQUE (asteroide_id);


--
-- Name: asteroide asteroide_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroide
    ADD CONSTRAINT asteroide_pkey PRIMARY KEY (asteroide_id);


--
-- Name: galaxy galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_id_key UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_id_key UNIQUE (planet_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_id_key UNIQUE (star_id);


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

