--
-- PostgreSQL database dump
--

\restrict 3MyS5iQdw6AtcPOIfQc50OoehUgxT7xOc6u7br4wrujURh9ZslZNpJA5uRobzQh

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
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
-- Name: bronze; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA bronze;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: raw_customers; Type: TABLE; Schema: bronze; Owner: -
--

CREATE TABLE bronze.raw_customers (
    customer_id character varying(5),
    company_name character varying(40),
    contact_name character varying(30),
    contact_title character varying(30),
    address character varying(60),
    city character varying(15),
    region character varying(15),
    postal_code character varying(10),
    country character varying(15),
    phone character varying(24),
    fax character varying(24)
);


--
-- Name: raw_order_details; Type: TABLE; Schema: bronze; Owner: -
--

CREATE TABLE bronze.raw_order_details (
    order_id smallint,
    product_id smallint,
    unit_price real,
    quantity smallint,
    discount real
);


--
-- Name: raw_orders; Type: TABLE; Schema: bronze; Owner: -
--

CREATE TABLE bronze.raw_orders (
    order_id smallint,
    customer_id character varying(5),
    employee_id smallint,
    order_date date,
    required_date date,
    shipped_date date,
    ship_via smallint,
    freight real,
    ship_name character varying(40),
    ship_address character varying(60),
    ship_city character varying(15),
    ship_region character varying(15),
    ship_postal_code character varying(10),
    ship_country character varying(15)
);


--
-- Name: raw_products; Type: TABLE; Schema: bronze; Owner: -
--

CREATE TABLE bronze.raw_products (
    product_id smallint,
    product_name character varying(40),
    supplier_id smallint,
    category_id smallint,
    quantity_per_unit character varying(20),
    unit_price real,
    units_in_stock smallint,
    units_on_order smallint,
    reorder_level smallint,
    discontinued integer
);


--
-- PostgreSQL database dump complete
--

\unrestrict 3MyS5iQdw6AtcPOIfQc50OoehUgxT7xOc6u7br4wrujURh9ZslZNpJA5uRobzQh

