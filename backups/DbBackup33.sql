--
-- PostgreSQL database dump
--

-- Dumped from database version 17.5
-- Dumped by pg_dump version 17.5

-- Started on 2025-06-19 20:49:21

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- TOC entry 217 (class 1259 OID 18124)
-- Name: admin; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.admin (
    id integer NOT NULL,
    login character varying(20) NOT NULL,
    password character varying(30) NOT NULL
);


ALTER TABLE public.admin OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 18127)
-- Name: admin_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.admin_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.admin_seq OWNER TO postgres;

--
-- TOC entry 5101 (class 0 OID 0)
-- Dependencies: 218
-- Name: admin_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.admin_seq OWNED BY public.admin.id;


--
-- TOC entry 219 (class 1259 OID 18128)
-- Name: admission_date; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.admission_date (
    id integer NOT NULL,
    dates date[]
);


ALTER TABLE public.admission_date OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 18133)
-- Name: admission_date_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.admission_date_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.admission_date_seq OWNER TO postgres;

--
-- TOC entry 5102 (class 0 OID 0)
-- Dependencies: 220
-- Name: admission_date_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.admission_date_seq OWNED BY public.admission_date.id;


--
-- TOC entry 221 (class 1259 OID 18134)
-- Name: admission_rule; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.admission_rule (
    id integer NOT NULL,
    description text NOT NULL,
    dates date[]
);


ALTER TABLE public.admission_rule OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 18139)
-- Name: admission_rule_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.admission_rule_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.admission_rule_seq OWNER TO postgres;

--
-- TOC entry 5103 (class 0 OID 0)
-- Dependencies: 222
-- Name: admission_rule_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.admission_rule_seq OWNED BY public.admission_rule.id;


--
-- TOC entry 223 (class 1259 OID 18140)
-- Name: contact; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.contact (
    id integer NOT NULL,
    phone character varying,
    adress character varying,
    text text
);


ALTER TABLE public.contact OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 18145)
-- Name: contact_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.contact_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.contact_seq OWNER TO postgres;

--
-- TOC entry 5104 (class 0 OID 0)
-- Dependencies: 224
-- Name: contact_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.contact_seq OWNED BY public.contact.id;


--
-- TOC entry 225 (class 1259 OID 18146)
-- Name: course; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.course (
    id integer NOT NULL,
    text text NOT NULL,
    images character varying[]
);


ALTER TABLE public.course OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 18151)
-- Name: course_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.course_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.course_seq OWNER TO postgres;

--
-- TOC entry 5105 (class 0 OID 0)
-- Dependencies: 226
-- Name: course_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.course_seq OWNED BY public.course.id;


--
-- TOC entry 227 (class 1259 OID 18152)
-- Name: entry_exam; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.entry_exam (
    id integer NOT NULL,
    image character varying,
    description text,
    dates date[]
);


ALTER TABLE public.entry_exam OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 18157)
-- Name: entry_exam_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.entry_exam_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.entry_exam_seq OWNER TO postgres;

--
-- TOC entry 5106 (class 0 OID 0)
-- Dependencies: 228
-- Name: entry_exam_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.entry_exam_seq OWNED BY public.entry_exam.id;


--
-- TOC entry 229 (class 1259 OID 18158)
-- Name: event; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.event (
    id integer NOT NULL,
    admin_id integer NOT NULL,
    title character varying(100),
    date date NOT NULL,
    text character varying,
    picture character varying
);


ALTER TABLE public.event OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 18163)
-- Name: event_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.event_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.event_seq OWNER TO postgres;

--
-- TOC entry 5107 (class 0 OID 0)
-- Dependencies: 230
-- Name: event_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.event_seq OWNED BY public.event.id;


--
-- TOC entry 231 (class 1259 OID 18164)
-- Name: feedback; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.feedback (
    id integer NOT NULL,
    email character varying(50) NOT NULL,
    message character varying,
    date date NOT NULL
);


ALTER TABLE public.feedback OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 18169)
-- Name: feedback_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.feedback_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.feedback_seq OWNER TO postgres;

--
-- TOC entry 5108 (class 0 OID 0)
-- Dependencies: 232
-- Name: feedback_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.feedback_seq OWNED BY public.feedback.id;


--
-- TOC entry 233 (class 1259 OID 18170)
-- Name: news; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.news (
    id integer NOT NULL,
    admin_id integer NOT NULL,
    title character varying(100),
    date date NOT NULL,
    text character varying,
    picture character varying,
    topics character varying[]
);


ALTER TABLE public.news OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 18175)
-- Name: news_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.news_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.news_seq OWNER TO postgres;

--
-- TOC entry 5109 (class 0 OID 0)
-- Dependencies: 234
-- Name: news_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.news_seq OWNED BY public.news.id;


--
-- TOC entry 235 (class 1259 OID 18176)
-- Name: number; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.number (
    id integer NOT NULL,
    name character varying,
    "int" integer
);


ALTER TABLE public.number OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 18181)
-- Name: number_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.number_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.number_seq OWNER TO postgres;

--
-- TOC entry 5110 (class 0 OID 0)
-- Dependencies: 236
-- Name: number_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.number_seq OWNED BY public.number.id;


