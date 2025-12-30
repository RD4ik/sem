--
-- PostgreSQL database dump
--

\restrict LRt8acPue9sLM0hIfwMPq7gTNQn1aw38EpmUrK1dUTSpXgrKAfQ8mR0PqqyHdUQ

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

-- Started on 2025-12-27 02:02:19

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

--
-- TOC entry 5 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
--

-- *not* creating schema, since initdb creates it

--
-- TOC entry 5036 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA public IS '';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 219 (class 1259 OID 50457)
-- Name: cities; Type: TABLE; Schema: public; Owner: touruser
--

CREATE TABLE public.cities (
    id integer NOT NULL,
    name text NOT NULL,
    country_id integer DEFAULT 1 NOT NULL
);


ALTER TABLE public.cities OWNER TO touruser;

--
-- TOC entry 220 (class 1259 OID 50466)
-- Name: cities_id_seq; Type: SEQUENCE; Schema: public; Owner: touruser
--

CREATE SEQUENCE public.cities_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cities_id_seq OWNER TO touruser;

--
-- TOC entry 5038 (class 0 OID 0)
-- Dependencies: 220
-- Name: cities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: touruser
--

ALTER SEQUENCE public.cities_id_seq OWNED BY public.cities.id;


--
-- TOC entry 221 (class 1259 OID 50467)
-- Name: meals; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.meals (
    id integer NOT NULL,
    title text NOT NULL
);

--
-- TOC entry 222 (class 1259 OID 50474)
-- Name: meals_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.meals_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5040 (class 0 OID 0)
-- Dependencies: 222
-- Name: meals_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.meals_id_seq OWNED BY public.meals.id;


--
-- TOC entry 223 (class 1259 OID 50475)
-- Name: tours; Type: TABLE; Schema: public; Owner: touruser
--

CREATE TABLE public.tours (
    id integer NOT NULL,
    title text NOT NULL,
    description text,
    price numeric NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    stars integer NOT NULL,
    rating numeric NOT NULL,
    city_id integer NOT NULL,
    meal_id integer NOT NULL,
    images text,
    operator_id integer,
    type character varying(50),
    departure_city character varying(50),
    operator text
);


ALTER TABLE public.tours OWNER TO touruser;

--
-- TOC entry 224 (class 1259 OID 50489)
-- Name: tours_id_seq; Type: SEQUENCE; Schema: public; Owner: touruser
--

CREATE SEQUENCE public.tours_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tours_id_seq OWNER TO touruser;

--
-- TOC entry 5041 (class 0 OID 0)
-- Dependencies: 224
-- Name: tours_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: touruser
--

ALTER SEQUENCE public.tours_id_seq OWNED BY public.tours.id;


--
-- TOC entry 4866 (class 2604 OID 50490)
-- Name: cities id; Type: DEFAULT; Schema: public; Owner: touruser
--

ALTER TABLE ONLY public.cities ALTER COLUMN id SET DEFAULT nextval('public.cities_id_seq'::regclass);


--
-- TOC entry 4868 (class 2604 OID 50491)
-- Name: meals id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.meals ALTER COLUMN id SET DEFAULT nextval('public.meals_id_seq'::regclass);


--
-- TOC entry 4869 (class 2604 OID 50492)
-- Name: tours id; Type: DEFAULT; Schema: public; Owner: touruser
--

ALTER TABLE ONLY public.tours ALTER COLUMN id SET DEFAULT nextval('public.tours_id_seq'::regclass);


--
-- TOC entry 5025 (class 0 OID 50457)
-- Dependencies: 219
-- Data for Name: cities; Type: TABLE DATA; Schema: public; Owner: touruser
--

COPY public.cities (id, name, country_id) FROM stdin;
1	Стамбул	1
2	Анталья	1
3	Аланья	1
4	Белек	1
5	Кемер	1
\.


--
-- TOC entry 5027 (class 0 OID 50467)
-- Dependencies: 221
-- Data for Name: meals; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.meals (id, title) FROM stdin;
1	Без питания
2	Завтрак
3	Полупансион
4	Все включено
5	Ультра все включено
\.


--
-- TOC entry 5029 (class 0 OID 50475)
-- Dependencies: 223
-- Data for Name: tours; Type: TABLE DATA; Schema: public; Owner: touruser
--

