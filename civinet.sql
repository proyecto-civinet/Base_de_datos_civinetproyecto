--
-- PostgreSQL database dump
--

-- Dumped from database version 12.4
-- Dumped by pg_dump version 12.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'WIN1252';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: apadrinamiento; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.apadrinamiento (
    id_apadrinamiento integer NOT NULL,
    descripcion text,
    aporte_mensual numeric(12,2),
    fecha_inicio date,
    id_estado integer,
    id_usuario integer,
    id_fundacion integer
);


ALTER TABLE public.apadrinamiento OWNER TO postgres;

--
-- Name: apadrinamiento_id_apadrinamiento_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.apadrinamiento_id_apadrinamiento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.apadrinamiento_id_apadrinamiento_seq OWNER TO postgres;

--
-- Name: apadrinamiento_id_apadrinamiento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.apadrinamiento_id_apadrinamiento_seq OWNED BY public.apadrinamiento.id_apadrinamiento;


--
-- Name: ciudad; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ciudad (
    id_ciudad integer NOT NULL,
    nombre character varying(100) NOT NULL
);


ALTER TABLE public.ciudad OWNER TO postgres;

--
-- Name: ciudad_id_ciudad_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ciudad_id_ciudad_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.ciudad_id_ciudad_seq OWNER TO postgres;

--
-- Name: ciudad_id_ciudad_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ciudad_id_ciudad_seq OWNED BY public.ciudad.id_ciudad;


--
-- Name: donacion_especie; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.donacion_especie (
    id_donacion integer NOT NULL,
    descripcion text NOT NULL,
    cantidad integer,
    fecha timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    id_estado integer,
    id_usuario integer,
    id_fundacion integer
);


ALTER TABLE public.donacion_especie OWNER TO postgres;

--
-- Name: donacion_especie_id_donacion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.donacion_especie_id_donacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.donacion_especie_id_donacion_seq OWNER TO postgres;

--
-- Name: donacion_especie_id_donacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.donacion_especie_id_donacion_seq OWNED BY public.donacion_especie.id_donacion;


--
-- Name: donacion_monetaria; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.donacion_monetaria (
    id_donacion integer NOT NULL,
    monto numeric(12,2) NOT NULL,
    fecha timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    id_metodo_pago integer,
    id_estado integer,
    id_usuario integer,
    id_fundacion integer
);


ALTER TABLE public.donacion_monetaria OWNER TO postgres;

--
-- Name: donacion_monetaria_id_donacion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.donacion_monetaria_id_donacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.donacion_monetaria_id_donacion_seq OWNER TO postgres;

--
-- Name: donacion_monetaria_id_donacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.donacion_monetaria_id_donacion_seq OWNED BY public.donacion_monetaria.id_donacion;


--
-- Name: estado; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estado (
    id_estado integer NOT NULL,
    nombre character varying(50) NOT NULL
);


ALTER TABLE public.estado OWNER TO postgres;

--
-- Name: estado_id_estado_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.estado_id_estado_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.estado_id_estado_seq OWNER TO postgres;

--
-- Name: estado_id_estado_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.estado_id_estado_seq OWNED BY public.estado.id_estado;


--
-- Name: fundacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fundacion (
    id_fundacion integer NOT NULL,
    nombre character varying(150) NOT NULL,
    descripcion text,
    direccion text,
    verificada boolean DEFAULT false,
    fecha_registro timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    id_usuario integer,
    id_ciudad integer,
    localidad character varying(100)
);


ALTER TABLE public.fundacion OWNER TO postgres;

--
-- Name: fundacion_id_fundacion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.fundacion_id_fundacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.fundacion_id_fundacion_seq OWNER TO postgres;

--
-- Name: fundacion_id_fundacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.fundacion_id_fundacion_seq OWNED BY public.fundacion.id_fundacion;


--
-- Name: impacto; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.impacto (
    id_impacto integer NOT NULL,
    descripcion text,
    fecha timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    beneficiarios integer,
    id_fundacion integer
);


ALTER TABLE public.impacto OWNER TO postgres;

--
-- Name: impacto_id_impacto_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.impacto_id_impacto_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.impacto_id_impacto_seq OWNER TO postgres;

--
-- Name: impacto_id_impacto_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.impacto_id_impacto_seq OWNED BY public.impacto.id_impacto;


--
-- Name: metodo_pago; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.metodo_pago (
    id_metodo_pago integer NOT NULL,
    nombre character varying(50) NOT NULL
);


ALTER TABLE public.metodo_pago OWNER TO postgres;

--
-- Name: metodo_pago_id_metodo_pago_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.metodo_pago_id_metodo_pago_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.metodo_pago_id_metodo_pago_seq OWNER TO postgres;

--
-- Name: metodo_pago_id_metodo_pago_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.metodo_pago_id_metodo_pago_seq OWNED BY public.metodo_pago.id_metodo_pago;


