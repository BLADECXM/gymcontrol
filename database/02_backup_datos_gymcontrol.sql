--
-- PostgreSQL database dump
--

\restrict jVNQa7tmjuF58yUbR4cFjHLB7I9gPSFT0DadxijqEF7QC56TMriQ11jJ5gAJSjx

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
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.roles VALUES (1, 'Administrador');
INSERT INTO public.roles VALUES (2, 'Recepcionista');
INSERT INTO public.roles VALUES (3, 'Entrenador');
INSERT INTO public.roles VALUES (4, 'Cliente');


--
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.usuarios VALUES (1, 1, 'Ostin Crisanto', 'admin@gymcontrol.com', '$2b$10$OOt7E35FOKDuPMOtIQ3CzeGBpUcweSOeRpo/4qf9BAIUF1NDhYk.W', '9900-0001', 'Administración General', true, '2026-11-22 03:54:39.999924', 'GC-8X4M');
INSERT INTO public.usuarios VALUES (6, 1, 'Emerson Daniel Santos Diaz', 'emerson@gmail.com', '$2b$10$pgd4amMDAOgkam0RXyCc7.NYxk4qjU/xLfVjg6hm0X.c0jtrBD0Cu', '9900-0002', 'Pesas y Musculación', true, '2026-11-22 18:12:09.549936', 'GC-6VU4');
INSERT INTO public.usuarios VALUES (7, 1, 'Anthony Joel Gonzales Juárez', 'anthony@gmail.com', '$2b$10$yl3wGK9BZwAD.hGnuhPf9.V4uNHgM.3CImqYnw0lcNLqdaZW6yJkm', '9900-0003', 'CrossFit', true, '2026-11-22 18:14:07.601898', 'GC-7DVZ');
INSERT INTO public.usuarios VALUES (8, 1, 'Johan Moises Lopez Moran', 'johan@gmail.com', '$2b$10$Jg3Og.Ao3cEGenQw4P9G4.4HvCobKUakpWlHKxPpZ/GqEl8jDdw/y', '9900-0004', 'Entrenamiento Funcional', true, '2026-11-22 18:16:28.097077', 'GC-9R5H');
INSERT INTO public.usuarios VALUES (9, 1, 'Lohany Jearitza Miranda Rodriguez', 'lohany@gmail.com', '$2b$10$1vM3P32hzAJ6c97In9s0uedxPyF.ib5yZgE5cHeqDHEzmna2MFz9C', '9900-0005', 'Zumba y Cardio', true, '2026-11-22 18:16:58.405617', 'GC-YKJA');
INSERT INTO public.usuarios VALUES (10, 1, 'Sara Yireh Villanueva Rodriguez', 'sara@gmail.com', '$2b$10$zPynR7B4h4NyaYoft8.Z9ObQnaLMIpIFhvz5wA6y.KaAccPUeSLzO', '9900-0006', 'Spinning y Nutrición', true, '2026-11-22 18:17:23.176905', 'GC-YX9E');
INSERT INTO public.usuarios VALUES (14, 2, 'Recepcionista', 'recepcionista@gymcontrol.com', '$2b$10$C/Fuen/CkphY2BIebNPggupkmHBRxEZKpbk5Nhtt0riHxjjJzMmtm', '88128992', NULL, true, '2026-12-01 05:02:55.640233', 'GC-9MPT');
INSERT INTO public.usuarios VALUES (15, 3, 'Entrenador', 'entrenador@gymcontrol.com', '$2b$10$sknZTKdxLNZbMwo4YMJre.ViOodQlkZibYhPhdxbNrVrt55L3Ygc6', '98848312', 'Crossfit', true, '2026-12-01 05:04:47.500208', 'GC-5PU4');
INSERT INTO public.usuarios VALUES (16, 4, 'Cliente', 'cliente@gymcontrol.com', '$2b$10$UL8ntOF4OLY5QbN2JNraquAVngy4e4K8fRXpzZqSRs0jBcGbm7DCK', '32299019', NULL, true, '2026-12-01 05:05:37.434395', 'GC-DMYT');
INSERT INTO public.usuarios VALUES (18, 1, 'Administrador', 'administrador@gymcontrol.com', '$2b$10$K81svjz/f0/fs3A0Qge3pu8ho6SjlFW1Pr2rpbUjw6Ezq3DF9lvAO', '98283921', NULL, true, '2026-12-01 05:07:14.319609', 'GC-PUCE');


