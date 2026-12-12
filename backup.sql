--
-- PostgreSQL database dump
--

\restrict TcdaeFDCk70TP1bPQyg3JEC0zVUhnjQ3uRh4naqitJrWac8F60KDAJYG88xy82c

-- Dumped from database version 16.15
-- Dumped by pg_dump version 16.15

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

DROP DATABASE my_database;
--
-- Name: my_database; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE my_database WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'Spanish_Spain.1252';


ALTER DATABASE my_database OWNER TO postgres;

\unrestrict TcdaeFDCk70TP1bPQyg3JEC0zVUhnjQ3uRh4naqitJrWac8F60KDAJYG88xy82c
\connect my_database
\restrict TcdaeFDCk70TP1bPQyg3JEC0zVUhnjQ3uRh4naqitJrWac8F60KDAJYG88xy82c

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
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    category_id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- Name: categories_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_category_id_seq OWNER TO postgres;

--
-- Name: categories_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_category_id_seq OWNED BY public.categories.category_id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    product_id integer NOT NULL,
    name character varying(100) NOT NULL,
    price numeric(10,2) NOT NULL,
    stock integer NOT NULL,
    category_id integer NOT NULL
);


ALTER TABLE public.products OWNER TO postgres;

--
-- Name: products_product_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_product_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_product_id_seq OWNER TO postgres;

--
-- Name: products_product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_product_id_seq OWNED BY public.products.product_id;


--
-- Name: categories category_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN category_id SET DEFAULT nextval('public.categories_category_id_seq'::regclass);


