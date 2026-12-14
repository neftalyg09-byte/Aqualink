-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 12-10-2026 a las 17:31:29
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `aqualink1`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alumno`
--

CREATE TABLE `alumno` (
  `id` int(11) NOT NULL,
  `codigo` varchar(20) DEFAULT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `apellidos` varchar(50) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `nivel_id` int(11) NOT NULL,
  `tutor_nombre` varchar(100) DEFAULT NULL,
  `tutor_telefono` varchar(15) DEFAULT NULL,
  `fecha_alta` date NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `alumno`
--

INSERT INTO `alumno` (`id`, `codigo`, `nombre`, `apellidos`, `fecha_nacimiento`, `nivel_id`, `tutor_nombre`, `tutor_telefono`, `fecha_alta`, `activo`) VALUES
(1, 'AQ-7F3A91C2', 'Sofia', 'Ramirez Luna', '2015-04-12', 1, 'vero bautista', '5551234567', '2026-10-06', 1),
(2, 'AQ-B41D08E5', 'Diego', 'Torres Vega', '2012-05-14', 1, 'Carlos Pérez', '5551234567', '2026-10-06', 1),
(3, 'AQ-C52E19F6', 'Valeria', 'Morales Cruz', '2013-09-20', 1, 'Ana López', '5559876543', '2026-10-06', 1),
(4, 'AQ-D63F20A7', 'Mateo', 'Hernandez Ruiz', '2011-11-02', 1, 'Roberto García', '5554567890', '2026-10-06', 1),
(5, 'AQ-E74G31B8', 'Emiliano', 'Castillo Perez', '2014-03-08', 1, 'María Fernández', '5556543210', '2026-10-06', 1),
(6, 'AQ-6C94EA8F', 'Neftaly', 'garcia', '2026-10-21', 1, 'Juan perez', '5551234567', '2026-10-06', 1),
(7, 'AQ-706E449D', 'Luis Alberto', 'Flores Araujo', '2026-10-07', 1, NULL, NULL, '2026-10-07', 1),
(8, 'AQ-864DE9B8', 'Juanita', 'Perez', '2001-10-06', 1, NULL, NULL, '2026-10-09', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asistencia`
--