--
-- Data for Name: miembros; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.miembros VALUES (1, NULL, '0501-2000-07302', 'Ostin Tomas Crisanto Martinez', '3225-5140', 'ostinmrtnz99@gmail.com', '2026-11-22', true, NULL);
INSERT INTO public.miembros VALUES (2, NULL, '0501-2000-07301', 'Fulano Mengano', '88128992', 'fulano@gmail.com', '2026-11-22', true, NULL);
INSERT INTO public.miembros VALUES (3, NULL, '1804200401229', 'Emerson daniel santos diaz', '95910505', 'emersonsantos052004@gmail.com', '2026-11-25', true, NULL);
INSERT INTO public.miembros VALUES (4, NULL, '0511-2413-13017', 'Mario Antonio Perez', '3307-4920', 'marioantonio@gmail.com', '2026-11-29', true, NULL);
INSERT INTO public.miembros VALUES (5, NULL, '0501-1998-01421', 'Carlos Eduardo Mejía', '9845-1120', 'carlos.mejia@demo.com', '2026-09-30', true, '1998-04-12');
INSERT INTO public.miembros VALUES (6, NULL, '0501-1995-08312', 'Sofía Alejandra Pineda', '9712-3340', 'sofia.pineda@demo.com', '2026-10-15', true, '1995-09-23');
INSERT INTO public.miembros VALUES (7, NULL, '0502-2000-00945', 'Diego Fernando Castro', '9920-4411', 'diego.castro@demo.com', '2026-10-25', true, '2000-01-17');
INSERT INTO public.miembros VALUES (8, NULL, '0501-1993-05528', 'Valeria Nicolle Flores', '9633-7890', 'valeria.flores@demo.com', '2026-10-30', true, '1993-11-05');
INSERT INTO public.miembros VALUES (9, NULL, '0501-1997-02219', 'Andrés Josué Zelaya', '9544-8821', 'andres.zelaya@demo.com', '2026-11-01', true, '1997-06-30');
INSERT INTO public.miembros VALUES (10, NULL, '0502-1999-01184', 'Camila Isabel Hernández', '9811-2093', 'camila.hernandez@demo.com', '2026-11-04', true, '1999-03-14');
INSERT INTO public.miembros VALUES (11, NULL, '0501-1991-07740', 'Jorge Luis Alvarado', '9450-6612', 'jorge.alvarado@demo.com', '2026-08-31', true, '1991-08-19');
INSERT INTO public.miembros VALUES (12, NULL, '0501-2001-03367', 'Daniela María Reyes', '9988-5123', 'daniela.reyes@demo.com', '2026-11-14', true, '2001-12-02');
INSERT INTO public.miembros VALUES (13, NULL, '0502-1996-04891', 'Héctor David Morales', '9777-3045', 'hector.morales@demo.com', '2026-10-20', true, '1996-07-08');
INSERT INTO public.miembros VALUES (14, NULL, '0501-1994-06102', 'Gabriela Patricia Núñez', '9610-9944', 'gabriela.nunez@demo.com', '2026-11-19', true, '1994-02-27');


