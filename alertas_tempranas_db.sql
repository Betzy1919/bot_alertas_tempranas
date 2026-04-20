--
-- PostgreSQL database dump
--

\restrict wpmFKwXwbbrJnTsfWgxuxplblmHvOBKrhUoBUAP8zwVR7sks8RAK3AY0cMCQGrV

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

-- Started on 2026-02-10 15:26:48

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

--
-- TOC entry 858 (class 1247 OID 17486)
-- Name: nivel_alerta_enum; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.nivel_alerta_enum AS ENUM (
    'VERDE',
    'AMARILLA',
    'NARANJA',
    'ROJA'
);


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 221 (class 1259 OID 17556)
-- Name: contactos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.contactos (
    id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    apellido character varying(100) NOT NULL,
    cedula character varying(20) NOT NULL,
    telefono character varying(20),
    estado character varying(50),
    cargo character varying(50),
    chat_id bigint
);


--
-- TOC entry 225 (class 1259 OID 17705)
-- Name: reportes_comunicacionales; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.reportes_comunicacionales (
    id_reporte integer NOT NULL,
    fecha_hora timestamp without time zone NOT NULL,
    codigo_reporte character varying(50) NOT NULL,
    cedula_usuario character varying(50),
    nivel_alerta public.nivel_alerta_enum NOT NULL,
    tipo_evento character varying(100) NOT NULL,
    descripcion_tecnica text NOT NULL,
    tipo_medio character varying(100) NOT NULL,
    medio_especifico character varying(100) DEFAULT 'N/A'::character varying,
    actores_clave text DEFAULT 'N/A'::text,
    contenido_difundido text NOT NULL,
    audiencia_afectada character varying(200) DEFAULT 'N/A'::character varying,
    amenaza_a_la_vida character varying(3) DEFAULT 'N/A'::character varying,
    incluye_violencia character varying(3) DEFAULT 'N/A'::character varying,
    confirmacion_veracidad character varying(3) DEFAULT 'N/A'::character varying,
    observaciones text DEFAULT 'N/A'::text,
    recursos_multimedia text DEFAULT 'SIN MULTIMEDIA'::text
);


--
-- TOC entry 224 (class 1259 OID 17704)
-- Name: reportes_comunicacionales_id_reporte_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.reportes_comunicacionales_id_reporte_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5018 (class 0 OID 0)
-- Dependencies: 224
-- Name: reportes_comunicacionales_id_reporte_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.reportes_comunicacionales_id_reporte_seq OWNED BY public.reportes_comunicacionales.id_reporte;


--
-- TOC entry 223 (class 1259 OID 17680)
-- Name: reportes_operacionales; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.reportes_operacionales (
    id_reporte integer NOT NULL,
    fecha_hora timestamp without time zone NOT NULL,
    codigo_reporte character varying(50) NOT NULL,
    cedula_usuario character varying(50),
    nivel_alerta public.nivel_alerta_enum NOT NULL,
    tipo_evento character varying(50) NOT NULL,
    descripcion_tecnica text NOT NULL,
    actores_clave text DEFAULT 'N/A'::text,
    recursos_comprometidos text DEFAULT 'N/A'::text,
    acciones_ejecutadas text DEFAULT 'N/A'::text,
    amenaza_a_la_vida character varying(3) DEFAULT 'N/A'::character varying,
    incluye_violencia character varying(3) DEFAULT 'N/A'::character varying,
    confirmacion_veracidad character varying(3) DEFAULT 'N/A'::character varying,
    observaciones text DEFAULT 'N/A'::text,
    recursos_multimedia text DEFAULT '[]'::text
);


--
-- TOC entry 222 (class 1259 OID 17679)
-- Name: reportes_operacionales_id_reporte_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.reportes_operacionales_id_reporte_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5019 (class 0 OID 0)
-- Dependencies: 222
-- Name: reportes_operacionales_id_reporte_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.reportes_operacionales_id_reporte_seq OWNED BY public.reportes_operacionales.id_reporte;


