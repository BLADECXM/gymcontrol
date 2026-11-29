--
-- PostgreSQL database dump
--

\restrict ldeivOcnmoD7aTcW7b5SdSR5OHu9wv2QYeS9esQvnWJXvcFerGOPJHemSwspIPY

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

\unrestrict ldeivOcnmoD7aTcW7b5SdSR5OHu9wv2QYeS9esQvnWJXvcFerGOPJHemSwspIPY

