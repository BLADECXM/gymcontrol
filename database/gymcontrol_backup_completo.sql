--
-- PostgreSQL database dump
--

\restrict 8dgw466SnYYbWedX5TauUPB5jxoN8gvttuoLxJgtvLc8iTQ59ceHuV35VHnwpzR

-- Dumped from database version 17.12
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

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
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA public;


--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: asistencias_checkin; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.asistencias_checkin (
    id_checkin integer NOT NULL,
    id_miembro integer NOT NULL,
    id_usuario integer NOT NULL,
    fecha_hora timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    acceso_permitido boolean NOT NULL,
    detalle_estado character varying(100) NOT NULL
);


--
-- Name: asistencias_checkin_id_checkin_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asistencias_checkin_id_checkin_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asistencias_checkin_id_checkin_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asistencias_checkin_id_checkin_seq OWNED BY public.asistencias_checkin.id_checkin;


--
-- Name: asistencias_clase; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.asistencias_clase (
    id_asistencia_clase integer NOT NULL,
    id_clase integer NOT NULL,
    id_miembro integer NOT NULL,
    id_entrenador integer NOT NULL,
    fecha_clase date DEFAULT CURRENT_DATE NOT NULL,
    asistio boolean DEFAULT true NOT NULL
);


--
-- Name: asistencias_clase_id_asistencia_clase_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asistencias_clase_id_asistencia_clase_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asistencias_clase_id_asistencia_clase_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asistencias_clase_id_asistencia_clase_seq OWNED BY public.asistencias_clase.id_asistencia_clase;


--
-- Name: clases_horarios; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.clases_horarios (
    id_clase integer NOT NULL,
    nombre_clase character varying(60) NOT NULL,
    id_entrenador integer,
    dia_semana character varying(20) NOT NULL,
    hora_inicio time without time zone NOT NULL,
    hora_fin time without time zone NOT NULL,
    cupo_maximo integer NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    CONSTRAINT clases_horarios_cupo_maximo_check CHECK ((cupo_maximo > 0))
);


--
-- Name: clases_horarios_id_clase_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.clases_horarios_id_clase_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: clases_horarios_id_clase_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.clases_horarios_id_clase_seq OWNED BY public.clases_horarios.id_clase;


