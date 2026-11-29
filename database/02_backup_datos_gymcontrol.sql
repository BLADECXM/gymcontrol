--
-- PostgreSQL database dump
--

\restrict YO4vL08iK0xB8r3aTXBaduQEbGxq8120nOEcfCt31T4EubpYgbKB9hyI5hKyUfT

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

INSERT INTO public.usuarios VALUES (3, 2, 'Marcos Antonio Solis', 'marcosa@gmail.com', '$2b$10$4c4X.Z/HEyh.y/JQjKo.9.crSE82YvkG.gkTBIpHiqNZAm1D2pBz.', '98848312', 'Zumba', true, '2026-11-22 05:03:07.243228', 'GC-B88E');
INSERT INTO public.usuarios VALUES (4, 4, 'Fulano Mengano', 'fulano@gmail.com', '$2b$10$YKhhlcIKiyOIIWkIjHgY..j72nTsnW2lb7C90CpSdo1iwsBjOpo62', NULL, NULL, true, '2026-11-22 05:23:34.679656', 'GC-DCD9');
INSERT INTO public.usuarios VALUES (6, 1, 'Emerson Daniel Santos Diaz', 'emerson@gmail.com', '$2b$10$pgd4amMDAOgkam0RXyCc7.NYxk4qjU/xLfVjg6hm0X.c0jtrBD0Cu', '00000000', 'Pesas', true, '2026-11-22 18:12:09.549936', 'GC-6VU4');
INSERT INTO public.usuarios VALUES (7, 1, 'Anthony Joel Gonzales Juárez', 'anthony@gmail.com', '$2b$10$yl3wGK9BZwAD.hGnuhPf9.V4uNHgM.3CImqYnw0lcNLqdaZW6yJkm', '0000000', NULL, true, '2026-11-22 18:14:07.601898', 'GC-7DVZ');
INSERT INTO public.usuarios VALUES (8, 1, 'Johan Moises Lopez Moran', 'johan@gmail.com', '$2b$10$Jg3Og.Ao3cEGenQw4P9G4.4HvCobKUakpWlHKxPpZ/GqEl8jDdw/y', '0000000', NULL, true, '2026-11-22 18:16:28.097077', 'GC-9R5H');
INSERT INTO public.usuarios VALUES (9, 1, 'Lohany Jearitza Miranda Rodriguez', 'lohany@gmail.com', '$2b$10$1vM3P32hzAJ6c97In9s0uedxPyF.ib5yZgE5cHeqDHEzmna2MFz9C', '11110000', NULL, true, '2026-11-22 18:16:58.405617', 'GC-YKJA');
INSERT INTO public.usuarios VALUES (10, 1, 'Sara Yireh Villanueva Rodriguez', 'sara@gmail.com', '$2b$10$zPynR7B4h4NyaYoft8.Z9ObQnaLMIpIFhvz5wA6y.KaAccPUeSLzO', '0101010101', NULL, true, '2026-11-22 18:17:23.176905', 'GC-YX9E');
INSERT INTO public.usuarios VALUES (11, 3, 'Tomas Crisanto', 'tomas@gmail.com', '$2b$10$BHsIxFTqKy6/3eys70RhAevaydlVdf4/XxM679IGH95h1cFNRjrYC', NULL, NULL, true, '2026-11-22 18:29:43.603464', 'GC-YUY9');
INSERT INTO public.usuarios VALUES (12, 4, 'Maria Lopez Sanchez', 'maria@gmail.com', '$2b$10$RtpbmQ6UGcBwlC81PnGvjugfb/U0HGS.kzvOtg7KkYx.HRnMxhj3.', '33355785', NULL, true, '2026-11-24 03:52:18.933893', 'GC-KJZ3');
INSERT INTO public.usuarios VALUES (13, 4, 'Mario Antonio Perez', 'marioantonio@gmail.com', '$2b$10$Wzd5hQptJ88i2ew2y9NrE.72/UaF7usQ1Hh8vVqfG8Cw09pv9UcnC', '3307-4920', NULL, true, '2026-11-28 06:06:38.012564', 'GC-WMR4');
INSERT INTO public.usuarios VALUES (1, 1, 'Ostin Crisanto', 'admin@gymcontrol.com', '$2b$10$OOt7E35FOKDuPMOtIQ3CzeGBpUcweSOeRpo/4qf9BAIUF1NDhYk.W', NULL, NULL, true, '2026-11-22 03:54:39.999924', 'GC-8X4M');


--
-- Data for Name: miembros; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.miembros VALUES (1, NULL, '0501-2000-07302', 'Ostin Tomas Crisanto Martinez', '3225-5140', 'ostinmrtnz99@gmail.com', '2026-11-22', true, NULL);
INSERT INTO public.miembros VALUES (2, NULL, '0501-2000-07301', 'Fulano Mengano', '88128992', 'fulano@gmail.com', '2026-11-22', true, NULL);
INSERT INTO public.miembros VALUES (3, NULL, '1804200401229', 'Emerson daniel santos diaz', '95910505', 'emersonsantos052004@gmail.com', '2026-11-25', true, NULL);
INSERT INTO public.miembros VALUES (4, NULL, '0511-2413-13017', 'Mario Antonio Perez', '3307-4920', 'marioantonio@gmail.com', '2026-11-29', true, NULL);