COPY public.tours (id, title, description, price, start_date, end_date, stars, rating, city_id, meal_id, images, operator_id, type, departure_city, operator) FROM stdin;
3	Тур #3	Описание тура 3	119825	2025-12-20	2025-12-30	4	9.4	2	1	https://picsum.photos/600/400?random=3	\N	с детьми	\N	intourist
4	Тур #4	Описание тура 4	88520	2025-12-20	2025-12-30	3	8.2	1	4	https://picsum.photos/600/400?random=4	\N	горящие	\N	anex
5	Тур #5	Описание тура 5	95055	2025-12-20	2025-12-30	3	10.0	5	3	https://picsum.photos/600/400?random=5	\N	с детьми	\N	anex
6	Тур #6	Описание тура 6	122242	2025-12-20	2025-12-30	5	10.0	3	3	https://picsum.photos/600/400?random=6	\N	с детьми	\N	anex
7	Тур #7	Описание тура 7	165283	2025-12-20	2025-12-30	5	9.7	3	2	https://picsum.photos/600/400?random=7	\N	с детьми	\N	coral
8	Тур #8	Описание тура 8	65405	2025-12-20	2025-12-30	4	7.2	2	2	https://picsum.photos/600/400?random=8	\N	с детьми	\N	intourist
9	Тур #9	Описание тура 9	97714	2025-12-20	2025-12-30	5	7.3	4	3	https://picsum.photos/600/400?random=9	\N	пляжные	\N	anex
10	Тур #10	Описание тура 10	225291	2025-12-20	2025-12-30	4	8.4	2	4	https://picsum.photos/600/400?random=10	\N	пляжные	\N	pegas
11	Тур #11	Описание тура 11	112348	2025-12-20	2025-12-30	4	9.9	3	1	https://picsum.photos/600/400?random=11	\N	горящие	\N	anex
12	Тур #12	Описание тура 12	87941	2025-12-20	2025-12-30	4	7.3	3	2	https://picsum.photos/600/400?random=12	\N	пляжные	\N	intourist
13	Тур #13	Описание тура 13	150689	2025-12-20	2025-12-30	4	6.3	4	4	https://picsum.photos/600/400?random=13	\N	с детьми	\N	coral
14	Тур #14	Описание тура 14	123048	2025-12-20	2025-12-30	4	7.9	1	4	https://picsum.photos/600/400?random=14	\N	пляжные	\N	coral
15	Тур #15	Описание тура 15	50121	2025-12-20	2025-12-30	4	7.7	5	2	https://picsum.photos/600/400?random=15	\N	с детьми	\N	pegas
16	Тур #16	Описание тура 16	225137	2025-12-20	2025-12-30	4	7.9	4	4	https://picsum.photos/600/400?random=16	\N	пляжные	\N	anex
17	Тур #17	Описание тура 17	145913	2025-12-20	2025-12-30	4	8.6	4	2	https://picsum.photos/600/400?random=17	\N	новогодние	\N	intourist
18	Тур #18	Описание тура 18	186171	2025-12-20	2025-12-30	5	8.3	5	5	https://picsum.photos/600/400?random=18	\N	пляжные	\N	pegas
19	Тур #19	Описание тура 19	80336	2025-12-20	2025-12-30	4	8.2	2	2	https://picsum.photos/600/400?random=19	\N	горящие	\N	intourist
20	Тур #20	Описание тура 20	124979	2025-12-20	2025-12-30	4	6.1	1	4	https://picsum.photos/600/400?random=20	\N	новогодние	\N	intourist
21	Тур #21	Описание тура 21	172564	2025-12-20	2025-12-30	4	6.8	3	2	https://picsum.photos/600/400?random=21	\N	новогодние	\N	anex
22	Тур #22	Описание тура 22	125594	2025-12-20	2025-12-30	3	8.0	4	4	https://picsum.photos/600/400?random=22	\N	с детьми	\N	intourist
23	Тур #23	Описание тура 23	170532	2025-12-20	2025-12-30	5	7.2	4	2	https://picsum.photos/600/400?random=23	\N	с детьми	\N	intourist
24	Тур #24	Описание тура 24	124145	2025-12-20	2025-12-30	4	9.2	5	1	https://picsum.photos/600/400?random=24	\N	новогодние	\N	intourist
25	Тур #25	Описание тура 25	124474	2025-12-20	2025-12-30	5	9.6	1	3	https://picsum.photos/600/400?random=25	\N	новогодние	\N	coral
26	Тур #26	Описание тура 26	155675	2025-12-20	2025-12-30	5	10.0	1	5	https://picsum.photos/600/400?random=26	\N	пляжные	\N	coral
27	Тур #27	Описание тура 27	120163	2025-12-20	2025-12-30	4	6.3	1	4	https://picsum.photos/600/400?random=27	\N	горящие	\N	anex
28	Тур #28	Описание тура 28	182874	2025-12-20	2025-12-30	4	8.9	3	3	https://picsum.photos/600/400?random=28	\N	с детьми	\N	anex
29	Тур #29	Описание тура 29	246577	2025-12-20	2025-12-30	3	7.6	2	4	https://picsum.photos/600/400?random=29	\N	пляжные	\N	anex
30	Тур #30	Описание тура 30	231715	2025-12-20	2025-12-30	4	8.3	5	1	https://picsum.photos/600/400?random=30	\N	пляжные	\N	pegas
31	Тур #31	Описание тура 31	157630	2025-12-20	2025-12-30	5	6.7	3	3	https://picsum.photos/600/400?random=31	\N	с детьми	\N	coral
32	Тур #32	Описание тура 32	204705	2025-12-20	2025-12-30	5	9.7	4	4	https://picsum.photos/600/400?random=32	\N	горящие	\N	coral
33	Тур #33	Описание тура 33	154169	2025-12-20	2025-12-30	5	6.0	2	4	https://picsum.photos/600/400?random=33	\N	новогодние	\N	intourist
34	Тур #34	Описание тура 34	109182	2025-12-20	2025-12-30	4	9.2	5	5	https://picsum.photos/600/400?random=34	\N	пляжные	\N	intourist
35	Тур #35	Описание тура 35	120711	2025-12-20	2025-12-30	5	8.8	2	3	https://picsum.photos/600/400?random=35	\N	пляжные	\N	coral
36	Тур #36	Описание тура 36	197396	2025-12-20	2025-12-30	5	7.5	4	2	https://picsum.photos/600/400?random=36	\N	горящие	\N	intourist
37	Тур #37	Описание тура 37	111100	2025-12-20	2025-12-30	3	8.3	4	5	https://picsum.photos/600/400?random=37	\N	пляжные	\N	pegas
38	Тур #38	Описание тура 38	101237	2025-12-20	2025-12-30	3	7.3	5	2	https://picsum.photos/600/400?random=38	\N	пляжные	\N	anex
39	Тур #39	Описание тура 39	216088	2025-12-20	2025-12-30	5	6.9	2	3	https://picsum.photos/600/400?random=39	\N	горящие	\N	pegas
40	Тур #40	Описание тура 40	221962	2025-12-20	2025-12-30	4	9.2	4	1	https://picsum.photos/600/400?random=40	\N	пляжные	\N	coral
41	Тур #41	Описание тура 41	220858	2025-12-20	2025-12-30	4	6.7	2	5	https://picsum.photos/600/400?random=41	\N	горящие	\N	anex
42	Тур #42	Описание тура 42	126428	2025-12-20	2025-12-30	4	7.8	2	2	https://picsum.photos/600/400?random=42	\N	с детьми	\N	pegas
43	Тур #43	Описание тура 43	56899	2025-12-20	2025-12-30	4	6.1	5	1	https://picsum.photos/600/400?random=43	\N	горящие	\N	intourist
44	Тур #44	Описание тура 44	184733	2025-12-20	2025-12-30	4	9.6	2	2	https://picsum.photos/600/400?random=44	\N	горящие	\N	coral
2	Тур+#2	Описание+тура+2	151996	2006-06-05	2004-06-05	4	6.5	1	3	https://picsum.photos/600/400?random=2	\N	недорогие	\N	OneTouch&Travel
45	Тур #45	Описание тура 45	215828	2025-12-20	2025-12-30	3	8.7	4	1	https://picsum.photos/600/400?random=45	\N	пляжные	\N	pegas
46	Тур #46	Описание тура 46	177736	2025-12-20	2025-12-30	4	7.3	5	1	https://picsum.photos/600/400?random=46	\N	пляжные	\N	pegas
47	Тур #47	Описание тура 47	97034	2025-12-20	2025-12-30	5	8.1	4	4	https://picsum.photos/600/400?random=47	\N	новогодние	\N	anex
48	Тур #48	Описание тура 48	66772	2025-12-20	2025-12-30	3	7.2	1	3	https://picsum.photos/600/400?random=48	\N	горящие	\N	pegas
49	Тур #49	Описание тура 49	65133	2025-12-20	2025-12-30	3	9.3	4	1	https://picsum.photos/600/400?random=49	\N	с детьми	\N	pegas
50	Тур #50	Описание тура 50	69877	2025-12-20	2025-12-30	4	8.7	3	1	https://picsum.photos/600/400?random=50	\N	с детьми	\N	pegas
51	Тур #51	Описание тура 51	176217	2025-12-20	2025-12-30	4	8.4	3	1	https://picsum.photos/600/400?random=51	\N	новогодние	\N	coral
52	Тур #52	Описание тура 52	111644	2025-12-20	2025-12-30	4	6.9	1	1	https://picsum.photos/600/400?random=52	\N	с детьми	\N	intourist
53	Тур #53	Описание тура 53	111641	2025-12-20	2025-12-30	3	7.0	4	3	https://picsum.photos/600/400?random=53	\N	пляжные	\N	intourist
54	Тур #54	Описание тура 54	185723	2025-12-20	2025-12-30	3	7.2	1	3	https://picsum.photos/600/400?random=54	\N	с детьми	\N	intourist
55	Тур #55	Описание тура 55	205779	2025-12-20	2025-12-30	4	7.6	5	3	https://picsum.photos/600/400?random=55	\N	новогодние	\N	coral
56	Тур #56	Описание тура 56	121372	2025-12-20	2025-12-30	3	8.2	5	3	https://picsum.photos/600/400?random=56	\N	новогодние	\N	anex
57	Тур #57	Описание тура 57	78146	2025-12-20	2025-12-30	3	9.2	1	5	https://picsum.photos/600/400?random=57	\N	пляжные	\N	coral
58	Тур #58	Описание тура 58	149393	2025-12-20	2025-12-30	5	9.7	4	2	https://picsum.photos/600/400?random=58	\N	с детьми	\N	coral
59	Тур #59	Описание тура 59	61704	2025-12-20	2025-12-30	4	9.5	2	1	https://picsum.photos/600/400?random=59	\N	с детьми	\N	coral
60	Тур #60	Описание тура 60	120605	2025-12-20	2025-12-30	5	8.0	2	3	https://picsum.photos/600/400?random=60	\N	новогодние	\N	intourist
61	Тур #61	Описание тура 61	119207	2025-12-20	2025-12-30	5	9.3	4	3	https://picsum.photos/600/400?random=61	\N	с детьми	\N	coral
62	Тур #62	Описание тура 62	142600	2025-12-20	2025-12-30	5	6.2	3	5	https://picsum.photos/600/400?random=62	\N	пляжные	\N	pegas
63	Тур #63	Описание тура 63	94785	2025-12-20	2025-12-30	4	9.4	4	2	https://picsum.photos/600/400?random=63	\N	с детьми	\N	intourist
64	Тур #64	Описание тура 64	231476	2025-12-20	2025-12-30	4	9.9	4	3	https://picsum.photos/600/400?random=64	\N	горящие	\N	intourist
65	Тур #65	Описание тура 65	246615	2025-12-20	2025-12-30	3	9.4	3	3	https://picsum.photos/600/400?random=65	\N	новогодние	\N	anex
66	Тур #66	Описание тура 66	82422	2025-12-20	2025-12-30	5	6.0	5	3	https://picsum.photos/600/400?random=66	\N	горящие	\N	pegas
67	Тур #67	Описание тура 67	133090	2025-12-20	2025-12-30	4	9.9	1	5	https://picsum.photos/600/400?random=67	\N	с детьми	\N	pegas
68	Тур #68	Описание тура 68	143652	2025-12-20	2025-12-30	4	7.0	1	4	https://picsum.photos/600/400?random=68	\N	пляжные	\N	intourist
69	Тур #69	Описание тура 69	127465	2025-12-20	2025-12-30	4	9.3	4	3	https://picsum.photos/600/400?random=69	\N	пляжные	\N	intourist
70	Тур #70	Описание тура 70	199320	2025-12-20	2025-12-30	5	9.6	5	2	https://picsum.photos/600/400?random=70	\N	новогодние	\N	coral
71	Тур #71	Описание тура 71	191609	2025-12-20	2025-12-30	5	6.8	4	5	https://picsum.photos/600/400?random=71	\N	новогодние	\N	coral
72	Тур #72	Описание тура 72	92387	2025-12-20	2025-12-30	3	6.1	4	5	https://picsum.photos/600/400?random=72	\N	пляжные	\N	coral
73	Тур #73	Описание тура 73	198026	2025-12-20	2025-12-30	3	9.1	5	3	https://picsum.photos/600/400?random=73	\N	горящие	\N	pegas
74	Тур #74	Описание тура 74	72403	2025-12-20	2025-12-30	5	9.8	2	4	https://picsum.photos/600/400?random=74	\N	пляжные	\N	coral
75	Тур #75	Описание тура 75	62676	2025-12-20	2025-12-30	3	6.4	5	4	https://picsum.photos/600/400?random=75	\N	горящие	\N	pegas
76	Тур #76	Описание тура 76	62549	2025-12-20	2025-12-30	5	7.0	2	5	https://picsum.photos/600/400?random=76	\N	новогодние	\N	coral
77	Тур #77	Описание тура 77	58837	2025-12-20	2025-12-30	3	6.1	5	3	https://picsum.photos/600/400?random=77	\N	пляжные	\N	anex
78	Тур #78	Описание тура 78	148614	2025-12-20	2025-12-30	4	9.8	4	5	https://picsum.photos/600/400?random=78	\N	горящие	\N	anex
79	Тур #79	Описание тура 79	76795	2025-12-20	2025-12-30	4	7.9	2	2	https://picsum.photos/600/400?random=79	\N	горящие	\N	intourist
80	Тур #80	Описание тура 80	92464	2025-12-20	2025-12-30	4	6.6	3	2	https://picsum.photos/600/400?random=80	\N	горящие	\N	coral
81	Тур #81	Описание тура 81	53702	2025-12-20	2025-12-30	4	6.4	5	5	https://picsum.photos/600/400?random=81	\N	пляжные	\N	intourist
82	Тур #82	Описание тура 82	240314	2025-12-20	2025-12-30	4	6.9	5	4	https://picsum.photos/600/400?random=82	\N	пляжные	\N	pegas
83	Тур #83	Описание тура 83	153032	2025-12-20	2025-12-30	4	8.6	3	5	https://picsum.photos/600/400?random=83	\N	пляжные	\N	pegas
84	Тур #84	Описание тура 84	122981	2025-12-20	2025-12-30	3	6.1	5	4	https://picsum.photos/600/400?random=84	\N	пляжные	\N	pegas
85	Тур #85	Описание тура 85	68265	2025-12-20	2025-12-30	3	8.2	2	1	https://picsum.photos/600/400?random=85	\N	пляжные	\N	pegas
86	Тур #86	Описание тура 86	83128	2025-12-20	2025-12-30	3	8.9	5	1	https://picsum.photos/600/400?random=86	\N	с детьми	\N	intourist
87	Тур #87	Описание тура 87	246744	2025-12-20	2025-12-30	4	7.4	3	2	https://picsum.photos/600/400?random=87	\N	с детьми	\N	anex
88	Тур #88	Описание тура 88	123675	2025-12-20	2025-12-30	4	9.1	5	3	https://picsum.photos/600/400?random=88	\N	новогодние	\N	coral
89	Тур #89	Описание тура 89	180978	2025-12-20	2025-12-30	4	8.7	5	3	https://picsum.photos/600/400?random=89	\N	горящие	\N	pegas
90	Тур #90	Описание тура 90	157759	2025-12-20	2025-12-30	5	10.0	2	5	https://picsum.photos/600/400?random=90	\N	пляжные	\N	pegas
91	Тур #91	Описание тура 91	176368	2025-12-20	2025-12-30	5	7.3	2	5	https://picsum.photos/600/400?random=91	\N	пляжные	\N	pegas
92	Тур #92	Описание тура 92	117913	2025-12-20	2025-12-30	3	8.7	2	3	https://picsum.photos/600/400?random=92	\N	горящие	\N	coral
93	Тур #93	Описание тура 93	75276	2025-12-20	2025-12-30	5	8.0	3	4	https://picsum.photos/600/400?random=93	\N	пляжные	\N	anex
94	Тур #94	Описание тура 94	86779	2025-12-20	2025-12-30	4	6.6	3	2	https://picsum.photos/600/400?random=94	\N	пляжные	\N	coral
95	Тур #95	Описание тура 95	150680	2025-12-20	2025-12-30	3	7.7	2	3	https://picsum.photos/600/400?random=95	\N	пляжные	\N	anex
96	Тур #96	Описание тура 96	209388	2025-12-20	2025-12-30	4	8.1	5	2	https://picsum.photos/600/400?random=96	\N	горящие	\N	pegas
97	Тур #97	Описание тура 97	89154	2025-12-20	2025-12-30	5	8.7	3	1	https://picsum.photos/600/400?random=97	\N	горящие	\N	coral
98	Тур #98	Описание тура 98	209572	2025-12-20	2025-12-30	4	7.0	5	5	https://picsum.photos/600/400?random=98	\N	пляжные	\N	pegas
99	Тур #99	Описание тура 99	141822	2025-12-20	2025-12-30	4	6.0	3	4	https://picsum.photos/600/400?random=99	\N	горящие	\N	pegas
100	Тур #100	Описание тура 100	247244	2025-12-20	2025-12-30	5	9.6	3	5	https://picsum.photos/600/400?random=100	\N	новогодние	\N	intourist
101	Тур #101	Описание тура 101	228536	2025-12-20	2025-12-30	4	9.0	3	2	https://picsum.photos/600/400?random=101	\N	новогодние	\N	anex
102	Тур #102	Описание тура 102	51585	2025-12-20	2025-12-30	4	6.5	1	5	https://picsum.photos/600/400?random=102	\N	новогодние	\N	pegas
103	Тур #103	Описание тура 103	232802	2025-12-20	2025-12-30	4	8.4	1	5	https://picsum.photos/600/400?random=103	\N	новогодние	\N	pegas
104	Тур #104	Описание тура 104	58791	2025-12-20	2025-12-30	3	8.8	1	5	https://picsum.photos/600/400?random=104	\N	с детьми	\N	pegas
105	Тур #105	Описание тура 105	219288	2025-12-20	2025-12-30	4	9.9	1	1	https://picsum.photos/600/400?random=105	\N	с детьми	\N	coral
106	Тур #106	Описание тура 106	141571	2025-12-20	2025-12-30	4	8.9	1	5	https://picsum.photos/600/400?random=106	\N	новогодние	\N	pegas
107	Тур #107	Описание тура 107	100448	2025-12-20	2025-12-30	5	7.6	1	1	https://picsum.photos/600/400?random=107	\N	пляжные	\N	pegas
108	Тур #108	Описание тура 108	171947	2025-12-20	2025-12-30	4	7.3	5	5	https://picsum.photos/600/400?random=108	\N	с детьми	\N	pegas
109	Тур #109	Описание тура 109	182712	2025-12-20	2025-12-30	3	6.6	1	4	https://picsum.photos/600/400?random=109	\N	с детьми	\N	intourist
110	Тур #110	Описание тура 110	198291	2025-12-20	2025-12-30	3	6.6	2	4	https://picsum.photos/600/400?random=110	\N	горящие	\N	intourist
111	Тур #111	Описание тура 111	107849	2025-12-20	2025-12-30	4	6.6	3	4	https://picsum.photos/600/400?random=111	\N	новогодние	\N	coral
112	Тур #112	Описание тура 112	108087	2025-12-20	2025-12-30	5	8.0	3	3	https://picsum.photos/600/400?random=112	\N	с детьми	\N	intourist
113	Тур #113	Описание тура 113	230945	2025-12-20	2025-12-30	5	9.8	4	5	https://picsum.photos/600/400?random=113	\N	пляжные	\N	anex
114	Тур #114	Описание тура 114	155310	2025-12-20	2025-12-30	5	7.8	2	3	https://picsum.photos/600/400?random=114	\N	пляжные	\N	coral
115	Тур #115	Описание тура 115	52051	2025-12-20	2025-12-30	4	8.6	3	3	https://picsum.photos/600/400?random=115	\N	с детьми	\N	coral
116	Тур #116	Описание тура 116	225485	2025-12-20	2025-12-30	5	6.0	4	2	https://picsum.photos/600/400?random=116	\N	горящие	\N	pegas
117	Тур #117	Описание тура 117	161747	2025-12-20	2025-12-30	5	7.8	4	3	https://picsum.photos/600/400?random=117	\N	с детьми	\N	coral
118	Тур #118	Описание тура 118	222192	2025-12-20	2025-12-30	4	9.5	4	4	https://picsum.photos/600/400?random=118	\N	горящие	\N	pegas
119	Тур #119	Описание тура 119	112553	2025-12-20	2025-12-30	5	7.2	1	1	https://picsum.photos/600/400?random=119	\N	с детьми	\N	anex
120	Тур #120	Описание тура 120	239083	2025-12-20	2025-12-30	5	8.2	3	4	https://picsum.photos/600/400?random=120	\N	новогодние	\N	coral
121	Тур #121	Описание тура 121	215414	2025-12-20	2025-12-30	4	7.5	2	1	https://picsum.photos/600/400?random=121	\N	горящие	\N	coral
122	Тур #122	Описание тура 122	181939	2025-12-20	2025-12-30	4	9.6	4	2	https://picsum.photos/600/400?random=122	\N	с детьми	\N	anex
123	Тур #123	Описание тура 123	57438	2025-12-20	2025-12-30	4	6.5	5	5	https://picsum.photos/600/400?random=123	\N	пляжные	\N	pegas
124	Тур #124	Описание тура 124	223683	2025-12-20	2025-12-30	4	8.3	2	5	https://picsum.photos/600/400?random=124	\N	новогодние	\N	coral
125	Тур #125	Описание тура 125	114207	2025-12-20	2025-12-30	4	8.0	2	4	https://picsum.photos/600/400?random=125	\N	с детьми	\N	intourist
126	Тур #126	Описание тура 126	172324	2025-12-20	2025-12-30	5	9.9	4	4	https://picsum.photos/600/400?random=126	\N	с детьми	\N	pegas
127	Тур #127	Описание тура 127	119549	2025-12-20	2025-12-30	4	9.7	1	4	https://picsum.photos/600/400?random=127	\N	пляжные	\N	anex
128	Тур #128	Описание тура 128	73275	2025-12-20	2025-12-30	5	10.0	3	2	https://picsum.photos/600/400?random=128	\N	с детьми	\N	coral
129	Тур #129	Описание тура 129	68626	2025-12-20	2025-12-30	5	6.2	5	5	https://picsum.photos/600/400?random=129	\N	с детьми	\N	anex
130	Тур #130	Описание тура 130	178517	2025-12-20	2025-12-30	4	9.8	1	2	https://picsum.photos/600/400?random=130	\N	с детьми	\N	pegas
131	Тур #131	Описание тура 131	127093	2025-12-20	2025-12-30	5	8.2	5	5	https://picsum.photos/600/400?random=131	\N	горящие	\N	pegas
132	Тур #132	Описание тура 132	237646	2025-12-20	2025-12-30	3	9.9	3	5	https://picsum.photos/600/400?random=132	\N	с детьми	\N	intourist
133	Тур #133	Описание тура 133	211360	2025-12-20	2025-12-30	3	8.9	2	1	https://picsum.photos/600/400?random=133	\N	новогодние	\N	pegas
134	Тур #134	Описание тура 134	113287	2025-12-20	2025-12-30	4	9.5	5	5	https://picsum.photos/600/400?random=134	\N	с детьми	\N	intourist
135	Тур #135	Описание тура 135	195710	2025-12-20	2025-12-30	4	7.3	1	4	https://picsum.photos/600/400?random=135	\N	пляжные	\N	anex
136	Тур #136	Описание тура 136	65827	2025-12-20	2025-12-30	5	8.1	5	2	https://picsum.photos/600/400?random=136	\N	горящие	\N	coral
137	Тур #137	Описание тура 137	135584	2025-12-20	2025-12-30	5	9.2	5	3	https://picsum.photos/600/400?random=137	\N	горящие	\N	pegas
138	Тур #138	Описание тура 138	220573	2025-12-20	2025-12-30	4	8.3	3	2	https://picsum.photos/600/400?random=138	\N	с детьми	\N	pegas
139	Тур #139	Описание тура 139	136958	2025-12-20	2025-12-30	4	6.8	5	5	https://picsum.photos/600/400?random=139	\N	горящие	\N	pegas
140	Тур #140	Описание тура 140	129107	2025-12-20	2025-12-30	5	8.0	1	5	https://picsum.photos/600/400?random=140	\N	новогодние	\N	intourist
141	Тур #141	Описание тура 141	220260	2025-12-20	2025-12-30	5	7.2	3	5	https://picsum.photos/600/400?random=141	\N	с детьми	\N	anex
142	Тур #142	Описание тура 142	161043	2025-12-20	2025-12-30	5	8.4	5	1	https://picsum.photos/600/400?random=142	\N	новогодние	\N	intourist
143	Тур #143	Описание тура 143	187870	2025-12-20	2025-12-30	4	6.3	2	4	https://picsum.photos/600/400?random=143	\N	пляжные	\N	pegas
144	Тур #144	Описание тура 144	232160	2025-12-20	2025-12-30	4	9.1	2	1	https://picsum.photos/600/400?random=144	\N	с детьми	\N	coral
145	Тур #145	Описание тура 145	61897	2025-12-20	2025-12-30	4	6.1	5	5	https://picsum.photos/600/400?random=145	\N	новогодние	\N	pegas
146	Тур #146	Описание тура 146	135383	2025-12-20	2025-12-30	4	7.3	2	1	https://picsum.photos/600/400?random=146	\N	горящие	\N	anex
147	Тур #147	Описание тура 147	219567	2025-12-20	2025-12-30	4	8.8	4	3	https://picsum.photos/600/400?random=147	\N	пляжные	\N	anex
148	Тур #148	Описание тура 148	100340	2025-12-20	2025-12-30	4	8.2	5	4	https://picsum.photos/600/400?random=148	\N	горящие	\N	intourist
149	Тур #149	Описание тура 149	201491	2025-12-20	2025-12-30	4	8.1	1	3	https://picsum.photos/600/400?random=149	\N	пляжные	\N	intourist
150	Тур #150	Описание тура 150	123715	2025-12-20	2025-12-30	4	7.0	1	2	https://picsum.photos/600/400?random=150	\N	новогодние	\N	coral
151	Тур #151	Описание тура 151	108281	2025-12-20	2025-12-30	4	6.9	1	4	https://picsum.photos/600/400?random=151	\N	пляжные	\N	coral
152	Тур #152	Описание тура 152	127402	2025-12-20	2025-12-30	5	8.7	4	3	https://picsum.photos/600/400?random=152	\N	пляжные	\N	pegas
153	Тур #153	Описание тура 153	106285	2025-12-20	2025-12-30	4	7.0	3	4	https://picsum.photos/600/400?random=153	\N	горящие	\N	anex
154	Тур #154	Описание тура 154	220523	2025-12-20	2025-12-30	4	8.6	5	4	https://picsum.photos/600/400?random=154	\N	горящие	\N	pegas
155	Тур #155	Описание тура 155	231654	2025-12-20	2025-12-30	4	8.6	3	2	https://picsum.photos/600/400?random=155	\N	с детьми	\N	anex
156	Тур #156	Описание тура 156	155008	2025-12-20	2025-12-30	3	9.8	1	1	https://picsum.photos/600/400?random=156	\N	с детьми	\N	pegas
157	Тур #157	Описание тура 157	50040	2025-12-20	2025-12-30	5	7.9	4	2	https://picsum.photos/600/400?random=157	\N	с детьми	\N	anex
158	Тур #158	Описание тура 158	53678	2025-12-20	2025-12-30	3	7.2	4	4	https://picsum.photos/600/400?random=158	\N	пляжные	\N	intourist
159	Тур #159	Описание тура 159	218854	2025-12-20	2025-12-30	4	8.1	2	3	https://picsum.photos/600/400?random=159	\N	пляжные	\N	coral
160	Тур #160	Описание тура 160	191793	2025-12-20	2025-12-30	4	8.2	5	2	https://picsum.photos/600/400?random=160	\N	пляжные	\N	intourist
161	Тур #161	Описание тура 161	98744	2025-12-20	2025-12-30	4	8.4	2	5	https://picsum.photos/600/400?random=161	\N	горящие	\N	pegas
162	Тур #162	Описание тура 162	142706	2025-12-20	2025-12-30	3	7.6	2	3	https://picsum.photos/600/400?random=162	\N	пляжные	\N	anex
163	Тур #163	Описание тура 163	138414	2025-12-20	2025-12-30	4	8.7	2	4	https://picsum.photos/600/400?random=163	\N	горящие	\N	anex
164	Тур #164	Описание тура 164	160478	2025-12-20	2025-12-30	4	7.2	1	3	https://picsum.photos/600/400?random=164	\N	с детьми	\N	anex
165	Тур #165	Описание тура 165	64976	2025-12-20	2025-12-30	4	8.0	3	5	https://picsum.photos/600/400?random=165	\N	пляжные	\N	coral
166	Тур #166	Описание тура 166	186599	2025-12-20	2025-12-30	4	9.9	4	2	https://picsum.photos/600/400?random=166	\N	новогодние	\N	coral
167	Тур #167	Описание тура 167	168522	2025-12-20	2025-12-30	3	7.8	4	5	https://picsum.photos/600/400?random=167	\N	с детьми	\N	anex
168	Тур #168	Описание тура 168	236380	2025-12-20	2025-12-30	4	8.1	3	2	https://picsum.photos/600/400?random=168	\N	новогодние	\N	intourist
169	Тур #169	Описание тура 169	201234	2025-12-20	2025-12-30	5	7.6	5	4	https://picsum.photos/600/400?random=169	\N	горящие	\N	intourist
170	Тур #170	Описание тура 170	169991	2025-12-20	2025-12-30	4	8.1	3	4	https://picsum.photos/600/400?random=170	\N	пляжные	\N	coral
171	Тур #171	Описание тура 171	153696	2025-12-20	2025-12-30	4	7.3	4	5	https://picsum.photos/600/400?random=171	\N	новогодние	\N	intourist
172	Тур #172	Описание тура 172	237647	2025-12-20	2025-12-30	4	9.5	3	1	https://picsum.photos/600/400?random=172	\N	новогодние	\N	pegas
173	Тур #173	Описание тура 173	186329	2025-12-20	2025-12-30	3	8.8	1	2	https://picsum.photos/600/400?random=173	\N	пляжные	\N	anex
174	Тур #174	Описание тура 174	195216	2025-12-20	2025-12-30	4	7.0	5	2	https://picsum.photos/600/400?random=174	\N	горящие	\N	pegas
175	Тур #175	Описание тура 175	150556	2025-12-20	2025-12-30	5	6.6	1	4	https://picsum.photos/600/400?random=175	\N	пляжные	\N	coral
176	Тур #176	Описание тура 176	167324	2025-12-20	2025-12-30	4	9.1	5	5	https://picsum.photos/600/400?random=176	\N	горящие	\N	coral
177	Тур #177	Описание тура 177	124854	2025-12-20	2025-12-30	4	7.3	2	5	https://picsum.photos/600/400?random=177	\N	горящие	\N	intourist
178	Тур #178	Описание тура 178	212608	2025-12-20	2025-12-30	4	7.0	2	2	https://picsum.photos/600/400?random=178	\N	пляжные	\N	coral
179	Тур #179	Описание тура 179	227947	2025-12-20	2025-12-30	5	8.8	3	2	https://picsum.photos/600/400?random=179	\N	пляжные	\N	coral
180	Тур #180	Описание тура 180	240914	2025-12-20	2025-12-30	4	9.6	1	3	https://picsum.photos/600/400?random=180	\N	пляжные	\N	anex
181	Тур #181	Описание тура 181	115152	2025-12-20	2025-12-30	4	6.1	3	1	https://picsum.photos/600/400?random=181	\N	новогодние	\N	coral
182	Тур #182	Описание тура 182	181999	2025-12-20	2025-12-30	4	8.8	1	5	https://picsum.photos/600/400?random=182	\N	горящие	\N	intourist
183	Тур #183	Описание тура 183	69545	2025-12-20	2025-12-30	4	7.8	3	2	https://picsum.photos/600/400?random=183	\N	с детьми	\N	coral
184	Тур #184	Описание тура 184	224789	2025-12-20	2025-12-30	4	8.3	5	2	https://picsum.photos/600/400?random=184	\N	горящие	\N	coral
185	Тур #185	Описание тура 185	205714	2025-12-20	2025-12-30	4	6.7	1	3	https://picsum.photos/600/400?random=185	\N	с детьми	\N	anex
186	Тур #186	Описание тура 186	115658	2025-12-20	2025-12-30	4	7.9	1	3	https://picsum.photos/600/400?random=186	\N	горящие	\N	coral
187	Тур #187	Описание тура 187	106245	2025-12-20	2025-12-30	5	9.2	4	1	https://picsum.photos/600/400?random=187	\N	горящие	\N	intourist
188	Тур #188	Описание тура 188	217113	2025-12-20	2025-12-30	4	6.4	2	1	https://picsum.photos/600/400?random=188	\N	новогодние	\N	anex
189	Тур #189	Описание тура 189	166702	2025-12-20	2025-12-30	4	6.3	3	4	https://picsum.photos/600/400?random=189	\N	с детьми	\N	coral
190	Тур #190	Описание тура 190	125004	2025-12-20	2025-12-30	5	8.9	1	2	https://picsum.photos/600/400?random=190	\N	горящие	\N	coral
191	Тур #191	Описание тура 191	79939	2025-12-20	2025-12-30	5	8.7	3	3	https://picsum.photos/600/400?random=191	\N	горящие	\N	intourist
192	Тур #192	Описание тура 192	88724	2025-12-20	2025-12-30	4	8.5	5	4	https://picsum.photos/600/400?random=192	\N	пляжные	\N	pegas
193	Тур #193	Описание тура 193	140799	2025-12-20	2025-12-30	4	6.1	5	4	https://picsum.photos/600/400?random=193	\N	пляжные	\N	intourist
194	Тур #194	Описание тура 194	224316	2025-12-20	2025-12-30	5	8.6	5	1	https://picsum.photos/600/400?random=194	\N	с детьми	\N	coral
195	Тур #195	Описание тура 195	196083	2025-12-20	2025-12-30	4	7.6	3	1	https://picsum.photos/600/400?random=195	\N	горящие	\N	intourist
196	Тур #196	Описание тура 196	78409	2025-12-20	2025-12-30	3	6.3	5	2	https://picsum.photos/600/400?random=196	\N	с детьми	\N	anex
197	Тур #197	Описание тура 197	73914	2025-12-20	2025-12-30	5	9.4	5	4	https://picsum.photos/600/400?random=197	\N	новогодние	\N	coral
198	Тур #198	Описание тура 198	104503	2025-12-20	2025-12-30	4	6.8	4	2	https://picsum.photos/600/400?random=198	\N	с детьми	\N	coral
199	Тур #199	Описание тура 199	200770	2025-12-20	2025-12-30	5	6.1	5	5	https://picsum.photos/600/400?random=199	\N	пляжные	\N	coral
200	Тур #200	Описание тура 200	123892	2025-12-20	2025-12-30	3	9.2	5	4	https://picsum.photos/600/400?random=200	\N	горящие	\N	intourist
201	Тур #201	Описание тура 201	153928	2025-12-20	2025-12-30	4	8.5	1	5	https://picsum.photos/600/400?random=201	\N	горящие	\N	coral
202	Тур #202	Описание тура 202	166553	2025-12-20	2025-12-30	4	7.5	3	5	https://picsum.photos/600/400?random=202	\N	пляжные	\N	anex
203	Тур #203	Описание тура 203	69941	2025-12-20	2025-12-30	4	7.3	4	3	https://picsum.photos/600/400?random=203	\N	пляжные	\N	coral
204	Тур #204	Описание тура 204	88828	2025-12-20	2025-12-30	4	8.2	4	3	https://picsum.photos/600/400?random=204	\N	с детьми	\N	coral
205	Тур #205	Описание тура 205	185942	2025-12-20	2025-12-30	4	9.0	3	3	https://picsum.photos/600/400?random=205	\N	пляжные	\N	pegas
206	Тур #206	Описание тура 206	247144	2025-12-20	2025-12-30	4	10.0	4	1	https://picsum.photos/600/400?random=206	\N	новогодние	\N	pegas
207	Тур #207	Описание тура 207	164041	2025-12-20	2025-12-30	4	8.8	4	4	https://picsum.photos/600/400?random=207	\N	пляжные	\N	anex
208	Тур #208	Описание тура 208	122803	2025-12-20	2025-12-30	4	6.7	5	3	https://picsum.photos/600/400?random=208	\N	с детьми	\N	pegas
209	Тур #209	Описание тура 209	167425	2025-12-20	2025-12-30	4	8.6	4	2	https://picsum.photos/600/400?random=209	\N	горящие	\N	intourist
210	Тур #210	Описание тура 210	57968	2025-12-20	2025-12-30	5	7.3	3	2	https://picsum.photos/600/400?random=210	\N	горящие	\N	pegas
211	Тур #211	Описание тура 211	237908	2025-12-20	2025-12-30	5	8.0	1	1	https://picsum.photos/600/400?random=211	\N	новогодние	\N	pegas
212	Тур #212	Описание тура 212	168828	2025-12-20	2025-12-30	4	6.4	3	2	https://picsum.photos/600/400?random=212	\N	пляжные	\N	anex
213	Тур #213	Описание тура 213	182088	2025-12-20	2025-12-30	5	8.4	2	4	https://picsum.photos/600/400?random=213	\N	пляжные	\N	intourist
214	Тур #214	Описание тура 214	65371	2025-12-20	2025-12-30	4	6.9	5	3	https://picsum.photos/600/400?random=214	\N	горящие	\N	intourist
215	Тур #215	Описание тура 215	169916	2025-12-20	2025-12-30	3	6.3	3	3	https://picsum.photos/600/400?random=215	\N	горящие	\N	intourist
216	Тур #216	Описание тура 216	156935	2025-12-20	2025-12-30	3	9.4	2	4	https://picsum.photos/600/400?random=216	\N	с детьми	\N	pegas
217	Тур #217	Описание тура 217	74569	2025-12-20	2025-12-30	4	9.9	1	5	https://picsum.photos/600/400?random=217	\N	с детьми	\N	intourist
218	Тур #218	Описание тура 218	243231	2025-12-20	2025-12-30	3	6.6	4	2	https://picsum.photos/600/400?random=218	\N	новогодние	\N	pegas
219	Тур #219	Описание тура 219	181618	2025-12-20	2025-12-30	3	9.7	5	1	https://picsum.photos/600/400?random=219	\N	пляжные	\N	coral
220	Тур #220	Описание тура 220	130805	2025-12-20	2025-12-30	5	8.9	4	1	https://picsum.photos/600/400?random=220	\N	горящие	\N	coral
221	Тур #221	Описание тура 221	108381	2025-12-20	2025-12-30	4	7.8	1	1	https://picsum.photos/600/400?random=221	\N	с детьми	\N	coral
222	Тур #222	Описание тура 222	194690	2025-12-20	2025-12-30	4	8.3	3	2	https://picsum.photos/600/400?random=222	\N	горящие	\N	intourist
223	Тур #223	Описание тура 223	176428	2025-12-20	2025-12-30	5	8.6	1	5	https://picsum.photos/600/400?random=223	\N	пляжные	\N	pegas
224	Тур #224	Описание тура 224	108302	2025-12-20	2025-12-30	4	8.6	3	4	https://picsum.photos/600/400?random=224	\N	с детьми	\N	pegas
225	Тур #225	Описание тура 225	241516	2025-12-20	2025-12-30	4	9.3	4	5	https://picsum.photos/600/400?random=225	\N	новогодние	\N	intourist
226	Тур #226	Описание тура 226	109606	2025-12-20	2025-12-30	5	7.0	5	3	https://picsum.photos/600/400?random=226	\N	горящие	\N	intourist
227	Тур #227	Описание тура 227	97074	2025-12-20	2025-12-30	4	7.7	4	5	https://picsum.photos/600/400?random=227	\N	пляжные	\N	anex
228	Тур #228	Описание тура 228	63089	2025-12-20	2025-12-30	5	8.7	5	4	https://picsum.photos/600/400?random=228	\N	горящие	\N	intourist
229	Тур #229	Описание тура 229	169570	2025-12-20	2025-12-30	4	8.5	4	1	https://picsum.photos/600/400?random=229	\N	горящие	\N	intourist
230	Тур #230	Описание тура 230	134496	2025-12-20	2025-12-30	4	8.3	5	5	https://picsum.photos/600/400?random=230	\N	новогодние	\N	pegas
231	Тур #231	Описание тура 231	197311	2025-12-20	2025-12-30	4	9.4	4	1	https://picsum.photos/600/400?random=231	\N	новогодние	\N	pegas
232	Тур #232	Описание тура 232	117832	2025-12-20	2025-12-30	3	9.6	2	4	https://picsum.photos/600/400?random=232	\N	горящие	\N	intourist
233	Тур #233	Описание тура 233	53297	2025-12-20	2025-12-30	5	8.5	4	5	https://picsum.photos/600/400?random=233	\N	с детьми	\N	anex
234	Тур #234	Описание тура 234	211925	2025-12-20	2025-12-30	4	7.8	5	5	https://picsum.photos/600/400?random=234	\N	пляжные	\N	intourist
235	Тур #235	Описание тура 235	55184	2025-12-20	2025-12-30	3	9.9	2	5	https://picsum.photos/600/400?random=235	\N	горящие	\N	intourist
236	Тур #236	Описание тура 236	232974	2025-12-20	2025-12-30	3	9.3	1	5	https://picsum.photos/600/400?random=236	\N	горящие	\N	anex
237	Тур #237	Описание тура 237	187172	2025-12-20	2025-12-30	3	9.6	1	5	https://picsum.photos/600/400?random=237	\N	горящие	\N	intourist
238	Тур #238	Описание тура 238	118736	2025-12-20	2025-12-30	4	7.9	2	4	https://picsum.photos/600/400?random=238	\N	горящие	\N	coral
239	Тур #239	Описание тура 239	227159	2025-12-20	2025-12-30	5	9.1	1	4	https://picsum.photos/600/400?random=239	\N	с детьми	\N	coral
240	Тур #240	Описание тура 240	135275	2025-12-20	2025-12-30	4	8.9	2	3	https://picsum.photos/600/400?random=240	\N	новогодние	\N	pegas
241	Тур #241	Описание тура 241	85577	2025-12-20	2025-12-30	4	8.4	5	4	https://picsum.photos/600/400?random=241	\N	новогодние	\N	coral
242	Тур #242	Описание тура 242	70856	2025-12-20	2025-12-30	5	8.5	1	4	https://picsum.photos/600/400?random=242	\N	новогодние	\N	intourist
243	Тур #243	Описание тура 243	140877	2025-12-20	2025-12-30	4	9.7	4	4	https://picsum.photos/600/400?random=243	\N	пляжные	\N	intourist
244	Тур #244	Описание тура 244	212536	2025-12-20	2025-12-30	3	9.8	2	5	https://picsum.photos/600/400?random=244	\N	новогодние	\N	anex
245	Тур #245	Описание тура 245	71788	2025-12-20	2025-12-30	3	8.7	3	2	https://picsum.photos/600/400?random=245	\N	пляжные	\N	coral
246	Тур #246	Описание тура 246	105231	2025-12-20	2025-12-30	4	6.4	3	1	https://picsum.photos/600/400?random=246	\N	пляжные	\N	intourist
247	Тур #247	Описание тура 247	177835	2025-12-20	2025-12-30	3	8.8	2	3	https://picsum.photos/600/400?random=247	\N	с детьми	\N	anex
248	Тур #248	Описание тура 248	70261	2025-12-20	2025-12-30	5	6.1	4	5	https://picsum.photos/600/400?random=248	\N	пляжные	\N	coral
249	Тур #249	Описание тура 249	200366	2025-12-20	2025-12-30	4	6.8	2	2	https://picsum.photos/600/400?random=249	\N	с детьми	\N	coral
250	Тур #250	Описание тура 250	144622	2025-12-20	2025-12-30	4	9.0	2	5	https://picsum.photos/600/400?random=250	\N	горящие	\N	pegas
251	Тур #251	Описание тура 251	157441	2025-12-20	2025-12-30	3	9.0	3	4	https://picsum.photos/600/400?random=251	\N	горящие	\N	anex
252	Тур #252	Описание тура 252	112571	2025-12-20	2025-12-30	5	7.8	1	3	https://picsum.photos/600/400?random=252	\N	новогодние	\N	pegas
253	Тур #253	Описание тура 253	98032	2025-12-20	2025-12-30	4	9.6	4	3	https://picsum.photos/600/400?random=253	\N	новогодние	\N	pegas
254	Тур #254	Описание тура 254	128294	2025-12-20	2025-12-30	4	6.3	2	3	https://picsum.photos/600/400?random=254	\N	горящие	\N	anex
255	Тур #255	Описание тура 255	213070	2025-12-20	2025-12-30	5	8.8	2	5	https://picsum.photos/600/400?random=255	\N	с детьми	\N	anex
256	Тур #256	Описание тура 256	116915	2025-12-20	2025-12-30	3	8.0	4	2	https://picsum.photos/600/400?random=256	\N	с детьми	\N	intourist
257	Тур #257	Описание тура 257	106720	2025-12-20	2025-12-30	4	8.3	2	4	https://picsum.photos/600/400?random=257	\N	новогодние	\N	intourist
258	Тур #258	Описание тура 258	52531	2025-12-20	2025-12-30	4	6.0	4	5	https://picsum.photos/600/400?random=258	\N	горящие	\N	intourist
259	Тур #259	Описание тура 259	176475	2025-12-20	2025-12-30	5	7.5	1	5	https://picsum.photos/600/400?random=259	\N	горящие	\N	anex
260	Тур #260	Описание тура 260	203853	2025-12-20	2025-12-30	4	9.4	3	4	https://picsum.photos/600/400?random=260	\N	новогодние	\N	intourist
261	Тур #261	Описание тура 261	75505	2025-12-20	2025-12-30	4	7.9	2	4	https://picsum.photos/600/400?random=261	\N	горящие	\N	anex
262	Тур #262	Описание тура 262	127415	2025-12-20	2025-12-30	3	8.4	2	4	https://picsum.photos/600/400?random=262	\N	пляжные	\N	anex
263	Тур #263	Описание тура 263	169735	2025-12-20	2025-12-30	4	8.1	5	5	https://picsum.photos/600/400?random=263	\N	пляжные	\N	pegas
264	Тур #264	Описание тура 264	190365	2025-12-20	2025-12-30	4	7.3	3	2	https://picsum.photos/600/400?random=264	\N	новогодние	\N	anex
265	Тур #265	Описание тура 265	188281	2025-12-20	2025-12-30	3	7.4	3	1	https://picsum.photos/600/400?random=265	\N	горящие	\N	pegas
266	Тур #266	Описание тура 266	95233	2025-12-20	2025-12-30	5	9.7	3	4	https://picsum.photos/600/400?random=266	\N	горящие	\N	pegas
267	Тур #267	Описание тура 267	199192	2025-12-20	2025-12-30	4	7.8	4	2	https://picsum.photos/600/400?random=267	\N	горящие	\N	coral
268	Тур #268	Описание тура 268	231689	2025-12-20	2025-12-30	5	8.7	1	4	https://picsum.photos/600/400?random=268	\N	пляжные	\N	coral
269	Тур #269	Описание тура 269	207437	2025-12-20	2025-12-30	4	7.0	3	2	https://picsum.photos/600/400?random=269	\N	горящие	\N	anex
270	Тур #270	Описание тура 270	68018	2025-12-20	2025-12-30	4	9.8	2	3	https://picsum.photos/600/400?random=270	\N	новогодние	\N	anex
271	Тур #271	Описание тура 271	142529	2025-12-20	2025-12-30	4	9.1	2	4	https://picsum.photos/600/400?random=271	\N	пляжные	\N	pegas
272	Тур #272	Описание тура 272	134456	2025-12-20	2025-12-30	3	9.0	5	1	https://picsum.photos/600/400?random=272	\N	новогодние	\N	coral
273	Тур #273	Описание тура 273	154338	2025-12-20	2025-12-30	4	9.8	2	2	https://picsum.photos/600/400?random=273	\N	горящие	\N	coral
274	Тур #274	Описание тура 274	87559	2025-12-20	2025-12-30	4	8.4	2	3	https://picsum.photos/600/400?random=274	\N	новогодние	\N	intourist
275	Тур #275	Описание тура 275	204718	2025-12-20	2025-12-30	4	7.7	1	1	https://picsum.photos/600/400?random=275	\N	пляжные	\N	intourist
276	Тур #276	Описание тура 276	53711	2025-12-20	2025-12-30	4	6.9	1	2	https://picsum.photos/600/400?random=276	\N	с детьми	\N	anex
277	Тур #277	Описание тура 277	183264	2025-12-20	2025-12-30	5	6.5	1	3	https://picsum.photos/600/400?random=277	\N	новогодние	\N	coral
278	Тур #278	Описание тура 278	176696	2025-12-20	2025-12-30	3	7.2	3	3	https://picsum.photos/600/400?random=278	\N	горящие	\N	coral
279	Тур #279	Описание тура 279	214285	2025-12-20	2025-12-30	4	6.4	2	1	https://picsum.photos/600/400?random=279	\N	пляжные	\N	coral
280	Тур #280	Описание тура 280	61253	2025-12-20	2025-12-30	4	9.5	3	1	https://picsum.photos/600/400?random=280	\N	новогодние	\N	intourist
281	Тур #281	Описание тура 281	80791	2025-12-20	2025-12-30	4	8.9	5	5	https://picsum.photos/600/400?random=281	\N	горящие	\N	intourist
282	Тур #282	Описание тура 282	225331	2025-12-20	2025-12-30	4	7.9	4	3	https://picsum.photos/600/400?random=282	\N	пляжные	\N	intourist
283	Тур #283	Описание тура 283	201484	2025-12-20	2025-12-30	4	6.1	3	4	https://picsum.photos/600/400?random=283	\N	пляжные	\N	pegas
284	Тур #284	Описание тура 284	179010	2025-12-20	2025-12-30	4	9.2	5	2	https://picsum.photos/600/400?random=284	\N	новогодние	\N	intourist
285	Тур #285	Описание тура 285	139773	2025-12-20	2025-12-30	4	6.7	2	1	https://picsum.photos/600/400?random=285	\N	горящие	\N	pegas
286	Тур #286	Описание тура 286	146180	2025-12-20	2025-12-30	3	9.2	2	5	https://picsum.photos/600/400?random=286	\N	пляжные	\N	pegas
287	Тур #287	Описание тура 287	50909	2025-12-20	2025-12-30	4	6.8	2	1	https://picsum.photos/600/400?random=287	\N	с детьми	\N	anex
288	Тур #288	Описание тура 288	159491	2025-12-20	2025-12-30	3	9.1	1	5	https://picsum.photos/600/400?random=288	\N	с детьми	\N	intourist
289	Тур #289	Описание тура 289	64558	2025-12-20	2025-12-30	4	8.7	4	3	https://picsum.photos/600/400?random=289	\N	пляжные	\N	pegas
290	Тур #290	Описание тура 290	161123	2025-12-20	2025-12-30	4	8.9	2	3	https://picsum.photos/600/400?random=290	\N	с детьми	\N	intourist
291	Тур #291	Описание тура 291	158090	2025-12-20	2025-12-30	4	7.8	5	4	https://picsum.photos/600/400?random=291	\N	пляжные	\N	coral
292	Тур #292	Описание тура 292	116258	2025-12-20	2025-12-30	4	7.2	1	4	https://picsum.photos/600/400?random=292	\N	горящие	\N	coral
293	Тур #293	Описание тура 293	227030	2025-12-20	2025-12-30	3	9.4	4	5	https://picsum.photos/600/400?random=293	\N	пляжные	\N	anex
294	Тур #294	Описание тура 294	195665	2025-12-20	2025-12-30	4	7.3	5	3	https://picsum.photos/600/400?random=294	\N	пляжные	\N	coral
295	Тур #295	Описание тура 295	218975	2025-12-20	2025-12-30	3	9.0	1	4	https://picsum.photos/600/400?random=295	\N	пляжные	\N	anex
296	Тур #296	Описание тура 296	194209	2025-12-20	2025-12-30	3	9.5	4	2	https://picsum.photos/600/400?random=296	\N	пляжные	\N	pegas
297	Тур #297	Описание тура 297	223015	2025-12-20	2025-12-30	3	6.3	2	4	https://picsum.photos/600/400?random=297	\N	новогодние	\N	coral
298	Тур #298	Описание тура 298	144837	2025-12-20	2025-12-30	3	9.5	4	2	https://picsum.photos/600/400?random=298	\N	пляжные	\N	pegas
299	Тур #299	Описание тура 299	105402	2025-12-20	2025-12-30	4	6.1	1	5	https://picsum.photos/600/400?random=299	\N	новогодние	\N	coral
300	Тур #300	Описание тура 300	135950	2025-12-20	2025-12-30	3	7.7	3	4	https://picsum.photos/600/400?random=300	\N	новогодние	\N	anex
1	Тур+#1	Описание+тура+1	156029	2006-06-05	2004-06-05	5	7	1	4	https://picsum.photos/600/400?random=1	\N	горящие	\N	Coral+Travel
\.