--
-- Data for Name: asistencias_checkin; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.asistencias_checkin VALUES (1, 1, 1, '2026-11-22 04:16:29.329668', false, 'Sin membresía registrada');
INSERT INTO public.asistencias_checkin VALUES (2, 1, 1, '2026-11-22 04:17:16.114985', true, 'Vigente hasta 22/12/2026 (31 días restantes)');
INSERT INTO public.asistencias_checkin VALUES (10, 1, 1, '2026-12-01 03:47:23.208028', true, 'Vigente hasta 22/12/2026 (21 días restantes)');
INSERT INTO public.asistencias_checkin VALUES (3, 5, 1, '2026-11-27 07:11:33.609682', true, 'Membresía vigente');
INSERT INTO public.asistencias_checkin VALUES (4, 6, 1, '2026-11-27 07:11:33.609682', true, 'Membresía vigente');
INSERT INTO public.asistencias_checkin VALUES (5, 8, 1, '2026-11-28 07:11:33.609682', true, 'Membresía vigente (próxima a vencer)');
INSERT INTO public.asistencias_checkin VALUES (6, 11, 1, '2026-11-28 07:11:33.609682', false, 'Membresía vencida');
INSERT INTO public.asistencias_checkin VALUES (7, 5, 1, '2026-11-29 04:11:33.609682', true, 'Membresía vigente');
INSERT INTO public.asistencias_checkin VALUES (8, 7, 1, '2026-11-29 05:11:33.609682', true, 'Membresía vigente');
INSERT INTO public.asistencias_checkin VALUES (9, 12, 1, '2026-11-29 06:11:33.609682', true, 'Membresía vigente');


--
-- Data for Name: clases_horarios; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.clases_horarios VALUES (1, 'Zumba', 1, 'Lunes', '08:30:00', '09:30:00', 20, true);
INSERT INTO public.clases_horarios VALUES (2, 'CrossFit Funcional', NULL, 'Martes', '06:00:00', '07:00:00', 15, true);
INSERT INTO public.clases_horarios VALUES (3, 'Spinning Cardio', NULL, 'Miércoles', '18:00:00', '19:00:00', 20, true);
INSERT INTO public.clases_horarios VALUES (4, 'Entrenamiento de Fuerza', NULL, 'Jueves', '17:30:00', '18:30:00', 12, true);


--
-- Data for Name: asistencias_clase; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.asistencias_clase VALUES (1, 1, 1, 1, '2026-11-22', true);
INSERT INTO public.asistencias_clase VALUES (3, 1, 1, 7, '2026-11-28', true);
INSERT INTO public.asistencias_clase VALUES (4, 2, 5, 1, '2026-11-27', true);
INSERT INTO public.asistencias_clase VALUES (5, 2, 6, 1, '2026-11-27', true);
INSERT INTO public.asistencias_clase VALUES (6, 3, 8, 1, '2026-11-28', true);
INSERT INTO public.asistencias_clase VALUES (7, 3, 10, 1, '2026-11-28', false);


--
-- Data for Name: consultas_entrenador; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: evaluaciones_fisicas; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.evaluaciones_fisicas VALUES (1, 3, 6, '2026-11-25', 117.70, 178.00, 37.15, 18.50, 121.00, NULL, NULL, '2026-11-25 21:01:45.434375');
INSERT INTO public.evaluaciones_fisicas VALUES (2, 5, 1, '2026-10-15', 86.50, 178.00, 27.30, 22.50, 92.00, 'Inicio de plan de recomposición corporal. Buena movilidad general.', 'Leve tensión lumbar al peso muerto.', '2026-11-29 07:11:33.609682');
INSERT INTO public.evaluaciones_fisicas VALUES (3, 5, 1, '2026-11-14', 83.20, 178.00, 26.26, 20.10, 88.50, 'Mejoró técnica en sentadilla libre y resistencia cardiovascular.', 'Sin molestias lumbares actuales.', '2026-11-29 07:11:33.609682');
INSERT INTO public.evaluaciones_fisicas VALUES (4, 5, 1, '2026-11-29', 81.40, 178.00, 25.69, 18.80, 86.00, 'Excelente adherencia. Se puede incrementar carga un 5% en tren superior.', NULL, '2026-11-29 07:11:33.609682');
INSERT INTO public.evaluaciones_fisicas VALUES (5, 6, 1, '2026-10-30', 64.00, 165.00, 23.51, 25.00, 74.00, 'Evaluación inicial enfocada en tonificación y resistencia.', NULL, '2026-11-29 07:11:33.609682');
INSERT INTO public.evaluaciones_fisicas VALUES (6, 6, 1, '2026-11-27', 62.30, 165.00, 22.88, 23.20, 71.50, 'Buen progreso en clases de Spinning y CrossFit.', 'Cuidar apoyo en rodilla derecha en saltos.', '2026-11-29 07:11:33.609682');