--
-- TOC entry 237 (class 1259 OID 18182)
-- Name: receiver; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.receiver (
    id integer NOT NULL,
    email character varying(50) NOT NULL,
    date date NOT NULL
);


ALTER TABLE public.receiver OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 18185)
-- Name: receiver_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.receiver_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.receiver_seq OWNER TO postgres;

--
-- TOC entry 5111 (class 0 OID 0)
-- Dependencies: 238
-- Name: receiver_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.receiver_seq OWNED BY public.receiver.id;


--
-- TOC entry 239 (class 1259 OID 18186)
-- Name: teacher; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teacher (
    id integer NOT NULL,
    login character varying(50) NOT NULL,
    password character varying(50) NOT NULL,
    name character varying(20) NOT NULL,
    surname character varying(30) NOT NULL,
    describtion text NOT NULL
);


ALTER TABLE public.teacher OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 18191)
-- Name: teacher_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.teacher_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.teacher_seq OWNER TO postgres;

--
-- TOC entry 5112 (class 0 OID 0)
-- Dependencies: 240
-- Name: teacher_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.teacher_seq OWNED BY public.teacher.id;


--
-- TOC entry 4889 (class 2604 OID 19463)
-- Name: admin id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin ALTER COLUMN id SET DEFAULT nextval('public.admin_seq'::regclass);


--
-- TOC entry 4890 (class 2604 OID 19464)
-- Name: admission_date id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admission_date ALTER COLUMN id SET DEFAULT nextval('public.admission_date_seq'::regclass);


--
-- TOC entry 4891 (class 2604 OID 19465)
-- Name: admission_rule id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admission_rule ALTER COLUMN id SET DEFAULT nextval('public.admission_rule_seq'::regclass);


--
-- TOC entry 4892 (class 2604 OID 19466)
-- Name: contact id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contact ALTER COLUMN id SET DEFAULT nextval('public.contact_seq'::regclass);


--
-- TOC entry 4893 (class 2604 OID 19467)
-- Name: course id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course ALTER COLUMN id SET DEFAULT nextval('public.course_seq'::regclass);


--
-- TOC entry 4894 (class 2604 OID 19468)
-- Name: entry_exam id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entry_exam ALTER COLUMN id SET DEFAULT nextval('public.entry_exam_seq'::regclass);


--
-- TOC entry 4895 (class 2604 OID 19469)
-- Name: event id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event ALTER COLUMN id SET DEFAULT nextval('public.event_seq'::regclass);


--
-- TOC entry 4896 (class 2604 OID 19470)
-- Name: feedback id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feedback ALTER COLUMN id SET DEFAULT nextval('public.feedback_seq'::regclass);


--
-- TOC entry 4897 (class 2604 OID 19471)
-- Name: news id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.news ALTER COLUMN id SET DEFAULT nextval('public.news_seq'::regclass);


--
-- TOC entry 4898 (class 2604 OID 19472)
-- Name: number id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.number ALTER COLUMN id SET DEFAULT nextval('public.number_seq'::regclass);


--
-- TOC entry 4899 (class 2604 OID 19473)
-- Name: receiver id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.receiver ALTER COLUMN id SET DEFAULT nextval('public.receiver_seq'::regclass);


--
-- TOC entry 4900 (class 2604 OID 19474)
-- Name: teacher id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher ALTER COLUMN id SET DEFAULT nextval('public.teacher_seq'::regclass);


--
-- TOC entry 5072 (class 0 OID 18124)
-- Dependencies: 217
-- Data for Name: admin; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.admin (id, login, password) FROM stdin;
0	pavel	123
1	lexa	cat
\.


--
-- TOC entry 5074 (class 0 OID 18128)
-- Dependencies: 219
-- Data for Name: admission_date; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.admission_date (id, dates) FROM stdin;
\.


--
-- TOC entry 5076 (class 0 OID 18134)
-- Dependencies: 221
-- Data for Name: admission_rule; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.admission_rule (id, description, dates) FROM stdin;
\.


--
-- TOC entry 5078 (class 0 OID 18140)
-- Dependencies: 223
-- Data for Name: contact; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.contact (id, phone, adress, text) FROM stdin;
\.


--
-- TOC entry 5080 (class 0 OID 18146)
-- Dependencies: 225
-- Data for Name: course; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.course (id, text, images) FROM stdin;
0	title1	\N
\.


--
-- TOC entry 5082 (class 0 OID 18152)
-- Dependencies: 227
-- Data for Name: entry_exam; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.entry_exam (id, image, description, dates) FROM stdin;
\.


--
-- TOC entry 5084 (class 0 OID 18158)
-- Dependencies: 229
-- Data for Name: event; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.event (id, admin_id, title, date, text, picture) FROM stdin;
\.


--
-- TOC entry 5086 (class 0 OID 18164)
-- Dependencies: 231
-- Data for Name: feedback; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.feedback (id, email, message, date) FROM stdin;
\.


--
-- TOC entry 5088 (class 0 OID 18170)
-- Dependencies: 233
-- Data for Name: news; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.news (id, admin_id, title, date, text, picture, topics) FROM stdin;
\.