--
-- Name: products product_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN product_id SET DEFAULT nextval('public.products_product_id_seq'::regclass);


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.categories VALUES (1, 'Almacenamiento en Red');
INSERT INTO public.categories VALUES (2, 'Componentes');
INSERT INTO public.categories VALUES (3, 'Ordenadores Sobremesa');
INSERT INTO public.categories VALUES (4, 'Portatiles');
INSERT INTO public.categories VALUES (5, 'Monitores');
INSERT INTO public.categories VALUES (6, 'Accesorios Monitor');
INSERT INTO public.categories VALUES (7, 'Almacenamiento');
INSERT INTO public.categories VALUES (8, 'Almacenamiento Externo');
INSERT INTO public.categories VALUES (9, 'Perifericos');
INSERT INTO public.categories VALUES (10, 'Impresion');
INSERT INTO public.categories VALUES (11, 'Consumibles');
INSERT INTO public.categories VALUES (12, 'Redes');
INSERT INTO public.categories VALUES (13, 'Cables y Adaptadores');


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.products VALUES (1, 'Servidor NAS Synology DiskStation DS224+ 2 Bahias', 339.00, 4, 1);
INSERT INTO public.products VALUES (2, 'Tarjeta Grafica ASUS ROG Strix GeForce RTX 4080 SUPER 16GB', 1189.00, 7, 2);
INSERT INTO public.products VALUES (3, 'Ordenador Sobremesa HP Pavilion TP01-3014ns Intel i5 16GB 512GB', 599.00, 14, 3);
INSERT INTO public.products VALUES (4, 'Ordenador Sobremesa Lenovo IdeaCentre 5 Ryzen 5 16GB 512GB', 549.00, 12, 3);
INSERT INTO public.products VALUES (5, 'Ordenador Sobremesa Acer Aspire TC-1770 Intel i7 16GB 1TB', 779.00, 11, 3);
INSERT INTO public.products VALUES (6, 'PC Gaming Montado Ryzen 5 5500 RX 6600 16GB 1TB SSD', 699.00, 15, 3);
INSERT INTO public.products VALUES (7, 'PC Gaming Montado Intel i5-12400F RTX 4060 16GB 1TB NVMe', 849.00, 13, 3);
INSERT INTO public.products VALUES (8, 'Mini PC Intel NUC 13 Pro Core i5 16GB 512GB SSD', 489.00, 16, 3);
INSERT INTO public.products VALUES (9, 'Mini PC ASUS ExpertCenter PN52 Ryzen 5 16GB 512GB', 449.00, 12, 3);
INSERT INTO public.products VALUES (10, 'Workstation Dell Precision 3660 Tower i7 32GB 1TB NVMe', 1399.00, 11, 3);
INSERT INTO public.products VALUES (11, 'Portatil Lenovo ThinkPad E16 Gen 1 Intel i5 16GB 512GB', 789.00, 14, 4);
INSERT INTO public.products VALUES (12, 'Portatil HP ProBook 450 G10 Intel i7 16GB 512GB Win11 Pro', 929.00, 12, 4);
INSERT INTO public.products VALUES (13, 'Portatil ASUS Zenbook 14 OLED Ryzen 7 16GB 1TB', 899.00, 11, 4);
INSERT INTO public.products VALUES (14, 'Portatil Acer TravelMate P2 15.6" Intel i5 16GB 512GB', 649.00, 15, 4);
INSERT INTO public.products VALUES (15, 'Portatil MSI Modern 15 H Intel i7 16GB 1TB SSD', 749.00, 13, 4);
INSERT INTO public.products VALUES (16, 'Portatil Gigabyte G5 MF5 Gaming i7 RTX 4060 16GB 1TB', 979.00, 11, 4);
INSERT INTO public.products VALUES (17, 'Chromebook Acer Chromebook 315 15.6" Celeron 8GB 128GB', 269.00, 18, 4);
INSERT INTO public.products VALUES (18, 'Monitor LG UltraGear 24GS60F-B 23.8" IPS FullHD 180Hz', 149.00, 16, 5);
INSERT INTO public.products VALUES (19, 'Monitor Samsung Odyssey G3 24" VA FullHD 165Hz', 139.00, 19, 5);
INSERT INTO public.products VALUES (20, 'Monitor ASUS ProArt PA248QV 24.1" IPS WUXGA Diseno', 219.00, 12, 5);
INSERT INTO public.products VALUES (21, 'Monitor Dell P2422H 23.8" IPS FullHD Ajustable Altura', 179.00, 15, 5);
INSERT INTO public.products VALUES (22, 'Monitor HP M24f 23.8" IPS FullHD Ultrafino Plata', 129.00, 20, 5);
INSERT INTO public.products VALUES (23, 'Monitor ViewSonic VA2432-H 23.8" IPS FullHD 100Hz', 94.90, 22, 5);
INSERT INTO public.products VALUES (24, 'Monitor AOC Q27G2E 27" VA QHD 155Hz Gaming', 199.00, 14, 5);
INSERT INTO public.products VALUES (25, 'Monitor BenQ MOBIUZ EX2510S 24.5" IPS FullHD 165Hz', 189.00, 13, 5);
INSERT INTO public.products VALUES (26, 'Monitor Philips 27E1N1100A 27" IPS FullHD Altavoces', 124.90, 17, 5);
INSERT INTO public.products VALUES (27, 'Soporte Doble Brazo Monitor Articulado Gas 17-32"', 49.90, 18, 6);
INSERT INTO public.products VALUES (28, 'Soporte Pared Fijo Monitor VESA 75x75 y 100x100', 14.90, 25, 6);
INSERT INTO public.products VALUES (29, 'Filtro Privacidad Magnetico Monitor 24" 16:9', 34.95, 15, 6);
INSERT INTO public.products VALUES (30, 'Barra Luz LED Monitor BenQ ScreenBar USB', 89.00, 12, 6);
INSERT INTO public.products VALUES (31, 'Procesador AMD Ryzen 5 4500 3.6GHz Box', 79.90, 20, 2);
INSERT INTO public.products VALUES (32, 'Procesador AMD Ryzen 7 7700X 4.5GHz Box AM5', 299.00, 12, 2);
INSERT INTO public.products VALUES (33, 'Procesador Intel Core i3-12100F 3.3GHz Box LGA1700', 89.90, 18, 2);
INSERT INTO public.products VALUES (34, 'Procesador Intel Core i5-13400F 2.5GHz Box LGA1700', 184.90, 15, 2);
INSERT INTO public.products VALUES (35, 'Placa Base Gigabyte A520M K V2 Micro-ATX AM4', 59.90, 22, 2);
INSERT INTO public.products VALUES (36, 'Placa Base ASRock B550M Pro4 Micro-ATX AM4', 99.90, 16, 2);
INSERT INTO public.products VALUES (37, 'Placa Base ASUS PRIME H610M-K D4 Micro-ATX LGA1700', 79.90, 20, 2);
INSERT INTO public.products VALUES (38, 'Placa Base MSI PRO Z790-P WIFI ATX LGA1700 DDR5', 199.00, 11, 2);
INSERT INTO public.products VALUES (39, 'Memoria RAM Corsair Vengeance RGB Pro DDR4 32GB (2x16GB) 3600MHz', 84.90, 16, 2);
INSERT INTO public.products VALUES (40, 'Memoria RAM G.Skill Ripjaws V DDR4 16GB (2x8GB) 3200MHz', 38.90, 24, 2);
INSERT INTO public.products VALUES (41, 'Memoria RAM Crucial Pro DDR5 32GB (2x16GB) 5600MHz', 104.90, 15, 2);
INSERT INTO public.products VALUES (42, 'Memoria RAM Kingston ValueRAM DDR4 8GB 3200MHz Desktop', 19.90, 30, 2);
INSERT INTO public.products VALUES (43, 'Tarjeta Grafica MSI GeForce RTX 4060 Ti VENTUS 2X 8GB', 389.00, 12, 2);
INSERT INTO public.products VALUES (45, 'Tarjeta Grafica ASUS Phoenix GeForce GTX 1650 OC 4GB', 149.00, 15, 2);
INSERT INTO public.products VALUES (46, 'Fuente Alimentacion Cooler Master MWE Bronze 650W V2', 62.90, 18, 2);
INSERT INTO public.products VALUES (47, 'Fuente Alimentacion EVGA 600 W1 600W 80 Plus Blanca', 48.90, 20, 2);
INSERT INTO public.products VALUES (48, 'Fuente Alimentacion Gigabyte P750GM 750W 80 Plus Gold Modular', 84.90, 13, 2);
INSERT INTO public.products VALUES (49, 'Caja PC Corsair 4000D Airflow Cristal Templado Negra', 89.90, 14, 2);
INSERT INTO public.products VALUES (50, 'Caja PC Tempest Spook RGB ATX Negra', 36.90, 19, 2);
INSERT INTO public.products VALUES (51, 'Caja PC Aerocool CS-107 Micro-ATX Compacta Negra', 31.90, 22, 2);
INSERT INTO public.products VALUES (52, 'Disipador CPU Noctua NH-U12S Redux 120mm', 54.90, 14, 2);
INSERT INTO public.products VALUES (53, 'Disipador CPU Be Quiet Pure Rock 2 Black', 39.90, 17, 2);
INSERT INTO public.products VALUES (55, 'Pasta Termica Cooler Master MasterGel Pro V2 4g', 8.50, 40, 2);
INSERT INTO public.products VALUES (56, 'Tarjeta Capturadora Video PCIe Elgato Game Capture 4K60 Pro', 219.00, 11, 2);
INSERT INTO public.products VALUES (57, 'Tarjeta Sonido Interna Creative Sound Blaster Audigy FX PCIe', 39.90, 15, 2);
INSERT INTO public.products VALUES (58, 'SSD Crucial P3 Plus 1TB M.2 NVMe PCIe 4.0', 64.90, 25, 7);
INSERT INTO public.products VALUES (59, 'SSD WD Black SN770 1TB M.2 NVMe PCIe 4.0 Gaming', 74.90, 20, 7);
INSERT INTO public.products VALUES (60, 'SSD Samsung 870 EVO 500GB 2.5" SATA3', 52.90, 22, 7);
INSERT INTO public.products VALUES (61, 'SSD Samsung 870 EVO 1TB 2.5" SATA3', 84.90, 18, 7);
INSERT INTO public.products VALUES (62, 'SSD Kingston KC600 512GB 2.5" SATA3', 49.90, 19, 7);
INSERT INTO public.products VALUES (63, 'Disco Duro Interno Seagate IronWolf 4TB 3.5" NAS', 114.90, 13, 7);
INSERT INTO public.products VALUES (64, 'Disco Duro Interno Toshiba P300 2TB 3.5" SATA3', 59.90, 16, 7);
INSERT INTO public.products VALUES (65, 'Disco Duro Interno WD Red Plus 2TB 3.5" NAS', 79.90, 14, 7);
INSERT INTO public.products VALUES (66, 'Adaptador M.2 NVMe a PCIe x4 con Disipador Aluminio', 14.90, 24, 7);
INSERT INTO public.products VALUES (67, 'Disco Duro Externo Seagate Expansion Portable 1TB USB 3.0', 54.90, 22, 8);
INSERT INTO public.products VALUES (68, 'Disco Duro Externo Seagate Expansion Portable 2TB USB 3.0', 72.90, 19, 8);
INSERT INTO public.products VALUES (69, 'Disco Duro Externo WD My Passport 2TB Azul USB 3.2', 79.90, 16, 8);
INSERT INTO public.products VALUES (70, 'SSD Externo Crucial X6 1TB USB-C Portatil', 84.90, 15, 8);
INSERT INTO public.products VALUES (71, 'SSD Externo Kingston XS1000 1TB USB 3.2 Gen 2 Negro', 79.90, 17, 8);
INSERT INTO public.products VALUES (72, 'Pendrive SanDisk Cruzer Blade 32GB USB 2.0', 5.50, 55, 8);
INSERT INTO public.products VALUES (73, 'Pendrive SanDisk Cruzer Blade 64GB USB 2.0', 7.50, 50, 8);
INSERT INTO public.products VALUES (74, 'Pendrive Kingston DataTraveler Kyson 128GB Metalico USB 3.2', 14.90, 35, 8);
INSERT INTO public.products VALUES (75, 'Pendrive Samsung BAR Plus 64GB USB 3.1 Plata', 12.90, 30, 8);
INSERT INTO public.products VALUES (76, 'Tarjeta Memoria Kingston Canvas Go Plus microSDXC 128GB', 16.90, 32, 8);
INSERT INTO public.products VALUES (77, 'Tarjeta Memoria SanDisk Extreme PRO SDXC 64GB V30', 17.90, 26, 8);
INSERT INTO public.products VALUES (78, 'Estacion Clonadora Discos Duros Dual SATA 2.5" y 3.5" USB 3.0', 29.90, 15, 8);
INSERT INTO public.products VALUES (79, 'Carcasa Externa M.2 NVMe a USB-C 3.2 Aluminio', 19.90, 24, 8);
INSERT INTO public.products VALUES (80, 'Raton Inalambrico Logitech M220 Silent Gris', 16.90, 34, 9);
INSERT INTO public.products VALUES (81, 'Raton Inalambrico Logitech MX Master 3S Grafito', 99.90, 12, 9);
INSERT INTO public.products VALUES (82, 'Raton Gaming Corsair Harpoon RGB Pro 12000DPI', 24.90, 20, 9);
INSERT INTO public.products VALUES (54, 'Ventilador Caja Corsair AF120 LED Blanco 120mm', 12.90, 30, 2);
INSERT INTO public.products VALUES (83, 'Raton Gaming Razer Viper Mini Ultraligero Negro', 34.90, 18, 9);
INSERT INTO public.products VALUES (84, 'Raton Optico Kensington Pro Fit USB Negro', 11.90, 28, 9);
INSERT INTO public.products VALUES (85, 'Teclado Inalambrico Logitech K380 Multi-Dispositivo Gris', 39.90, 18, 9);
INSERT INTO public.products VALUES (86, 'Teclado Mecanico Keychron C3 Pro Retroiluminado Switch Red', 59.90, 14, 9);
INSERT INTO public.products VALUES (87, 'Teclado Mecanico Corsair K55 RGB PRO Membrana Gaming', 49.90, 15, 9);
INSERT INTO public.products VALUES (88, 'Teclado Numerico USB Inalambrico Slim Negro', 12.90, 25, 9);
INSERT INTO public.products VALUES (89, 'Combo Teclado y Raton Cherry Stream Desktop Inalambrico', 44.90, 16, 9);
INSERT INTO public.products VALUES (90, 'Combo Teclado y Raton Gaming Krom Kernel TKL RGB', 39.90, 14, 9);
INSERT INTO public.products VALUES (91, 'Auriculares Inalambricos Logitech Zone Vibe 100 Grafito', 89.90, 12, 9);
INSERT INTO public.products VALUES (92, 'Auriculares Gaming Razer BlackShark V2 X Negro', 49.90, 16, 9);
INSERT INTO public.products VALUES (93, 'Auriculares Gaming Corsair HS55 Stereo Carbon', 44.90, 15, 9);
INSERT INTO public.products VALUES (94, 'Altavoces Logitech Z207 2.0 Bluetooth Negros', 49.90, 14, 9);
INSERT INTO public.products VALUES (95, 'Altavoces Trust Arys 2.0 Compactos USB Negros', 16.90, 24, 9);
INSERT INTO public.products VALUES (96, 'Webcam FullHD 1080p con Tapa Privacidad y Anillo Luz', 26.90, 22, 9);
INSERT INTO public.products VALUES (97, 'Microfono Streaming HyperX SoloCast USB Negro', 54.90, 13, 9);
INSERT INTO public.products VALUES (98, 'Presentador Inalambrico Logitech R400 Puntero Laser', 32.90, 18, 9);
INSERT INTO public.products VALUES (99, 'Lector Codigo Barras Laser USB con Soporte Manos Libres', 34.90, 15, 9);
INSERT INTO public.products VALUES (100, 'Impresora Multifuncion Canon PIXMA TS3550i WiFi Negra', 49.90, 14, 10);
INSERT INTO public.products VALUES (101, 'Impresora Multifuncion HP Smart Tank 5105 Depositos Tinta', 169.00, 11, 10);
INSERT INTO public.products VALUES (102, 'Impresora Termica Tickets POS 80mm USB Corte Automatico', 69.90, 13, 10);
INSERT INTO public.products VALUES (103, 'Escaner Documentos Portatil Brother DS-640 USB', 119.00, 12, 10);
INSERT INTO public.products VALUES (104, 'Cartucho Tinta Original Canon PG-545 Negro', 16.90, 28, 11);
INSERT INTO public.products VALUES (105, 'Cartucho Tinta Original Canon CL-546 Tricolor', 21.90, 24, 11);
INSERT INTO public.products VALUES (106, 'Cartucho Tinta Original HP 301 Negro', 18.90, 25, 11);
INSERT INTO public.products VALUES (107, 'Cartucho Tinta Original HP 301 Tricolor', 21.50, 22, 11);
INSERT INTO public.products VALUES (108, 'Cartucho Tinta Compatible Epson 603XL Pack 4 Colores', 13.90, 35, 11);
INSERT INTO public.products VALUES (109, 'Toner Original HP 142A (W1420A) Negro', 54.90, 14, 11);
INSERT INTO public.products VALUES (110, 'Toner Compatible Brother TN-2320 Negro Alta Capacidad', 19.90, 26, 11);
INSERT INTO public.products VALUES (111, 'Toner Compatible Samsung MLT-D111S Negro', 18.50, 20, 11);
INSERT INTO public.products VALUES (112, 'Tambor Imagen Compatible Brother DR-2400 Negro', 24.90, 16, 11);
INSERT INTO public.products VALUES (113, 'Papel Fotografico Brillo A4 200g Paquete 50 Hojas', 9.90, 30, 11);
INSERT INTO public.products VALUES (114, 'Bobina Papel Termico 80x80mm Pack 10 Rollos', 14.90, 25, 11);
INSERT INTO public.products VALUES (115, 'Router WiFi 6 ASUS RT-AX1800U Doble Banda AX1800', 69.90, 14, 12);
INSERT INTO public.products VALUES (116, 'Punto Acceso WiFi TP-Link EAP225 Omada AC1350 Techo', 64.90, 12, 12);
INSERT INTO public.products VALUES (117, 'Repetidor WiFi Mercusys ME30 AC1200 Enchufe Pared', 21.90, 24, 12);
INSERT INTO public.products VALUES (118, 'Switch No Gestionable Netgear GS305 5 Puertos Gigabit Metal', 18.90, 22, 12);
INSERT INTO public.products VALUES (119, 'Switch PoE TP-Link TL-SG1005P 5 Puertos Gigabit (4 PoE+)', 44.90, 15, 12);
INSERT INTO public.products VALUES (120, 'Tarjeta Red PCIe Gigabit Ethernet TP-Link TG-3468', 12.90, 26, 12);
INSERT INTO public.products VALUES (121, 'Adaptador USB WiFi Nano TP-Link Archer T2U AC600', 14.90, 28, 12);
INSERT INTO public.products VALUES (122, 'Adaptador PLC TP-Link TL-PA4010 KIT Powerline AV600', 34.90, 16, 12);
INSERT INTO public.products VALUES (123, 'Cable Red Bobina 100m UTP Cat6 Rigido Gris', 39.90, 12, 12);
INSERT INTO public.products VALUES (124, 'Bolsa 100 Conectores RJ45 Cat6 Transparentes', 8.90, 35, 12);
INSERT INTO public.products VALUES (125, 'Crimpadora Profesional RJ45 RJ11 con Pelacables', 14.90, 20, 12);
INSERT INTO public.products VALUES (126, 'Tester Comprobador Cables Red RJ45 y RJ11', 11.90, 22, 12);
INSERT INTO public.products VALUES (127, 'Cable Red Latiguillo RJ45 Cat6 UTP 0.5m Azul', 2.50, 60, 13);
INSERT INTO public.products VALUES (128, 'Cable Red Latiguillo RJ45 Cat6 UTP 2m Negro', 3.90, 55, 13);
INSERT INTO public.products VALUES (129, 'Cable Red Latiguillo RJ45 Cat6 UTP 5m Gris', 5.90, 40, 13);
INSERT INTO public.products VALUES (130, 'Cable Red Latiguillo RJ45 Cat6 UTP 15m Blanco', 11.90, 25, 13);
INSERT INTO public.products VALUES (131, 'Cable HDMI 2.0 4K 60Hz 3m Negro', 8.90, 38, 13);
INSERT INTO public.products VALUES (132, 'Cable HDMI 2.0 4K 60Hz 5m Negro', 11.90, 28, 13);
INSERT INTO public.products VALUES (133, 'Cable Mini HDMI a HDMI 1.5m Dorado', 7.90, 22, 13);
INSERT INTO public.products VALUES (134, 'Cable DisplayPort a HDMI 1.8m Unidireccional', 9.90, 25, 13);
INSERT INTO public.products VALUES (135, 'Cable VGA Macho-Macho 1.8m con Filtros Ferrita', 6.50, 30, 13);
INSERT INTO public.products VALUES (44, 'Tarjeta Grafica Gigabyte Radeon RX 7600 Gaming OC 8GB', 269.00, 11, 2);


--
-- Name: categories_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_category_id_seq', 13, true);


--
-- Name: products_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_product_id_seq', 135, true);


--
-- Name: categories categories_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_name_key UNIQUE (name);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (category_id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (product_id);


--
-- Name: products products_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(category_id);


--
-- PostgreSQL database dump complete
--

\unrestrict TcdaeFDCk70TP1bPQyg3JEC0zVUhnjQ3uRh4naqitJrWac8F60KDAJYG88xy82c