--
-- Data for Name: inscripciones_clase; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.inscripciones_clase VALUES (1, 1, 1, '2026-11-22');
INSERT INTO public.inscripciones_clase VALUES (2, 2, 5, '2026-11-29');
INSERT INTO public.inscripciones_clase VALUES (3, 2, 6, '2026-11-29');
INSERT INTO public.inscripciones_clase VALUES (4, 2, 7, '2026-11-29');
INSERT INTO public.inscripciones_clase VALUES (5, 3, 6, '2026-11-29');
INSERT INTO public.inscripciones_clase VALUES (6, 3, 8, '2026-11-29');
INSERT INTO public.inscripciones_clase VALUES (7, 3, 10, '2026-11-29');
INSERT INTO public.inscripciones_clase VALUES (8, 3, 12, '2026-11-29');
INSERT INTO public.inscripciones_clase VALUES (9, 4, 5, '2026-11-29');
INSERT INTO public.inscripciones_clase VALUES (10, 4, 9, '2026-11-29');
INSERT INTO public.inscripciones_clase VALUES (11, 4, 14, '2026-11-29');


--
-- Data for Name: movimientos_caja; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.movimientos_caja VALUES (1, 1, 'INGRESO', 5000.00, 'Fondo de Agua', '2026-11-22 04:24:47.588474');
INSERT INTO public.movimientos_caja VALUES (2, 1, 'INGRESO', 5000.00, 'Fondo de Agua', '2026-11-25 06:39:08.825771');
INSERT INTO public.movimientos_caja VALUES (3, 1, 'CIERRE', 7000.00, 'Compra Agua', '2026-11-25 06:39:25.881228');
INSERT INTO public.movimientos_caja VALUES (4, 1, 'APERTURA', 1500.00, 'Fondo inicial de caja chica del turno', '2026-11-29 02:11:33.609682');
INSERT INTO public.movimientos_caja VALUES (5, 1, 'INGRESO', 850.00, 'Cobro membresía Mensual Estándar - Efectivo', '2026-11-29 04:11:33.609682');
INSERT INTO public.movimientos_caja VALUES (6, 1, 'INGRESO', 180.00, 'Venta de botellas de agua y bebidas hidratantes', '2026-11-29 05:11:33.609682');
INSERT INTO public.movimientos_caja VALUES (7, 1, 'EGRESO', 240.00, 'Compra de toallas desinfectantes y jabón para baños', '2026-11-29 06:11:33.609682');


--
-- Data for Name: planes_membresia; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.planes_membresia VALUES (2, 'Mensual Estándar', 850.00, 30, true);
INSERT INTO public.planes_membresia VALUES (3, 'Trimestral VIP', 2250.00, 90, true);
INSERT INTO public.planes_membresia VALUES (4, 'Anual', 7800.00, 365, true);
INSERT INTO public.planes_membresia VALUES (1, 'Pase Diario', 80.00, 1, true);
INSERT INTO public.planes_membresia VALUES (7, 'VIP Trimestral', 2250.00, 90, true);
INSERT INTO public.planes_membresia VALUES (8, 'Plan Anual', 8400.00, 365, true);