--
-- Data for Name: asistencias_checkin; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.asistencias_checkin VALUES (1, 1, 1, '2026-11-22 04:16:29.329668', false, 'Sin membresía registrada');
INSERT INTO public.asistencias_checkin VALUES (2, 1, 1, '2026-11-22 04:17:16.114985', true, 'Vigente hasta 22/12/2026 (31 días restantes)');


--
-- Data for Name: clases_horarios; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.clases_horarios VALUES (1, 'Zumba', 1, 'Lunes', '08:30:00', '09:30:00', 20, true);


--
-- Data for Name: asistencias_clase; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.asistencias_clase VALUES (1, 1, 1, 1, '2026-11-22', true);
INSERT INTO public.asistencias_clase VALUES (3, 1, 1, 7, '2026-11-28', true);


--
-- Data for Name: consultas_entrenador; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: evaluaciones_fisicas; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.evaluaciones_fisicas VALUES (1, 3, 6, '2026-11-25', 117.70, 178.00, 37.15, 18.50, 121.00, NULL, NULL, '2026-11-25 21:01:45.434375');


--
-- Data for Name: inscripciones_clase; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.inscripciones_clase VALUES (1, 1, 1, '2026-11-22');


--
-- Data for Name: movimientos_caja; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.movimientos_caja VALUES (1, 1, 'INGRESO', 5000.00, 'Fondo de Agua', '2026-11-22 04:24:47.588474');
INSERT INTO public.movimientos_caja VALUES (2, 1, 'INGRESO', 5000.00, 'Fondo de Agua', '2026-11-25 06:39:08.825771');
INSERT INTO public.movimientos_caja VALUES (3, 1, 'CIERRE', 7000.00, 'Compra Agua', '2026-11-25 06:39:25.881228');


--
-- Data for Name: planes_membresia; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.planes_membresia VALUES (2, 'Mensual Estándar', 850.00, 30, true);
INSERT INTO public.planes_membresia VALUES (3, 'Trimestral VIP', 2250.00, 90, true);
INSERT INTO public.planes_membresia VALUES (4, 'Anual', 7800.00, 365, true);
INSERT INTO public.planes_membresia VALUES (1, 'Pase Diario', 80.00, 1, true);


--
-- Data for Name: pagos_membresia; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.pagos_membresia VALUES (1, 'GC-2026-0001', 1, 1, 1, 80.00, 'Tarjeta', '2026-11-22 04:11:49.285486', '2026-11-22', '2026-11-23', true, 'Duplicado');
INSERT INTO public.pagos_membresia VALUES (2, 'GC-2026-0002', 1, 2, 1, 850.00, 'Tarjeta', '2026-11-22 04:16:53.946791', '2026-11-22', '2026-12-22', false, NULL);
INSERT INTO public.pagos_membresia VALUES (3, 'GC-2026-0003', 1, 2, 1, 850.00, 'Tarjeta', '2026-11-22 04:16:55.228478', '2026-12-23', '2027-01-22', true, 'Duplicado');
INSERT INTO public.pagos_membresia VALUES (4, 'GC-2026-0004', 2, 3, 1, 2250.00, 'Efectivo', '2026-11-22 14:45:15.883263', '2026-11-22', '2027-02-20', true, 'Duplicado');


--
-- Data for Name: rutinas_entrenamiento; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: rutinas_miembros; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Name: asistencias_checkin_id_checkin_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.asistencias_checkin_id_checkin_seq', 2, true);


--
-- Name: asistencias_clase_id_asistencia_clase_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.asistencias_clase_id_asistencia_clase_seq', 3, true);


--
-- Name: clases_horarios_id_clase_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.clases_horarios_id_clase_seq', 1, true);


--
-- Name: consultas_entrenador_id_consulta_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.consultas_entrenador_id_consulta_seq', 1, false);


--
-- Name: evaluaciones_fisicas_id_evaluacion_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.evaluaciones_fisicas_id_evaluacion_seq', 1, true);


--
-- Name: inscripciones_clase_id_inscripcion_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.inscripciones_clase_id_inscripcion_seq', 1, true);


--
-- Name: miembros_id_miembro_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.miembros_id_miembro_seq', 4, true);


--
-- Name: movimientos_caja_id_movimiento_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.movimientos_caja_id_movimiento_seq', 3, true);


--
-- Name: pagos_membresia_id_pago_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.pagos_membresia_id_pago_seq', 4, true);


--
-- Name: planes_membresia_id_plan_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.planes_membresia_id_plan_seq', 4, true);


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

SELECT pg_catalog.setval('public.rutinas_miembros_id_rutina_seq', 1, false);


--
-- Name: usuarios_id_usuario_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.usuarios_id_usuario_seq', 13, true);


--
-- PostgreSQL database dump complete
--

\unrestrict YO4vL08iK0xB8r3aTXBaduQEbGxq8120nOEcfCt31T4EubpYgbKB9hyI5hKyUfT

