--
-- PostgreSQL database dump
--

-- Dumped from database version 12.8 (Ubuntu 12.8-0ubuntu0.20.04.1)
-- Dumped by pg_dump version 12.8 (Ubuntu 12.8-0ubuntu0.20.04.1)

-- Started on 2021-10-31 12:18:33 CET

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
-- TOC entry 202 (class 1259 OID 16900)
-- Name: establishment; Type: TABLE; Schema: public; Owner: lataupe
--

CREATE TABLE public.establishment (
    id integer NOT NULL,
    name character varying NOT NULL,
    address text NOT NULL,
    phone character varying NOT NULL,
    siret character varying NOT NULL,
    website character varying,
    sitting_places integer,
    description text,
    email character varying,
    slug character varying,
    user_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone,
    lng numeric,
    lat numeric
);


ALTER TABLE public.establishment OWNER TO lataupe;

--
-- TOC entry 203 (class 1259 OID 16907)
-- Name: establishment_has_tag; Type: TABLE; Schema: public; Owner: lataupe
--

CREATE TABLE public.establishment_has_tag (
    establishment_id integer NOT NULL,
    tag_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone
);


ALTER TABLE public.establishment_has_tag OWNER TO lataupe;

--
-- TOC entry 204 (class 1259 OID 16911)
-- Name: establishment_id_seq; Type: SEQUENCE; Schema: public; Owner: lataupe
--

CREATE SEQUENCE public.establishment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.establishment_id_seq OWNER TO lataupe;

--
-- TOC entry 3040 (class 0 OID 0)
-- Dependencies: 204
-- Name: establishment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: lataupe
--

ALTER SEQUENCE public.establishment_id_seq OWNED BY public.establishment.id;


--
-- TOC entry 205 (class 1259 OID 16913)
-- Name: event; Type: TABLE; Schema: public; Owner: lataupe
--

CREATE TABLE public.event (
    id integer NOT NULL,
    name character varying NOT NULL,
    description text,
    event_picture character varying,
    establishment_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone,
    date timestamp with time zone NOT NULL
);


ALTER TABLE public.event OWNER TO lataupe;

--
-- TOC entry 206 (class 1259 OID 16920)
-- Name: event_has_tag; Type: TABLE; Schema: public; Owner: lataupe
--

CREATE TABLE public.event_has_tag (
    event_id integer,
    tag_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone
);


ALTER TABLE public.event_has_tag OWNER TO lataupe;

--
-- TOC entry 207 (class 1259 OID 16924)
-- Name: event_id_seq; Type: SEQUENCE; Schema: public; Owner: lataupe
--

CREATE SEQUENCE public.event_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.event_id_seq OWNER TO lataupe;

--
-- TOC entry 3041 (class 0 OID 0)
-- Dependencies: 207
-- Name: event_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: lataupe
--

ALTER SEQUENCE public.event_id_seq OWNED BY public.event.id;


--
-- TOC entry 208 (class 1259 OID 16926)
-- Name: favorite; Type: TABLE; Schema: public; Owner: lataupe
--

CREATE TABLE public.favorite (
    user_id integer NOT NULL,
    establishment_id integer NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone
);


ALTER TABLE public.favorite OWNER TO lataupe;

--
-- TOC entry 209 (class 1259 OID 16929)
-- Name: picture; Type: TABLE; Schema: public; Owner: lataupe
--

CREATE TABLE public.picture (
    id integer NOT NULL,
    picture_path character varying NOT NULL,
    alt character varying,
    establishment_id integer,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone
);


ALTER TABLE public.picture OWNER TO lataupe;

--
-- TOC entry 210 (class 1259 OID 16936)
-- Name: picture_id_seq; Type: SEQUENCE; Schema: public; Owner: lataupe
--

CREATE SEQUENCE public.picture_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.picture_id_seq OWNER TO lataupe;

--
-- TOC entry 3042 (class 0 OID 0)
-- Dependencies: 210
-- Name: picture_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: lataupe
--

ALTER SEQUENCE public.picture_id_seq OWNED BY public.picture.id;


--
-- TOC entry 211 (class 1259 OID 16938)
-- Name: rating; Type: TABLE; Schema: public; Owner: lataupe
--

CREATE TABLE public.rating (
    id integer NOT NULL,
    content character varying NOT NULL,
    user_id integer NOT NULL,
    establishment_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone
);


ALTER TABLE public.rating OWNER TO lataupe;

--
-- TOC entry 212 (class 1259 OID 16945)
-- Name: rating_id_seq; Type: SEQUENCE; Schema: public; Owner: lataupe
--

CREATE SEQUENCE public.rating_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rating_id_seq OWNER TO lataupe;

--
-- TOC entry 3043 (class 0 OID 0)
-- Dependencies: 212
-- Name: rating_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: lataupe
--

ALTER SEQUENCE public.rating_id_seq OWNED BY public.rating.id;


--
-- TOC entry 213 (class 1259 OID 16947)
-- Name: tag; Type: TABLE; Schema: public; Owner: lataupe
--

CREATE TABLE public.tag (
    id integer NOT NULL,
    name character varying NOT NULL,
    picture_path character varying,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone
);


ALTER TABLE public.tag OWNER TO lataupe;

--
-- TOC entry 214 (class 1259 OID 16954)
-- Name: tag_id_seq; Type: SEQUENCE; Schema: public; Owner: lataupe
--

CREATE SEQUENCE public.tag_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tag_id_seq OWNER TO lataupe;

--
-- TOC entry 3044 (class 0 OID 0)
-- Dependencies: 214
-- Name: tag_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: lataupe
--

ALTER SEQUENCE public.tag_id_seq OWNED BY public.tag.id;


--
-- TOC entry 215 (class 1259 OID 16956)
-- Name: user; Type: TABLE; Schema: public; Owner: lataupe
--

CREATE TABLE public."user" (
    id integer NOT NULL,
    email character varying NOT NULL,
    role character varying NOT NULL,
    token character varying,
    password character varying NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone
);


ALTER TABLE public."user" OWNER TO lataupe;

--
-- TOC entry 216 (class 1259 OID 16963)
-- Name: user_id_seq; Type: SEQUENCE; Schema: public; Owner: lataupe
--

CREATE SEQUENCE public.user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_id_seq OWNER TO lataupe;

--
-- TOC entry 3045 (class 0 OID 0)
-- Dependencies: 216
-- Name: user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: lataupe
--

ALTER SEQUENCE public.user_id_seq OWNED BY public."user".id;