--
-- TOC entry 220 (class 1259 OID 17496)
-- Name: usuarios; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.usuarios (
    id integer NOT NULL,
    telegram_id bigint NOT NULL,
    nombre character varying(50) NOT NULL,
    cedula character varying(50) NOT NULL,
    rol character varying(30),
    estado character varying(50),
    autorizado boolean NOT NULL
);


--
-- TOC entry 219 (class 1259 OID 17495)
-- Name: usuarios_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.usuarios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5020 (class 0 OID 0)
-- Dependencies: 219
-- Name: usuarios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.usuarios_id_seq OWNED BY public.usuarios.id;


--
-- TOC entry 4836 (class 2604 OID 17708)
-- Name: reportes_comunicacionales id_reporte; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reportes_comunicacionales ALTER COLUMN id_reporte SET DEFAULT nextval('public.reportes_comunicacionales_id_reporte_seq'::regclass);


--
-- TOC entry 4827 (class 2604 OID 17683)
-- Name: reportes_operacionales id_reporte; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reportes_operacionales ALTER COLUMN id_reporte SET DEFAULT nextval('public.reportes_operacionales_id_reporte_seq'::regclass);


--
-- TOC entry 4826 (class 2604 OID 17499)
-- Name: usuarios id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios ALTER COLUMN id SET DEFAULT nextval('public.usuarios_id_seq'::regclass);


--
-- TOC entry 5008 (class 0 OID 17556)
-- Dependencies: 221
-- Data for Name: contactos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.contactos (id, nombre, apellido, cedula, telefono, estado, cargo, chat_id) FROM stdin;
\.


--
-- TOC entry 5012 (class 0 OID 17705)
-- Dependencies: 225
-- Data for Name: reportes_comunicacionales; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.reportes_comunicacionales (id_reporte, fecha_hora, codigo_reporte, cedula_usuario, nivel_alerta, tipo_evento, descripcion_tecnica, tipo_medio, medio_especifico, actores_clave, contenido_difundido, audiencia_afectada, amenaza_a_la_vida, incluye_violencia, confirmacion_veracidad, observaciones, recursos_multimedia) FROM stdin;
2	2026-02-09 02:50:02.532973	VC-090220260250	1	VERDE	A	A	TELEVISION	L	N/A	A	N/A	N/A	N/A	NO	SIN OBSERVACIONES	SIN MULTIMEDIA
3	2026-02-09 03:17:51.103506	AC-090220260317	1	AMARILLA	A	A	TELEVISION	A	A	A	a	NO	NO	NO	SIN OBSERVACIONES	SIN MULTIMEDIA
4	2026-02-09 03:35:43.239694	VC-090220260335	1	VERDE	AA	A	TELEVISION	A	A		N/A	N/A	N/A	NO	SIN OBSERVACIONES	SIN MULTIMEDIA
5	2026-02-09 03:37:14.553299	AC-090220260337	1	AMARILLA	DESASTRES NATURALES	A	RADIO	A	A	A	a	SI	SI	SI	SIN OBSERVACIONES	SIN MULTIMEDIA
6	2026-02-09 03:38:56.312711	NC-090220260338	1	NARANJA	A	A	TELEVISION	A	A	A	a	NO	NO	NO	A	SIN MULTIMEDIA
7	2026-02-09 03:47:12.282625	VC-090220260347	1	VERDE	A	A	TELEVISION	A	A	A	N/A	N/A	N/A	NO	SIN OBSERVACIONES	SIN MULTIMEDIA
8	2026-02-09 03:52:33.413493	AC-090220260352	1	AMARILLA	A	A	RADIO	A	A	A	A	NO	NO	SI	SIN OBSERVACIONES	SIN MULTIMEDIA
9	2026-02-09 05:48:46.709918	AC-090220260548	1	AMARILLA	S	S	PRENSA	S	S	S	S	SI	SI	SI	S	["BQACAgEAAxkBAAKbY2mJrWi_LqXyN93C5OaGIOQxQBj-AAIJBwACsi5QRMrMmb__NUDQOgQ"]
10	2026-02-09 05:51:44.268128	VC-090220260551	1	VERDE	BUENAS PRACTICAS	A	RED SOCIAL	TIKTOK	A	A	N/A	N/A	N/A	SI	SIN OBSERVACIONES	SIN MULTIMEDIA
11	2026-02-09 05:54:31.827468	NC-090220260554	1	NARANJA	CONPPA	S	RADIO	S	S	S	S	SI	SI	SI	S	SIN MULTIMEDIA
12	2026-02-09 05:57:08.604207	RC-090220260557	1	ROJA	D	D		N/A	D	N/A	N/A	SI	SI	SI	D	["BQACAgEAAxkBAAKcU2mJr2pNw45XAAGHyyR9FrUlRIDeMgACDQcAArIuUET3fV-avMT3dDoE"]
13	2026-02-09 06:33:08.641878	AC-090220260633	1	AMARILLA	A	A	TELEVISION	A	A	A	A	NO	NO	NO	SIN OBSERVACIONES	["BQACAgEAAxkBAAKdCmmJt9ZL-K4Jv7IWAdi3xrLlnVxUAAIWBwACsi5QRLkWJvLNSD-eOgQ"]
14	2026-02-09 07:05:32.547018	NC-090220260705	1	NARANJA	A	A	TELEVISION	A	A	A	A	NO	NO	NO	SIN TI	SIN MULTIMEDIA
\.