CREATE TABLE `asistencia` (
  `id` int(11) NOT NULL,
  `alumno_id` int(11) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `registrada_por` varchar(150) NOT NULL,
  `presente` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `asistencia`
--

INSERT INTO `asistencia` (`id`, `alumno_id`, `fecha`, `registrada_por`, `presente`) VALUES
(1, 1, '2026-09-01', '', 1),
(2, 2, '2026-09-01', '', 1),
(3, 3, '2026-09-01', '', 0),
(4, 4, '2026-09-01', '', 1),
(5, 5, '2026-09-01', '', 1),
(6, 5, '2026-10-07', 'Entrenador', NULL),
(7, 5, '2026-10-07', 'Entrenador', NULL),
(8, 5, '2026-10-08', 'Entrenador', NULL),
(9, 3, '2026-10-10', 'Nef.09', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add alumno', 7, 'add_alumno'),
(26, 'Can change alumno', 7, 'change_alumno'),
(27, 'Can delete alumno', 7, 'delete_alumno'),
(28, 'Can view alumno', 7, 'view_alumno'),
(29, 'Can add asistencia', 8, 'add_asistencia'),
(30, 'Can change asistencia', 8, 'change_asistencia'),
(31, 'Can delete asistencia', 8, 'delete_asistencia'),
(32, 'Can view asistencia', 8, 'view_asistencia'),
(33, 'Can add evaluacion', 9, 'add_evaluacion'),
(34, 'Can change evaluacion', 9, 'change_evaluacion'),
(35, 'Can delete evaluacion', 9, 'delete_evaluacion'),
(36, 'Can view evaluacion', 9, 'view_evaluacion'),
(37, 'Can add incidente', 10, 'add_incidente'),
(38, 'Can change incidente', 10, 'change_incidente'),
(39, 'Can delete incidente', 10, 'delete_incidente'),
(40, 'Can view incidente', 10, 'view_incidente'),
(41, 'Can add nivel', 11, 'add_nivel'),
(42, 'Can change nivel', 11, 'change_nivel'),
(43, 'Can delete nivel', 11, 'delete_nivel'),
(44, 'Can view nivel', 11, 'view_nivel'),
(45, 'Can add tiempo', 12, 'add_tiempo'),
(46, 'Can change tiempo', 12, 'change_tiempo'),
(47, 'Can delete tiempo', 12, 'delete_tiempo'),
(48, 'Can view tiempo', 12, 'view_tiempo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$600000$VOTslYTaeshtjYw5Sgmhh9$gqQlAIj32sUkUfqtlxzJynPwg++e1wabJCjB99or/eo=', '2026-10-12 05:17:35.850988', 1, 'Nef.09', '', '', 'admin@aqualink.com', 1, 1, '2026-10-06 22:52:24.665817'),
(2, 'pbkdf2_sha256$600000$NsnYfg93htK2M5icbLercN$LwZxQic2ASf4BiNt+aKjPov1PQgPQHFiYTzt524HIig=', '2026-10-07 14:31:18.904877', 0, 'luis.09', '', '', '', 0, 1, '2026-10-07 13:42:14.933848');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'nadadores', 'alumno'),
(8, 'nadadores', 'asistencia'),
(9, 'nadadores', 'evaluacion'),
(10, 'nadadores', 'incidente'),
(11, 'nadadores', 'nivel'),
(12, 'nadadores', 'tiempo'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-10-06 22:28:16.068336'),
(2, 'auth', '0001_initial', '2026-10-06 22:28:16.817983'),
(3, 'admin', '0001_initial', '2026-10-06 22:28:17.000214'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-10-06 22:28:17.016688'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-10-06 22:28:17.031253'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-10-06 22:28:17.124816'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-10-06 22:28:17.211948'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-10-06 22:28:17.237378'),
(9, 'auth', '0004_alter_user_username_opts', '2026-10-06 22:28:17.252062'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-10-06 22:28:17.323217'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-10-06 22:28:17.328231'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-10-06 22:28:17.343217'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-10-06 22:28:17.365085'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-10-06 22:28:17.387101'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-10-06 22:28:17.426505'),
(16, 'auth', '0011_update_proxy_permissions', '2026-10-06 22:28:17.440643'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-10-06 22:28:17.459638'),
(18, 'nadadores', '0001_initial', '2026-10-06 22:28:17.471096'),
(19, 'sessions', '0001_initial', '2026-10-06 22:28:17.520034'),
(20, 'nadadores', '0002_alter_alumno_options_alter_asistencia_options_and_more', '2026-10-07 03:03:21.891259'),
(21, 'nadadores', '0003_alter_alumno_options_alter_asistencia_options_and_more', '2026-10-07 04:18:00.866365');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('cqf7agkfmkmg5bo1uaiqrti5d85jwqup', '.eJxVjMEOwiAQRP-FsyGwQC0evfsNZHcBqRpISnsy_rtt0oMeZ96beYuA61LC2tMcpiguQovTb0fIz1R3EB9Y701yq8s8kdwVedAuby2m1_Vw_w4K9rKtvcnsrMtE5MEA5gFGUBZ0ZrQ6IiA50G4kuyVtkvZwRvbECgeGqMTnC-DxN9c:1xFMRs:kr7sHr0yfrUqzz30KG522O5ZZn3vINGo3oH7QMV8Wlw', '2026-10-24 02:04:32.195109'),
('fe375fns6ysgq6iqrey4hfd6wikxwv60', '.eJxVjMEOwiAQRP-FsyGwQC0evfsNZHcBqRpISnsy_rtt0oMeZ96beYuA61LC2tMcpiguQovTb0fIz1R3EB9Y701yq8s8kdwVedAuby2m1_Vw_w4K9rKtvcnsrMtE5MEA5gFGUBZ0ZrQ6IiA50G4kuyVtkvZwRvbECgeGqMTnC-DxN9c:1xG8Pn:iBeMKmsg2qYaZYGJTHUMCK7LqmgSJonBAd6mN7eKHxM', '2026-10-26 05:17:35.879229'),
('g6r5v0vas3t0jsx5fut4sqxbcxhxfjtr', '.eJxVjMEOwiAQRP-FsyGwQC0evfsNZHcBqRpISnsy_rtt0oMeZ96beYuA61LC2tMcpiguQovTb0fIz1R3EB9Y701yq8s8kdwVedAuby2m1_Vw_w4K9rKtvcnsrMtE5MEA5gFGUBZ0ZrQ6IiA50G4kuyVtkvZwRvbECgeGqMTnC-DxN9c:1xEwCy:5Hj2-eTAS3vL5pvVTxFqxvtwO8iMRVoZhVE-zNPRgks', '2026-10-22 22:03:24.192200'),
('i6y8bzirbfd08y77anshpizp4lyxzjcd', '.eJxVjMEOwiAQRP-FsyGwQC0evfsNZHcBqRpISnsy_rtt0oMeZ96beYuA61LC2tMcpiguQovTb0fIz1R3EB9Y701yq8s8kdwVedAuby2m1_Vw_w4K9rKtvcnsrMtE5MEA5gFGUBZ0ZrQ6IiA50G4kuyVtkvZwRvbECgeGqMTnC-DxN9c:1xEvxa:Ng7PZQIIJSE1TpmrcX9rsyDexEBs3x036qNSozOKupI', '2026-10-22 21:47:30.608151'),
('njfkso0maxmm2otovb9zzbwn0twdswin', '.eJxVjMEOwiAQRP-FsyGwQC0evfsNZHcBqRpISnsy_rtt0oMeZ96beYuA61LC2tMcpiguQovTb0fIz1R3EB9Y701yq8s8kdwVedAuby2m1_Vw_w4K9rKtvcnsrMtE5MEA5gFGUBZ0ZrQ6IiA50G4kuyVtkvZwRvbECgeGqMTnC-DxN9c:1xESzw:ItpkRybXAG_aexu8nJCYsAgJBLRE8YUWx-RHwx2r8iQ', '2026-10-21 14:52:00.310640'),
('sryfwbk8h1mz0weelvt504hqip5xsq58', '.eJxVjMEOwiAQRP-FsyGwQC0evfsNZHcBqRpISnsy_rtt0oMeZ96beYuA61LC2tMcpiguQovTb0fIz1R3EB9Y701yq8s8kdwVedAuby2m1_Vw_w4K9rKtvcnsrMtE5MEA5gFGUBZ0ZrQ6IiA50G4kuyVtkvZwRvbECgeGqMTnC-DxN9c:1xFMse:Ya1IPB5E2dL8AdMA9MBNQdDcUc23DCmGkxpEnFRfiPw', '2026-10-24 02:32:12.486155'),
('twi5jxdv4mds93q632hnbyt64100smpd', '.eJxVjMEOwiAQRP-FsyGwQC0evfsNZHcBqRpISnsy_rtt0oMeZ96beYuA61LC2tMcpiguQovTb0fIz1R3EB9Y701yq8s8kdwVedAuby2m1_Vw_w4K9rKtvcnsrMtE5MEA5gFGUBZ0ZrQ6IiA50G4kuyVtkvZwRvbECgeGqMTnC-DxN9c:1xFMlm:b6uD-kXiTAIv3ydY1jg6ajxH7pGYlyMe_0CBpsErqOw', '2026-10-24 02:25:06.215582'),
('vbvl5htl1jmckabc7hxkawcxfxx8f3ty', '.eJxVjMEOwiAQRP-FsyGwQC0evfsNZHcBqRpISnsy_rtt0oMeZ96beYuA61LC2tMcpiguQovTb0fIz1R3EB9Y701yq8s8kdwVedAuby2m1_Vw_w4K9rKtvcnsrMtE5MEA5gFGUBZ0ZrQ6IiA50G4kuyVtkvZwRvbECgeGqMTnC-DxN9c:1xFMoh:03mIJI5QCPg4vjuR9KKvkyNpdkf1umpvbK-nPeQgAcw', '2026-10-24 02:28:07.511233');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `evaluacion`
--

CREATE TABLE `evaluacion` (
  `id` int(11) NOT NULL,
  `alumno_id` int(11) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `area` varchar(50) DEFAULT NULL,
  `puntaje` int(11) DEFAULT NULL,
  `observacion` varchar(120) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `evaluacion`
--

INSERT INTO `evaluacion` (`id`, `alumno_id`, `fecha`, `area`, `puntaje`, `observacion`) VALUES
(1, 1, '2026-09-10', 'Resistencia', 85, 'Muy buen desempeño'),
(2, 2, '2026-09-10', 'Técnica', 90, 'Excelente estilo'),
(3, 3, '2026-09-11', 'Velocidad', 70, 'Debe mejorar salida'),
(4, 4, '2026-09-11', 'Resistencia', 88, 'Buen ritmo constante'),
(5, 5, '2026-09-12', 'Técnica', 92, 'Gran avance en mariposa');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `incidente`
--

CREATE TABLE `incidente` (
  `id` int(11) NOT NULL,
  `alumno_id` int(11) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `descripcion` varchar(120) DEFAULT NULL,
  `accion_tomada` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `incidente`
--

INSERT INTO `incidente` (`id`, `alumno_id`, `fecha`, `descripcion`, `accion_tomada`) VALUES
(1, 1, '2026-09-15', 'Se golpeó con el borde de la alberca', ''),
(2, 3, '2026-09-16', 'Tuvo un calambre durante la práctica', ''),
(3, 5, '2026-09-17', 'Llegó tarde al entrenamiento', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `nivel`
--

CREATE TABLE `nivel` (
  `id` int(11) NOT NULL,
  `orden` smallint(6) DEFAULT NULL,
  `nombre` varchar(40) NOT NULL,
  `descripcion` varchar(120) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `nivel`
--

INSERT INTO `nivel` (`id`, `orden`, `nombre`, `descripcion`) VALUES
(1, 1, 'Principiante', 'Nivel inicial de natación');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tiempo`
--

CREATE TABLE `tiempo` (
  `id` int(11) NOT NULL,
  `alumno_id` int(11) DEFAULT NULL,
  `prueba` varchar(50) DEFAULT NULL,
  `segundos` decimal(5,2) DEFAULT NULL,
  `fecha` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tiempo`
--

INSERT INTO `tiempo` (`id`, `alumno_id`, `prueba`, `segundos`, `fecha`) VALUES
(1, 1, '25 m libre', 31.20, '2026-09-05'),
(2, 2, '50 m dorso', 55.80, '2026-09-05'),
(3, 3, '25 m libre', 35.40, '2026-09-06'),
(4, 4, '100 m combinado', 120.50, '2026-09-06'),
(5, 5, '50 m mariposa', 58.70, '2026-09-07'),
(6, 4, '25 m libre', 0.66, '2026-10-12'),
(7, 5, '35 m libre', 10.00, '2026-10-12'),
(8, 4, '25 m libre', 100.00, '2026-10-12');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alumno`
--
ALTER TABLE `alumno`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD KEY `fk_alumno_nivel` (`nivel_id`);

--
-- Indices de la tabla `asistencia`
--
ALTER TABLE `asistencia`
  ADD PRIMARY KEY (`id`),
  ADD KEY `alumno_id` (`alumno_id`);

--
-- Indices de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indices de la tabla `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indices de la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indices de la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indices de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indices de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indices de la tabla `evaluacion`
--
ALTER TABLE `evaluacion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `alumno_id` (`alumno_id`);

--
-- Indices de la tabla `incidente`
--
ALTER TABLE `incidente`
  ADD PRIMARY KEY (`id`),
  ADD KEY `alumno_id` (`alumno_id`);

--
-- Indices de la tabla `nivel`
--
ALTER TABLE `nivel`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orden` (`orden`);

--
-- Indices de la tabla `tiempo`
--
ALTER TABLE `tiempo`
  ADD PRIMARY KEY (`id`),
  ADD KEY `alumno_id` (`alumno_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `alumno`
--
ALTER TABLE `alumno`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `asistencia`
--
ALTER TABLE `asistencia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT de la tabla `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `evaluacion`
--
ALTER TABLE `evaluacion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `incidente`
--
ALTER TABLE `incidente`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `nivel`
--
ALTER TABLE `nivel`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `tiempo`
--
ALTER TABLE `tiempo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `alumno`
--
ALTER TABLE `alumno`
  ADD CONSTRAINT `fk_alumno_nivel` FOREIGN KEY (`nivel_id`) REFERENCES `nivel` (`id`);

--
-- Filtros para la tabla `asistencia`
--
ALTER TABLE `asistencia`
  ADD CONSTRAINT `asistencia_ibfk_1` FOREIGN KEY (`alumno_id`) REFERENCES `alumno` (`id`);

--
-- Filtros para la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Filtros para la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Filtros para la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `evaluacion`
--
ALTER TABLE `evaluacion`
  ADD CONSTRAINT `evaluacion_ibfk_1` FOREIGN KEY (`alumno_id`) REFERENCES `alumno` (`id`);

--
-- Filtros para la tabla `incidente`
--
ALTER TABLE `incidente`
  ADD CONSTRAINT `incidente_ibfk_1` FOREIGN KEY (`alumno_id`) REFERENCES `alumno` (`id`);

--
-- Filtros para la tabla `tiempo`
--
ALTER TABLE `tiempo`
  ADD CONSTRAINT `tiempo_ibfk_1` FOREIGN KEY (`alumno_id`) REFERENCES `alumno` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