--
-- TOC entry 2845 (class 2604 OID 17051)
-- Name: establishment id; Type: DEFAULT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.establishment ALTER COLUMN id SET DEFAULT nextval('public.establishment_id_seq'::regclass);


--
-- TOC entry 2848 (class 2604 OID 17052)
-- Name: event id; Type: DEFAULT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.event ALTER COLUMN id SET DEFAULT nextval('public.event_id_seq'::regclass);


--
-- TOC entry 2851 (class 2604 OID 17053)
-- Name: picture id; Type: DEFAULT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.picture ALTER COLUMN id SET DEFAULT nextval('public.picture_id_seq'::regclass);


--
-- TOC entry 2853 (class 2604 OID 17054)
-- Name: rating id; Type: DEFAULT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.rating ALTER COLUMN id SET DEFAULT nextval('public.rating_id_seq'::regclass);


--
-- TOC entry 2855 (class 2604 OID 17055)
-- Name: tag id; Type: DEFAULT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.tag ALTER COLUMN id SET DEFAULT nextval('public.tag_id_seq'::regclass);


--
-- TOC entry 2857 (class 2604 OID 17056)
-- Name: user id; Type: DEFAULT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public."user" ALTER COLUMN id SET DEFAULT nextval('public.user_id_seq'::regclass);


--
-- TOC entry 3020 (class 0 OID 16900)
-- Dependencies: 202
-- Data for Name: establishment; Type: TABLE DATA; Schema: public; Owner: lataupe
--

COPY public.establishment (id, name, address, phone, siret, website, sitting_places, description, email, slug, user_id, created_at, updated_at, lng, lat) FROM stdin;
119	Cafe du Rhone	23 Quai Victor Augagneur, 69003 Lyon	0478954413	09876567898765	https://cafedurhone.eatbu.com/	10	e Café du Rhône. Installée sur le quai Augagneur, face au Rhône, à l’Hôtel-Dieu et à la colline de Fourvière, cette brasserie datée de 1902 est classée aux monuments historiques depuis 1984. \nLe Café du Rhône, la brasserie centenaire qui fait voyager (dans le temps) sur les quais du Rhône\nAntoine LebrunDécouvertesPublié le 15 Juin 2020 à 10h30\n\nMarion Afriat\nConstruit en 1902, Le Café du Rhône vient d’être repris par le gérant du génial Milord Circus à Vaise. Et après plusieurs mois de travaux, l’adresse rouvre ses portes ce lundi pour nous en mettre plein la vue. Attention pépite !\n\nIl y a un peu moins d’un an, le quartier de Vaise voyait débarquer un ovni : Milord Circus. Depuis son ouverture, ce bar/resto dédié à l’univers du cirque ne désemplit pas et a grandement contribué à dynamiser le 9e arrondissement de Lyon. Fort de ce retentissant succès, le gérant Audrick a décidé de reprendre une véritable institution de la ville : le Café du Rhône. Installée sur le quai Augagneur, face au Rhône, à l’Hôtel-Dieu et à la colline de Fourvière, cette brasserie datée de 1902 est classée aux monuments historiques depuis 1984.\n\nPUBLICITÉ\n\n\n© Marion Afriat\n\nCadre historique, déco maritime et vins à la tireuse\nDerrière une petite façade d’apparence étriquée se cache en réalité un établissement traversant de 250 m2 divisé en trois espaces différents menant jusqu’à la rue Jean Larrivé, parallèle au quai Augagneur. À l’intérieur, on retrouve d’abord l’univers merveilleusement rétro du début du XXe siècle : boiseries, fresques représentant différents quartiers de Lyon, poêle central pour réchauffer les froides nuits d’hiver, authentiques vitraux et une ambiance envoûtante qui semble n’avoir jamais changé malgré les décennies.	cafeduRhone@cafe.com	\N	60	2021-06-30 09:18:15.816+00	2021-06-30 09:25:56.69+00	4.8410921	45.7580711
122	Crème	16 rue Julien Lacroix	0175010101	07241762435624		50		contact@creme.com	\N	61	2021-06-30 11:38:44.376+00	2021-06-30 19:36:24.149+00	2.3857167	48.86960699999999
120	Le Reset Bar	0 Bis Rue de la Cave aux Bœufs, 61000 Alençon	0766177305	07878547684096	Le Reset Bar	23	Avis à tous les fans de jeux vidéo, et surtout ceux qui n’ont pas peur de faire un bond dans le passé : le Reset Bar est là, pour vous. Posez votre verre quelques minutes pour saisir votre manette et lancez-vous dans des parties sur des dizaines de consoles différentes. Un vrai paradis avec des pixels.	LeResetBar@contact.com	\N	59	2021-06-30 09:30:27.976+00	2021-06-30 09:47:16.596+00	0.08699609999999999	48.4303991
114	MacLarens's Pub	4 place du Vieux Marché, Rouen	0245124512	32165498765421		16	Une bière après le boulot entre potes ? C'est l'endroit idéal ! 	mac@larens.pub	\N	57	2021-06-30 08:51:45.484+00	2021-06-30 08:52:09.087+00	1.088137	49.4438155
115	All Sports Café	Hangar, 10 Quai Ferdinand de Lesseps, 76000 Rouen	0245122354	56465612345612		0	Le meilleur établissement pour manger, trinquer entre amis.	allsports@allsportscafe.com	\N	57	2021-06-30 09:03:31.841+00	2021-06-30 09:11:33.907+00	1.0671183	49.44455019999999
116	Milord Circus	27 Rue de St Cyr, 69009 Lyon	0472487597	09876543212343	https://milord-circus.eatbu.com/	7	« Attention mesdames et messieurs, dans un instant, ça va commencer ! » Installé depuis début juin dans le 9e, Milord Circus est un véritable ovni dans la ville. Bières artisanales, planches à partager, cuisine raffinée et déco à tomber : bienvenue dans notre nouveau paradis.\nÀ peine ouvert, déjà blindée. À peine trois semaines après son ouverture, la grande terrasse de Milord Circus affiche déjà complet. Il faut dire que le spot donne envie : situé à l’angle des rues de Saint-Cyr et Masaryk, Milord Circus envoie des bières artisanales à siroter avec une planche généreuse, des petits plats frais à savourer avec des vins de producteurs et une déco absolument magnifique inspirée de l’univers du cirque.\n	milordCircus@milord.com	\N	60	2021-06-30 09:04:37.478+00	2021-06-30 09:11:35.19+00	4.8071173	45.7788884
112	Le Central Perk	12 rue Jeanne d'Arc, Rouen	0235451223	12345612345612		44	Dégustez vos Boissons / Donuts / Bagels préférés dans une ambiance typiquement américaine !\nVenez passer un moment agréable en famille ou entre amis dans une décoration décalée et cocooning !	central@perk.com	\N	57	2021-06-30 08:35:18.389+00	2021-06-30 10:38:32.197+00	1.0894188	49.4397678
123	La Taverne	4 rue Lecanuet, Rouen	0265451245	65498765498778		28	Endroit convivial pour déguster les meilleurs vins de Kaamelott et jouer au Cul de Chouette	arthur@kaamelott.fr	\N	57	2021-06-30 12:41:28.997+00	2021-06-30 12:42:28.5+00	1.0979508	49.44372689999999
118	Kung Food	51 Rue d'Alençon, 61250 Condé-sur-Sarthe	0233318888	04874569989320	Kung Food	17	Gastronomie Chinoise 	Adopte1chien@contact.com	\N	59	2021-06-30 09:17:00.805+00	2021-06-30 09:44:26.176+00	0.0507651	48.4358204
113	Le Stadium	24 Rue du Pont Neuf, 61000 Alençon	0233329898	79826798500017	Le Stadium	5	Bar à Bière avec Billard, Babyfoot, jeux de fléchette et écran géant disponible.	LeStadium@contact.com	\N	59	2021-06-30 08:50:01.562+00	2021-06-30 09:44:43.515+00	0.0889061	48.4280283
121	Pulp Fiction - Bar	15 Rue Salomon Reinach, 69007 Lyon	0472732460	09876545432126	pulpFictionwallaceBar.com	8	Nous, fourmis détendues, vous proposons une carte de thés, de café fraichement torréfié à Lyon, un wifi 100% artisanal et local, des banquettes et une atmosphère chaleureuse. Nous, fourmis conviviales, vous proposons une belle sélection de bières artisanales de la région, des vins bios et nature, des cocktails maisons et de succulentes gaufres salées ou des planches à partager.	pulpFiction@wallace.com	\N	60	2021-06-30 09:36:53.232+00	2021-06-30 09:46:30.138+00	4.839727799999999	45.7522599
125	La Bicyclette	32 rue Orfila	0175204567	46880835432277		\N	Café Lounge dédié aux amateurs de la petite reine	la@bicyclette.com	\N	61	2021-06-30 20:12:55.17+00	2021-06-30 20:12:55.17+00	2.3961113	48.8661264
117	Se mettre au verre	17 Grande Rue, 61000 Alençon	0214175634	01754982645871	Se mettre au verre	37	Il est temps d'entamer un mode de vie sein et de se mettre au verre !\nVenez déguster les meilleurs vin de la région dans notre établissement	Semettreauverre@contact.com	\N	59	2021-06-30 09:07:12.484+00	2021-07-05 17:24:26.248+00	0.08969569999999999	48.4307054
130	Le Oclock Bar	15 rue de la Roquette Paris	0175000001	00000000000011		85		bar@oclock.io	\N	61	2021-07-01 14:59:17.976+00	2021-07-06 15:48:43.258+00	2.3711607	48.8543635
124	Le Krab Kroustillant	15 rue de la Fontaine au Roi	0104567845	00000000000005		71	Venez dégustez les célèbres et délicieux patés de crâbes concoctés par notre chef Bob l'éponge Carrée	contact@krab.com	\N	61	2021-06-30 19:35:49.683+00	2021-07-01 14:56:29.248+00	2.3698492	48.86859399999999
\.


