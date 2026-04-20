-- ============================================================
-- SCRIPT DE CREACIÓN DE BASE DE DATOS: reportes_alertas_tempranas
-- Solo estructura (tablas, secuencias, restricciones) SIN datos
-- ============================================================

-- Configuración de codificación
SET statement_timeout = 0;
SET lock_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

-- ============================================================
-- TIPO ENUM: nivel_alerta_enum
-- ============================================================
CREATE TYPE public.nivel_alerta_enum AS ENUM (
    'VERDE',
    'AMARILLA',
    'NARANJA',
    'ROJA'
);

-- ============================================================
-- TABLA: usuarios
-- ============================================================
CREATE SEQUENCE public.usuarios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

CREATE TABLE public.usuarios (
    id          integer NOT NULL DEFAULT nextval('public.usuarios_id_seq'::regclass),
    telegram_id bigint NOT NULL,
    nombre      character varying(50) NOT NULL,
    cedula      character varying(50) NOT NULL,
    rol         character varying(30),
    estado      character varying(50),
    autorizado  boolean NOT NULL,
    CONSTRAINT usuarios_pkey PRIMARY KEY (id),
    CONSTRAINT usuarios_telegram_id_key UNIQUE (telegram_id),
    CONSTRAINT usuarios_cedula_key UNIQUE (cedula)
);

ALTER SEQUENCE public.usuarios_id_seq OWNED BY public.usuarios.id;

-- ============================================================
-- TABLA: contactos
-- ============================================================
CREATE TABLE public.contactos (
    id       integer NOT NULL,
    nombre   character varying(100) NOT NULL,
    apellido character varying(100) NOT NULL,
    cedula   character varying(20) NOT NULL,
    telefono character varying(20),
    estado   character varying(50),
    cargo    character varying(50),
    chat_id  bigint
);

-- ============================================================
-- TABLA: reportes_operacionales
-- ============================================================
CREATE SEQUENCE public.reportes_operacionales_id_reporte_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

CREATE TABLE public.reportes_operacionales (
    id_reporte              integer NOT NULL DEFAULT nextval('public.reportes_operacionales_id_reporte_seq'::regclass),
    fecha_hora              timestamp without time zone NOT NULL,
    codigo_reporte          character varying(50) NOT NULL,
    cedula_usuario          character varying(50),
    nivel_alerta            public.nivel_alerta_enum NOT NULL,
    tipo_evento             character varying(50) NOT NULL,
    descripcion_tecnica     text NOT NULL,
    actores_clave           text DEFAULT 'N/A'::text,
    recursos_comprometidos  text DEFAULT 'N/A'::text,
    acciones_ejecutadas     text DEFAULT 'N/A'::text,
    amenaza_a_la_vida       character varying(3) DEFAULT 'N/A'::character varying,
    incluye_violencia       character varying(3) DEFAULT 'N/A'::character varying,
    confirmacion_veracidad  character varying(3) DEFAULT 'N/A'::character varying,
    observaciones           text DEFAULT 'N/A'::text,
    recursos_multimedia     text DEFAULT '[]'::text,
    CONSTRAINT reportes_operacionales_pkey PRIMARY KEY (id_reporte),
    CONSTRAINT reportes_operacionales_codigo_reporte_key UNIQUE (codigo_reporte)
);

ALTER SEQUENCE public.reportes_operacionales_id_reporte_seq OWNED BY public.reportes_operacionales.id_reporte;

-- ============================================================
-- TABLA: reportes_comunicacionales
-- ============================================================
CREATE SEQUENCE public.reportes_comunicacionales_id_reporte_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

CREATE TABLE public.reportes_comunicacionales (
    id_reporte              integer NOT NULL DEFAULT nextval('public.reportes_comunicacionales_id_reporte_seq'::regclass),
    fecha_hora              timestamp without time zone NOT NULL,
    codigo_reporte          character varying(50) NOT NULL,
    cedula_usuario          character varying(50),
    nivel_alerta            public.nivel_alerta_enum NOT NULL,
    tipo_evento             character varying(100) NOT NULL,
    descripcion_tecnica     text NOT NULL,
    tipo_medio              character varying(100) NOT NULL,
    medio_especifico        character varying(100) DEFAULT 'N/A'::character varying,
    actores_clave           text DEFAULT 'N/A'::text,
    contenido_difundido     text NOT NULL,
    audiencia_afectada      character varying(200) DEFAULT 'N/A'::character varying,
    amenaza_a_la_vida       character varying(3) DEFAULT 'N/A'::character varying,
    incluye_violencia       character varying(3) DEFAULT 'N/A'::character varying,
    confirmacion_veracidad  character varying(3) DEFAULT 'N/A'::character varying,
    observaciones           text DEFAULT 'N/A'::text,
    recursos_multimedia     text DEFAULT 'SIN MULTIMEDIA'::text,
    CONSTRAINT reportes_comunicacionales_pkey PRIMARY KEY (id_reporte),
    CONSTRAINT reportes_comunicacionales_codigo_reporte_key UNIQUE (codigo_reporte)
);

ALTER SEQUENCE public.reportes_comunicacionales_id_reporte_seq OWNED BY public.reportes_comunicacionales.id_reporte;
