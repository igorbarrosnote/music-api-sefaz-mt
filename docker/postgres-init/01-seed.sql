--
-- PostgreSQL database dump
--

\restrict cSde3azKX6elSoZ5QZmenBYWskHdSB015G5fu322HWF2av58lAdpgmtfpUfKwyG

-- Dumped from database version 15.15
-- Dumped by pg_dump version 15.15

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: album_images; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.album_images (
    id bigint NOT NULL,
    album_id bigint NOT NULL,
    file_name character varying(255) NOT NULL,
    object_key character varying(500) NOT NULL,
    content_type character varying(100),
    file_size bigint,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.album_images OWNER TO postgres;

--
-- Name: album_images_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.album_images_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.album_images_id_seq OWNER TO postgres;

--
-- Name: album_images_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.album_images_id_seq OWNED BY public.album_images.id;


--
-- Name: albums; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.albums (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    release_year integer,
    genre character varying(100),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.albums OWNER TO postgres;

--
-- Name: albums_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.albums_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.albums_id_seq OWNER TO postgres;

--
-- Name: albums_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.albums_id_seq OWNED BY public.albums.id;


--
-- Name: artist_album; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.artist_album (
    artist_id bigint NOT NULL,
    album_id bigint NOT NULL
);


ALTER TABLE public.artist_album OWNER TO postgres;

--
-- Name: artists; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.artists (
    id bigint NOT NULL,
    name character varying(200) NOT NULL,
    artist_type character varying(20) NOT NULL,
    country character varying(100),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT artists_artist_type_check CHECK (((artist_type)::text = ANY ((ARRAY['SINGER'::character varying, 'BAND'::character varying])::text[])))
);


ALTER TABLE public.artists OWNER TO postgres;

--
-- Name: artists_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.artists_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.artists_id_seq OWNER TO postgres;

--
-- Name: artists_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.artists_id_seq OWNED BY public.artists.id;


--
-- Name: flyway_schema_history; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.flyway_schema_history (
    installed_rank integer NOT NULL,
    version character varying(50),
    description character varying(200) NOT NULL,
    type character varying(20) NOT NULL,
    script character varying(1000) NOT NULL,
    checksum integer,
    installed_by character varying(100) NOT NULL,
    installed_on timestamp without time zone DEFAULT now() NOT NULL,
    execution_time integer NOT NULL,
    success boolean NOT NULL
);


ALTER TABLE public.flyway_schema_history OWNER TO postgres;

--
-- Name: regionais; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.regionais (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.regionais OWNER TO postgres;

--
-- Name: regionais_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.regionais_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.regionais_id_seq OWNER TO postgres;

--
-- Name: regionais_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.regionais_id_seq OWNED BY public.regionais.id;


--
-- Name: regional; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.regional (
    id bigint NOT NULL,
    external_id integer NOT NULL,
    nome character varying(200) NOT NULL,
    ativo boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.regional OWNER TO postgres;

--
-- Name: regional_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.regional_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.regional_id_seq OWNER TO postgres;

--
-- Name: regional_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.regional_id_seq OWNED BY public.regional.id;


--
-- Name: user_roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_roles (
    user_id bigint,
    role character varying(50) NOT NULL
);


ALTER TABLE public.user_roles OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    username character varying(50) NOT NULL,
    password character varying(255) NOT NULL,
    email character varying(100),
    enabled boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_id_seq OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: album_images id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.album_images ALTER COLUMN id SET DEFAULT nextval('public.album_images_id_seq'::regclass);


--
-- Name: albums id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.albums ALTER COLUMN id SET DEFAULT nextval('public.albums_id_seq'::regclass);


--
-- Name: artists id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artists ALTER COLUMN id SET DEFAULT nextval('public.artists_id_seq'::regclass);


--
-- Name: regionais id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.regionais ALTER COLUMN id SET DEFAULT nextval('public.regionais_id_seq'::regclass);


--
-- Name: regional id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.regional ALTER COLUMN id SET DEFAULT nextval('public.regional_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: album_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.album_images (id, album_id, file_name, object_key, content_type, file_size, created_at) FROM stdin;
\.


--
-- Data for Name: albums; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.albums (id, title, release_year, genre, created_at, updated_at) FROM stdin;
1	Harakiri	2012	Rock	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
2	Black Blooms	2019	Rock	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
3	The Rough Dog	2011	Rock	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
4	The Rising Tied	2005	Hip Hop	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
5	Post Traumatic	2018	Alternative	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
6	Post Traumatic EP	2018	Alternative	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
7	Where'd You Go	2006	Hip Hop	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
8	Bem Sertanejo	2014	Sertanejo	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
9	Bem Sertanejo - O Show (Ao Vivo)	2015	Sertanejo	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
10	Bem Sertanejo - (1┬¬ Temporada) - EP	2014	Sertanejo	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
11	Use Your Illusion I	1991	Rock	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
12	Use Your Illusion II	1991	Rock	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
13	Greatest Hits	2004	Rock	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
\.


--
-- Data for Name: artist_album; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.artist_album (artist_id, album_id) FROM stdin;
1	1
1	2
1	3
2	4
2	5
2	6
2	7
3	8
3	9
3	10
4	11
4	12
4	13
\.


--
-- Data for Name: artists; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.artists (id, name, artist_type, country, created_at, updated_at) FROM stdin;
1	Serj Tankian	SINGER	USA	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
2	Mike Shinoda	SINGER	USA	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
3	Michel Tel├│	SINGER	Brazil	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
4	Guns N' Roses	BAND	USA	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
\.


--
-- Data for Name: flyway_schema_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.flyway_schema_history (installed_rank, version, description, type, script, checksum, installed_by, installed_on, execution_time, success) FROM stdin;
1	1	create users table	SQL	V1__create_users_table.sql	-1344228246	postgres	2026-01-17 17:10:01.874645	46	t
2	2	create artists table	SQL	V2__create_artists_table.sql	1590674524	postgres	2026-01-17 17:10:01.940039	23	t
3	3	create albums table	SQL	V3__create_albums_table.sql	-172861439	postgres	2026-01-17 17:10:01.979354	26	t
4	4	create artist album table	SQL	V4__create_artist_album_table.sql	2096255086	postgres	2026-01-17 17:10:02.019119	23	t
5	5	create album images table	SQL	V5__create_album_images_table.sql	1031844827	postgres	2026-01-17 17:10:02.057143	32	t
6	6	create regional table	SQL	V6__create_regional_table.sql	595569166	postgres	2026-01-17 17:10:02.102658	22	t
7	7	insert initial data	SQL	V7__insert_initial_data.sql	1885986676	postgres	2026-01-17 17:10:02.137499	4	t
8	8	add updated at columns	SQL	V8__add_updated_at_columns.sql	1764902131	postgres	2026-01-17 17:10:02.156342	2	t
9	9	create regionais	SQL	V9__create_regionais.sql	2103509684	postgres	2026-01-17 17:10:02.171545	21	t
10	10	create users	SQL	V10__create_users.sql	-673780329	postgres	2026-01-17 17:10:02.208111	4	t
11	11	fix admin password	SQL	V11__fix_admin_password.sql	332059080	postgres	2026-01-17 17:10:02.225239	1	t
\.


--
-- Data for Name: regionais; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.regionais (id, name, description, created_at, updated_at) FROM stdin;
1	Centro-Oeste	Mato Grosso e entorno	2026-01-17 17:10:02.173022	2026-01-17 17:10:02.173022
2	Sudeste	S├úo Paulo, RJ, MG, ES	2026-01-17 17:10:02.173022	2026-01-17 17:10:02.173022
\.


--
-- Data for Name: regional; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.regional (id, external_id, nome, ativo, created_at) FROM stdin;
\.


--
-- Data for Name: user_roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_roles (user_id, role) FROM stdin;
1	ADMIN
1	USER
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, username, password, email, enabled, created_at, updated_at) FROM stdin;
1	admin	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	admin@musicapi.com	t	2026-01-17 17:10:02.140564	2026-01-17 17:10:02.158242
\.


--
-- Name: album_images_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.album_images_id_seq', 1, false);


--
-- Name: albums_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.albums_id_seq', 13, true);


--
-- Name: artists_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.artists_id_seq', 4, true);


--
-- Name: regionais_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.regionais_id_seq', 2, true);


--
-- Name: regional_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.regional_id_seq', 1, false);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 2, true);


--
-- Name: album_images album_images_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.album_images
    ADD CONSTRAINT album_images_pkey PRIMARY KEY (id);


--
-- Name: albums albums_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.albums
    ADD CONSTRAINT albums_pkey PRIMARY KEY (id);


--
-- Name: artist_album artist_album_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artist_album
    ADD CONSTRAINT artist_album_pkey PRIMARY KEY (artist_id, album_id);


--
-- Name: artists artists_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artists
    ADD CONSTRAINT artists_pkey PRIMARY KEY (id);


--
-- Name: flyway_schema_history flyway_schema_history_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.flyway_schema_history
    ADD CONSTRAINT flyway_schema_history_pk PRIMARY KEY (installed_rank);


--
-- Name: regionais regionais_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.regionais
    ADD CONSTRAINT regionais_pkey PRIMARY KEY (id);


--
-- Name: regional regional_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.regional
    ADD CONSTRAINT regional_pkey PRIMARY KEY (id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: flyway_schema_history_s_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX flyway_schema_history_s_idx ON public.flyway_schema_history USING btree (success);


--
-- Name: idx_album_images_album; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_album_images_album ON public.album_images USING btree (album_id);


--
-- Name: idx_albums_title; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_albums_title ON public.albums USING btree (title);


--
-- Name: idx_artist_album_artist; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_artist_album_artist ON public.artist_album USING btree (artist_id);


--
-- Name: idx_artists_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_artists_name ON public.artists USING btree (name);


--
-- Name: idx_regional_external_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_regional_external_id ON public.regional USING btree (external_id);


--
-- Name: idx_users_username; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_username ON public.users USING btree (username);


--
-- Name: album_images album_images_album_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.album_images
    ADD CONSTRAINT album_images_album_id_fkey FOREIGN KEY (album_id) REFERENCES public.albums(id) ON DELETE CASCADE;


--
-- Name: artist_album artist_album_album_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artist_album
    ADD CONSTRAINT artist_album_album_id_fkey FOREIGN KEY (album_id) REFERENCES public.albums(id) ON DELETE CASCADE;


--
-- Name: artist_album artist_album_artist_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artist_album
    ADD CONSTRAINT artist_album_artist_id_fkey FOREIGN KEY (artist_id) REFERENCES public.artists(id) ON DELETE CASCADE;


--
-- Name: user_roles user_roles_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- PostgreSQL database dump complete
--

\unrestrict cSde3azKX6elSoZ5QZmenBYWskHdSB015G5fu322HWF2av58lAdpgmtfpUfKwyG