--
-- TOC entry 3021 (class 0 OID 16907)
-- Dependencies: 203
-- Data for Name: establishment_has_tag; Type: TABLE DATA; Schema: public; Owner: lataupe
--

COPY public.establishment_has_tag (establishment_id, tag_id, created_at, updated_at) FROM stdin;
112	2	2021-06-30 08:35:18.476+00	2021-06-30 08:35:18.476+00
112	15	2021-06-30 08:35:18.476+00	2021-06-30 08:35:18.476+00
112	4	2021-06-30 08:35:18.476+00	2021-06-30 08:35:18.476+00
113	1	2021-06-30 08:50:01.68+00	2021-06-30 08:50:01.68+00
113	3	2021-06-30 08:50:01.68+00	2021-06-30 08:50:01.68+00
113	4	2021-06-30 08:50:01.68+00	2021-06-30 08:50:01.68+00
113	14	2021-06-30 08:50:01.68+00	2021-06-30 08:50:01.68+00
113	15	2021-06-30 08:50:01.68+00	2021-06-30 08:50:01.68+00
113	19	2021-06-30 08:50:01.68+00	2021-06-30 08:50:01.68+00
114	2	2021-06-30 08:51:45.568+00	2021-06-30 08:51:45.568+00
114	14	2021-06-30 08:51:45.568+00	2021-06-30 08:51:45.568+00
114	15	2021-06-30 08:51:45.568+00	2021-06-30 08:51:45.568+00
114	6	2021-06-30 08:51:45.568+00	2021-06-30 08:51:45.568+00
115	1	2021-06-30 09:03:31.925+00	2021-06-30 09:03:31.925+00
115	3	2021-06-30 09:03:31.925+00	2021-06-30 09:03:31.925+00
115	11	2021-06-30 09:03:31.925+00	2021-06-30 09:03:31.925+00
115	14	2021-06-30 09:03:31.925+00	2021-06-30 09:03:31.925+00
115	15	2021-06-30 09:03:31.925+00	2021-06-30 09:03:31.925+00
115	16	2021-06-30 09:03:31.925+00	2021-06-30 09:03:31.925+00
115	17	2021-06-30 09:03:31.925+00	2021-06-30 09:03:31.925+00
115	10	2021-06-30 09:03:31.925+00	2021-06-30 09:03:31.925+00
116	1	2021-06-30 09:04:37.56+00	2021-06-30 09:04:37.56+00
116	2	2021-06-30 09:04:37.56+00	2021-06-30 09:04:37.56+00
116	13	2021-06-30 09:04:37.56+00	2021-06-30 09:04:37.56+00
116	14	2021-06-30 09:04:37.56+00	2021-06-30 09:04:37.56+00
116	15	2021-06-30 09:04:37.56+00	2021-06-30 09:04:37.56+00
116	16	2021-06-30 09:04:37.56+00	2021-06-30 09:04:37.56+00
116	5	2021-06-30 09:04:37.56+00	2021-06-30 09:04:37.56+00
116	4	2021-06-30 09:04:37.56+00	2021-06-30 09:04:37.56+00
117	13	2021-06-30 09:07:12.564+00	2021-06-30 09:07:12.564+00
118	18	2021-06-30 09:17:00.885+00	2021-06-30 09:17:00.885+00
119	1	2021-06-30 09:18:15.89+00	2021-06-30 09:18:15.89+00
119	2	2021-06-30 09:18:15.89+00	2021-06-30 09:18:15.89+00
119	13	2021-06-30 09:18:15.89+00	2021-06-30 09:18:15.89+00
119	14	2021-06-30 09:18:15.89+00	2021-06-30 09:18:15.89+00
119	10	2021-06-30 09:18:15.89+00	2021-06-30 09:18:15.89+00
119	15	2021-06-30 09:18:15.89+00	2021-06-30 09:18:15.89+00
119	4	2021-06-30 09:18:15.89+00	2021-06-30 09:18:15.89+00
118	17	2021-06-30 09:20:19.602+00	2021-06-30 09:20:19.602+00
120	4	2021-06-30 09:30:28.093+00	2021-06-30 09:30:28.093+00
120	12	2021-06-30 09:30:28.093+00	2021-06-30 09:30:28.093+00
120	19	2021-06-30 09:30:28.093+00	2021-06-30 09:30:28.093+00
121	1	2021-06-30 09:36:53.298+00	2021-06-30 09:36:53.298+00
121	4	2021-06-30 09:36:53.298+00	2021-06-30 09:36:53.298+00
121	2	2021-06-30 09:36:53.298+00	2021-06-30 09:36:53.298+00
121	18	2021-06-30 09:36:53.298+00	2021-06-30 09:36:53.298+00
121	12	2021-06-30 09:36:53.298+00	2021-06-30 09:36:53.298+00
122	1	2021-06-30 11:38:44.409+00	2021-06-30 11:38:44.409+00
122	10	2021-06-30 11:38:44.409+00	2021-06-30 11:38:44.409+00
122	14	2021-06-30 11:38:44.409+00	2021-06-30 11:38:44.409+00
122	16	2021-06-30 11:38:44.409+00	2021-06-30 11:38:44.409+00
123	4	2021-06-30 12:41:29.083+00	2021-06-30 12:41:29.083+00
123	5	2021-06-30 12:41:29.083+00	2021-06-30 12:41:29.083+00
123	13	2021-06-30 12:41:29.083+00	2021-06-30 12:41:29.083+00
123	14	2021-06-30 12:41:29.083+00	2021-06-30 12:41:29.083+00
124	9	2021-06-30 19:35:49.711+00	2021-06-30 19:35:49.711+00
124	11	2021-06-30 19:35:49.711+00	2021-06-30 19:35:49.711+00
124	10	2021-06-30 19:35:49.711+00	2021-06-30 19:35:49.711+00
125	3	2021-06-30 20:12:55.197+00	2021-06-30 20:12:55.197+00
125	4	2021-06-30 20:12:55.197+00	2021-06-30 20:12:55.197+00
125	14	2021-06-30 20:12:55.197+00	2021-06-30 20:12:55.197+00
125	15	2021-06-30 20:12:55.197+00	2021-06-30 20:12:55.197+00
125	16	2021-06-30 20:12:55.197+00	2021-06-30 20:12:55.197+00
124	15	2021-07-01 00:11:16.276+00	2021-07-01 00:11:16.276+00
124	17	2021-07-01 14:56:14.317+00	2021-07-01 14:56:14.317+00
130	3	2021-07-01 14:59:18.004+00	2021-07-01 14:59:18.004+00
130	4	2021-07-01 14:59:18.004+00	2021-07-01 14:59:18.004+00
130	6	2021-07-01 14:59:18.004+00	2021-07-01 14:59:18.004+00
\.