--
-- TOC entry 5042 (class 0 OID 0)
-- Dependencies: 220
-- Name: cities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: touruser
--

SELECT pg_catalog.setval('public.cities_id_seq', 1, false);


--
-- TOC entry 5043 (class 0 OID 0)
-- Dependencies: 222
-- Name: meals_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.meals_id_seq', 1, false);


--
-- TOC entry 5044 (class 0 OID 0)
-- Dependencies: 224
-- Name: tours_id_seq; Type: SEQUENCE SET; Schema: public; Owner: touruser
--

SELECT pg_catalog.setval('public.tours_id_seq', 301, true);


--
-- TOC entry 4871 (class 2606 OID 50494)
-- Name: cities cities_pkey; Type: CONSTRAINT; Schema: public; Owner: touruser
--

ALTER TABLE ONLY public.cities
    ADD CONSTRAINT cities_pkey PRIMARY KEY (id);


--
-- TOC entry 4873 (class 2606 OID 50496)
-- Name: meals meals_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.meals
    ADD CONSTRAINT meals_pkey PRIMARY KEY (id);


--
-- TOC entry 4875 (class 2606 OID 50498)
-- Name: tours tours_pkey; Type: CONSTRAINT; Schema: public; Owner: touruser
--

ALTER TABLE ONLY public.tours
    ADD CONSTRAINT tours_pkey PRIMARY KEY (id);


--
-- TOC entry 4876 (class 2606 OID 50499)
-- Name: tours tours_city_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: touruser
--

ALTER TABLE ONLY public.tours
    ADD CONSTRAINT tours_city_id_fkey FOREIGN KEY (city_id) REFERENCES public.cities(id);


--
-- TOC entry 4877 (class 2606 OID 50504)
-- Name: tours tours_meal_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: touruser
--

ALTER TABLE ONLY public.tours
    ADD CONSTRAINT tours_meal_id_fkey FOREIGN KEY (meal_id) REFERENCES public.meals(id);


--
-- TOC entry 5037 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;
GRANT ALL ON SCHEMA public TO PUBLIC;
GRANT USAGE ON SCHEMA public TO touruser;


--
-- TOC entry 5039 (class 0 OID 0)
-- Dependencies: 221
-- Name: TABLE meals; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.meals TO touruser;


-- Completed on 2025-12-27 02:02:20

--
-- PostgreSQL database dump complete
--

\unrestrict LRt8acPue9sLM0hIfwMPq7gTNQn1aw38EpmUrK1dUTSpXgrKAfQ8mR0PqqyHdUQ