--
-- Name: consultas_entrenador; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.consultas_entrenador (
    id_consulta integer NOT NULL,
    id_miembro integer NOT NULL,
    id_entrenador integer NOT NULL,
    asunto character varying(80) NOT NULL,
    mensaje text NOT NULL,
    respuesta text,
    estado character varying(20) DEFAULT 'Pendiente'::character varying NOT NULL,
    fecha_envio timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: consultas_entrenador_id_consulta_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.consultas_entrenador_id_consulta_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: consultas_entrenador_id_consulta_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.consultas_entrenador_id_consulta_seq OWNED BY public.consultas_entrenador.id_consulta;


--
-- Name: evaluaciones_fisicas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.evaluaciones_fisicas (
    id_evaluacion integer NOT NULL,
    id_miembro integer NOT NULL,
    id_entrenador integer NOT NULL,
    fecha_evaluacion date DEFAULT CURRENT_DATE NOT NULL,
    peso_kg numeric(5,2) NOT NULL,
    estatura_cm numeric(5,2),
    imc numeric(4,2),
    porcentaje_grasa numeric(4,2),
    cintura_cm numeric(5,2),
    observaciones_tecnica text,
    lesiones_alertas text,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: evaluaciones_fisicas_id_evaluacion_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.evaluaciones_fisicas_id_evaluacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: evaluaciones_fisicas_id_evaluacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.evaluaciones_fisicas_id_evaluacion_seq OWNED BY public.evaluaciones_fisicas.id_evaluacion;


--
-- Name: inscripciones_clase; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.inscripciones_clase (
    id_inscripcion integer NOT NULL,
    id_clase integer NOT NULL,
    id_miembro integer NOT NULL,
    fecha_inscripcion date DEFAULT CURRENT_DATE NOT NULL
);


--
-- Name: inscripciones_clase_id_inscripcion_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.inscripciones_clase_id_inscripcion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: inscripciones_clase_id_inscripcion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.inscripciones_clase_id_inscripcion_seq OWNED BY public.inscripciones_clase.id_inscripcion;


--
-- Name: miembros; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.miembros (
    id_miembro integer NOT NULL,
    id_usuario integer,
    dni character varying(25) NOT NULL,
    nombre_completo character varying(100) NOT NULL,
    telefono character varying(25),
    correo character varying(100),
    fecha_registro date DEFAULT CURRENT_DATE NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    fecha_nacimiento date
);


--
-- Name: miembros_id_miembro_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.miembros_id_miembro_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: miembros_id_miembro_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.miembros_id_miembro_seq OWNED BY public.miembros.id_miembro;


--
-- Name: movimientos_caja; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.movimientos_caja (
    id_movimiento integer NOT NULL,
    id_usuario integer NOT NULL,
    tipo_movimiento character varying(20) NOT NULL,
    monto numeric(10,2) NOT NULL,
    descripcion character varying(150) NOT NULL,
    fecha_hora timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT movimientos_caja_monto_check CHECK ((monto >= (0)::numeric)),
    CONSTRAINT movimientos_caja_tipo_movimiento_check CHECK (((tipo_movimiento)::text = ANY ((ARRAY['APERTURA'::character varying, 'INGRESO'::character varying, 'EGRESO'::character varying, 'CIERRE'::character varying])::text[])))
);


--
-- Name: movimientos_caja_id_movimiento_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.movimientos_caja_id_movimiento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: movimientos_caja_id_movimiento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.movimientos_caja_id_movimiento_seq OWNED BY public.movimientos_caja.id_movimiento;


--
-- Name: pagos_membresia; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pagos_membresia (
    id_pago integer NOT NULL,
    codigo_recibo character varying(30) NOT NULL,
    id_miembro integer NOT NULL,
    id_plan integer NOT NULL,
    id_usuario integer NOT NULL,
    monto_pagado numeric(10,2) NOT NULL,
    metodo_pago character varying(25) DEFAULT 'Efectivo'::character varying NOT NULL,
    fecha_pago timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_vencimiento date NOT NULL,
    anulado boolean DEFAULT false NOT NULL,
    motivo_anulacion text,
    CONSTRAINT pagos_membresia_monto_pagado_check CHECK ((monto_pagado >= (0)::numeric))
);


--
-- Name: pagos_membresia_id_pago_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pagos_membresia_id_pago_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pagos_membresia_id_pago_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pagos_membresia_id_pago_seq OWNED BY public.pagos_membresia.id_pago;


--
-- Name: planes_membresia; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.planes_membresia (
    id_plan integer NOT NULL,
    nombre_plan character varying(60) NOT NULL,
    precio_lempiras numeric(10,2) NOT NULL,
    duracion_dias integer NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    CONSTRAINT planes_membresia_duracion_dias_check CHECK ((duracion_dias > 0)),
    CONSTRAINT planes_membresia_precio_lempiras_check CHECK ((precio_lempiras >= (0)::numeric))
);


--
-- Name: planes_membresia_id_plan_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.planes_membresia_id_plan_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: planes_membresia_id_plan_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.planes_membresia_id_plan_seq OWNED BY public.planes_membresia.id_plan;


--
-- Name: roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles (
    id_rol integer NOT NULL,
    nombre_rol character varying(30) NOT NULL
);


--
-- Name: roles_id_rol_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.roles_id_rol_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: roles_id_rol_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.roles_id_rol_seq OWNED BY public.roles.id_rol;


--
-- Name: rutinas_entrenamiento; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rutinas_entrenamiento (
    id_rutina integer NOT NULL,
    id_miembro integer NOT NULL,
    id_entrenador integer NOT NULL,
    titulo_rutina character varying(80) NOT NULL,
    objetivo character varying(60),
    detalle_rutina text NOT NULL,
    fecha_asignacion date DEFAULT CURRENT_DATE NOT NULL,
    activa boolean DEFAULT true NOT NULL
);


--
-- Name: rutinas_entrenamiento_id_rutina_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.rutinas_entrenamiento_id_rutina_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: rutinas_entrenamiento_id_rutina_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.rutinas_entrenamiento_id_rutina_seq OWNED BY public.rutinas_entrenamiento.id_rutina;


--
-- Name: rutinas_miembros; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rutinas_miembros (
    id_rutina integer NOT NULL,
    id_miembro integer NOT NULL,
    id_entrenador integer NOT NULL,
    objetivo character varying(120) NOT NULL,
    nivel character varying(50) DEFAULT 'Intermedio'::character varying,
    detalle_rutina text NOT NULL,
    activa boolean DEFAULT true,
    fecha_asignacion date DEFAULT CURRENT_DATE NOT NULL
);


--
-- Name: rutinas_miembros_id_rutina_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.rutinas_miembros_id_rutina_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: rutinas_miembros_id_rutina_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.rutinas_miembros_id_rutina_seq OWNED BY public.rutinas_miembros.id_rutina;


--
-- Name: usuarios; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.usuarios (
    id_usuario integer NOT NULL,
    id_rol integer NOT NULL,
    nombre_completo character varying(100) NOT NULL,
    correo character varying(100) NOT NULL,
    clave_hash text NOT NULL,
    telefono character varying(25),
    especialidad character varying(80),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    codigo_usuario character varying(30)
);


--
-- Name: usuarios_id_usuario_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.usuarios_id_usuario_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: usuarios_id_usuario_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.usuarios_id_usuario_seq OWNED BY public.usuarios.id_usuario;


--
-- Name: asistencias_checkin id_checkin; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asistencias_checkin ALTER COLUMN id_checkin SET DEFAULT nextval('public.asistencias_checkin_id_checkin_seq'::regclass);


--
-- Name: asistencias_clase id_asistencia_clase; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asistencias_clase ALTER COLUMN id_asistencia_clase SET DEFAULT nextval('public.asistencias_clase_id_asistencia_clase_seq'::regclass);


--
-- Name: clases_horarios id_clase; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.clases_horarios ALTER COLUMN id_clase SET DEFAULT nextval('public.clases_horarios_id_clase_seq'::regclass);


--
-- Name: consultas_entrenador id_consulta; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.consultas_entrenador ALTER COLUMN id_consulta SET DEFAULT nextval('public.consultas_entrenador_id_consulta_seq'::regclass);


--
-- Name: evaluaciones_fisicas id_evaluacion; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.evaluaciones_fisicas ALTER COLUMN id_evaluacion SET DEFAULT nextval('public.evaluaciones_fisicas_id_evaluacion_seq'::regclass);


--
-- Name: inscripciones_clase id_inscripcion; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inscripciones_clase ALTER COLUMN id_inscripcion SET DEFAULT nextval('public.inscripciones_clase_id_inscripcion_seq'::regclass);


--
-- Name: miembros id_miembro; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.miembros ALTER COLUMN id_miembro SET DEFAULT nextval('public.miembros_id_miembro_seq'::regclass);


--
-- Name: movimientos_caja id_movimiento; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimientos_caja ALTER COLUMN id_movimiento SET DEFAULT nextval('public.movimientos_caja_id_movimiento_seq'::regclass);


--
-- Name: pagos_membresia id_pago; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pagos_membresia ALTER COLUMN id_pago SET DEFAULT nextval('public.pagos_membresia_id_pago_seq'::regclass);


--
-- Name: planes_membresia id_plan; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.planes_membresia ALTER COLUMN id_plan SET DEFAULT nextval('public.planes_membresia_id_plan_seq'::regclass);


--
-- Name: roles id_rol; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles ALTER COLUMN id_rol SET DEFAULT nextval('public.roles_id_rol_seq'::regclass);


--
-- Name: rutinas_entrenamiento id_rutina; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rutinas_entrenamiento ALTER COLUMN id_rutina SET DEFAULT nextval('public.rutinas_entrenamiento_id_rutina_seq'::regclass);


--
-- Name: rutinas_miembros id_rutina; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rutinas_miembros ALTER COLUMN id_rutina SET DEFAULT nextval('public.rutinas_miembros_id_rutina_seq'::regclass);


--
-- Name: usuarios id_usuario; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios ALTER COLUMN id_usuario SET DEFAULT nextval('public.usuarios_id_usuario_seq'::regclass);


--
-- Data for Name: asistencias_checkin; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.asistencias_checkin (id_checkin, id_miembro, id_usuario, fecha_hora, acceso_permitido, detalle_estado) FROM stdin;
1	1	1	2026-11-22 04:16:29.329668	f	Sin membresía registrada
2	1	1	2026-11-22 04:17:16.114985	t	Vigente hasta 22/12/2026 (31 días restantes)
10	1	1	2026-12-01 03:47:23.208028	t	Vigente hasta 22/12/2026 (21 días restantes)
3	5	1	2026-11-27 07:11:33.609682	t	Membresía vigente
4	6	1	2026-11-27 07:11:33.609682	t	Membresía vigente
5	8	1	2026-11-28 07:11:33.609682	t	Membresía vigente (próxima a vencer)
6	11	1	2026-11-28 07:11:33.609682	f	Membresía vencida
7	5	1	2026-11-29 04:11:33.609682	t	Membresía vigente
8	7	1	2026-11-29 05:11:33.609682	t	Membresía vigente
9	12	1	2026-11-29 06:11:33.609682	t	Membresía vigente
\.


--
-- Data for Name: asistencias_clase; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.asistencias_clase (id_asistencia_clase, id_clase, id_miembro, id_entrenador, fecha_clase, asistio) FROM stdin;
1	1	1	1	2026-11-22	t
3	1	1	7	2026-11-28	t
4	2	5	1	2026-11-27	t
5	2	6	1	2026-11-27	t
6	3	8	1	2026-11-28	t
7	3	10	1	2026-11-28	f
\.


--
-- Data for Name: clases_horarios; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.clases_horarios (id_clase, nombre_clase, id_entrenador, dia_semana, hora_inicio, hora_fin, cupo_maximo, activo) FROM stdin;
1	Zumba	1	Lunes	08:30:00	09:30:00	20	t
2	CrossFit Funcional	\N	Martes	06:00:00	07:00:00	15	t
3	Spinning Cardio	\N	Miércoles	18:00:00	19:00:00	20	t
4	Entrenamiento de Fuerza	\N	Jueves	17:30:00	18:30:00	12	t
\.


--
-- Data for Name: consultas_entrenador; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.consultas_entrenador (id_consulta, id_miembro, id_entrenador, asunto, mensaje, respuesta, estado, fecha_envio) FROM stdin;
\.


--
-- Data for Name: evaluaciones_fisicas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.evaluaciones_fisicas (id_evaluacion, id_miembro, id_entrenador, fecha_evaluacion, peso_kg, estatura_cm, imc, porcentaje_grasa, cintura_cm, observaciones_tecnica, lesiones_alertas, creado_en) FROM stdin;
1	3	6	2026-11-25	117.70	178.00	37.15	18.50	121.00	\N	\N	2026-11-25 21:01:45.434375
2	5	1	2026-10-15	86.50	178.00	27.30	22.50	92.00	Inicio de plan de recomposición corporal. Buena movilidad general.	Leve tensión lumbar al peso muerto.	2026-11-29 07:11:33.609682
3	5	1	2026-11-14	83.20	178.00	26.26	20.10	88.50	Mejoró técnica en sentadilla libre y resistencia cardiovascular.	Sin molestias lumbares actuales.	2026-11-29 07:11:33.609682
4	5	1	2026-11-29	81.40	178.00	25.69	18.80	86.00	Excelente adherencia. Se puede incrementar carga un 5% en tren superior.	\N	2026-11-29 07:11:33.609682
5	6	1	2026-10-30	64.00	165.00	23.51	25.00	74.00	Evaluación inicial enfocada en tonificación y resistencia.	\N	2026-11-29 07:11:33.609682
6	6	1	2026-11-27	62.30	165.00	22.88	23.20	71.50	Buen progreso en clases de Spinning y CrossFit.	Cuidar apoyo en rodilla derecha en saltos.	2026-11-29 07:11:33.609682
\.


--
-- Data for Name: inscripciones_clase; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.inscripciones_clase (id_inscripcion, id_clase, id_miembro, fecha_inscripcion) FROM stdin;
1	1	1	2026-11-22
2	2	5	2026-11-29
3	2	6	2026-11-29
4	2	7	2026-11-29
5	3	6	2026-11-29
6	3	8	2026-11-29
7	3	10	2026-11-29
8	3	12	2026-11-29
9	4	5	2026-11-29
10	4	9	2026-11-29
11	4	14	2026-11-29
\.


--
-- Data for Name: miembros; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.miembros (id_miembro, id_usuario, dni, nombre_completo, telefono, correo, fecha_registro, activo, fecha_nacimiento) FROM stdin;
1	\N	0501-2000-07302	Ostin Tomas Crisanto Martinez	3225-5140	ostinmrtnz99@gmail.com	2026-11-22	t	\N
2	\N	0501-2000-07301	Fulano Mengano	88128992	fulano@gmail.com	2026-11-22	t	\N
3	\N	1804200401229	Emerson daniel santos diaz	95910505	emersonsantos052004@gmail.com	2026-11-25	t	\N
4	\N	0511-2413-13017	Mario Antonio Perez	3307-4920	marioantonio@gmail.com	2026-11-29	t	\N
5	\N	0501-1998-01421	Carlos Eduardo Mejía	9845-1120	carlos.mejia@demo.com	2026-09-30	t	1998-04-12
6	\N	0501-1995-08312	Sofía Alejandra Pineda	9712-3340	sofia.pineda@demo.com	2026-10-15	t	1995-09-23
7	\N	0502-2000-00945	Diego Fernando Castro	9920-4411	diego.castro@demo.com	2026-10-25	t	2000-01-17
8	\N	0501-1993-05528	Valeria Nicolle Flores	9633-7890	valeria.flores@demo.com	2026-10-30	t	1993-11-05
9	\N	0501-1997-02219	Andrés Josué Zelaya	9544-8821	andres.zelaya@demo.com	2026-11-01	t	1997-06-30
10	\N	0502-1999-01184	Camila Isabel Hernández	9811-2093	camila.hernandez@demo.com	2026-11-04	t	1999-03-14
11	\N	0501-1991-07740	Jorge Luis Alvarado	9450-6612	jorge.alvarado@demo.com	2026-08-31	t	1991-08-19
12	\N	0501-2001-03367	Daniela María Reyes	9988-5123	daniela.reyes@demo.com	2026-11-14	t	2001-12-02
13	\N	0502-1996-04891	Héctor David Morales	9777-3045	hector.morales@demo.com	2026-10-20	t	1996-07-08
14	\N	0501-1994-06102	Gabriela Patricia Núñez	9610-9944	gabriela.nunez@demo.com	2026-11-19	t	1994-02-27
\.


--
-- Data for Name: movimientos_caja; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.movimientos_caja (id_movimiento, id_usuario, tipo_movimiento, monto, descripcion, fecha_hora) FROM stdin;
1	1	INGRESO	5000.00	Fondo de Agua	2026-11-22 04:24:47.588474
2	1	INGRESO	5000.00	Fondo de Agua	2026-11-25 06:39:08.825771
3	1	CIERRE	7000.00	Compra Agua	2026-11-25 06:39:25.881228
4	1	APERTURA	1500.00	Fondo inicial de caja chica del turno	2026-11-29 02:11:33.609682
5	1	INGRESO	850.00	Cobro membresía Mensual Estándar - Efectivo	2026-11-29 04:11:33.609682
6	1	INGRESO	180.00	Venta de botellas de agua y bebidas hidratantes	2026-11-29 05:11:33.609682
7	1	EGRESO	240.00	Compra de toallas desinfectantes y jabón para baños	2026-11-29 06:11:33.609682
\.


--
-- Data for Name: pagos_membresia; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.pagos_membresia (id_pago, codigo_recibo, id_miembro, id_plan, id_usuario, monto_pagado, metodo_pago, fecha_pago, fecha_inicio, fecha_vencimiento, anulado, motivo_anulacion) FROM stdin;
1	GC-2026-0001	1	1	1	80.00	Tarjeta	2026-11-22 04:11:49.285486	2026-11-22	2026-11-23	t	Duplicado
2	GC-2026-0002	1	2	1	850.00	Tarjeta	2026-11-22 04:16:53.946791	2026-11-22	2026-12-22	f	\N
3	GC-2026-0003	1	2	1	850.00	Tarjeta	2026-11-22 04:16:55.228478	2026-12-23	2027-01-22	t	Duplicado
4	GC-2026-0004	2	3	1	2250.00	Efectivo	2026-11-22 14:45:15.883263	2026-11-22	2027-02-20	t	Duplicado
7	REC-DEMO-003	7	8	1	8400.00	Transferencia	2026-11-17 07:11:33.609682	2026-11-17	2027-11-17	f	\N
15	GC-2026-0015	9	1	1	80.00	Efectivo	2026-12-01 03:47:42.874025	2026-12-04	2026-12-05	f	\N
5	REC-DEMO-001	5	7	1	2250.00	Tarjeta	2026-11-19 07:11:33.609682	2026-11-19	2027-02-17	f	\N
6	REC-DEMO-002	6	2	1	850.00	Efectivo	2026-11-24 07:11:33.609682	2026-11-24	2026-12-24	f	\N
8	REC-DEMO-004	12	2	1	850.00	Efectivo	2026-11-27 07:11:33.609682	2026-11-27	2026-12-27	f	\N
9	REC-DEMO-005	14	2	1	850.00	Tarjeta	2026-11-28 07:11:33.609682	2026-11-28	2026-12-28	f	\N
10	REC-DEMO-006	8	2	1	850.00	Efectivo	2026-11-01 07:11:33.609682	2026-11-01	2026-12-01	f	\N
11	REC-DEMO-007	9	2	1	850.00	Transferencia	2026-11-03 07:11:33.609682	2026-11-03	2026-12-03	f	\N
12	REC-DEMO-008	10	2	1	850.00	Efectivo	2026-11-05 07:11:33.609682	2026-11-05	2026-12-05	f	\N
13	REC-DEMO-009	11	2	1	850.00	Efectivo	2026-10-15 07:11:33.609682	2026-10-15	2026-11-14	f	\N
14	REC-DEMO-010	13	1	1	150.00	Efectivo	2026-11-26 07:11:33.609682	2026-11-26	2026-11-27	t	Cliente solicitó cambio a plan mensual
\.


--
-- Data for Name: planes_membresia; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.planes_membresia (id_plan, nombre_plan, precio_lempiras, duracion_dias, activo) FROM stdin;
2	Mensual Estándar	850.00	30	t
3	Trimestral VIP	2250.00	90	t
4	Anual	7800.00	365	t
1	Pase Diario	80.00	1	t
7	VIP Trimestral	2250.00	90	t
8	Plan Anual	8400.00	365	t
\.


--
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.roles (id_rol, nombre_rol) FROM stdin;
1	Administrador
2	Recepcionista
3	Entrenador
4	Cliente
\.


--
-- Data for Name: rutinas_entrenamiento; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rutinas_entrenamiento (id_rutina, id_miembro, id_entrenador, titulo_rutina, objetivo, detalle_rutina, fecha_asignacion, activa) FROM stdin;
\.


--
-- Data for Name: rutinas_miembros; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.rutinas_miembros (id_rutina, id_miembro, id_entrenador, objetivo, nivel, detalle_rutina, activa, fecha_asignacion) FROM stdin;
1	5	1	Recomposición corporal y fuerza	Intermedio	Lunes (Empuje): Press banca 4x10, Press militar 3x10, Fondos 3x12.\nMiércoles (Tirón): Dominadas asistidas 4x8, Remo con barra 4x10, Curl bíceps 3x12.\nViernes (Pierna + Core): Sentadilla 4x8, Prensa 3x12, Plancha 3x60s.	t	2026-11-19
2	6	1	Tonificación y resistencia cardiovascular	Principiante	Martes: Circuito funcional 35 min + abdominales 3x15.\nMiércoles: Clase grupal de Spinning Cardio (18:00).\nJueves: Tren inferior con peso corporal y mancuernas ligeras 4x12.	t	2026-11-24
\.


--
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.usuarios (id_usuario, id_rol, nombre_completo, correo, clave_hash, telefono, especialidad, activo, creado_en, codigo_usuario) FROM stdin;
1	1	Ostin Crisanto	admin@gymcontrol.com	$2b$10$OOt7E35FOKDuPMOtIQ3CzeGBpUcweSOeRpo/4qf9BAIUF1NDhYk.W	9900-0001	Administración General	t	2026-11-22 03:54:39.999924	GC-8X4M
6	1	Emerson Daniel Santos Diaz	emerson@gmail.com	$2b$10$pgd4amMDAOgkam0RXyCc7.NYxk4qjU/xLfVjg6hm0X.c0jtrBD0Cu	9900-0002	Pesas y Musculación	t	2026-11-22 18:12:09.549936	GC-6VU4
7	1	Anthony Joel Gonzales Juárez	anthony@gmail.com	$2b$10$yl3wGK9BZwAD.hGnuhPf9.V4uNHgM.3CImqYnw0lcNLqdaZW6yJkm	9900-0003	CrossFit	t	2026-11-22 18:14:07.601898	GC-7DVZ
8	1	Johan Moises Lopez Moran	johan@gmail.com	$2b$10$Jg3Og.Ao3cEGenQw4P9G4.4HvCobKUakpWlHKxPpZ/GqEl8jDdw/y	9900-0004	Entrenamiento Funcional	t	2026-11-22 18:16:28.097077	GC-9R5H
9	1	Lohany Jearitza Miranda Rodriguez	lohany@gmail.com	$2b$10$1vM3P32hzAJ6c97In9s0uedxPyF.ib5yZgE5cHeqDHEzmna2MFz9C	9900-0005	Zumba y Cardio	t	2026-11-22 18:16:58.405617	GC-YKJA
10	1	Sara Yireh Villanueva Rodriguez	sara@gmail.com	$2b$10$zPynR7B4h4NyaYoft8.Z9ObQnaLMIpIFhvz5wA6y.KaAccPUeSLzO	9900-0006	Spinning y Nutrición	t	2026-11-22 18:17:23.176905	GC-YX9E
14	2	Recepcionista	recepcionista@gymcontrol.com	$2b$10$C/Fuen/CkphY2BIebNPggupkmHBRxEZKpbk5Nhtt0riHxjjJzMmtm	88128992	\N	t	2026-12-01 05:02:55.640233	GC-9MPT
15	3	Entrenador	entrenador@gymcontrol.com	$2b$10$sknZTKdxLNZbMwo4YMJre.ViOodQlkZibYhPhdxbNrVrt55L3Ygc6	98848312	Crossfit	t	2026-12-01 05:04:47.500208	GC-5PU4
16	4	Cliente	cliente@gymcontrol.com	$2b$10$UL8ntOF4OLY5QbN2JNraquAVngy4e4K8fRXpzZqSRs0jBcGbm7DCK	32299019	\N	t	2026-12-01 05:05:37.434395	GC-DMYT
18	1	Administrador	administrador@gymcontrol.com	$2b$10$K81svjz/f0/fs3A0Qge3pu8ho6SjlFW1Pr2rpbUjw6Ezq3DF9lvAO	98283921	\N	t	2026-12-01 05:07:14.319609	GC-PUCE
\.


--
-- Name: asistencias_checkin_id_checkin_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.asistencias_checkin_id_checkin_seq', 10, true);


--
-- Name: asistencias_clase_id_asistencia_clase_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.asistencias_clase_id_asistencia_clase_seq', 7, true);


--
-- Name: clases_horarios_id_clase_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.clases_horarios_id_clase_seq', 4, true);


--
-- Name: consultas_entrenador_id_consulta_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.consultas_entrenador_id_consulta_seq', 1, false);


--
-- Name: evaluaciones_fisicas_id_evaluacion_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.evaluaciones_fisicas_id_evaluacion_seq', 6, true);


--
-- Name: inscripciones_clase_id_inscripcion_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.inscripciones_clase_id_inscripcion_seq', 11, true);


--
-- Name: miembros_id_miembro_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.miembros_id_miembro_seq', 14, true);


--
-- Name: movimientos_caja_id_movimiento_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.movimientos_caja_id_movimiento_seq', 7, true);


--
-- Name: pagos_membresia_id_pago_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.pagos_membresia_id_pago_seq', 15, true);


--
-- Name: planes_membresia_id_plan_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.planes_membresia_id_plan_seq', 8, true);


--
-- Name: roles_id_rol_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.roles_id_rol_seq', 4, true);


--
-- Name: rutinas_entrenamiento_id_rutina_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.rutinas_entrenamiento_id_rutina_seq', 1, false);


--
-- Name: rutinas_miembros_id_rutina_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.rutinas_miembros_id_rutina_seq', 2, true);


--
-- Name: usuarios_id_usuario_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.usuarios_id_usuario_seq', 18, true);


--
-- Name: asistencias_checkin asistencias_checkin_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asistencias_checkin
    ADD CONSTRAINT asistencias_checkin_pkey PRIMARY KEY (id_checkin);


--
-- Name: asistencias_clase asistencias_clase_id_clase_id_miembro_fecha_clase_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asistencias_clase
    ADD CONSTRAINT asistencias_clase_id_clase_id_miembro_fecha_clase_key UNIQUE (id_clase, id_miembro, fecha_clase);


--
-- Name: asistencias_clase asistencias_clase_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asistencias_clase
    ADD CONSTRAINT asistencias_clase_pkey PRIMARY KEY (id_asistencia_clase);


--
-- Name: clases_horarios clases_horarios_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.clases_horarios
    ADD CONSTRAINT clases_horarios_pkey PRIMARY KEY (id_clase);


--
-- Name: consultas_entrenador consultas_entrenador_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.consultas_entrenador
    ADD CONSTRAINT consultas_entrenador_pkey PRIMARY KEY (id_consulta);


--
-- Name: evaluaciones_fisicas evaluaciones_fisicas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.evaluaciones_fisicas
    ADD CONSTRAINT evaluaciones_fisicas_pkey PRIMARY KEY (id_evaluacion);


--
-- Name: inscripciones_clase inscripciones_clase_id_clase_id_miembro_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inscripciones_clase
    ADD CONSTRAINT inscripciones_clase_id_clase_id_miembro_key UNIQUE (id_clase, id_miembro);


--
-- Name: inscripciones_clase inscripciones_clase_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inscripciones_clase
    ADD CONSTRAINT inscripciones_clase_pkey PRIMARY KEY (id_inscripcion);


--
-- Name: miembros miembros_dni_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.miembros
    ADD CONSTRAINT miembros_dni_key UNIQUE (dni);


--
-- Name: miembros miembros_id_usuario_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.miembros
    ADD CONSTRAINT miembros_id_usuario_key UNIQUE (id_usuario);


--
-- Name: miembros miembros_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.miembros
    ADD CONSTRAINT miembros_pkey PRIMARY KEY (id_miembro);


--
-- Name: movimientos_caja movimientos_caja_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimientos_caja
    ADD CONSTRAINT movimientos_caja_pkey PRIMARY KEY (id_movimiento);


--
-- Name: pagos_membresia pagos_membresia_codigo_recibo_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pagos_membresia
    ADD CONSTRAINT pagos_membresia_codigo_recibo_key UNIQUE (codigo_recibo);


--
-- Name: pagos_membresia pagos_membresia_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pagos_membresia
    ADD CONSTRAINT pagos_membresia_pkey PRIMARY KEY (id_pago);


--
-- Name: planes_membresia planes_membresia_nombre_plan_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.planes_membresia
    ADD CONSTRAINT planes_membresia_nombre_plan_key UNIQUE (nombre_plan);


--
-- Name: planes_membresia planes_membresia_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.planes_membresia
    ADD CONSTRAINT planes_membresia_pkey PRIMARY KEY (id_plan);


--
-- Name: roles roles_nombre_rol_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_nombre_rol_key UNIQUE (nombre_rol);


--
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id_rol);


--
-- Name: rutinas_entrenamiento rutinas_entrenamiento_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rutinas_entrenamiento
    ADD CONSTRAINT rutinas_entrenamiento_pkey PRIMARY KEY (id_rutina);


--
-- Name: rutinas_miembros rutinas_miembros_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rutinas_miembros
    ADD CONSTRAINT rutinas_miembros_pkey PRIMARY KEY (id_rutina);


--
-- Name: usuarios usuarios_codigo_usuario_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_codigo_usuario_key UNIQUE (codigo_usuario);


--
-- Name: usuarios usuarios_correo_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_correo_key UNIQUE (correo);


--
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id_usuario);