--
-- TOC entry 3023 (class 0 OID 16913)
-- Dependencies: 205
-- Data for Name: event; Type: TABLE DATA; Schema: public; Owner: lataupe
--

COPY public.event (id, name, description, event_picture, establishment_id, created_at, updated_at, date) FROM stdin;
180	Rencontre entre étudiants et équipe pédagogique Oclock	Rencontre entre étudiants et équipe pédagogique Oclock	http://localhost:3000/image/event/1625151585269.jpg	130	2021-07-01 14:59:45.275+00	2021-07-01 14:59:45.275+00	2021-07-30 14:59:00+00
159	Final de L'euro	Diffusion de la final de l'euro sur écran géant avec apéritif dînatoire	http://localhost:3000/image/event/1625043086361.jpg	113	2021-06-30 08:51:26.364+00	2021-06-30 08:51:26.364+00	2021-07-11 18:45:00+00
172	Plus gros mangeurs de patés de crabes	La coupe du monde de mangeurs de patés de crabes marque son ultime étape au célèbre Krab Croustillant. Qui de Sandrine l'écureuil et de Patrick l'étoile de mer gagnera	http://localhost:3000/image/event/1625082420006.jpg	124	2021-06-30 19:47:00.011+00	2021-06-30 19:47:00.011+00	2021-07-01 19:46:00+00
161	UKRAINE/ANGLETERRE	EURO 2021 > Vivez le match UKRAINE/ANGLETERRE en direct	http://localhost:3000/image/event/1625043948381.jpg	115	2021-06-30 09:05:48.383+00	2021-06-30 09:05:48.383+00	2021-07-03 19:00:00+00
162	David Gilmour en concert	David Jon Gilmour, né le 6 mars 1946 à Grantchester, près de Cambridge, est un auteur-compositeur-interprète et producteur britannique. Il est surtout connu pour avoir été le guitariste et chanteur de Pink Floyd. Sa guitare principale, la « Black Strat », qui fut énormément modifiée au fur et à mesure des années, est une Fender Stratocaster (1969) 3-color Sunburst, peinte en noire et un micro blanc, avec un manche vintage 1957 reissue « V shape » maple neck. 	http://localhost:3000/image/event/1625044274086.jpg	116	2021-06-30 09:11:14.107+00	2021-06-30 09:11:14.107+00	2021-07-07 18:00:00+00
163	Dégustation vin de Normandie	Journée dégustation de produit locaux samedi à partir de 11h00	http://localhost:3000/image/event/1625044313676.jpg	117	2021-06-30 09:11:53.681+00	2021-06-30 09:11:53.681+00	2021-07-03 09:00:00+00
164	La mona lisa - Unplugged	Née le 6 septembre 1971 à Ballybricken (en) (comté de Limerick, Irlande) et morte subitement le 15 janvier 20181 à Westminster (Londres, Angleterre), est une auteure-compositrice-interprète et musicienne de rock irlandaise	http://localhost:3000/image/event/1625045130623.jpg	119	2021-06-30 09:25:30.642+00	2021-06-30 09:25:30.642+00	2021-07-30 18:30:00+00
165	Tournoi Overwatch	Lancement du Premier tournoi Overwatch toute console confondu 3vs3.\nFrai d'inscription de 10€ avec 500€ de cash price	http://localhost:3000/image/event/1625046050135.jpg	120	2021-06-30 09:40:50.152+00	2021-06-30 09:40:50.152+00	2021-07-10 13:00:00+00
166	Vincent Vega & Butch Coolidge - Aparté	Vincent & Butch veulent nous dire quelque chose. Viens entendre ce que ces deux gars veulent nous dire	http://localhost:3000/image/event/1625046382876.jpg	121	2021-06-30 09:46:22.901+00	2021-06-30 09:46:22.901+00	2021-07-23 19:00:00+00
173	Oyonnax - Le Grand Bornand	8 ème étape du Tour de France.	http://localhost:3000/image/event/1625084248992.jpg	125	2021-06-30 20:17:28.994+00	2021-06-30 20:17:28.994+00	2021-07-03 12:00:00+00
158	Donuts Party	Donuts à volonté !	http://localhost:3000/image/event/1625053274441.jpg	112	2021-06-30 08:37:26.2+00	2021-06-30 11:41:14.516+00	2021-07-03 13:30:00+00
167	Blind Test	Blind Test géant sur le thème des années 70	http://localhost:3000/image/event/1625054864295.jpg	114	2021-06-30 12:07:44.297+00	2021-06-30 12:07:44.297+00	2021-06-30 18:00:00+00
171	Tournoi de Cul de Chouette	Coupe de Bretagne de Cul de Chouette\nVenez nombreux !	http://localhost:3000/image/event/1625056982628.jpg	123	2021-06-30 12:42:23.384+00	2021-06-30 12:43:02.676+00	2021-07-01 15:30:00+00
160	Phoebe Buffay en concert	Phoebe Buffay vous chantera ses meilleures chansons, tout le monde connait sa plus célèbre "Tu pues le chat" !	http://localhost:3000/image/event/1625126006987.jpg	112	2021-06-30 08:57:47.3+00	2021-07-01 07:53:27.047+00	2021-07-02 19:00:00+00
\.