--
-- Name: noticia; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.noticia (
    id_noticia integer NOT NULL,
    titulo character varying(200),
    contenido text,
    fecha_publicacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    id_fundacion integer
);


ALTER TABLE public.noticia OWNER TO postgres;

--
-- Name: noticia_id_noticia_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.noticia_id_noticia_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.noticia_id_noticia_seq OWNER TO postgres;

--
-- Name: noticia_id_noticia_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.noticia_id_noticia_seq OWNED BY public.noticia.id_noticia;


--
-- Name: rol; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rol (
    id_rol integer NOT NULL,
    nombre character varying(50) NOT NULL
);


ALTER TABLE public.rol OWNER TO postgres;

--
-- Name: rol_id_rol_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.rol_id_rol_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rol_id_rol_seq OWNER TO postgres;

--
-- Name: rol_id_rol_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.rol_id_rol_seq OWNED BY public.rol.id_rol;


--
-- Name: ubicacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ubicacion (
    id_ubicacion integer NOT NULL,
    latitud numeric(10,8),
    longitud numeric(11,8),
    id_fundacion integer
);


ALTER TABLE public.ubicacion OWNER TO postgres;

--
-- Name: ubicacion_id_ubicacion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ubicacion_id_ubicacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.ubicacion_id_ubicacion_seq OWNER TO postgres;

--
-- Name: ubicacion_id_ubicacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ubicacion_id_ubicacion_seq OWNED BY public.ubicacion.id_ubicacion;


--
-- Name: usuario; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuario (
    id_usuario integer NOT NULL,
    nombre character varying(100) NOT NULL,
    correo character varying(150) NOT NULL,
    "contrase¤a" text NOT NULL,
    telefono character varying(20),
    fecha_registro timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    id_rol integer,
    direccion text,
    localidad character varying(100)
);


ALTER TABLE public.usuario OWNER TO postgres;

--
-- Name: usuario_id_usuario_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuario_id_usuario_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.usuario_id_usuario_seq OWNER TO postgres;

--
-- Name: usuario_id_usuario_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuario_id_usuario_seq OWNED BY public.usuario.id_usuario;


--
-- Name: voluntariado; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.voluntariado (
    id_voluntariado integer NOT NULL,
    descripcion text NOT NULL,
    fecha date,
    cupos integer,
    id_estado integer,
    id_fundacion integer
);


ALTER TABLE public.voluntariado OWNER TO postgres;

--
-- Name: voluntariado_id_voluntariado_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.voluntariado_id_voluntariado_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.voluntariado_id_voluntariado_seq OWNER TO postgres;

--
-- Name: voluntariado_id_voluntariado_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.voluntariado_id_voluntariado_seq OWNED BY public.voluntariado.id_voluntariado;