--
-- Name: asistencias_checkin asistencias_checkin_id_miembro_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asistencias_checkin
    ADD CONSTRAINT asistencias_checkin_id_miembro_fkey FOREIGN KEY (id_miembro) REFERENCES public.miembros(id_miembro);


--
-- Name: asistencias_checkin asistencias_checkin_id_usuario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asistencias_checkin
    ADD CONSTRAINT asistencias_checkin_id_usuario_fkey FOREIGN KEY (id_usuario) REFERENCES public.usuarios(id_usuario);


--
-- Name: asistencias_clase asistencias_clase_id_clase_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asistencias_clase
    ADD CONSTRAINT asistencias_clase_id_clase_fkey FOREIGN KEY (id_clase) REFERENCES public.clases_horarios(id_clase);


--
-- Name: asistencias_clase asistencias_clase_id_entrenador_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asistencias_clase
    ADD CONSTRAINT asistencias_clase_id_entrenador_fkey FOREIGN KEY (id_entrenador) REFERENCES public.usuarios(id_usuario);


--
-- Name: asistencias_clase asistencias_clase_id_miembro_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asistencias_clase
    ADD CONSTRAINT asistencias_clase_id_miembro_fkey FOREIGN KEY (id_miembro) REFERENCES public.miembros(id_miembro);