--
-- Data for Name: pagos_membresia; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.pagos_membresia VALUES (1, 'GC-2026-0001', 1, 1, 1, 80.00, 'Tarjeta', '2026-11-22 04:11:49.285486', '2026-11-22', '2026-11-23', true, 'Duplicado');
INSERT INTO public.pagos_membresia VALUES (2, 'GC-2026-0002', 1, 2, 1, 850.00, 'Tarjeta', '2026-11-22 04:16:53.946791', '2026-11-22', '2026-12-22', false, NULL);
INSERT INTO public.pagos_membresia VALUES (3, 'GC-2026-0003', 1, 2, 1, 850.00, 'Tarjeta', '2026-11-22 04:16:55.228478', '2026-12-23', '2027-01-22', true, 'Duplicado');
INSERT INTO public.pagos_membresia VALUES (4, 'GC-2026-0004', 2, 3, 1, 2250.00, 'Efectivo', '2026-11-22 14:45:15.883263', '2026-11-22', '2027-02-20', true, 'Duplicado');
INSERT INTO public.pagos_membresia VALUES (7, 'REC-DEMO-003', 7, 8, 1, 8400.00, 'Transferencia', '2026-11-17 07:11:33.609682', '2026-11-17', '2027-11-17', false, NULL);
INSERT INTO public.pagos_membresia VALUES (15, 'GC-2026-0015', 9, 1, 1, 80.00, 'Efectivo', '2026-12-01 03:47:42.874025', '2026-12-04', '2026-12-05', false, NULL);
INSERT INTO public.pagos_membresia VALUES (5, 'REC-DEMO-001', 5, 7, 1, 2250.00, 'Tarjeta', '2026-11-19 07:11:33.609682', '2026-11-19', '2027-02-17', false, NULL);
INSERT INTO public.pagos_membresia VALUES (6, 'REC-DEMO-002', 6, 2, 1, 850.00, 'Efectivo', '2026-11-24 07:11:33.609682', '2026-11-24', '2026-12-24', false, NULL);
INSERT INTO public.pagos_membresia VALUES (8, 'REC-DEMO-004', 12, 2, 1, 850.00, 'Efectivo', '2026-11-27 07:11:33.609682', '2026-11-27', '2026-12-27', false, NULL);
INSERT INTO public.pagos_membresia VALUES (9, 'REC-DEMO-005', 14, 2, 1, 850.00, 'Tarjeta', '2026-11-28 07:11:33.609682', '2026-11-28', '2026-12-28', false, NULL);
INSERT INTO public.pagos_membresia VALUES (10, 'REC-DEMO-006', 8, 2, 1, 850.00, 'Efectivo', '2026-11-01 07:11:33.609682', '2026-11-01', '2026-12-01', false, NULL);
INSERT INTO public.pagos_membresia VALUES (11, 'REC-DEMO-007', 9, 2, 1, 850.00, 'Transferencia', '2026-11-03 07:11:33.609682', '2026-11-03', '2026-12-03', false, NULL);
INSERT INTO public.pagos_membresia VALUES (12, 'REC-DEMO-008', 10, 2, 1, 850.00, 'Efectivo', '2026-11-05 07:11:33.609682', '2026-11-05', '2026-12-05', false, NULL);
INSERT INTO public.pagos_membresia VALUES (13, 'REC-DEMO-009', 11, 2, 1, 850.00, 'Efectivo', '2026-10-15 07:11:33.609682', '2026-10-15', '2026-11-14', false, NULL);
INSERT INTO public.pagos_membresia VALUES (14, 'REC-DEMO-010', 13, 1, 1, 150.00, 'Efectivo', '2026-11-26 07:11:33.609682', '2026-11-26', '2026-11-27', true, 'Cliente solicitó cambio a plan mensual');


--
-- Data for Name: rutinas_entrenamiento; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: rutinas_miembros; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.rutinas_miembros VALUES (1, 5, 1, 'Recomposición corporal y fuerza', 'Intermedio', 'Lunes (Empuje): Press banca 4x10, Press militar 3x10, Fondos 3x12.
Miércoles (Tirón): Dominadas asistidas 4x8, Remo con barra 4x10, Curl bíceps 3x12.
Viernes (Pierna + Core): Sentadilla 4x8, Prensa 3x12, Plancha 3x60s.', true, '2026-11-19');
INSERT INTO public.rutinas_miembros VALUES (2, 6, 1, 'Tonificación y resistencia cardiovascular', 'Principiante', 'Martes: Circuito funcional 35 min + abdominales 3x15.
Miércoles: Clase grupal de Spinning Cardio (18:00).
Jueves: Tren inferior con peso corporal y mancuernas ligeras 4x12.', true, '2026-11-24');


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
-- PostgreSQL database dump complete
--

\unrestrict jVNQa7tmjuF58yUbR4cFjHLB7I9gPSFT0DadxijqEF7QC56TMriQ11jJ5gAJSjx