--
-- TOC entry 5010 (class 0 OID 17680)
-- Dependencies: 223
-- Data for Name: reportes_operacionales; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.reportes_operacionales (id_reporte, fecha_hora, codigo_reporte, cedula_usuario, nivel_alerta, tipo_evento, descripcion_tecnica, actores_clave, recursos_comprometidos, acciones_ejecutadas, amenaza_a_la_vida, incluye_violencia, confirmacion_veracidad, observaciones, recursos_multimedia) FROM stdin;
1	2026-02-09 02:16:01.297141	VO-090220260216	1	VERDE	A	A	A	N/A	A	N/A	N/A	SI	SIN OBSERVACIONES	[]
2	2026-02-09 02:17:02.251859	AO-090220260217	1	AMARILLA	A	A	A	a	A	SI	SI	SI	SIN OBSERVACIONES	[]
3	2026-02-09 02:20:21.729161	NO-090220260220	1	NARANJA	A	A	A	A	A	NO	NO	NO	SIN OBSERVACIONES	[]
4	2026-02-09 02:22:02.793799	VO-090220260222	1	VERDE	A	A	A	N/A	A	N/A	N/A	NO	A	[]
5	2026-02-09 02:23:31.664477	RO-090220260223	1	ROJA	CONFLICTO SOCIAL	A	A	N/A	N/A	SI	SI	SI	SIN OBSERVACIONES	[]
6	2026-02-09 02:41:32.520702	AO-090220260241	1	AMARILLA	A	AA	A	A	A	SI	SI	SI	A	SIN MULTIMEDIA
7	2026-02-09 02:43:03.793883	VO-090220260243	1	VERDE	A	A	A	N/A	A	N/A	N/A	SI	SIN OBSERVACIONES	["AgACAgEAAxkBAAKWVGmJges4rOfILZP_9ijKD-kK-tcGAAK9C2sb7GJJRMM3BBYEFDTwAQADAgADeAADOgQ"]
8	2026-02-09 02:43:56.957666	NO-090220260243	1	NARANJA	DESASTRES NATURALES	Z	Z	Z	Z	SI	NO	NO	SIN OBSERVACIONES	SIN MULTIMEDIA
9	2026-02-09 02:45:11.57739	RO-090220260245	1	ROJA	DESASTRES NATURALES	A	A	N/A	N/A	NO	NO	SI	A	SIN MULTIMEDIA
10	2026-02-09 05:21:49.625259	AO-090220260521	1	AMARILLA	S	S	S	S	S	SI	SI	SI	S	["AgACAgEAAxkBAAKaDmmJpx8z8bEead0ZPSvJf5kp9tn_AAJWC2sbsi5QRPUZGmNn5QjSAQADAgADeAADOgQ"]
11	2026-02-09 05:25:40.653543	VO-090220260525	1	VERDE	S	S	S	N/A	S	N/A	N/A	SI	SIN OBSERVACIONES	["AgACAgEAAxkBAAKaLWmJp3W52URduIvXHQzvgb8IOPZ1AAJXC2sbsi5QRNCi0DZSw1VYAQADAgADeAADOgQ", "AgACAgEAAxkBAAKWVGmJges4rOfILZP_9ijKD-kK-tcGAAK9C2sb7GJJRMM3BBYEFDTwAQADAgADeAADOgQ"]
12	2026-02-09 05:31:32.211095	NO-090220260531	1	NARANJA	S	A	D	A	D	SI	SI	SI	S	SIN MULTIMEDIA
13	2026-02-09 05:33:55.387136	RO-090220260533	1	ROJA	S	S	S	N/A	N/A	NO	NO	NO	S	SIN MULTIMEDIA
14	2026-02-09 06:31:47.538348	AO-090220260631	1	AMARILLA	A	A	A	A	A	NO	NO	NO	SIN OBSERVACIONES	["BQACAgEAAxkBAAKc2GmJtywjnlB7Qm0HTYCTD1cBWYBxAAITBwACsi5QRFAv_L3LdTigOgQ"]
15	2026-02-09 06:44:35.343874	VO-090220260644	1	VERDE	A	A	A	N/A	A	N/A	N/A	NO	SIN OBSERVACIONES	SIN MULTIMEDIA
16	2026-02-09 06:45:46.669444	AO-090220260645	1	AMARILLA	A	A	A	A	A	NO	NO	NO	SIN OBSERVACIONES	SIN MULTIMEDIA
17	2026-02-09 06:56:16.370457	AO-090220260656	1	AMARILLA	AA	A	A	A	A	NO	NO	NO	SIN OBSERVACIONES	SIN MULTIMEDIA
18	2026-02-09 07:04:22.126058	AO-090220260704	1	AMARILLA	A	A	A	A	A	NO	NO	NO	SIN TI	SIN MULTIMEDIA
19	2026-02-09 07:16:46.015324	VO-090220260716	1	VERDE	A	A	A	N/A	A	N/A	N/A	NO	SIN OBSERVACIONES	SIN MULTIMEDIA
\.