--
-- Name: voluntario_inscripcion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.voluntario_inscripcion (
    id_inscripcion integer NOT NULL,
    id_usuario integer,
    id_voluntariado integer,
    fecha_inscripcion timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.voluntario_inscripcion OWNER TO postgres;

--
-- Name: voluntario_inscripcion_id_inscripcion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.voluntario_inscripcion_id_inscripcion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.voluntario_inscripcion_id_inscripcion_seq OWNER TO postgres;

--
-- Name: voluntario_inscripcion_id_inscripcion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.voluntario_inscripcion_id_inscripcion_seq OWNED BY public.voluntario_inscripcion.id_inscripcion;


--
-- Name: apadrinamiento id_apadrinamiento; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.apadrinamiento ALTER COLUMN id_apadrinamiento SET DEFAULT nextval('public.apadrinamiento_id_apadrinamiento_seq'::regclass);


--
-- Name: ciudad id_ciudad; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ciudad ALTER COLUMN id_ciudad SET DEFAULT nextval('public.ciudad_id_ciudad_seq'::regclass);


--
-- Name: donacion_especie id_donacion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.donacion_especie ALTER COLUMN id_donacion SET DEFAULT nextval('public.donacion_especie_id_donacion_seq'::regclass);


--
-- Name: donacion_monetaria id_donacion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.donacion_monetaria ALTER COLUMN id_donacion SET DEFAULT nextval('public.donacion_monetaria_id_donacion_seq'::regclass);


--
-- Name: estado id_estado; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado ALTER COLUMN id_estado SET DEFAULT nextval('public.estado_id_estado_seq'::regclass);


--
-- Name: fundacion id_fundacion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fundacion ALTER COLUMN id_fundacion SET DEFAULT nextval('public.fundacion_id_fundacion_seq'::regclass);


--
-- Name: impacto id_impacto; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.impacto ALTER COLUMN id_impacto SET DEFAULT nextval('public.impacto_id_impacto_seq'::regclass);


--
-- Name: metodo_pago id_metodo_pago; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.metodo_pago ALTER COLUMN id_metodo_pago SET DEFAULT nextval('public.metodo_pago_id_metodo_pago_seq'::regclass);


--
-- Name: noticia id_noticia; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.noticia ALTER COLUMN id_noticia SET DEFAULT nextval('public.noticia_id_noticia_seq'::regclass);


--
-- Name: rol id_rol; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rol ALTER COLUMN id_rol SET DEFAULT nextval('public.rol_id_rol_seq'::regclass);


--
-- Name: ubicacion id_ubicacion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ubicacion ALTER COLUMN id_ubicacion SET DEFAULT nextval('public.ubicacion_id_ubicacion_seq'::regclass);


--
-- Name: usuario id_usuario; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario ALTER COLUMN id_usuario SET DEFAULT nextval('public.usuario_id_usuario_seq'::regclass);


--
-- Name: voluntariado id_voluntariado; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voluntariado ALTER COLUMN id_voluntariado SET DEFAULT nextval('public.voluntariado_id_voluntariado_seq'::regclass);


--
-- Name: voluntario_inscripcion id_inscripcion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voluntario_inscripcion ALTER COLUMN id_inscripcion SET DEFAULT nextval('public.voluntario_inscripcion_id_inscripcion_seq'::regclass);


--
-- Data for Name: apadrinamiento; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.apadrinamiento (id_apadrinamiento, descripcion, aporte_mensual, fecha_inicio, id_estado, id_usuario, id_fundacion) FROM stdin;
301	Apadrinamiento	0.00	2025-01-05	1	64	201
308	Apadrinamiento	0.00	2025-01-22	1	71	208
319	Apadrinamiento	0.00	2025-02-22	1	72	209
322	Apadrinamiento	0.00	2025-03-03	1	65	202
328	Apadrinamiento	0.00	2025-03-18	1	71	208
\.


--
-- Data for Name: ciudad; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ciudad (id_ciudad, nombre) FROM stdin;
1	Usaqu‚n
2	Chapinero
3	Santa Fe
4	San Crist¢bal
5	Usme
6	Tunjuelito
7	Bosa
8	Kennedy
9	Fontib¢n
10	Engativ 
11	Suba
12	Barrios Unidos
13	Teusaquillo
14	Los M rtires
15	Antonio Nari¤o
16	Puente Aranda
17	La Candelaria
18	Rafael Uribe Uribe
19	Ciudad Bol¡var
20	Sumapaz
\.


--
-- Data for Name: donacion_especie; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.donacion_especie (id_donacion, descripcion, cantidad, fecha, id_estado, id_usuario, id_fundacion) FROM stdin;
303	kits escolares	10	2025-01-10 00:00:00	1	66	203
305	mercados	25	2025-01-15 00:00:00	1	68	205
306	cajas de juguetes	9	2025-01-18 00:00:00	1	69	206
310	cajas de pa¤ales	40	2025-01-28 00:00:00	1	70	210
311	mercados	90	2025-02-02 00:00:00	1	64	201
312	£tiles escolares	50	2025-02-05 00:00:00	1	65	202
315	cajas de desparasitantes y vacunas	50	2025-02-14 00:00:00	1	68	205
316	cajas de alimentos no perecederos	20	2025-02-16 00:00:00	1	69	206
320	electrodom‚sticos	0	2025-02-25 00:00:00	1	70	210
321	30 sillas de ruedas	30	2025-03-01 00:00:00	1	64	201
324	100 unidades	100	2025-03-08 00:00:00	1	67	204
326	bultos de comida para mascotas	20	2025-03-12 00:00:00	1	69	206
329	electrodom‚sticos	0	2025-03-20 00:00:00	1	72	209
\.


--
-- Data for Name: donacion_monetaria; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.donacion_monetaria (id_donacion, monto, fecha, id_metodo_pago, id_estado, id_usuario, id_fundacion) FROM stdin;
302	100000.00	2025-01-07 00:00:00	1	1	65	202
304	900000.00	2025-01-12 00:00:00	1	1	67	204
307	500000.00	2025-01-20 00:00:00	1	1	70	207
309	30000000.00	2025-01-25 00:00:00	1	1	72	209
313	5000000.00	2025-02-08 00:00:00	1	1	66	203
314	12000000.00	2025-02-10 00:00:00	1	1	67	204
317	6000000.00	2025-02-18 00:00:00	1	1	70	207
318	20000000.00	2025-02-20 00:00:00	1	1	71	208
323	500000.00	2025-03-06 00:00:00	1	1	66	203
325	2000000.00	2025-03-10 00:00:00	1	1	68	205
327	900000.00	2025-03-15 00:00:00	1	1	70	207
328	0.00	2025-03-18 00:00:00	1	1	71	208
330	1000000.00	2025-03-25 00:00:00	1	1	73	210
\.


--
-- Data for Name: estado; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estado (id_estado, nombre) FROM stdin;
1	Pendiente
2	Completado
3	Cancelado
\.


--
-- Data for Name: fundacion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fundacion (id_fundacion, nombre, descripcion, direccion, verificada, fecha_registro, id_usuario, id_ciudad, localidad) FROM stdin;
61	Fundaci¢n Esperanza Bogot 	Social	Calle 140 # 7-45	f	2026-03-18 13:26:56.816003	64	\N	Usaqu‚n
62	Fundaci¢n Manos Solidarias	Comunitaria	Carrera 13 # 63-20	f	2026-03-18 13:26:56.816003	65	\N	Chapinero
63	Fundaci¢n Luz y Vida	Salud	Calle 19 # 5-30	f	2026-03-18 13:26:56.816003	66	\N	Santa Fe
64	Fundaci¢n Sonrisas del Futuro	Infantil	Calle 22 Sur # 8-15	f	2026-03-18 13:26:56.816003	67	\N	San Crist¢bal
65	Fundaci¢n Semillas de Amor	Social	Carrera 3 Este # 75-12 Sur	f	2026-03-18 13:26:56.816003	68	\N	Usme
66	Fundaci¢n Nueva Generaci¢n	Educativa	Calle 48B Sur # 25-40	f	2026-03-18 13:26:56.816003	69	\N	Tunjuelito
67	Fundaci¢n µngeles Protectores	Infantil	Calle 65 Sur # 80-22	f	2026-03-18 13:26:56.816003	70	\N	Bosa
68	Fundaci¢n Unidos por Colombia	Social	Carrera 78 # 38-15 Sur	f	2026-03-18 13:26:56.816003	71	\N	Kennedy
69	Fundaci¢n Puertas Abiertas	Comunitaria	Calle 17 # 100-35	f	2026-03-18 13:26:56.816003	72	\N	Fontib¢n
70	Fundaci¢n Crecer Juntos	Educativa	Carrera 110 # 72-50	f	2026-03-18 13:26:56.816003	73	\N	Engativ 
71	Fundaci¢n Huellas de Esperanza	Social	Calle 145 # 92-18	f	2026-03-18 13:26:56.816003	74	\N	Suba
72	Fundaci¢n Transformando Vidas	Rehabilitaci¢n	Calle 80 # 24-10	f	2026-03-18 13:26:56.816003	75	\N	Barrios Unidos
73	Fundaci¢n Horizonte Social	Comunitaria	Carrera 24 # 45-60	f	2026-03-18 13:26:56.816003	76	\N	Teusaquillo
74	Fundaci¢n Caminos de Paz	Derechos Humanos	Calle 13 # 18-25	f	2026-03-18 13:26:56.816003	77	\N	Los M rtires
75	Fundaci¢n Sue¤os Cumplidos	Infantil	Calle 12 Sur # 20-14	f	2026-03-18 13:26:56.816003	78	\N	Antonio Nari¤o
76	Fundaci¢n J¢venes con Futuro	Juvenil	Carrera 50 # 12-45	f	2026-03-18 13:26:56.816003	79	\N	Puente Aranda
77	Fundaci¢n Vida Digna	Social	Calle 10 # 4-28	f	2026-03-18 13:26:56.816003	80	\N	La Candelaria
78	Fundaci¢n Coraz¢n Solidario	Comunitaria	Calle 32 Sur # 14-60	f	2026-03-18 13:26:56.816003	81	\N	Rafael Uribe Uribe
79	Fundaci¢n Renacer Social	Social	Calle 70 Sur # 18-35	f	2026-03-18 13:26:56.816003	82	\N	Ciudad Bol¡var
80	Fundaci¢n Oportunidades para Todos	Rural	Vereda Centro Poblado	f	2026-03-18 13:26:56.816003	83	\N	Sumapaz
81	Fundaci¢n Educando con Amor	Educativa	Carrera 9 # 127-40	f	2026-03-18 13:26:56.816003	84	\N	Usaqu‚n
82	Fundaci¢n Acci¢n Comunitaria Bogot 	Comunitaria	Calle 57 # 7-18	f	2026-03-18 13:26:56.816003	85	\N	Chapinero
83	Fundaci¢n Futuro Mejor	Social	Carrera 104 # 150-22	f	2026-03-18 13:26:56.816003	86	\N	Suba
84	Fundaci¢n Manantial de Vida	Salud	Calle 40 Sur # 72-55	f	2026-03-18 13:26:56.816003	87	\N	Kennedy
85	Fundaci¢n Alas de Libertad	Derechos Humanos	Carrera 111 # 68-33	f	2026-03-18 13:26:56.816003	88	\N	Engativ 
86	Fundaci¢n Compromiso Social	Social	Calle 58 Sur # 78-44	f	2026-03-18 13:26:56.816003	89	\N	Bosa
87	Fundaci¢n Construyendo Pa¡s	Comunitaria	Carrera 96 # 22-17	f	2026-03-18 13:26:56.816003	90	\N	Fontib¢n
88	Fundaci¢n Red Solidaria Bogot 	Social	Calle 39 # 28-50	f	2026-03-18 13:26:56.816003	91	\N	Teusaquillo
89	Fundaci¢n Apoyo Integral	Rehabilitaci¢n	Calle 63 Sur # 45-29	f	2026-03-18 13:26:56.816003	92	\N	Ciudad Bol¡var
90	Fundaci¢n Comunidad y Progreso	Social	Carrera 1 Este # 85-16 Sur	f	2026-03-18 13:26:56.816003	93	\N	Usme
201	Fundaci¢n Esperanza Bogot 	\N	Calle 140 # 7-45	f	2026-03-18 14:53:00.252563	64	1	\N
202	Fundaci¢n Manos Solidarias	\N	Carrera 13 # 63-20	f	2026-03-18 14:53:00.252563	65	2	\N
203	Fundaci¢n Luz y Vida	\N	Calle 19 # 5-30	f	2026-03-18 14:53:00.252563	66	3	\N
204	Fundaci¢n Sonrisas del Futuro	\N	Calle 22 Sur # 8-15	f	2026-03-18 14:53:00.252563	67	4	\N
205	Fundaci¢n Semillas de Amor	\N	Carrera 3 Este # 75-12 Sur	f	2026-03-18 14:53:00.252563	68	5	\N
206	Fundaci¢n Nueva Generaci¢n	\N	Calle 48B Sur # 25-40	f	2026-03-18 14:53:00.252563	69	6	\N
207	Fundaci¢n µngeles Protectores	\N	Calle 65 Sur # 80-22	f	2026-03-18 14:53:00.252563	70	7	\N
208	Fundaci¢n Unidos por Colombia	\N	Carrera 78 # 38-15 Sur	f	2026-03-18 14:53:00.252563	71	8	\N
209	Fundaci¢n Puertas Abiertas	\N	Calle 17 # 100-35	f	2026-03-18 14:53:00.252563	72	9	\N
210	Fundaci¢n Crecer Juntos	\N	Carrera 110 # 72-50	f	2026-03-18 14:53:00.252563	73	10	\N
\.


--
-- Data for Name: impacto; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.impacto (id_impacto, descripcion, fecha, beneficiarios, id_fundacion) FROM stdin;
\.


--
-- Data for Name: metodo_pago; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.metodo_pago (id_metodo_pago, nombre) FROM stdin;
1	Efectivo
2	Tarjeta de cr‚dito
3	Transferencia bancaria
4	PayPal
\.


--
-- Data for Name: noticia; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.noticia (id_noticia, titulo, contenido, fecha_publicacion, id_fundacion) FROM stdin;
\.


--
-- Data for Name: rol; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rol (id_rol, nombre) FROM stdin;
1	admin
2	usuario
3	fundacion
4	Voluntario
\.


--
-- Data for Name: ubicacion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ubicacion (id_ubicacion, latitud, longitud, id_fundacion) FROM stdin;
\.


--
-- Data for Name: usuario; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuario (id_usuario, nombre, correo, "contrase¤a", telefono, fecha_registro, id_rol, direccion, localidad) FROM stdin;
101	Laura Martinez	laura.martinez.unique@email.com	pass1	3132429972	2026-01-18 00:00:00	2	\N	\N
102	Camila Moreno	camila.moreno.unique@email.com	pass2	3006499419	2026-01-05 00:00:00	2	\N	\N
103	Sebastian Herrera	sebastian.herrera.unique@email.com	pass3	3004949905	2026-01-10 00:00:00	2	\N	\N
104	Andres Gomez	andres.gomez.unique@email.com	pass4	3005662185	2026-01-19 00:00:00	2	\N	\N
105	Daniel Castro	daniel.castro.unique@email.com	pass5	3008856809	2026-01-14 00:00:00	2	\N	\N
106	Daniel Gomez	daniel.gomez.unique@email.com	pass6	3004293434	2026-01-08 00:00:00	2	\N	\N
107	Laura Vargas	laura.vargas.unique@email.com	pass7	3007451719	2026-01-28 00:00:00	2	\N	\N
108	Camila Perez	camila.perez.unique@email.com	pass8	3008513807	2026-01-26 00:00:00	2	\N	\N
109	Sofia Martinez	sofia.martinez.unique@email.com	pass9	3008469287	2026-01-24 00:00:00	2	\N	\N
110	Sebastian Montez	sebastian.montez.unique@email.com	pass10	3001302154	2026-01-04 00:00:00	2	\N	\N
65	Camila Moreno	camila.perez1@email.com	123456	3006499419	2026-01-05 00:00:00	2	\N	\N
66	Sebastian Herrera	sebastian.herrera2@email.com	123456	3004949905	2026-01-10 00:00:00	2	\N	\N
67	Andres Gomez	andres.gomez3@email.com	123456	3005662185	2026-01-19 00:00:00	2	\N	\N
68	Daniel Castro	daniel.castro4@email.com	123456	3008856809	2026-01-14 00:00:00	2	\N	\N
69	Daniel Gomez	daniel.gomez5@email.com	123456	3004293434	2026-01-08 00:00:00	2	\N	\N
70	Laura Vargas	laura.vargas6@email.com	123456	3007451719	2026-01-28 00:00:00	2	\N	\N
71	Camila Perez	camila.martinez7@email.com	123456	3008513807	2026-01-26 00:00:00	2	\N	\N
72	Sofia Martinez	sofia.herrera8@email.com	123456	3008469287	2026-01-24 00:00:00	2	\N	\N
73	Sebastian Montez	sebastian.rodriguez9@email.com	123456	3001302154	2026-01-04 00:00:00	2	\N	\N
74	Sofia Avella	sofia.vargas10@email.com	123456	3009812920	2026-01-16 00:00:00	2	\N	\N
75	Valentina Rodriguez	valentina.martinez11@email.com	123456	3008716530	2026-01-09 00:00:00	2	\N	\N
76	Laura Nu¤ez	laura.nunez12@email.com	123456	3002327457	2026-01-04 00:00:00	2	\N	\N
77	Laura Monaco	laura.monaco13@email.com	123456	3006546734	2026-01-15 00:00:00	2	\N	\N
78	Valentina Rodriguez	valentina.rodriguez14@email.com	123456	3004569789	2026-01-08 00:00:00	2	\N	\N
79	Sebastian	sebastian.lopez15@email.com	123456	3009684733	2026-01-16 00:00:00	2	\N	\N
80	Miguel Bueno	miguel.lopez16@email.com	123456	3002932135	2026-01-01 00:00:00	2	\N	\N
81	Mariana Castrillon	mariana.vargas17@email.com	123456	3006177949	2026-01-10 00:00:00	2	\N	\N
82	Sofia Abella	sofia.perez18@email.com	123456	3008159635	2026-01-23 00:00:00	2	\N	\N
83	Sofia Ni¤o	sofia.nino19@email.com	123456	3008511298	2026-01-15 00:00:00	2	\N	\N
84	Andres Gomez	andres.gomez20@email.com	123456	3007810692	2026-01-20 00:00:00	2	\N	\N
85	Andres Avella	andres.avella21@email.com	123456	3005396415	2026-01-19 00:00:00	2	\N	\N
86	Juan Soto	juan.soto22@email.com	123456	3005833376	2026-01-15 00:00:00	2	\N	\N
87	Miguel Lopez	miguel.ramirez23@email.com	123456	3004256736	2026-01-24 00:00:00	2	\N	\N
88	Miguel Cubillos	miguel.vargas24@email.com	123456	3002724632	2026-01-20 00:00:00	2	\N	\N
89	Daniel Ruiz	daniel.ramirez25@email.com	123456	3003219826	2026-01-11 00:00:00	2	\N	\N
90	Laura Isaza	laura.isaza26@email.com	123456	3007583405	2026-01-10 00:00:00	2	\N	\N
91	Laura Montolla	laura.montolla27@email.com	123456	3005424059	2026-01-19 00:00:00	2	\N	\N
92	Mariana Montolla	mariana.castro28@email.com	123456	3006734549	2026-01-26 00:00:00	2	\N	\N
93	Sofia Londo¤o	sofia.herrera29@email.com	123456	3005275623	2026-01-26 00:00:00	2	\N	\N
64	Laura Martinez	laura.martinez26@email.com	123456	3132429972	2026-01-18 00:00:00	2	\N	\N
\.


--
-- Data for Name: voluntariado; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.voluntariado (id_voluntariado, descripcion, fecha, cupos, id_estado, id_fundacion) FROM stdin;
301	Voluntariado/Apoyo Social	2025-01-05	30	1	201
302	Pr ctica Pasante	2025-01-07	30	1	202
303	Programa Padrino	2025-01-10	30	1	203
304	Voluntariado/Apoyo Social	2025-01-12	30	1	204
305	Pr ctica Pasante	2025-01-15	30	1	205
306	Voluntariado/Apoyo Social	2025-01-18	30	1	206
307	Programa Padrino	2025-01-20	30	1	207
308	Voluntariado/Apoyo Social	2025-01-22	30	1	208
309	Pr ctica Pasante	2025-01-25	30	1	209
310	Voluntariado/Apoyo Social	2025-01-28	30	1	210
\.


--
-- Data for Name: voluntario_inscripcion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.voluntario_inscripcion (id_inscripcion, id_usuario, id_voluntariado, fecha_inscripcion) FROM stdin;
1	101	301	2025-01-05 00:00:00
2	102	302	2025-01-07 00:00:00
\.


--
-- Name: apadrinamiento_id_apadrinamiento_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.apadrinamiento_id_apadrinamiento_seq', 1, false);


--
-- Name: ciudad_id_ciudad_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ciudad_id_ciudad_seq', 1, false);


--
-- Name: donacion_especie_id_donacion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.donacion_especie_id_donacion_seq', 1, false);


--
-- Name: donacion_monetaria_id_donacion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.donacion_monetaria_id_donacion_seq', 1, false);


--
-- Name: estado_id_estado_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.estado_id_estado_seq', 3, true);


--
-- Name: fundacion_id_fundacion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fundacion_id_fundacion_seq', 90, true);


--
-- Name: impacto_id_impacto_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.impacto_id_impacto_seq', 1, false);


--
-- Name: metodo_pago_id_metodo_pago_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.metodo_pago_id_metodo_pago_seq', 4, true);


--
-- Name: noticia_id_noticia_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.noticia_id_noticia_seq', 1, false);


--
-- Name: rol_id_rol_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.rol_id_rol_seq', 3, true);


--
-- Name: ubicacion_id_ubicacion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ubicacion_id_ubicacion_seq', 1, false);


--
-- Name: usuario_id_usuario_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuario_id_usuario_seq', 101, false);


--
-- Name: voluntariado_id_voluntariado_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.voluntariado_id_voluntariado_seq', 1, false);


--
-- Name: voluntario_inscripcion_id_inscripcion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.voluntario_inscripcion_id_inscripcion_seq', 30, true);


--
-- Name: apadrinamiento apadrinamiento_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.apadrinamiento
    ADD CONSTRAINT apadrinamiento_pkey PRIMARY KEY (id_apadrinamiento);


--
-- Name: ciudad ciudad_nombre_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ciudad
    ADD CONSTRAINT ciudad_nombre_key UNIQUE (nombre);


--
-- Name: ciudad ciudad_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ciudad
    ADD CONSTRAINT ciudad_pkey PRIMARY KEY (id_ciudad);


--
-- Name: donacion_especie donacion_especie_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.donacion_especie
    ADD CONSTRAINT donacion_especie_pkey PRIMARY KEY (id_donacion);


--
-- Name: donacion_monetaria donacion_monetaria_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.donacion_monetaria
    ADD CONSTRAINT donacion_monetaria_pkey PRIMARY KEY (id_donacion);


--
-- Name: estado estado_nombre_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado
    ADD CONSTRAINT estado_nombre_key UNIQUE (nombre);


--
-- Name: estado estado_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado
    ADD CONSTRAINT estado_pkey PRIMARY KEY (id_estado);


--
-- Name: fundacion fundacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fundacion
    ADD CONSTRAINT fundacion_pkey PRIMARY KEY (id_fundacion);


--
-- Name: impacto impacto_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.impacto
    ADD CONSTRAINT impacto_pkey PRIMARY KEY (id_impacto);


--
-- Name: metodo_pago metodo_pago_nombre_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.metodo_pago
    ADD CONSTRAINT metodo_pago_nombre_key UNIQUE (nombre);


--
-- Name: metodo_pago metodo_pago_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.metodo_pago
    ADD CONSTRAINT metodo_pago_pkey PRIMARY KEY (id_metodo_pago);


--
-- Name: noticia noticia_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.noticia
    ADD CONSTRAINT noticia_pkey PRIMARY KEY (id_noticia);


--
-- Name: rol rol_nombre_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rol
    ADD CONSTRAINT rol_nombre_key UNIQUE (nombre);


--
-- Name: rol rol_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rol
    ADD CONSTRAINT rol_pkey PRIMARY KEY (id_rol);


--
-- Name: ubicacion ubicacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ubicacion
    ADD CONSTRAINT ubicacion_pkey PRIMARY KEY (id_ubicacion);


--
-- Name: usuario usuario_correo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_correo_key UNIQUE (correo);


--
-- Name: usuario usuario_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_pkey PRIMARY KEY (id_usuario);


--
-- Name: voluntariado voluntariado_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voluntariado
    ADD CONSTRAINT voluntariado_pkey PRIMARY KEY (id_voluntariado);


--
-- Name: voluntario_inscripcion voluntario_inscripcion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voluntario_inscripcion
    ADD CONSTRAINT voluntario_inscripcion_pkey PRIMARY KEY (id_inscripcion);


--
-- Name: apadrinamiento apadrinamiento_id_estado_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.apadrinamiento
    ADD CONSTRAINT apadrinamiento_id_estado_fkey FOREIGN KEY (id_estado) REFERENCES public.estado(id_estado);


--
-- Name: apadrinamiento apadrinamiento_id_fundacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.apadrinamiento
    ADD CONSTRAINT apadrinamiento_id_fundacion_fkey FOREIGN KEY (id_fundacion) REFERENCES public.fundacion(id_fundacion);


--
-- Name: apadrinamiento apadrinamiento_id_usuario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.apadrinamiento
    ADD CONSTRAINT apadrinamiento_id_usuario_fkey FOREIGN KEY (id_usuario) REFERENCES public.usuario(id_usuario);


--
-- Name: donacion_especie donacion_especie_id_estado_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.donacion_especie
    ADD CONSTRAINT donacion_especie_id_estado_fkey FOREIGN KEY (id_estado) REFERENCES public.estado(id_estado);


--
-- Name: donacion_especie donacion_especie_id_fundacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.donacion_especie
    ADD CONSTRAINT donacion_especie_id_fundacion_fkey FOREIGN KEY (id_fundacion) REFERENCES public.fundacion(id_fundacion);


--
-- Name: donacion_especie donacion_especie_id_usuario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.donacion_especie
    ADD CONSTRAINT donacion_especie_id_usuario_fkey FOREIGN KEY (id_usuario) REFERENCES public.usuario(id_usuario);


--
-- Name: donacion_monetaria donacion_monetaria_id_estado_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.donacion_monetaria
    ADD CONSTRAINT donacion_monetaria_id_estado_fkey FOREIGN KEY (id_estado) REFERENCES public.estado(id_estado);


--
-- Name: donacion_monetaria donacion_monetaria_id_fundacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.donacion_monetaria
    ADD CONSTRAINT donacion_monetaria_id_fundacion_fkey FOREIGN KEY (id_fundacion) REFERENCES public.fundacion(id_fundacion);


--
-- Name: donacion_monetaria donacion_monetaria_id_metodo_pago_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.donacion_monetaria
    ADD CONSTRAINT donacion_monetaria_id_metodo_pago_fkey FOREIGN KEY (id_metodo_pago) REFERENCES public.metodo_pago(id_metodo_pago);


--
-- Name: donacion_monetaria donacion_monetaria_id_usuario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.donacion_monetaria
    ADD CONSTRAINT donacion_monetaria_id_usuario_fkey FOREIGN KEY (id_usuario) REFERENCES public.usuario(id_usuario);


--
-- Name: fundacion fundacion_id_ciudad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fundacion
    ADD CONSTRAINT fundacion_id_ciudad_fkey FOREIGN KEY (id_ciudad) REFERENCES public.ciudad(id_ciudad);


--
-- Name: fundacion fundacion_id_usuario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fundacion
    ADD CONSTRAINT fundacion_id_usuario_fkey FOREIGN KEY (id_usuario) REFERENCES public.usuario(id_usuario);


--
-- Name: impacto impacto_id_fundacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.impacto
    ADD CONSTRAINT impacto_id_fundacion_fkey FOREIGN KEY (id_fundacion) REFERENCES public.fundacion(id_fundacion);


--
-- Name: noticia noticia_id_fundacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.noticia
    ADD CONSTRAINT noticia_id_fundacion_fkey FOREIGN KEY (id_fundacion) REFERENCES public.fundacion(id_fundacion);


--
-- Name: ubicacion ubicacion_id_fundacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ubicacion
    ADD CONSTRAINT ubicacion_id_fundacion_fkey FOREIGN KEY (id_fundacion) REFERENCES public.fundacion(id_fundacion);


--
-- Name: usuario usuario_id_rol_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_id_rol_fkey FOREIGN KEY (id_rol) REFERENCES public.rol(id_rol);


--
-- Name: voluntariado voluntariado_id_estado_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voluntariado
    ADD CONSTRAINT voluntariado_id_estado_fkey FOREIGN KEY (id_estado) REFERENCES public.estado(id_estado);


--
-- Name: voluntariado voluntariado_id_fundacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voluntariado
    ADD CONSTRAINT voluntariado_id_fundacion_fkey FOREIGN KEY (id_fundacion) REFERENCES public.fundacion(id_fundacion);


--
-- Name: voluntario_inscripcion voluntario_inscripcion_id_usuario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voluntario_inscripcion
    ADD CONSTRAINT voluntario_inscripcion_id_usuario_fkey FOREIGN KEY (id_usuario) REFERENCES public.usuario(id_usuario);


--
-- Name: voluntario_inscripcion voluntario_inscripcion_id_voluntariado_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voluntario_inscripcion
    ADD CONSTRAINT voluntario_inscripcion_id_voluntariado_fkey FOREIGN KEY (id_voluntariado) REFERENCES public.voluntariado(id_voluntariado);


--
-- PostgreSQL database dump complete
--

