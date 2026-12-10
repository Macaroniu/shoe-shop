--
-- PostgreSQL database dump
--

\restrict e9mrxdtxUbGVWo3F1U9uvqsRWqOBpMaSBPEpSneU7v93doGi4J3UcHHh4zdc4zD

-- Dumped from database version 14.25 (Debian 14.25-1.pgdg13+1)
-- Dumped by pg_dump version 14.25 (Debian 14.25-1.pgdg13+1)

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
-- Name: order_product; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.order_product (
    order_id integer,
    product_id character varying,
    quantity integer NOT NULL
);


--
-- Name: orders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.orders (
    id integer NOT NULL,
    order_number character varying NOT NULL,
    order_date date NOT NULL,
    delivery_date date NOT NULL,
    pickup_point_id integer,
    client_full_name character varying NOT NULL,
    code integer NOT NULL,
    status character varying NOT NULL
);


--
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- Name: pickup_points; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pickup_points (
    id integer NOT NULL,
    address character varying NOT NULL
);


--
-- Name: pickup_points_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pickup_points_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pickup_points_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pickup_points_id_seq OWNED BY public.pickup_points.id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.products (
    article character varying NOT NULL,
    name character varying NOT NULL,
    unit character varying NOT NULL,
    price double precision NOT NULL,
    supplier character varying NOT NULL,
    manufacturer character varying NOT NULL,
    category character varying NOT NULL,
    discount integer,
    quantity integer,
    description character varying,
    photo character varying
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id integer NOT NULL,
    role character varying NOT NULL,
    full_name character varying NOT NULL,
    login character varying NOT NULL,
    password character varying NOT NULL
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- Name: pickup_points id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pickup_points ALTER COLUMN id SET DEFAULT nextval('public.pickup_points_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: order_product; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.order_product (order_id, product_id, quantity) FROM stdin;
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.orders (id, order_number, order_date, delivery_date, pickup_point_id, client_full_name, code, status) FROM stdin;
\.


--
-- Data for Name: pickup_points; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.pickup_points (id, address) FROM stdin;
1	420151, г. Лесной, ул. Вишневая, 32
2	125061, г. Лесной, ул. Подгорная, 8
3	630370, г. Лесной, ул. Шоссейная, 24
4	400562, г. Лесной, ул. Зеленая, 32
5	614510, г. Лесной, ул. Маяковского, 47
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.products (article, name, unit, price, supplier, manufacturer, category, discount, quantity, description, photo) FROM stdin;
F6358R4	Полуботинки на липучке	шт.	4590	Rieker	Rieker	Женская обувь	10	7	Полуботинки на липучке Rieker	F6358R4.jpg
H78215	Полуботинки на шнуровке	шт.	5290	Marco Tozzi	Marco Tozzi	Женская обувь	0	4	Полуботинки на шнуровке Marco Tozzi	H78215.jpg
B10010	Ботинки демисезонные	шт.	6990	Rieker	Rieker	Женская обувь	15	3	Ботинки демисезонные Rieker	10.jpg
K30003	Кроссовки треккинговые	шт.	3990	Kari	Kari	Мужская обувь	5	12	Кроссовки треккинговые Kari	3.jpg
T40004	Туфли открытые	шт.	3490	Marco Tozzi	Marco Tozzi	Женская обувь	0	0	Туфли открытые Marco Tozzi	4.jpg
B50005	Ботинки светлые	шт.	4290	Kari	Kari	Женская обувь	20	6	Ботинки светлые Kari	5.jpg
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, role, full_name, login, password) FROM stdin;
1	Администратор	Администратор	admin	$2b$12$umJply5GxBxu7zwsa0eZk.eaRJ1dbVP/yxyCr6XwCsHnyxTnp2Dxq
2	Менеджер	Борсин Пётр Евгеньевич	manager	$2b$12$7s4qOg5rVQvHOiJJhprbGeLDzlHlzCr03q8qgTXbYIewW2kq.U6PW
3	авторизованный клиент	Михайлюк Анна Вячеславовна	client	$2b$12$e3gtpQIo5bu0/P6P31xpWefyRh/8uISnIEvTyBm7tbB/8ZISBFjxC
\.


--
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.orders_id_seq', 1, false);


--
-- Name: pickup_points_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.pickup_points_id_seq', 5, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 3, true);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- Name: pickup_points pickup_points_address_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pickup_points
    ADD CONSTRAINT pickup_points_address_key UNIQUE (address);


--
-- Name: pickup_points pickup_points_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pickup_points
    ADD CONSTRAINT pickup_points_pkey PRIMARY KEY (id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (article);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: ix_orders_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_orders_id ON public.orders USING btree (id);


--
-- Name: ix_orders_order_number; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX ix_orders_order_number ON public.orders USING btree (order_number);


--
-- Name: ix_pickup_points_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_pickup_points_id ON public.pickup_points USING btree (id);


--
-- Name: ix_products_article; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_products_article ON public.products USING btree (article);


--
-- Name: ix_users_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_users_id ON public.users USING btree (id);


--
-- Name: ix_users_login; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX ix_users_login ON public.users USING btree (login);


--
-- Name: order_product order_product_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_product
    ADD CONSTRAINT order_product_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: order_product order_product_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_product
    ADD CONSTRAINT order_product_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(article) ON DELETE CASCADE;


--
-- Name: orders orders_pickup_point_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pickup_point_id_fkey FOREIGN KEY (pickup_point_id) REFERENCES public.pickup_points(id);


--
-- PostgreSQL database dump complete
--

\unrestrict e9mrxdtxUbGVWo3F1U9uvqsRWqOBpMaSBPEpSneU7v93doGi4J3UcHHh4zdc4zD