--
-- TOC entry 3024 (class 0 OID 16920)
-- Dependencies: 206
-- Data for Name: event_has_tag; Type: TABLE DATA; Schema: public; Owner: lataupe
--

COPY public.event_has_tag (event_id, tag_id, created_at, updated_at) FROM stdin;
158	4	2021-06-30 08:37:26.283+00	2021-06-30 08:37:26.283+00
159	3	2021-06-30 08:51:26.475+00	2021-06-30 08:51:26.475+00
160	2	2021-06-30 08:57:47.384+00	2021-06-30 08:57:47.384+00
161	3	2021-06-30 09:05:48.466+00	2021-06-30 09:05:48.466+00
162	2	2021-06-30 09:11:14.169+00	2021-06-30 09:11:14.169+00
162	1	2021-06-30 09:11:14.169+00	2021-06-30 09:11:14.169+00
162	15	2021-06-30 09:11:14.169+00	2021-06-30 09:11:14.169+00
162	14	2021-06-30 09:11:14.169+00	2021-06-30 09:11:14.169+00
162	13	2021-06-30 09:11:14.169+00	2021-06-30 09:11:14.169+00
162	10	2021-06-30 09:11:14.169+00	2021-06-30 09:11:14.169+00
163	4	2021-06-30 09:11:53.776+00	2021-06-30 09:11:53.776+00
164	1	2021-06-30 09:25:30.722+00	2021-06-30 09:25:30.722+00
164	2	2021-06-30 09:25:30.722+00	2021-06-30 09:25:30.722+00
164	13	2021-06-30 09:25:30.722+00	2021-06-30 09:25:30.722+00
164	15	2021-06-30 09:25:30.722+00	2021-06-30 09:25:30.722+00
164	14	2021-06-30 09:25:30.722+00	2021-06-30 09:25:30.722+00
165	4	2021-06-30 09:40:50.253+00	2021-06-30 09:40:50.253+00
165	12	2021-06-30 09:40:50.253+00	2021-06-30 09:40:50.253+00
166	4	2021-06-30 09:46:22.961+00	2021-06-30 09:46:22.961+00
166	15	2021-06-30 09:46:22.961+00	2021-06-30 09:46:22.961+00
166	14	2021-06-30 09:46:22.961+00	2021-06-30 09:46:22.961+00
166	10	2021-06-30 09:46:22.961+00	2021-06-30 09:46:22.961+00
166	16	2021-06-30 09:46:22.961+00	2021-06-30 09:46:22.961+00
167	4	2021-06-30 12:07:44.409+00	2021-06-30 12:07:44.409+00
171	4	2021-06-30 12:42:23.465+00	2021-06-30 12:42:23.465+00
171	5	2021-06-30 12:42:23.465+00	2021-06-30 12:42:23.465+00
180	5	2021-07-01 14:59:45.302+00	2021-07-01 14:59:45.302+00
180	6	2021-07-01 14:59:45.302+00	2021-07-01 14:59:45.302+00
\.


--
-- TOC entry 3026 (class 0 OID 16926)
-- Dependencies: 208
-- Data for Name: favorite; Type: TABLE DATA; Schema: public; Owner: lataupe
--

COPY public.favorite (user_id, establishment_id, created_at, updated_at) FROM stdin;
58	114	2021-06-30 09:34:03.12+00	2021-06-30 09:34:03.12+00
62	117	2021-06-30 16:36:00.791+00	2021-06-30 16:36:00.791+00
62	113	2021-06-30 16:36:16.649+00	2021-06-30 16:36:16.649+00
62	120	2021-06-30 16:36:30.689+00	2021-06-30 16:36:30.689+00
62	118	2021-06-30 16:36:36.438+00	2021-06-30 16:36:36.438+00
62	123	2021-06-30 16:49:06.376+00	2021-06-30 16:49:06.376+00
63	122	2021-06-30 19:18:10.139+00	2021-06-30 19:18:10.139+00
63	123	2021-06-30 19:18:59.027+00	2021-06-30 19:18:59.027+00
63	114	2021-06-30 19:19:29.368+00	2021-06-30 19:19:29.368+00
65	112	2021-07-01 10:12:36.748+00	2021-07-01 10:12:36.748+00
65	123	2021-07-01 10:12:56.484+00	2021-07-01 10:12:56.484+00
68	123	2021-07-01 14:53:54.825+00	2021-07-01 14:53:54.825+00
68	122	2021-07-06 15:51:44.849+00	2021-07-06 15:51:44.849+00
58	112	2021-06-30 08:43:58.152+00	2021-06-30 08:43:58.152+00
\.