--
-- Name: clases_horarios clases_horarios_id_entrenador_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.clases_horarios
    ADD CONSTRAINT clases_horarios_id_entrenador_fkey FOREIGN KEY (id_entrenador) REFERENCES public.usuarios(id_usuario);


--
-- Name: consultas_entrenador consultas_entrenador_id_entrenador_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.consultas_entrenador
    ADD CONSTRAINT consultas_entrenador_id_entrenador_fkey FOREIGN KEY (id_entrenador) REFERENCES public.usuarios(id_usuario);


--
-- Name: consultas_entrenador consultas_entrenador_id_miembro_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.consultas_entrenador
    ADD CONSTRAINT consultas_entrenador_id_miembro_fkey FOREIGN KEY (id_miembro) REFERENCES public.miembros(id_miembro);


--
-- Name: evaluaciones_fisicas evaluaciones_fisicas_id_entrenador_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.evaluaciones_fisicas
    ADD CONSTRAINT evaluaciones_fisicas_id_entrenador_fkey FOREIGN KEY (id_entrenador) REFERENCES public.usuarios(id_usuario);


--
-- Name: evaluaciones_fisicas evaluaciones_fisicas_id_miembro_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.evaluaciones_fisicas
    ADD CONSTRAINT evaluaciones_fisicas_id_miembro_fkey FOREIGN KEY (id_miembro) REFERENCES public.miembros(id_miembro) ON DELETE CASCADE;