--
-- TOC entry 5090 (class 0 OID 18176)
-- Dependencies: 235
-- Data for Name: number; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.number (id, name, "int") FROM stdin;
\.


--
-- TOC entry 5092 (class 0 OID 18182)
-- Dependencies: 237
-- Data for Name: receiver; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.receiver (id, email, date) FROM stdin;
\.


--
-- TOC entry 5094 (class 0 OID 18186)
-- Dependencies: 239
-- Data for Name: teacher; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teacher (id, login, password, name, surname, describtion) FROM stdin;
\.


--
-- TOC entry 5113 (class 0 OID 0)
-- Dependencies: 218
-- Name: admin_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.admin_seq', 1, false);


--
-- TOC entry 5114 (class 0 OID 0)
-- Dependencies: 220
-- Name: admission_date_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.admission_date_seq', 1, false);


--
-- TOC entry 5115 (class 0 OID 0)
-- Dependencies: 222
-- Name: admission_rule_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.admission_rule_seq', 1, false);


--
-- TOC entry 5116 (class 0 OID 0)
-- Dependencies: 224
-- Name: contact_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.contact_seq', 1, false);


--
-- TOC entry 5117 (class 0 OID 0)
-- Dependencies: 226
-- Name: course_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.course_seq', 1, false);


--
-- TOC entry 5118 (class 0 OID 0)
-- Dependencies: 228
-- Name: entry_exam_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.entry_exam_seq', 1, false);


--
-- TOC entry 5119 (class 0 OID 0)
-- Dependencies: 230
-- Name: event_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.event_seq', 1, false);


--
-- TOC entry 5120 (class 0 OID 0)
-- Dependencies: 232
-- Name: feedback_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.feedback_seq', 1, false);


--
-- TOC entry 5121 (class 0 OID 0)
-- Dependencies: 234
-- Name: news_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.news_seq', 1, false);


--
-- TOC entry 5122 (class 0 OID 0)
-- Dependencies: 236
-- Name: number_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.number_seq', 1, false);


--
-- TOC entry 5123 (class 0 OID 0)
-- Dependencies: 238
-- Name: receiver_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.receiver_seq', 1, false);


--
-- TOC entry 5124 (class 0 OID 0)
-- Dependencies: 240
-- Name: teacher_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.teacher_seq', 1, false);


--
-- TOC entry 4902 (class 2606 OID 18205)
-- Name: admin admin_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin
    ADD CONSTRAINT admin_pkey PRIMARY KEY (id);


--
-- TOC entry 4906 (class 2606 OID 18207)
-- Name: admission_rule admission_rules_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admission_rule
    ADD CONSTRAINT admission_rules_pkey PRIMARY KEY (id);


--
-- TOC entry 4904 (class 2606 OID 18209)
-- Name: admission_date admition_dates_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admission_date
    ADD CONSTRAINT admition_dates_pkey PRIMARY KEY (id);


--
-- TOC entry 4908 (class 2606 OID 18211)
-- Name: contact contacts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contact
    ADD CONSTRAINT contacts_pkey PRIMARY KEY (id);


--
-- TOC entry 4910 (class 2606 OID 18213)
-- Name: course course_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course
    ADD CONSTRAINT course_pkey PRIMARY KEY (id);


--
-- TOC entry 4912 (class 2606 OID 18215)
-- Name: entry_exam entryexams_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entry_exam
    ADD CONSTRAINT entryexams_pkey PRIMARY KEY (id);


--
-- TOC entry 4914 (class 2606 OID 18217)
-- Name: event event_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event
    ADD CONSTRAINT event_pkey PRIMARY KEY (id);


--
-- TOC entry 4916 (class 2606 OID 18219)
-- Name: feedback feedback_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feedback
    ADD CONSTRAINT feedback_pkey PRIMARY KEY (id);


--
-- TOC entry 4918 (class 2606 OID 18221)
-- Name: news news_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.news
    ADD CONSTRAINT news_pkey PRIMARY KEY (id);


--
-- TOC entry 4920 (class 2606 OID 18223)
-- Name: number numbers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.number
    ADD CONSTRAINT numbers_pkey PRIMARY KEY (id);


--
-- TOC entry 4922 (class 2606 OID 18225)
-- Name: receiver receiver_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.receiver
    ADD CONSTRAINT receiver_pkey PRIMARY KEY (id);


--
-- TOC entry 4924 (class 2606 OID 18227)
-- Name: teacher teacher_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher
    ADD CONSTRAINT teacher_pkey PRIMARY KEY (id);


--
-- TOC entry 4925 (class 2606 OID 18228)
-- Name: event admin_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event
    ADD CONSTRAINT admin_id FOREIGN KEY (admin_id) REFERENCES public.admin(id) NOT VALID;


--
-- TOC entry 4926 (class 2606 OID 18233)
-- Name: news admin_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.news
    ADD CONSTRAINT admin_id FOREIGN KEY (admin_id) REFERENCES public.admin(id) NOT VALID;


-- Completed on 2025-06-19 20:49:21

--
-- PostgreSQL database dump complete
--