--
-- TOC entry 3027 (class 0 OID 16929)
-- Dependencies: 209
-- Data for Name: picture; Type: TABLE DATA; Schema: public; Owner: lataupe
--

COPY public.picture (id, picture_path, alt, establishment_id, created_at, updated_at) FROM stdin;
73	http://localhost:3000/image/1625042118340.jpg	\N	112	2021-06-30 08:35:18.517+00	2021-06-30 08:35:18.563+00
74	http://localhost:3000/image/1625043001494.jpg	\N	113	2021-06-30 08:50:01.744+00	2021-06-30 08:50:01.793+00
8	/images/bar6.jpg	\N	\N	2021-06-16 12:32:41.757+00	2021-06-16 12:32:41.757+00
75	http://localhost:3000/image/1625043105407.jpg	\N	114	2021-06-30 08:51:45.609+00	2021-06-30 08:51:45.654+00
39	http://localhost:3000/image/1624402168763.jpg	\N	\N	2021-06-22 22:49:28.875+00	2021-06-22 22:49:28.875+00
77	http://localhost:3000/image/1625043877390.jpg	\N	116	2021-06-30 09:04:37.609+00	2021-06-30 09:04:37.645+00
78	http://localhost:3000/image/1625044032422.jpg	\N	117	2021-06-30 09:07:12.604+00	2021-06-30 09:07:12.649+00
79	http://localhost:3000/image/1625044620747.jpg	\N	118	2021-06-30 09:17:00.925+00	2021-06-30 09:17:00.988+00
80	http://localhost:3000/image/1625044695705.jpg	\N	119	2021-06-30 09:18:15.927+00	2021-06-30 09:18:15.963+00
81	http://localhost:3000/image/1625045427926.jpg	\N	120	2021-06-30 09:30:28.157+00	2021-06-30 09:30:28.207+00
82	http://localhost:3000/image/1625045813178.jpg	\N	121	2021-06-30 09:36:53.331+00	2021-06-30 09:36:53.38+00
83	http://localhost:3000/image/1625053124348.jpg	\N	122	2021-06-30 11:38:44.429+00	2021-06-30 11:38:44.446+00
84	http://localhost:3000/image/1625056888954.jpg	\N	123	2021-06-30 12:41:29.123+00	2021-06-30 12:41:29.165+00
85	http://localhost:3000/image/1625081749659.jpg	\N	124	2021-06-30 19:35:49.726+00	2021-06-30 19:35:49.74+00
86	http://localhost:3000/image/1625083975151.jpg	\N	125	2021-06-30 20:12:55.212+00	2021-06-30 20:12:55.226+00
87	http://localhost:3000/image/1625125809546.jpg	\N	115	2021-07-01 07:50:09.724+00	2021-07-01 07:50:09.819+00
92	http://localhost:3000/image/1625151557954.jpg	\N	130	2021-07-01 14:59:18.019+00	2021-07-01 14:59:18.035+00
\.


--
-- TOC entry 3029 (class 0 OID 16938)
-- Dependencies: 211
-- Data for Name: rating; Type: TABLE DATA; Schema: public; Owner: lataupe
--