--
-- Name: inscripciones_clase inscripciones_clase_id_clase_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inscripciones_clase
    ADD CONSTRAINT inscripciones_clase_id_clase_fkey FOREIGN KEY (id_clase) REFERENCES public.clases_horarios(id_clase);


--
-- Name: inscripciones_clase inscripciones_clase_id_miembro_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inscripciones_clase
    ADD CONSTRAINT inscripciones_clase_id_miembro_fkey FOREIGN KEY (id_miembro) REFERENCES public.miembros(id_miembro);


--
-- Name: miembros miembros_id_usuario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.miembros
    ADD CONSTRAINT miembros_id_usuario_fkey FOREIGN KEY (id_usuario) REFERENCES public.usuarios(id_usuario);


--
-- Name: movimientos_caja movimientos_caja_id_usuario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimientos_caja
    ADD CONSTRAINT movimientos_caja_id_usuario_fkey FOREIGN KEY (id_usuario) REFERENCES public.usuarios(id_usuario);


--
-- Name: pagos_membresia pagos_membresia_id_miembro_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pagos_membresia
    ADD CONSTRAINT pagos_membresia_id_miembro_fkey FOREIGN KEY (id_miembro) REFERENCES public.miembros(id_miembro);


--
-- Name: pagos_membresia pagos_membresia_id_plan_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pagos_membresia
    ADD CONSTRAINT pagos_membresia_id_plan_fkey FOREIGN KEY (id_plan) REFERENCES public.planes_membresia(id_plan);