--
-- TOC entry 5007 (class 0 OID 17496)
-- Dependencies: 220
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.usuarios (id, telegram_id, nombre, cedula, rol, estado, autorizado) FROM stdin;
1	1	BETZABETH VILORIA	1	DIRECTOR	CARACAS	t
2	2	JAEN BERMÚDEZ	22035777	DIRECTOR	CARACAS	t
3	3	MARCANO MARTINEZ KENYA FABIOLA LOURDES	19329584	RESPONSABLE	ANZOATEGUI	t
4	4	SERRADAS RODRIGUEZ MARIANYOLI CAROLINA	17348305	RESPONSABLE	ANZOATEGUI	t
5	5	RODRIGUEZ YUBIRY KARINA	16000229	GERENTE ESTADAL	 APURE	t
6	6	SEGOVIA ALVAREZ ZULAY MARGARITA	12508241	GERENTE ESTADAL ( E )	ARAGUA	t
7	7	BRICEÑO GIOVANNY ALEXANDER 	11708855	GERENTE ESTADAL ( E )	BARINAS	t
8	8	LARA AULISE MARIBEL	14289566	GERENTE ESTADAL 	BOLIVAR	t
9	9	ESCALONA HERNANDEZ MIGUEL ALEXANDER	15654249	GERENTE ESTADAL ( E )	 CARABOBO	t
10	10	AGUIRRE HERNANDEZ DIANA MARISELA	14571937	GERENTE ESTADAL ( E )	COJEDES	t
11	11	NASARIAN RODRIGUEZ SILVIA ALEXANDRA	19140880	GERENTE ESTADAL	DELTA AMACURO	t
12	12	CARDOZO CARREÑO CARIBAY ANDREINA	16439641	GERENTE ESTADAL ( E )	FALCÓN	t
13	13	DOMINGUEZ LEON YUSMELYS DEL CARMEN	14313347	GERENTE ESTADAL ( E )	LA GUAIRA	t
14	14	LA CRUZ OSUNA RAFAEL JOSE	12718866	GERENTE ESTADAL	LARA	t
15	15	CHACON GUERRERO YENIFER CAROLINA	20831634	GERENTE ESTADAL ( E )	MÉRIDA 	t
16	16	ZAMBRANO SANTIAGO ALBANO JOSE	18184038	GERENTE ESTADAL	MIRANDA	t
17	17	VILLAROEL RINCON MARCOS FERNANDO	20001274	GERENTE ESTADAL 	MONAGAS	t
18	18	LOPEZ FLORES LUISANDEL JESUS	18205300	GERENTE ESTADAL	NUEVA ESPARTA	t
19	19	CASTILLO MOLINA CARLOS ALEXANDER	13072739	GERENTE ESTADAL	PORTUGUESA	t
20	20	VALLEJO SUBERO WILFREDO JOSE	24130688	GERENTE ESTADAL	SUCRE	t
21	21	QUINTERO ACEVEDO ALEXANDRA MARIA DEL CONSUELO	10145072	GERENTE ESTADAL	TACHIRA	t
22	22	VILORIA HIDALGO ERICK JAVIER	15042644	GERENTE ESTADAL	TRUJILLO	t
23	23	VERASTEGUI COLINA DAVID JOSE	13095337	GERENTE ESTADAL	YARACUY	t
24	24	FUENMAYOR GARCIA NILBERTO JOSE	19458211	GERENTE ESTADAL ( E )	ZULIA	t
\.