COPY public.rating (id, content, user_id, establishment_id, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 3031 (class 0 OID 16947)
-- Dependencies: 213
-- Data for Name: tag; Type: TABLE DATA; Schema: public; Owner: lataupe
--

COPY public.tag (id, name, picture_path, created_at, updated_at) FROM stdin;
1	Terrasses	\N	2021-06-13 19:53:34.082898+00	\N
2	Concerts	\N	2021-06-13 19:53:34.082898+00	\N
3	Sports	\N	2021-06-13 19:53:34.082898+00	\N
4	Evènements	\N	2021-06-13 19:53:34.082898+00	\N
5	Jeux de sociétés	\N	2021-06-13 19:53:34.082898+00	\N
6	Karaoké	\N	2021-06-13 19:53:34.082898+00	\N
7	Jeux vidéos	\N	2021-06-13 19:53:34.082898+00	\N
8	Chichas	\N	2021-06-13 19:53:34.082898+00	\N
9	Bar à fruits	\N	2021-06-13 19:53:34.082898+00	\N
10	Tapas	\N	2021-06-13 19:53:34.082898+00	\N
11	Pizzas	\N	2021-06-13 19:53:34.082898+00	\N
12	eSports	\N	2021-06-13 19:53:34.082898+00	\N
13	Bar à vins	\N	2021-06-13 19:53:34.082898+00	\N
14	Bar à bières	\N	2021-06-13 19:53:34.082898+00	\N
15	Bar à cocktails	\N	2021-06-13 19:53:34.082898+00	\N
16	After-work	\N	2021-06-13 19:53:34.082898+00	\N
17	Salades	\N	2021-06-13 19:53:34.082898+00	\N
18	Biere-Pong	\N	2021-06-13 19:53:34.082898+00	\N
19	Arcades	\N	2021-06-13 19:53:34.082898+00	\N
\.


--
-- TOC entry 3033 (class 0 OID 16956)
-- Dependencies: 215
-- Data for Name: user; Type: TABLE DATA; Schema: public; Owner: lataupe
--

COPY public."user" (id, email, role, token, password, created_at, updated_at) FROM stdin;
69	admin@admin.com	admin	\N	$2b$10$hu3iQlbt5RkuQriTi9F9qu9RR1wdhhPq6CyLf0w6E5gwyyZa/I3Xm	2021-08-08 23:49:55.758+00	2021-08-08 23:49:55.758+00
60	milordCircus@milord.com	manager	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NjAsImlhdCI6MTYyNTA0MzQ4MiwiZXhwIjoxNjI1MTI5ODgyfQ.o06YipQVOKi3QxtKzOn089d_1pLJfSEVKqXuxLrysW0	$2b$10$6iNpgaijTNcgA/eE4XYLSuFchWXtprDOHB4CxEjaYTaUy8Hj6/6jO	2021-06-30 08:57:51.948+00	2021-06-30 08:58:02.496+00
63	pikloo@pikloo.com	user	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NjMsImlhdCI6MTYyNTA4MDY2NSwiZXhwIjoxNjI1MTY3MDY1fQ.xGsTNK-6cwdvJBuId-LHaip3HxqANQXP_nQ7myAyis4	$2b$10$.t1QV0cN9hJsub4tTxe12u/HYyA7b5TltGN5MOcPaReU9e087XVHC	2021-06-30 19:17:35.003+00	2021-06-30 19:17:45.675+00
57	jojopro@jojo.com	manager	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NTcsImlhdCI6MTYyNTEyNTc5NCwiZXhwIjoxNjI1MjEyMTk0fQ.uIKVym9E7HFSw_SpB4goTcZmMzxR1J8lJ99n1NtwLrY	$2b$10$oDrczNsRjpgxaqO9EjRKjuPbAzQCN17C8VvGdVjPT3y/9zHyMwef.	2021-06-30 08:31:28.143+00	2021-07-01 07:49:54.329+00
58	jojouser@jojo.com	user	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NTgsImlhdCI6MTYyNTA2MzUyNiwiZXhwIjoxNjI1MTQ5OTI2fQ.qpMhXYtG7bzBLRuMxBprF-n03SznJVHcL1XyrvQ5B5I	$2b$10$PYmVbdoGcgs1CabbYW1K..1yf.Xw7epvLbCuQ6Rc5SK8osgsjkLXK	2021-06-30 08:38:13.815+00	2021-06-30 14:32:06.162+00
61	manager@manager.com	manager	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NjEsImlhdCI6MTYzMDM2NTA0NCwiZXhwIjoxNjMwNDUxNDQ0fQ.VCP9ZIRfUcwg9aQlnqDRszUpf9wPK-4gI_VmA-MS5UI	$2b$10$Xy4hfbmaHCLrTv6oleuzZuRXki7gPyPHyGjhjCm.jg8VxVDG3O5BS	2021-06-30 11:31:52.412+00	2021-08-30 23:10:44.754+00
64	manager2@manager.com	manager	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NjQsImlhdCI6MTYyNTA4ODExMSwiZXhwIjoxNjI1MTc0NTExfQ.HAvDjEFk9bXz3iYqUdH_miITpPzSCYSLoxO2RVsCPi8	$2b$10$xEpDQTt1JF0/xJnTHCgC5uL5BaBs2eowmp9EFLQuZ717238Rm1Ku.	2021-06-30 21:21:31.824+00	2021-06-30 21:21:51.628+00
68	jonathan@oclock.io	user	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NjgsImlhdCI6MTYyNTU4NjY5NywiZXhwIjoxNjI1NjczMDk3fQ.XjZw93F7y0nvE1WXSvLQ1db3_uGbY-4lX890l7ryeEc	$2b$10$1U.E9gycABSPH9ezcXOMNOcOe0i.EiFEzOMlccRGhcvlY9rwattjO	2021-07-01 14:53:19.627+00	2021-07-06 15:51:37.847+00
59	Citizens@gmail.com	manager	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NTksImlhdCI6MTYyNjM2OTQ4NSwiZXhwIjoxNjI2NDU1ODg1fQ.8XcxTYgZdmTcpk4QtChJT5fawKC9eOTxYmDLAuHi3YM	$2b$10$tLxBs0g5KhmAviCYLsF2p.pNxLWRTXAaMcnbKkhh5khjqHqO.yYIC	2021-06-30 08:44:39.744+00	2021-07-15 17:18:05.062+00
56	user6@user.com	manager	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NTYsImlhdCI6MTYyNTA0MTM4NSwiZXhwIjoxNjI1MTI3Nzg1fQ.VmJT4LZDaOe0MWxcqBjAXwEtDlH8mLh10_e95jEJP1U	$2b$10$Wb2IZamsT.kagdrcwlJ0.eygTKgJCcDYMo58IG4l1ha17HhNfxF6W	2021-06-30 08:03:02.54+00	2021-06-30 08:23:05.456+00
65	pikloo@oclock.io	user	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NjUsImlhdCI6MTYyNTEzNDg4NiwiZXhwIjoxNjI1MjIxMjg2fQ.daFzomipk3IHte_ZBUjGjdMFsv_KcT2-KiN9pPLhP5o	$2b$10$7biqSKuClnVgVX/okGPcWe9QVUCIMfvBd1PCER1BZ12R4LrIafXIi	2021-07-01 10:11:52.121+00	2021-07-01 10:21:26.364+00
62	Malo@gmail.com	user	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NjIsImlhdCI6MTYyNTMzMzIyMiwiZXhwIjoxNjI1NDE5NjIyfQ.Nc39WhQndbN-BLdzcz5QaSfkytBzpBIUOyXA7uoVEP0	$2b$10$0cXIdHpUqH.AhaVPkQml.eUx2sXuVpv032FzbS7mJimEHnhNpW2kG	2021-06-30 16:35:27.236+00	2021-07-03 17:27:02.708+00
55	user5@user.com	user	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NTUsImlhdCI6MTYyNTAzOTk2MCwiZXhwIjoxNjI1MTI2MzYwfQ.AYc5XomEQQ99JxlhdtcSU-6BwY7aJ55v5n3856XoPjA	$2b$10$xQ6OCr8rUizpN13pmpHQ0e3FYlbR4tc3Lbg.6CwjdLQP1COTUtLtO	2021-06-30 07:58:01.015+00	2021-06-30 08:01:04.342+00
\.


--
-- TOC entry 3046 (class 0 OID 0)
-- Dependencies: 204
-- Name: establishment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: lataupe
--

SELECT pg_catalog.setval('public.establishment_id_seq', 130, true);


--
-- TOC entry 3047 (class 0 OID 0)
-- Dependencies: 207
-- Name: event_id_seq; Type: SEQUENCE SET; Schema: public; Owner: lataupe
--

SELECT pg_catalog.setval('public.event_id_seq', 180, true);


--
-- TOC entry 3048 (class 0 OID 0)
-- Dependencies: 210
-- Name: picture_id_seq; Type: SEQUENCE SET; Schema: public; Owner: lataupe
--

SELECT pg_catalog.setval('public.picture_id_seq', 92, true);


--
-- TOC entry 3049 (class 0 OID 0)
-- Dependencies: 212
-- Name: rating_id_seq; Type: SEQUENCE SET; Schema: public; Owner: lataupe
--

SELECT pg_catalog.setval('public.rating_id_seq', 1, false);


--
-- TOC entry 3050 (class 0 OID 0)
-- Dependencies: 214
-- Name: tag_id_seq; Type: SEQUENCE SET; Schema: public; Owner: lataupe
--

SELECT pg_catalog.setval('public.tag_id_seq', 27, true);


--
-- TOC entry 3051 (class 0 OID 0)
-- Dependencies: 216
-- Name: user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: lataupe
--

SELECT pg_catalog.setval('public.user_id_seq', 69, true);


--
-- TOC entry 2859 (class 2606 OID 16972)
-- Name: establishment establishment_pkey; Type: CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.establishment
    ADD CONSTRAINT establishment_pkey PRIMARY KEY (id);


--
-- TOC entry 2861 (class 2606 OID 16974)
-- Name: establishment establishment_siret_key; Type: CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.establishment
    ADD CONSTRAINT establishment_siret_key UNIQUE (siret);


--
-- TOC entry 2865 (class 2606 OID 16976)
-- Name: event event_pkey; Type: CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.event
    ADD CONSTRAINT event_pkey PRIMARY KEY (id);


--
-- TOC entry 2870 (class 2606 OID 16978)
-- Name: picture picture_pkey; Type: CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.picture
    ADD CONSTRAINT picture_pkey PRIMARY KEY (id);


--
-- TOC entry 2872 (class 2606 OID 16980)
-- Name: rating rating_content_key; Type: CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.rating
    ADD CONSTRAINT rating_content_key UNIQUE (content);


--
-- TOC entry 2874 (class 2606 OID 16982)
-- Name: rating rating_pkey; Type: CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.rating
    ADD CONSTRAINT rating_pkey PRIMARY KEY (id);


--
-- TOC entry 2876 (class 2606 OID 16984)
-- Name: tag tag_pkey; Type: CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.tag
    ADD CONSTRAINT tag_pkey PRIMARY KEY (id);


--
-- TOC entry 2878 (class 2606 OID 16986)
-- Name: user user_email_key; Type: CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_email_key UNIQUE (email);


--
-- TOC entry 2880 (class 2606 OID 16988)
-- Name: user user_pkey; Type: CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_pkey PRIMARY KEY (id);


--
-- TOC entry 2882 (class 2606 OID 16990)
-- Name: user user_token_key; Type: CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_token_key UNIQUE (token);


--
-- TOC entry 2862 (class 1259 OID 16991)
-- Name: fki_establishment_fkey_user_id; Type: INDEX; Schema: public; Owner: lataupe
--

CREATE INDEX fki_establishment_fkey_user_id ON public.establishment USING btree (user_id);


--
-- TOC entry 2863 (class 1259 OID 16992)
-- Name: fki_establishment_has_tag_establishment_id_fkey; Type: INDEX; Schema: public; Owner: lataupe
--

CREATE INDEX fki_establishment_has_tag_establishment_id_fkey ON public.establishment_has_tag USING btree (establishment_id);


--
-- TOC entry 2866 (class 1259 OID 16993)
-- Name: fki_event_fkey_establishment_id; Type: INDEX; Schema: public; Owner: lataupe
--

CREATE INDEX fki_event_fkey_establishment_id ON public.event USING btree (establishment_id);


--
-- TOC entry 2867 (class 1259 OID 16994)
-- Name: fki_event_has_tag_event_id_fkey; Type: INDEX; Schema: public; Owner: lataupe
--

CREATE INDEX fki_event_has_tag_event_id_fkey ON public.event_has_tag USING btree (event_id);


--
-- TOC entry 2868 (class 1259 OID 16995)
-- Name: fki_picture_establishment_id_fkey; Type: INDEX; Schema: public; Owner: lataupe
--

CREATE INDEX fki_picture_establishment_id_fkey ON public.picture USING btree (establishment_id);


--
-- TOC entry 2883 (class 2606 OID 16996)
-- Name: establishment establishment_fkey_user_id; Type: FK CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.establishment
    ADD CONSTRAINT establishment_fkey_user_id FOREIGN KEY (user_id) REFERENCES public."user"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 2884 (class 2606 OID 17001)
-- Name: establishment_has_tag establishment_has_tag_establishment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.establishment_has_tag
    ADD CONSTRAINT establishment_has_tag_establishment_id_fkey FOREIGN KEY (establishment_id) REFERENCES public.establishment(id) ON DELETE CASCADE;


--
-- TOC entry 2885 (class 2606 OID 17006)
-- Name: establishment_has_tag establishment_has_tag_tag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.establishment_has_tag
    ADD CONSTRAINT establishment_has_tag_tag_id_fkey FOREIGN KEY (tag_id) REFERENCES public.tag(id);


--
-- TOC entry 2886 (class 2606 OID 17011)
-- Name: event event_fkey_establishment_id; Type: FK CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.event
    ADD CONSTRAINT event_fkey_establishment_id FOREIGN KEY (establishment_id) REFERENCES public.establishment(id) ON DELETE CASCADE;


--
-- TOC entry 2887 (class 2606 OID 17016)
-- Name: event_has_tag event_has_tag_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.event_has_tag
    ADD CONSTRAINT event_has_tag_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.event(id) ON DELETE CASCADE;


--
-- TOC entry 2888 (class 2606 OID 17021)
-- Name: event_has_tag event_has_tag_tag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.event_has_tag
    ADD CONSTRAINT event_has_tag_tag_id_fkey FOREIGN KEY (tag_id) REFERENCES public.tag(id);


--
-- TOC entry 2889 (class 2606 OID 17026)
-- Name: favorite favorite_fkey_establishment_id; Type: FK CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.favorite
    ADD CONSTRAINT favorite_fkey_establishment_id FOREIGN KEY (establishment_id) REFERENCES public.establishment(id) ON DELETE CASCADE;


--
-- TOC entry 2890 (class 2606 OID 17031)
-- Name: favorite favorite_fkey_user_id; Type: FK CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.favorite
    ADD CONSTRAINT favorite_fkey_user_id FOREIGN KEY (user_id) REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- TOC entry 2891 (class 2606 OID 17036)
-- Name: picture picture_establishment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.picture
    ADD CONSTRAINT picture_establishment_id_fkey FOREIGN KEY (establishment_id) REFERENCES public.establishment(id) ON DELETE CASCADE NOT VALID;


--
-- TOC entry 2892 (class 2606 OID 17041)
-- Name: rating rating_establishment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.rating
    ADD CONSTRAINT rating_establishment_id_fkey FOREIGN KEY (establishment_id) REFERENCES public.establishment(id);


--
-- TOC entry 2893 (class 2606 OID 17046)
-- Name: rating rating_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: lataupe
--

ALTER TABLE ONLY public.rating
    ADD CONSTRAINT rating_user_id_fkey FOREIGN KEY (user_id) REFERENCES public."user"(id);


-- Completed on 2021-10-31 12:18:39 CET

--
-- PostgreSQL database dump complete
--