--
-- Name: pagos_membresia pagos_membresia_id_usuario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pagos_membresia
    ADD CONSTRAINT pagos_membresia_id_usuario_fkey FOREIGN KEY (id_usuario) REFERENCES public.usuarios(id_usuario);


--
-- Name: rutinas_entrenamiento rutinas_entrenamiento_id_entrenador_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rutinas_entrenamiento
    ADD CONSTRAINT rutinas_entrenamiento_id_entrenador_fkey FOREIGN KEY (id_entrenador) REFERENCES public.usuarios(id_usuario);


--
-- Name: rutinas_entrenamiento rutinas_entrenamiento_id_miembro_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rutinas_entrenamiento
    ADD CONSTRAINT rutinas_entrenamiento_id_miembro_fkey FOREIGN KEY (id_miembro) REFERENCES public.miembros(id_miembro);


--
-- Name: rutinas_miembros rutinas_miembros_id_entrenador_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rutinas_miembros
    ADD CONSTRAINT rutinas_miembros_id_entrenador_fkey FOREIGN KEY (id_entrenador) REFERENCES public.usuarios(id_usuario);


--
-- Name: rutinas_miembros rutinas_miembros_id_miembro_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rutinas_miembros
    ADD CONSTRAINT rutinas_miembros_id_miembro_fkey FOREIGN KEY (id_miembro) REFERENCES public.miembros(id_miembro) ON DELETE CASCADE;


--
-- Name: usuarios usuarios_id_rol_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_id_rol_fkey FOREIGN KEY (id_rol) REFERENCES public.roles(id_rol);


--
-- PostgreSQL database dump complete
--

\unrestrict 8dgw466SnYYbWedX5TauUPB5jxoN8gvttuoLxJgtvLc8iTQ59ceHuV35VHnwpzR