--
-- TOC entry 5021 (class 0 OID 0)
-- Dependencies: 224
-- Name: reportes_comunicacionales_id_reporte_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.reportes_comunicacionales_id_reporte_seq', 14, true);


--
-- TOC entry 5022 (class 0 OID 0)
-- Dependencies: 222
-- Name: reportes_operacionales_id_reporte_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.reportes_operacionales_id_reporte_seq', 19, true);


--
-- TOC entry 5023 (class 0 OID 0)
-- Dependencies: 219
-- Name: usuarios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.usuarios_id_seq', 24, true);


--
-- TOC entry 4856 (class 2606 OID 17730)
-- Name: reportes_comunicacionales reportes_comunicacionales_codigo_reporte_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reportes_comunicacionales
    ADD CONSTRAINT reportes_comunicacionales_codigo_reporte_key UNIQUE (codigo_reporte);


--
-- TOC entry 4858 (class 2606 OID 17728)
-- Name: reportes_comunicacionales reportes_comunicacionales_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reportes_comunicacionales
    ADD CONSTRAINT reportes_comunicacionales_pkey PRIMARY KEY (id_reporte);


--
-- TOC entry 4852 (class 2606 OID 17703)
-- Name: reportes_operacionales reportes_operacionales_codigo_reporte_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reportes_operacionales
    ADD CONSTRAINT reportes_operacionales_codigo_reporte_key UNIQUE (codigo_reporte);


--
-- TOC entry 4854 (class 2606 OID 17701)
-- Name: reportes_operacionales reportes_operacionales_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reportes_operacionales
    ADD CONSTRAINT reportes_operacionales_pkey PRIMARY KEY (id_reporte);


--
-- TOC entry 4846 (class 2606 OID 17510)
-- Name: usuarios usuarios_cedula_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_cedula_key UNIQUE (cedula);


--
-- TOC entry 4848 (class 2606 OID 17506)
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id);


--
-- TOC entry 4850 (class 2606 OID 17508)
-- Name: usuarios usuarios_telegram_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_telegram_id_key UNIQUE (telegram_id);


-- Completed on 2026-02-10 15:26:48

--
-- PostgreSQL database dump complete
--

\unrestrict wpmFKwXwbbrJnTsfWgxuxplblmHvOBKrhUoBUAP8zwVR7sks8RAK3AY0cMCQGrV

