-- Fix para la tabla contactos: crear secuencia y asignar valor por defecto
-- Ejecutar estos comandos en PostgreSQL

-- 1. Crear la secuencia para contactos
CREATE SEQUENCE public.contactos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

-- 2. Asignar la secuencia a la tabla
ALTER SEQUENCE public.contactos_id_seq OWNED BY public.contactos.id;

-- 3. Establecer valor por defecto para el campo id
ALTER TABLE ONLY public.contactos ALTER COLUMN id SET DEFAULT nextval('public.contactos_id_seq'::regclass);

-- 4. Establecer el valor actual de la secuencia (si ya hay datos)
SELECT setval('public.contactos_id_seq', COALESCE(MAX(id), 1), true) FROM public.contactos;
