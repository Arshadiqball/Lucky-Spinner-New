--
-- PostgreSQL database dump
--

SET statement_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SET check_function_bodies = false;
SET client_min_messages = warning;

--
-- Name: plpgsql; Type: EXTENSION; Schema: -; Owner: 
--

CREATE EXTENSION IF NOT EXISTS plpgsql WITH SCHEMA pg_catalog;


--
-- Name: EXTENSION plpgsql; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION plpgsql IS 'PL/pgSQL procedural language';


SET search_path = public, pg_catalog;

SET default_tablespace = '';

SET default_with_oids = false;

--
-- Name: account_delete_request; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE account_delete_request (
    request_id bigint NOT NULL,
    user_id integer,
    request_date timestamp without time zone,
    request_key text,
    status integer DEFAULT 0
);


ALTER TABLE public.account_delete_request OWNER TO postgres;

--
-- Name: account_delete_request_request_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE account_delete_request_request_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.account_delete_request_request_id_seq OWNER TO postgres;

--
-- Name: account_delete_request_request_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE account_delete_request_request_id_seq OWNED BY account_delete_request.request_id;


--
-- Name: action_master; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE action_master (
    action_id bigint NOT NULL,
    action_name character varying(100),
    action_status integer
);


ALTER TABLE public.action_master OWNER TO postgres;

--
-- Name: action_master_action_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE action_master_action_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.action_master_action_id_seq OWNER TO postgres;

--
-- Name: action_master_action_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE action_master_action_id_seq OWNED BY action_master.action_id;


--
-- Name: admin_audit_trial; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE admin_audit_trial (
    audit_id bigint NOT NULL,
    admin_id integer,
    entity_id integer,
    audit_time timestamp without time zone,
    audit_note text,
    module_id integer,
    action_id integer,
    menu_id integer
);


ALTER TABLE public.admin_audit_trial OWNER TO postgres;

--
-- Name: admin_audit_trial_audit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE admin_audit_trial_audit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.admin_audit_trial_audit_id_seq OWNER TO postgres;

--
-- Name: admin_audit_trial_audit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE admin_audit_trial_audit_id_seq OWNED BY admin_audit_trial.audit_id;


--
-- Name: admin_basics; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE admin_basics (
    id bigint NOT NULL,
    email_id character varying(200),
    address text,
    phone_no character varying(20),
    date timestamp without time zone,
    fb_link text,
    twitter_link text,
    google_link text,
    youtube_link text,
    insta_link text,
    android_app_link text,
    ios_app_link text,
    whatsapp_no text,
    linked_in character varying,
    download_content character varying(300),
    download_content_arabic character varying(300),
    business_hours text,
    holidays text,
    min_car_price integer DEFAULT 0
);


ALTER TABLE public.admin_basics OWNER TO postgres;

--
-- Name: admin_basics_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE admin_basics_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.admin_basics_id_seq OWNER TO postgres;

--
-- Name: admin_basics_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE admin_basics_id_seq OWNED BY admin_basics.id;


--
-- Name: admin_menu; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE admin_menu (
    admin_menu_id bigint NOT NULL,
    admin_menu_name character varying(100),
    admin_menu_status integer
);


ALTER TABLE public.admin_menu OWNER TO postgres;

--
-- Name: admin_menu_admin_menu_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE admin_menu_admin_menu_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.admin_menu_admin_menu_id_seq OWNER TO postgres;

--
-- Name: admin_menu_admin_menu_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE admin_menu_admin_menu_id_seq OWNED BY admin_menu.admin_menu_id;


--
-- Name: admin_user; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE admin_user (
    admin_user_id bigint NOT NULL,
    admin_user_email character varying(100),
    admin_user_status integer,
    admin_user_created_date timestamp without time zone,
    admin_user_password character varying(100),
    admin_user_name character varying(50),
    admin_first_name character varying(100),
    admin_last_name character varying(100),
    designation_id integer,
    is_root_user smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.admin_user OWNER TO postgres;

--
-- Name: admin_user_admin_user_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE admin_user_admin_user_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.admin_user_admin_user_seq OWNER TO postgres;

--
-- Name: admin_user_admin_user_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE admin_user_admin_user_seq OWNED BY admin_user.admin_user_id;


--
-- Name: amenities; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE amenities (
    amenities_id integer NOT NULL,
    amenities_name character varying,
    status integer,
    created_date time with time zone
);


ALTER TABLE public.amenities OWNER TO postgres;

--
-- Name: amenities_amenities_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE amenities_amenities_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.amenities_amenities_id_seq OWNER TO postgres;

--
-- Name: amenities_amenities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE amenities_amenities_id_seq OWNED BY amenities.amenities_id;


--
-- Name: api_currency_values; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE api_currency_values (
    id integer NOT NULL,
    currency_name character varying(3),
    currency_value character varying(30),
    updated_date_time timestamp without time zone,
    is_base_currency integer DEFAULT 0,
    status integer DEFAULT 1
);


ALTER TABLE public.api_currency_values OWNER TO postgres;

--
-- Name: COLUMN api_currency_values.is_base_currency; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN api_currency_values.is_base_currency IS '1 - base currency';


--
-- Name: COLUMN api_currency_values.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN api_currency_values.status IS '1 - Active, 0 - Inactive';


--
-- Name: api_currency_values_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE api_currency_values_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_currency_values_id_seq OWNER TO postgres;

--
-- Name: api_currency_values_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE api_currency_values_id_seq OWNED BY api_currency_values.id;


--
-- Name: app_homer_offer_popup; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE app_homer_offer_popup (
    ahop_id integer,
    ahop_name character varying(100) NOT NULL,
    ahop_target character varying(100) NOT NULL,
    ahop_url character varying(100) NOT NULL,
    ahop_language_code integer,
    ahop_status integer,
    ahop_brand_id integer,
    ahop_created_date timestamp without time zone,
    ahop_image character varying(100),
    ahop_type integer,
    ahop_type_id character varying(100)
);


ALTER TABLE public.app_homer_offer_popup OWNER TO postgres;

--
-- Name: app_user; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE app_user (
    id bigint NOT NULL,
    user_id character varying(100),
    password character varying(100)
);


ALTER TABLE public.app_user OWNER TO postgres;

--
-- Name: app_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE app_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.app_user_id_seq OWNER TO postgres;

--
-- Name: app_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE app_user_id_seq OWNED BY app_user.id;


--
-- Name: architect_request; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE architect_request (
    request_id bigint NOT NULL,
    project_id bigint NOT NULL,
    architect_user_id bigint NOT NULL,
    price character varying(100) NOT NULL,
    description text,
    status smallint DEFAULT 0 NOT NULL,
    cancel_status smallint DEFAULT 0 NOT NULL,
    boq_status smallint DEFAULT 0 NOT NULL,
    design_status smallint DEFAULT 0 NOT NULL,
    boq_design_approval_status smallint DEFAULT 0 NOT NULL,
    boq_design_cancel_status smallint DEFAULT 0 NOT NULL,
    tender_upload_status smallint DEFAULT 0 NOT NULL,
    action_time timestamp without time zone NOT NULL,
    price_type integer DEFAULT 0
);


ALTER TABLE public.architect_request OWNER TO postgres;

--
-- Name: architect_request_images; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE architect_request_images (
    request_image_id integer NOT NULL,
    request_id integer,
    image_path text,
    created_at timestamp without time zone
);


ALTER TABLE public.architect_request_images OWNER TO postgres;

--
-- Name: architect_request_images_request_image_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE architect_request_images_request_image_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.architect_request_images_request_image_id_seq OWNER TO postgres;

--
-- Name: architect_request_images_request_image_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE architect_request_images_request_image_id_seq OWNED BY architect_request_images.request_image_id;


--
-- Name: architect_request_request_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE architect_request_request_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.architect_request_request_id_seq OWNER TO postgres;

--
-- Name: architect_request_request_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE architect_request_request_id_seq OWNED BY architect_request.request_id;


--
-- Name: article_type; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE article_type (
    article_type_id bigint NOT NULL,
    article_type_language_code integer,
    article_type_status integer,
    article_type_desc character varying(100),
    article_type_uid character varying(100)
);


ALTER TABLE public.article_type OWNER TO postgres;

--
-- Name: article_type_article_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE article_type_article_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.article_type_article_type_id_seq OWNER TO postgres;

--
-- Name: article_type_article_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE article_type_article_type_id_seq OWNED BY article_type.article_type_id;


--
-- Name: articles; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE articles (
    articles_type_id integer,
    articles_language_code integer,
    articles_desc text,
    articles_status integer,
    articles_created_date timestamp without time zone,
    articles_updated_date timestamp without time zone,
    articles_id integer,
    meta_title text,
    meta_keyword text,
    meta_description text
);


ALTER TABLE public.articles OWNER TO postgres;

--
-- Name: articles_social; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE articles_social (
    articles_type_id integer,
    articles_language_code integer,
    articles_desc text,
    articles_status integer,
    articles_created_date timestamp without time zone,
    articles_updated_date timestamp without time zone,
    articles_id integer
);


ALTER TABLE public.articles_social OWNER TO postgres;

--
-- Name: articles_type_social; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE articles_type_social (
    article_type_id bigint DEFAULT nextval('article_type_article_type_id_seq'::regclass) NOT NULL,
    article_type_language_code integer,
    article_type_status integer,
    article_type_desc character varying(100)
);


ALTER TABLE public.articles_type_social OWNER TO postgres;

--
-- Name: attribute; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE attribute (
    attribute_id bigint NOT NULL,
    attribute_name character varying(100),
    attribute_status integer,
    attribute_created_date timestamp without time zone,
    attribute_name_arabic character varying(1000),
    attribute_type bigint,
    is_deleted smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.attribute OWNER TO postgres;

--
-- Name: attribute_attribute_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE attribute_attribute_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.attribute_attribute_id_seq OWNER TO postgres;

--
-- Name: attribute_attribute_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE attribute_attribute_id_seq OWNED BY attribute.attribute_id;


--
-- Name: attribute_category_map; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE attribute_category_map (
    attribute_category_map_id bigint NOT NULL,
    attribute_id bigint NOT NULL,
    category_id bigint NOT NULL
);


ALTER TABLE public.attribute_category_map OWNER TO postgres;

--
-- Name: attribute_category_map_attribute_category_map_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE attribute_category_map_attribute_category_map_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.attribute_category_map_attribute_category_map_id_seq OWNER TO postgres;

--
-- Name: attribute_category_map_attribute_category_map_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE attribute_category_map_attribute_category_map_id_seq OWNED BY attribute_category_map.attribute_category_map_id;


--
-- Name: attribute_category_map_attribute_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE attribute_category_map_attribute_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.attribute_category_map_attribute_id_seq OWNER TO postgres;

--
-- Name: attribute_category_map_attribute_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE attribute_category_map_attribute_id_seq OWNED BY attribute_category_map.attribute_id;


--
-- Name: attribute_category_map_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE attribute_category_map_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.attribute_category_map_category_id_seq OWNER TO postgres;

--
-- Name: attribute_category_map_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE attribute_category_map_category_id_seq OWNED BY attribute_category_map.category_id;


--
-- Name: attribute_type; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE attribute_type (
    attribute_type_id bigint NOT NULL,
    attribute_type_name character varying(100),
    attribute_type_uid character varying(20),
    attribute_type_status smallint DEFAULT 1 NOT NULL
);


ALTER TABLE public.attribute_type OWNER TO postgres;

--
-- Name: attribute_type_attribute_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE attribute_type_attribute_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.attribute_type_attribute_type_id_seq OWNER TO postgres;

--
-- Name: attribute_type_attribute_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE attribute_type_attribute_type_id_seq OWNED BY attribute_type.attribute_type_id;


--
-- Name: attribute_values; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE attribute_values (
    attribute_values_id bigint NOT NULL,
    attribute_id integer,
    attribute_values character varying(100),
    attribute_values_arabic character varying(1000),
    attribute_value_in smallint DEFAULT 1,
    attribute_value_color character varying(30),
    attribute_value_label character varying(100),
    attribute_value_label_arabic character varying(300),
    attribute_value_image character varying(100),
    is_deleted smallint DEFAULT 0 NOT NULL,
    attribute_value_sort_order integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.attribute_values OWNER TO postgres;

--
-- Name: attribute_values_attribute_values_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE attribute_values_attribute_values_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.attribute_values_attribute_values_id_seq OWNER TO postgres;

--
-- Name: attribute_values_attribute_values_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE attribute_values_attribute_values_id_seq OWNED BY attribute_values.attribute_values_id;


--
-- Name: bank_master; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE bank_master (
    bank_id bigint NOT NULL,
    bank_name character varying(100) NOT NULL,
    bank_name_arabic character varying(500)
);


ALTER TABLE public.bank_master OWNER TO postgres;

--
-- Name: bank_master_bank_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE bank_master_bank_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.bank_master_bank_id_seq OWNER TO postgres;

--
-- Name: bank_master_bank_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE bank_master_bank_id_seq OWNED BY bank_master.bank_id;


--
-- Name: bank_offers; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE bank_offers (
    offer_id integer NOT NULL,
    bank_id integer,
    offer_title character varying(1500),
    offer_description text,
    offer_image text,
    offer_status integer DEFAULT 0,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.bank_offers OWNER TO postgres;

--
-- Name: bank_offers_offer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE bank_offers_offer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.bank_offers_offer_id_seq OWNER TO postgres;

--
-- Name: bank_offers_offer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE bank_offers_offer_id_seq OWNED BY bank_offers.offer_id;


--
-- Name: banner_images; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE banner_images (
    bi_id integer,
    bi_name character varying(100) NOT NULL,
    bi_target character varying(100) NOT NULL,
    bi_url character varying(2000) NOT NULL,
    bi_language_code integer,
    bi_status integer,
    bi_created_date timestamp without time zone,
    bi_image character varying(100)
);


ALTER TABLE public.banner_images OWNER TO postgres;

--
-- Name: banner_images_app; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE banner_images_app (
    bi_id integer,
    bi_name character varying(100) NOT NULL,
    bi_target character varying(100) NOT NULL,
    bi_url character varying(100) NOT NULL,
    bi_language_code integer,
    bi_status integer,
    bi_created_date timestamp without time zone,
    bi_image character varying(100),
    bi_type integer,
    bi_type_id character varying(100)
);


ALTER TABLE public.banner_images_app OWNER TO postgres;

--
-- Name: banner_images_app_bi_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE banner_images_app_bi_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.banner_images_app_bi_type_id_seq OWNER TO postgres;

--
-- Name: banner_images_app_bi_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE banner_images_app_bi_type_id_seq OWNED BY banner_images_app.bi_type_id;


--
-- Name: bidding; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE bidding (
    bidding_id bigint NOT NULL,
    tender_id bigint NOT NULL,
    contractor_id bigint NOT NULL,
    bidding_amount double precision NOT NULL,
    bid_status character varying(10) DEFAULT 0 NOT NULL,
    action_time timestamp without time zone NOT NULL
);


ALTER TABLE public.bidding OWNER TO postgres;

--
-- Name: bidding_bidding_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE bidding_bidding_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.bidding_bidding_id_seq OWNER TO postgres;

--
-- Name: bidding_bidding_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE bidding_bidding_id_seq OWNED BY bidding.bidding_id;


--
-- Name: body_conditions; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE body_conditions (
    body_condition_id integer,
    body_condition text,
    bc_language_code integer,
    bc_status integer,
    created_at timestamp without time zone,
    vehicle_type integer
);


ALTER TABLE public.body_conditions OWNER TO postgres;

--
-- Name: boq_design_architect; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE boq_design_architect (
    architect_upload_id bigint NOT NULL,
    architect_req_id bigint NOT NULL,
    upload_type character varying(100) NOT NULL,
    uploads character varying(100) NOT NULL,
    status integer NOT NULL,
    action_time timestamp without time zone NOT NULL
);


ALTER TABLE public.boq_design_architect OWNER TO postgres;

--
-- Name: boq_design_architect_architect_upload_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE boq_design_architect_architect_upload_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.boq_design_architect_architect_upload_id_seq OWNER TO postgres;

--
-- Name: boq_design_architect_architect_upload_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE boq_design_architect_architect_upload_id_seq OWNED BY boq_design_architect.architect_upload_id;


--
-- Name: boq_uploads; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE boq_uploads (
    boq_id bigint NOT NULL,
    request_id bigint NOT NULL,
    boq_upload character varying(150) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    action_time timestamp without time zone NOT NULL
);


ALTER TABLE public.boq_uploads OWNER TO postgres;

--
-- Name: boq_uploads_boq_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE boq_uploads_boq_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.boq_uploads_boq_id_seq OWNER TO postgres;

--
-- Name: boq_uploads_boq_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE boq_uploads_boq_id_seq OWNED BY boq_uploads.boq_id;


--
-- Name: boq_uploads_doc; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE boq_uploads_doc (
    boq_id bigint NOT NULL,
    request_id bigint NOT NULL,
    boq_upload_doc text NOT NULL,
    status integer NOT NULL,
    action_time timestamp without time zone NOT NULL
);


ALTER TABLE public.boq_uploads_doc OWNER TO postgres;

--
-- Name: boq_uploads_doc_boq_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE boq_uploads_doc_boq_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.boq_uploads_doc_boq_id_seq OWNER TO postgres;

--
-- Name: boq_uploads_doc_boq_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE boq_uploads_doc_boq_id_seq OWNED BY boq_uploads_doc.boq_id;


--
-- Name: brand; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE brand (
    brand_id integer,
    brand_name character varying(100) NOT NULL,
    brand_language_code integer,
    brand_status integer,
    brand_created_date timestamp without time zone,
    brand_logo character varying(100),
    vehicle_type_id bigint
);


ALTER TABLE public.brand OWNER TO postgres;

--
-- Name: brand_slider_images_app; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE brand_slider_images_app (
    bsi_id integer,
    bsi_name character varying(100) NOT NULL,
    bsi_target character varying(100) NOT NULL,
    bsi_url character varying(100) NOT NULL,
    bsi_language_code integer,
    bsi_status integer,
    bsi_brand_id integer,
    bsi_created_date timestamp without time zone,
    bsi_image character varying(100),
    bsi_type integer,
    bsi_type_id character varying(100)
);


ALTER TABLE public.brand_slider_images_app OWNER TO postgres;

--
-- Name: brandbanner_images_app; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE brandbanner_images_app (
    bi_id integer,
    bi_name character varying(100) NOT NULL,
    bi_target character varying(100) NOT NULL,
    bi_url character varying(100) NOT NULL,
    bi_language_code integer,
    bi_status integer,
    bi_created_date timestamp without time zone,
    bi_image character varying(100),
    bi_type integer,
    bi_type_id character varying(100)
);


ALTER TABLE public.brandbanner_images_app OWNER TO postgres;

--
-- Name: brandbanner_images_app_bi_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE brandbanner_images_app_bi_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.brandbanner_images_app_bi_type_id_seq OWNER TO postgres;

--
-- Name: brandbanner_images_app_bi_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE brandbanner_images_app_bi_type_id_seq OWNED BY brandbanner_images_app.bi_type_id;


--
-- Name: bulk_notifications; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE bulk_notifications (
    id integer NOT NULL,
    title text,
    description text,
    image text,
    date date,
    status bigint,
    url character varying(2048)
);


ALTER TABLE public.bulk_notifications OWNER TO postgres;

--
-- Name: bulk_notifications_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE bulk_notifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.bulk_notifications_id_seq OWNER TO postgres;

--
-- Name: bulk_notifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE bulk_notifications_id_seq OWNED BY bulk_notifications.id;


--
-- Name: buy_a_car; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE buy_a_car (
    id integer NOT NULL,
    first_name text,
    last_name text,
    email text,
    phone text,
    message text,
    status integer,
    created_at timestamp without time zone,
    enquiry_from integer DEFAULT 1
);


ALTER TABLE public.buy_a_car OWNER TO postgres;

--
-- Name: COLUMN buy_a_car.enquiry_from; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN buy_a_car.enquiry_from IS '1- via-contact-us

2- via-buy-a-car';


--
-- Name: buy_a_car_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE buy_a_car_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.buy_a_car_id_seq OWNER TO postgres;

--
-- Name: buy_a_car_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE buy_a_car_id_seq OWNED BY buy_a_car.id;


--
-- Name: buynow_cart; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE buynow_cart (
    cart_id integer NOT NULL,
    user_id integer,
    product_id integer,
    product_attribute_id integer,
    order_placed integer,
    quantity integer,
    cart_created_date timestamp without time zone,
    anonimous_id character varying(100),
    celebrity_id integer
);


ALTER TABLE public.buynow_cart OWNER TO postgres;

--
-- Name: buynow_cart_cart_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE buynow_cart_cart_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.buynow_cart_cart_id_seq OWNER TO postgres;

--
-- Name: buynow_cart_cart_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE buynow_cart_cart_id_seq OWNED BY buynow_cart.cart_id;


--
-- Name: campaigns; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE campaigns (
    campaigns_id bigint NOT NULL,
    campaigns_title character varying(200),
    campaigns_date date,
    campaigns_time time without time zone,
    campaigns_qty double precision,
    campaigns_desc character varying(1000),
    campaigns_image character varying(100),
    product_id integer,
    campaigns_title_arabic character varying(300),
    country_id integer,
    campaigns_status integer DEFAULT 0
);


ALTER TABLE public.campaigns OWNER TO postgres;

--
-- Name: COLUMN campaigns.campaigns_status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN campaigns.campaigns_status IS '0=pending,1=cancelled,2=closed';


--
-- Name: campaigns_campaigns_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE campaigns_campaigns_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.campaigns_campaigns_id_seq OWNER TO postgres;

--
-- Name: campaigns_campaigns_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE campaigns_campaigns_id_seq OWNED BY campaigns.campaigns_id;


--
-- Name: car_body_type; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE car_body_type (
    body_id integer,
    body_type text,
    body_type_icon text,
    body_type_status integer,
    body_type_language_code integer,
    created_at timestamp without time zone
);


ALTER TABLE public.car_body_type OWNER TO postgres;

SET default_with_oids = true;

--
-- Name: car_extras; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE car_extras (
    car_extras_id bigint NOT NULL,
    car_id integer,
    extras_id integer
);


ALTER TABLE public.car_extras OWNER TO postgres;

--
-- Name: car_extras_car_extras_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE car_extras_car_extras_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.car_extras_car_extras_id_seq OWNER TO postgres;

--
-- Name: car_extras_car_extras_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE car_extras_car_extras_id_seq OWNED BY car_extras.car_extras_id;


SET default_with_oids = false;

--
-- Name: car_features; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE car_features (
    features_id integer NOT NULL,
    feature text,
    feature_language_code integer,
    feature_status integer,
    created_at timestamp without time zone
);


ALTER TABLE public.car_features OWNER TO postgres;

SET default_with_oids = true;

--
-- Name: car_features_list; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE car_features_list (
    car_feature_id bigint NOT NULL,
    car_id integer,
    feature_id integer
);


ALTER TABLE public.car_features_list OWNER TO postgres;

--
-- Name: car_features_list_car_feature_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE car_features_list_car_feature_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.car_features_list_car_feature_id_seq OWNER TO postgres;

--
-- Name: car_features_list_car_feature_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE car_features_list_car_feature_id_seq OWNED BY car_features_list.car_feature_id;


--
-- Name: car_image; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE car_image (
    car_image_id bigint NOT NULL,
    car_id integer,
    image text,
    is_default integer DEFAULT 0,
    is_vip_image integer DEFAULT 0,
    status integer DEFAULT 1,
    is_app_image integer DEFAULT 0
);


ALTER TABLE public.car_image OWNER TO postgres;

--
-- Name: car_image_car_image_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE car_image_car_image_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.car_image_car_image_id_seq OWNER TO postgres;

--
-- Name: car_image_car_image_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE car_image_car_image_id_seq OWNED BY car_image.car_image_id;


SET default_with_oids = false;

--
-- Name: car_models; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE car_models (
    model_id integer,
    title text,
    make_id integer,
    created_at timestamp without time zone,
    model_language_code integer,
    model_status integer
);


ALTER TABLE public.car_models OWNER TO postgres;

--
-- Name: car_property_master; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE car_property_master (
    property_id integer NOT NULL,
    property_name text,
    property_image text,
    order_id integer,
    status integer
);


ALTER TABLE public.car_property_master OWNER TO postgres;

--
-- Name: car_property_master_property_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE car_property_master_property_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.car_property_master_property_id_seq OWNER TO postgres;

--
-- Name: car_property_master_property_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE car_property_master_property_id_seq OWNED BY car_property_master.property_id;


--
-- Name: car_specs; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE car_specs (
    id integer NOT NULL,
    spec_language_id integer,
    spec_name text,
    status integer DEFAULT 1
);


ALTER TABLE public.car_specs OWNER TO postgres;

--
-- Name: car_specs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE car_specs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.car_specs_id_seq OWNER TO postgres;

--
-- Name: car_specs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE car_specs_id_seq OWNED BY car_specs.id;


SET default_with_oids = true;

--
-- Name: cars; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE cars (
    car_id bigint NOT NULL,
    title_eng text,
    title_arb text,
    make_id integer,
    model_id integer,
    body_type_id integer,
    fuel_type_id integer,
    color_id integer,
    cylinders integer,
    hoursepower integer,
    warranty text,
    country_id integer,
    transmission_id integer,
    description_eng text,
    desciption_arb text,
    created_at timestamp without time zone,
    kilometer text,
    price double precision,
    car_status integer,
    car_type integer,
    year_of_model text,
    body_condition_id integer,
    mechanical_condition_id integer,
    user_id bigint,
    fuel_economy text,
    car_vender_id bigint,
    is_featured_ad integer DEFAULT 0,
    is_vip_ad integer DEFAULT 0,
    is_latest_car integer DEFAULT 0,
    car_spec integer DEFAULT 0,
    doors integer,
    seater integer,
    is_deleted integer DEFAULT 0,
    city_id integer,
    vip_title text,
    terms_and_conditions integer DEFAULT 0,
    mileage_unit integer DEFAULT 1,
    phone_number character varying,
    wheels_id integer,
    drive_system_id integer,
    vehicle_location text,
    engine_cc_id integer,
    seller_type integer,
    capacity_weight character varying,
    boat_age character varying,
    boat_length character varying,
    vehicle_category integer DEFAULT 1
);


ALTER TABLE public.cars OWNER TO postgres;

--
-- Name: COLUMN cars.mileage_unit; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN cars.mileage_unit IS '1-KM, 2-Miles';


--
-- Name: COLUMN cars.vehicle_category; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN cars.vehicle_category IS '1-CAR, 2-BIKE, 3-TRUCK, 4-BOAT';


--
-- Name: cars_car_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE cars_car_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cars_car_id_seq OWNER TO postgres;

--
-- Name: cars_car_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE cars_car_id_seq OWNED BY cars.car_id;


SET default_with_oids = false;

--
-- Name: cart; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE cart (
    cart_id bigint NOT NULL,
    user_id integer,
    product_id integer,
    product_attribute_id integer,
    order_placed integer,
    quantity integer,
    cart_created_date timestamp without time zone,
    anonimous_id character varying(500),
    delivery_type integer,
    checkout_status integer DEFAULT 0,
    buy_now integer DEFAULT 0,
    seller_id integer DEFAULT 0,
    tailor_request smallint DEFAULT 0 NOT NULL,
    measurement_id bigint,
    comment text,
    cart_key character varying(200)
);


ALTER TABLE public.cart OWNER TO postgres;

--
-- Name: COLUMN cart.delivery_type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN cart.delivery_type IS '0=pickup from store 1=deivery to home';


--
-- Name: cart_cart_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE cart_cart_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cart_cart_id_seq OWNER TO postgres;

--
-- Name: cart_cart_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE cart_cart_id_seq OWNED BY cart.cart_id;


--
-- Name: cart_user_attribute_value; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE cart_user_attribute_value (
    cart_user_attribute_value_id bigint NOT NULL,
    cart_id bigint NOT NULL,
    attribute_id bigint NOT NULL,
    attribute_value_id bigint NOT NULL,
    attribute_value character varying(100) NOT NULL,
    extra_price double precision DEFAULT 0
);


ALTER TABLE public.cart_user_attribute_value OWNER TO postgres;

--
-- Name: cart_user_attribute_value_cart_user_attribute_value_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE cart_user_attribute_value_cart_user_attribute_value_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cart_user_attribute_value_cart_user_attribute_value_id_seq OWNER TO postgres;

--
-- Name: cart_user_attribute_value_cart_user_attribute_value_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE cart_user_attribute_value_cart_user_attribute_value_id_seq OWNED BY cart_user_attribute_value.cart_user_attribute_value_id;


--
-- Name: cash_point_transaction; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE cash_point_transaction (
    cp_transaction_id bigint NOT NULL,
    from_user_id integer NOT NULL,
    to_user_id integer NOT NULL,
    amount double precision,
    otp integer,
    transfer_started_at timestamp without time zone
);


ALTER TABLE public.cash_point_transaction OWNER TO postgres;

--
-- Name: cash_point_transaction_cp_transaction_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE cash_point_transaction_cp_transaction_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cash_point_transaction_cp_transaction_id_seq OWNER TO postgres;

--
-- Name: cash_point_transaction_cp_transaction_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE cash_point_transaction_cp_transaction_id_seq OWNED BY cash_point_transaction.cp_transaction_id;


--
-- Name: cash_points; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE cash_points (
    cash_points_id integer NOT NULL,
    cp_user_id integer,
    cp_status integer,
    cp_date timestamp without time zone,
    used_earned_points double precision,
    order_block_id integer,
    transfer_id integer,
    cp_description text,
    coupon_id integer,
    invitee_user_id bigint
);


ALTER TABLE public.cash_points OWNER TO postgres;

--
-- Name: cash_points_cash_points_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE cash_points_cash_points_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cash_points_cash_points_id_seq OWNER TO postgres;

--
-- Name: cash_points_cash_points_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE cash_points_cash_points_id_seq OWNED BY cash_points.cash_points_id;


--
-- Name: cash_points_transfer; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE cash_points_transfer (
    cp_transfer_id bigint NOT NULL,
    from_user_id integer NOT NULL,
    to_user_id integer NOT NULL,
    transfer_date timestamp without time zone NOT NULL,
    points_transfered double precision DEFAULT 0 NOT NULL,
    single_point_value double precision DEFAULT 0
);


ALTER TABLE public.cash_points_transfer OWNER TO postgres;

--
-- Name: cash_points_transfer_cp_transfer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE cash_points_transfer_cp_transfer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cash_points_transfer_cp_transfer_id_seq OWNER TO postgres;

--
-- Name: cash_points_transfer_cp_transfer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE cash_points_transfer_cp_transfer_id_seq OWNED BY cash_points_transfer.cp_transfer_id;


--
-- Name: category; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE category (
    category_id integer NOT NULL,
    category_name character varying(100),
    category_language_code integer NOT NULL,
    category_status integer,
    category_created_date timestamp without time zone,
    category_updated_date timestamp without time zone,
    category_parent_id integer,
    category_icon character varying(30),
    category_commission double precision,
    category_app_icon character varying(100),
    category_hot integer DEFAULT 0,
    category_banner_image character varying(100),
    sort_order integer,
    meta_title text,
    meta_keyword text,
    meta_description text,
    allow_product_listing integer,
    category_uid character varying(30),
    category_app_action smallint DEFAULT 1 NOT NULL,
    measurement_required smallint DEFAULT 0 NOT NULL,
    category_gender character varying(10),
    allow_attributes smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.category OWNER TO postgres;

--
-- Name: chat; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE chat (
    chat_id integer NOT NULL,
    reciever_id bigint,
    sender_id bigint,
    chat_message text,
    chat_status integer,
    chat_started_time character varying(20)
);


ALTER TABLE public.chat OWNER TO postgres;

--
-- Name: chat_chat_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE chat_chat_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.chat_chat_id_seq OWNER TO postgres;

--
-- Name: chat_chat_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE chat_chat_id_seq OWNED BY chat.chat_id;


--
-- Name: chat_messages; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE chat_messages (
    id bigint NOT NULL,
    sender_id bigint,
    receiver_id bigint,
    message text,
    view character varying(50),
    receiver_delete character varying(50),
    sender_delete character varying(50),
    report character varying(50),
    type character varying(50),
    lat character varying(255),
    lon character varying(255),
    date_added timestamp without time zone
);


ALTER TABLE public.chat_messages OWNER TO postgres;

--
-- Name: COLUMN chat_messages.view; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN chat_messages.view IS 'Y/N';


--
-- Name: COLUMN chat_messages.receiver_delete; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN chat_messages.receiver_delete IS 'Y/N';


--
-- Name: COLUMN chat_messages.sender_delete; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN chat_messages.sender_delete IS 'Y/N';


--
-- Name: COLUMN chat_messages.report; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN chat_messages.report IS 'Y/N';


--
-- Name: COLUMN chat_messages.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN chat_messages.type IS 'M/L';


--
-- Name: COLUMN chat_messages.lat; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN chat_messages.lat IS 'lattitude';


--
-- Name: COLUMN chat_messages.lon; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN chat_messages.lon IS 'longitude';


--
-- Name: chat_messages_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE chat_messages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.chat_messages_id_seq OWNER TO postgres;

--
-- Name: chat_messages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE chat_messages_id_seq OWNED BY chat_messages.id;


--
-- Name: city; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE city (
    city_name character varying(100) NOT NULL,
    city_language_code integer,
    city_status integer,
    city_created_date timestamp without time zone,
    city_id integer,
    city_country_id integer
);


ALTER TABLE public.city OWNER TO postgres;

--
-- Name: color; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE color (
    color_id integer,
    color_name text,
    color_language_code integer,
    color_status integer,
    created_at timestamp without time zone
);


ALTER TABLE public.color OWNER TO postgres;

--
-- Name: config; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE config (
    config_key character varying(100) NOT NULL,
    config_value character varying(100) NOT NULL,
    config_status smallint DEFAULT 1,
    created_date timestamp without time zone,
    updated_date timestamp without time zone
);


ALTER TABLE public.config OWNER TO postgres;

--
-- Name: contact_us; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE contact_us (
    id bigint NOT NULL,
    name character varying(300),
    email character varying(300),
    mobile_number character varying(300),
    message text,
    date timestamp without time zone DEFAULT now()
);


ALTER TABLE public.contact_us OWNER TO postgres;

--
-- Name: contact_us_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE contact_us_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.contact_us_id_seq OWNER TO postgres;

--
-- Name: contact_us_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE contact_us_id_seq OWNED BY contact_us.id;


--
-- Name: contractor_type; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE contractor_type (
    contractor_type_id bigint NOT NULL,
    contractor_type_name character varying(150) NOT NULL,
    contractor_type_name_arb character varying(150) NOT NULL,
    contractor_type_status smallint DEFAULT 1 NOT NULL,
    added_date timestamp without time zone NOT NULL
);


ALTER TABLE public.contractor_type OWNER TO postgres;

--
-- Name: contractor_type_contractor_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE contractor_type_contractor_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.contractor_type_contractor_type_id_seq OWNER TO postgres;

--
-- Name: contractor_type_contractor_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE contractor_type_contractor_type_id_seq OWNED BY contractor_type.contractor_type_id;


--
-- Name: country; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE country (
    country_name character varying(100) NOT NULL,
    country_language_code integer,
    country_status integer,
    country_dial_code character varying(5),
    country_created_date timestamp without time zone,
    country_id integer,
    country_logo text,
    currency_name text,
    iso_name text
);


ALTER TABLE public.country OWNER TO postgres;

--
-- Name: coupon; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE coupon (
    coupon_id bigint NOT NULL,
    coupon_title character varying(1000),
    coupon_description text,
    coupon_end_date date,
    coupon_amount double precision,
    coupon_minimum_spend double precision,
    coupon_maximum_spend double precision,
    coupon_usage_percoupon double precision,
    coupon_usage_perx double precision,
    coupon_usage_peruser double precision,
    coupon_created_date timestamp without time zone,
    coupon_vender_id integer,
    coupon_code character varying(50) NOT NULL,
    coupon_status integer,
    individual_use smallint DEFAULT 0
);


ALTER TABLE public.coupon OWNER TO postgres;

--
-- Name: coupon_products; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE coupon_products (
    coupon_products_id bigint NOT NULL,
    coupon_products_coupon_id integer,
    coupon_products_product_id integer
);


ALTER TABLE public.coupon_products OWNER TO postgres;

--
-- Name: coupon_products_coupon_products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE coupon_products_coupon_products_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.coupon_products_coupon_products_id_seq OWNER TO postgres;

--
-- Name: coupon_products_coupon_products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE coupon_products_coupon_products_id_seq OWNED BY coupon_products.coupon_products_id;


--
-- Name: coupon_category; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE coupon_category (
    coupon_category_id bigint DEFAULT nextval('coupon_products_coupon_products_id_seq'::regclass) NOT NULL,
    coupon_category_coupon_id integer,
    coupon_category_category_id integer
);


ALTER TABLE public.coupon_category OWNER TO postgres;

--
-- Name: coupon_coupon_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE coupon_coupon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.coupon_coupon_id_seq OWNER TO postgres;

--
-- Name: coupon_coupon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE coupon_coupon_id_seq OWNED BY coupon.coupon_id;


--
-- Name: coupon_usage; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE coupon_usage (
    coupon_usage_id bigint NOT NULL,
    coupon_id integer NOT NULL,
    coupon_used_by integer NOT NULL,
    used_date timestamp without time zone
);


ALTER TABLE public.coupon_usage OWNER TO postgres;

--
-- Name: coupon_usage_coupon_usage_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE coupon_usage_coupon_usage_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.coupon_usage_coupon_usage_id_seq OWNER TO postgres;

--
-- Name: coupon_usage_coupon_usage_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE coupon_usage_coupon_usage_id_seq OWNED BY coupon_usage.coupon_usage_id;


--
-- Name: currencies; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE currencies (
    currency_id integer NOT NULL,
    currency_name character varying(256) NOT NULL,
    currency_symbol character varying(50),
    currency_code character varying(5) NOT NULL,
    status smallint DEFAULT 1 NOT NULL
);


ALTER TABLE public.currencies OWNER TO postgres;

--
-- Name: currencies_currency_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE currencies_currency_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.currencies_currency_id_seq OWNER TO postgres;

--
-- Name: currencies_currency_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE currencies_currency_id_seq OWNED BY currencies.currency_id;


--
-- Name: currency_rates; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE currency_rates (
    currency_rate_id integer NOT NULL,
    from_currency_code character varying(5),
    to_currency_code character varying(5),
    api_rate double precision DEFAULT 0,
    last_updated_at integer
);


ALTER TABLE public.currency_rates OWNER TO postgres;

--
-- Name: currency_rates_currency_rate_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE currency_rates_currency_rate_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.currency_rates_currency_rate_id_seq OWNER TO postgres;

--
-- Name: currency_rates_currency_rate_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE currency_rates_currency_rate_id_seq OWNED BY currency_rates.currency_rate_id;


--
-- Name: default_cms_content; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE default_cms_content (
    si_id bigint NOT NULL,
    id bigint,
    language_code character varying(10),
    title text,
    meta_title text,
    meta_keyword text,
    meta_desc text,
    date timestamp without time zone DEFAULT now(),
    cms_page_id bigint
);


ALTER TABLE public.default_cms_content OWNER TO postgres;

--
-- Name: default_cms_content_si_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE default_cms_content_si_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.default_cms_content_si_id_seq OWNER TO postgres;

--
-- Name: default_cms_content_si_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE default_cms_content_si_id_seq OWNED BY default_cms_content.si_id;


--
-- Name: design_upload_doc; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE design_upload_doc (
    design_id bigint NOT NULL,
    request_id bigint NOT NULL,
    design_upload_doc text NOT NULL,
    status integer NOT NULL,
    action_time timestamp without time zone NOT NULL
);


ALTER TABLE public.design_upload_doc OWNER TO postgres;

--
-- Name: design_upload_doc_design_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE design_upload_doc_design_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.design_upload_doc_design_id_seq OWNER TO postgres;

--
-- Name: design_upload_doc_design_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE design_upload_doc_design_id_seq OWNED BY design_upload_doc.design_id;


--
-- Name: design_uploads; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE design_uploads (
    design_id bigint NOT NULL,
    request_id bigint NOT NULL,
    design_upload character varying(150) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    action_time timestamp without time zone NOT NULL
);


ALTER TABLE public.design_uploads OWNER TO postgres;

--
-- Name: design_uploads_design_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE design_uploads_design_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.design_uploads_design_id_seq OWNER TO postgres;

--
-- Name: design_uploads_design_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE design_uploads_design_id_seq OWNED BY design_uploads.design_id;


--
-- Name: designation_master; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE designation_master (
    designation_master_id bigint NOT NULL,
    designation character varying(100),
    designation_status integer
);


ALTER TABLE public.designation_master OWNER TO postgres;

--
-- Name: designation_master_designation_master_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE designation_master_designation_master_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.designation_master_designation_master_id_seq OWNER TO postgres;

--
-- Name: designation_master_designation_master_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE designation_master_designation_master_id_seq OWNED BY designation_master.designation_master_id;


--
-- Name: draw_slip; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE draw_slip (
    draw_slip_id integer NOT NULL,
    draw_slip_number character varying(20),
    user_id integer,
    order_block_id integer,
    draw_slip_status integer DEFAULT 0,
    campaign_id integer
);


ALTER TABLE public.draw_slip OWNER TO postgres;

--
-- Name: draw_slip_draw_slip_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE draw_slip_draw_slip_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.draw_slip_draw_slip_id_seq OWNER TO postgres;

--
-- Name: draw_slip_draw_slip_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE draw_slip_draw_slip_id_seq OWNED BY draw_slip.draw_slip_id;


--
-- Name: drive_system; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE drive_system (
    drive_system_id integer NOT NULL,
    drive_system_name character varying,
    drive_system_status bigint,
    created_at timestamp without time zone,
    drive_system_language_code bigint
);


ALTER TABLE public.drive_system OWNER TO postgres;

--
-- Name: drive_system_drive_system_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE drive_system_drive_system_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.drive_system_drive_system_id_seq OWNER TO postgres;

--
-- Name: drive_system_drive_system_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE drive_system_drive_system_id_seq OWNED BY drive_system.drive_system_id;


--
-- Name: seller_details; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE seller_details (
    seller_details_id bigint NOT NULL,
    user_id integer,
    store_name character varying(100),
    document_type_id integer,
    document_number character varying(50),
    street_name character varying(100),
    building_no character varying(50),
    mobile_no character varying(15),
    land_phone character varying(15),
    store_status integer,
    store_created_by integer,
    store_created_date timestamp without time zone,
    store_updated_by integer,
    store_updated_date timestamp without time zone,
    location character varying(150),
    longitude character varying(30),
    latitude character varying(30),
    account_type integer,
    doument_name character varying(100),
    city integer,
    mall_id integer DEFAULT 1,
    about_seller_desc text,
    seller_privacy_policy text,
    about_seller_desc_arb text,
    shiping_policy text,
    shiping_policy_arb text,
    refund_policy text,
    refund_policy_arb text,
    exchange_policy text,
    exchange_policy_arb text,
    verified_status integer DEFAULT 0,
    shipping_class_id integer DEFAULT 1,
    vat_certificate_number character varying(50),
    vat_certificate_name character varying(100),
    rating double precision DEFAULT 0,
    rated_users integer DEFAULT 0,
    seller_logo character varying(256),
    seller_default_image character varying(256),
    featured smallint DEFAULT 0,
    featured_date timestamp without time zone,
    store_name_arabic character varying(256),
    delivery_time text,
    is_kandora_seller smallint DEFAULT 0 NOT NULL,
    seller_commission double precision DEFAULT 80 NOT NULL,
    delivery_time_min smallint DEFAULT 4 NOT NULL,
    delivery_time_max smallint DEFAULT 5 NOT NULL,
    seller_bank_id bigint,
    bank_account_number character varying(100),
    bank_ifsc_code character varying(50),
    bank_swift_code character varying,
    verified_count smallint DEFAULT 0 NOT NULL,
    expiry_date date
);


ALTER TABLE public.seller_details OWNER TO postgres;

--
-- Name: seller_details_seller_details_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE seller_details_seller_details_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seller_details_seller_details_id_seq OWNER TO postgres;

--
-- Name: seller_details_seller_details_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE seller_details_seller_details_id_seq OWNED BY seller_details.seller_details_id;


--
-- Name: driver_details; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE driver_details (
    driver_details_id bigint DEFAULT nextval('seller_details_seller_details_id_seq'::regclass) NOT NULL,
    user_id integer,
    vehicle_no character varying(100),
    document_type_id integer,
    document_number character varying(50),
    street_name character varying(100),
    building_no character varying(50),
    mobile_no character varying(15),
    land_phone character varying(15),
    location character varying(150),
    longitude character varying(30),
    latitude character varying(30),
    doument_name character varying(100),
    city integer,
    country_id integer,
    vehicle_reg_no character varying(100),
    mulkiya character varying(200),
    vehicle_type_id integer,
    license_exp_date date,
    mulkiya_exp_date date,
    emirates_id_number character varying(100),
    emirates_id_file character varying(100),
    driver_earning_percentage double precision DEFAULT 0,
    driver_bank_id bigint,
    bank_account_number character varying(100),
    bank_ifsc_code character varying(50),
    bank_swift_code character varying(50),
    verified_count smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.driver_details OWNER TO postgres;

--
-- Name: driver_earning; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE driver_earning (
    earning_id bigint NOT NULL,
    user_id bigint NOT NULL,
    order_id bigint NOT NULL,
    created_date timestamp without time zone,
    earning double precision NOT NULL,
    is_paid smallint,
    paid_date timestamp without time zone,
    active_on timestamp without time zone,
    request_to_withdraw smallint,
    order_seller_id bigint
);


ALTER TABLE public.driver_earning OWNER TO postgres;

--
-- Name: driver_earning_earning_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE driver_earning_earning_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.driver_earning_earning_id_seq OWNER TO postgres;

--
-- Name: driver_earning_earning_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE driver_earning_earning_id_seq OWNED BY driver_earning.earning_id;


--
-- Name: driver_fcm_notification_group; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE driver_fcm_notification_group (
    notification_id character varying(300)
);


ALTER TABLE public.driver_fcm_notification_group OWNER TO postgres;

--
-- Name: driver_response_dr_id_seq; Type: SEQUENCE; Schema: public; Owner: jarsite
--

CREATE SEQUENCE driver_response_dr_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.driver_response_dr_id_seq OWNER TO jarsite;

--
-- Name: driver_response; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE driver_response (
    dr_id integer DEFAULT nextval('driver_response_dr_id_seq'::regclass),
    dr_notify_id bigint,
    dr_driver_id integer,
    dr_amount double precision,
    dr_status integer,
    dr_response_date timestamp without time zone
);


ALTER TABLE public.driver_response OWNER TO postgres;

--
-- Name: enquiry; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE enquiry (
    enquiry_id integer NOT NULL,
    user_id integer,
    car_id integer,
    car_vender_id integer,
    name text,
    email text,
    dial_code integer,
    phone_number bigint,
    message text,
    status integer,
    created_at timestamp without time zone,
    read_status integer DEFAULT 0
);


ALTER TABLE public.enquiry OWNER TO postgres;

--
-- Name: enquiry_enquiry_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE enquiry_enquiry_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.enquiry_enquiry_id_seq OWNER TO postgres;

--
-- Name: enquiry_enquiry_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE enquiry_enquiry_id_seq OWNED BY enquiry.enquiry_id;


--
-- Name: exchange_rates; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE exchange_rates (
    exchange_rate_id integer NOT NULL,
    currency_id integer NOT NULL,
    api_rate double precision DEFAULT 0,
    pay_in_rate double precision DEFAULT 0,
    pay_out_rate double precision DEFAULT 0,
    pay_in_min double precision DEFAULT 0,
    pay_in_max double precision DEFAULT 0,
    pay_out_min double precision DEFAULT 0,
    pay_out_max double precision DEFAULT 0
);


ALTER TABLE public.exchange_rates OWNER TO postgres;

--
-- Name: exchange_rates_exchange_rate_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE exchange_rates_exchange_rate_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.exchange_rates_exchange_rate_id_seq OWNER TO postgres;

--
-- Name: exchange_rates_exchange_rate_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE exchange_rates_exchange_rate_id_seq OWNED BY exchange_rates.exchange_rate_id;


--
-- Name: external_rating; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE external_rating (
    rating_id bigint NOT NULL,
    rating_good text,
    rating_bad text,
    recomend integer,
    user_id integer,
    date_time timestamp without time zone,
    review text,
    product_attribute_id integer,
    product_id integer
);


ALTER TABLE public.external_rating OWNER TO postgres;

--
-- Name: external_rating_rating_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE external_rating_rating_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.external_rating_rating_id_seq OWNER TO postgres;

--
-- Name: external_rating_rating_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE external_rating_rating_id_seq OWNED BY external_rating.rating_id;


--
-- Name: extras; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE extras (
    extras_id integer,
    extras_name text,
    extras_language_code integer,
    extras_status integer,
    created_at timestamp without time zone
);


ALTER TABLE public.extras OWNER TO postgres;

--
-- Name: product_order_details; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_order_details (
    product_order_id bigint NOT NULL,
    order_block_id integer,
    shipping_charge double precision,
    discount_price double precision,
    vat_price double precision,
    total_price double precision,
    payment_status integer,
    delivery_status integer,
    shipping_address_id integer,
    transaction_id_no character varying(100),
    order_placed_date timestamp without time zone,
    payment_date timestamp without time zone,
    payment_type integer,
    user_id integer,
    coupon_code character varying(100),
    driver_order_id character varying(200),
    actual_amount_paid double precision DEFAULT 0,
    redeemed_amount double precision DEFAULT 0,
    shipping_type integer,
    buy_mode integer,
    order_placed integer DEFAULT 0,
    sub_total double precision DEFAULT 0,
    actual_amount_paid_uc double precision DEFAULT 0,
    redeemed_amount_uc double precision DEFAULT 0,
    vat_price_uc double precision DEFAULT 0,
    sub_total_uc double precision DEFAULT 0,
    shipping_charge_uc double precision DEFAULT 0,
    discount_price_uc double precision DEFAULT 0,
    total_price_uc double precision DEFAULT 0,
    currency_code character varying(10) DEFAULT 0,
    used_cash_points double precision DEFAULT 0,
    earned_cash_points double precision DEFAULT 0,
    order_no character varying(256),
    pay_with_points smallint DEFAULT 0,
    store_id integer,
    vat_perc double precision,
    measurement_charge double precision DEFAULT 0 NOT NULL,
    measurement_charge_uc double precision DEFAULT 0 NOT NULL,
    coupon_code_id bigint,
    billing_address_id bigint
);


ALTER TABLE public.product_order_details OWNER TO postgres;

--
-- Name: product_order_details_product_order_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_order_details_product_order_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_order_details_product_order_id_seq OWNER TO postgres;

--
-- Name: product_order_details_product_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_order_details_product_order_id_seq OWNED BY product_order_details.product_order_id;


--
-- Name: failed_product_order_details; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE failed_product_order_details (
    product_order_id bigint DEFAULT nextval('product_order_details_product_order_id_seq'::regclass) NOT NULL,
    order_block_id integer,
    shipping_charge double precision,
    discount_price double precision,
    vat_price double precision,
    total_price double precision,
    payment_status integer,
    delivery_status integer,
    shipping_address_id integer,
    transaction_id_no character varying(100),
    order_placed_date timestamp without time zone,
    payment_date timestamp without time zone,
    payment_type integer,
    user_id integer,
    coupon_code character varying(100),
    driver_order_id character varying(200),
    actual_amount_paid double precision DEFAULT 0,
    redeemed_amount double precision DEFAULT 0,
    shipping_type integer,
    buy_mode integer
);


ALTER TABLE public.failed_product_order_details OWNER TO postgres;

--
-- Name: product_order_history; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_order_history (
    history_id bigint NOT NULL,
    order_block_id integer,
    product_id integer,
    product_attribute_id integer,
    purchase_qty double precision,
    unit_price double precision,
    teyar_commission double precision,
    category_commission double precision,
    product_sub_price double precision,
    unit_shipping_charge double precision,
    shipping_type integer,
    user_id integer,
    driver_order_id character varying(200),
    deliver_status integer DEFAULT 0,
    delivery_type integer,
    product_total_shipping_charge double precision DEFAULT 0,
    product_total_tax double precision DEFAULT 0,
    product_total double precision DEFAULT 0,
    unit_price_uc double precision DEFAULT 0,
    unit_shipping_charge_uc double precision DEFAULT 0,
    product_sub_price_uc double precision DEFAULT 0,
    product_total_tax_uc double precision DEFAULT 0,
    product_total_shipping_charge_uc double precision DEFAULT 0,
    product_total_uc double precision DEFAULT 0,
    product_cash_point double precision DEFAULT 0,
    total_cash_points double precision DEFAULT 0,
    store_id integer,
    tailor_request smallint DEFAULT 0 NOT NULL,
    measurement_id bigint,
    vendor_commission double precision DEFAULT 0 NOT NULL,
    khiat_commission double precision DEFAULT 0 NOT NULL,
    driver_status integer DEFAULT 0 NOT NULL,
    driver_id bigint,
    unit_measurement_charge double precision DEFAULT 0 NOT NULL,
    unit_measurement_charge_uc double precision DEFAULT 0 NOT NULL,
    store_viewed smallint DEFAULT 0 NOT NULL,
    comment text,
    driver_earnings double precision DEFAULT 0,
    vendor_commission_paid smallint,
    vendor_commission_paid_date timestamp without time zone,
    vendor_commission_request_withdrawal smallint DEFAULT 0,
    vendor_commission_request_withdrawal_date timestamp without time zone,
    delivered_date timestamp without time zone
);


ALTER TABLE public.product_order_history OWNER TO postgres;

--
-- Name: product_order_history_history_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_order_history_history_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_order_history_history_id_seq OWNER TO postgres;

--
-- Name: product_order_history_history_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_order_history_history_id_seq OWNED BY product_order_history.history_id;


--
-- Name: failed_product_order_history; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE failed_product_order_history (
    history_id bigint DEFAULT nextval('product_order_history_history_id_seq'::regclass) NOT NULL,
    order_block_id integer,
    product_id integer,
    product_attribute_id integer,
    purchase_qty double precision,
    unit_price double precision,
    teyar_commission double precision,
    category_commission double precision,
    product_sub_price double precision,
    unit_shipping_charge double precision,
    shipping_type integer,
    user_id integer,
    driver_order_id character varying(200),
    deliver_status integer DEFAULT 0,
    celebrity_id integer
);


ALTER TABLE public.failed_product_order_history OWNER TO postgres;

--
-- Name: faq; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE faq (
    faq_id integer NOT NULL,
    faq_title text NOT NULL,
    faq_description text NOT NULL,
    faq_title_arabic text,
    faq_description_arabic text,
    updated_at timestamp without time zone,
    status smallint DEFAULT 1,
    meta_title text,
    meta_keyword text,
    meta_description text
);


ALTER TABLE public.faq OWNER TO postgres;

--
-- Name: faq_faq_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE faq_faq_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.faq_faq_id_seq OWNER TO postgres;

--
-- Name: faq_faq_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE faq_faq_id_seq OWNED BY faq.faq_id;


--
-- Name: favourate; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE favourate (
    id bigint NOT NULL,
    user_id character varying,
    car_id integer,
    favourate_added_time timestamp without time zone DEFAULT now()
);


ALTER TABLE public.favourate OWNER TO postgres;

--
-- Name: favourate_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE favourate_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.favourate_id_seq OWNER TO postgres;

--
-- Name: favourate_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE favourate_id_seq OWNED BY favourate.id;


--
-- Name: favourate_sellers; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE favourate_sellers (
    fav_seller_id integer NOT NULL,
    user_id integer NOT NULL,
    seller_id integer NOT NULL,
    fav_created_at timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.favourate_sellers OWNER TO postgres;

--
-- Name: favourate_sellers_fav_seller_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE favourate_sellers_fav_seller_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.favourate_sellers_fav_seller_id_seq OWNER TO postgres;

--
-- Name: favourate_sellers_fav_seller_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE favourate_sellers_fav_seller_id_seq OWNED BY favourate_sellers.fav_seller_id;


--
-- Name: followers; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE followers (
    id bigint NOT NULL,
    follower_id bigint,
    followed_by_id bigint
);


ALTER TABLE public.followers OWNER TO postgres;

--
-- Name: followers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE followers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.followers_id_seq OWNER TO postgres;

--
-- Name: followers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE followers_id_seq OWNED BY followers.id;


--
-- Name: freelance_project_enquiry; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE freelance_project_enquiry (
    enquiry_id integer NOT NULL,
    project_id integer,
    user_id integer,
    comment text,
    created_at timestamp without time zone,
    freelancer_user_id integer
);


ALTER TABLE public.freelance_project_enquiry OWNER TO postgres;

--
-- Name: freelance_project_enquiry_enquiry_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE freelance_project_enquiry_enquiry_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.freelance_project_enquiry_enquiry_id_seq OWNER TO postgres;

--
-- Name: freelance_project_enquiry_enquiry_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE freelance_project_enquiry_enquiry_id_seq OWNED BY freelance_project_enquiry.enquiry_id;


--
-- Name: freelance_projects; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE freelance_projects (
    freelance_project_id integer NOT NULL,
    user_id integer,
    project_title text,
    project_description text,
    project_image text,
    project_status integer DEFAULT 0,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    project_location text,
    project_date date
);


ALTER TABLE public.freelance_projects OWNER TO postgres;

--
-- Name: freelance_projects_freelance_project_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE freelance_projects_freelance_project_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.freelance_projects_freelance_project_id_seq OWNER TO postgres;

--
-- Name: freelance_projects_freelance_project_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE freelance_projects_freelance_project_id_seq OWNED BY freelance_projects.freelance_project_id;


--
-- Name: fuel_type; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE fuel_type (
    fuel_type_id integer,
    fuel_name text,
    fuel_status integer,
    fuel_language_code integer,
    fuel_icon text,
    created_at timestamp without time zone,
    vehicle_type integer
);


ALTER TABLE public.fuel_type OWNER TO postgres;

--
-- Name: get_a_quote; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE get_a_quote (
    qutote_id integer NOT NULL,
    user_id integer,
    product_id integer,
    product_variant_id integer,
    quote_status integer DEFAULT 1,
    created_at timestamp without time zone,
    quantity integer,
    message text
);


ALTER TABLE public.get_a_quote OWNER TO postgres;

--
-- Name: get_a_quote_qutote_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE get_a_quote_qutote_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.get_a_quote_qutote_id_seq OWNER TO postgres;

--
-- Name: get_a_quote_qutote_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE get_a_quote_qutote_id_seq OWNED BY get_a_quote.qutote_id;


--
-- Name: home_banners; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE home_banners (
    home_banner_id integer NOT NULL,
    banner_image_1 text,
    banner_image_2 text,
    url1 text,
    url2 text
);


ALTER TABLE public.home_banners OWNER TO postgres;

--
-- Name: home_banners_bottom; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE home_banners_bottom (
    home_banner_bottom_id bigint NOT NULL,
    banner_image_1 text,
    banner_image_2 text,
    banner_image_3 text,
    banner_image_4 text,
    banner_image_5 text,
    url_1 text,
    url_2 text,
    url_3 text,
    url_4 text,
    url_5 text,
    banner_image_6 text,
    url_6 text
);


ALTER TABLE public.home_banners_bottom OWNER TO postgres;

--
-- Name: home_banners_home_banner_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE home_banners_home_banner_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.home_banners_home_banner_id_seq OWNER TO postgres;

--
-- Name: home_banners_home_banner_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE home_banners_home_banner_id_seq OWNED BY home_banners.home_banner_id;


--
-- Name: home_offers; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE home_offers (
    home_offer_id bigint NOT NULL,
    offer_title text,
    offer_subtitle text,
    url text
);


ALTER TABLE public.home_offers OWNER TO postgres;

--
-- Name: home_offers_home_offer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE home_offers_home_offer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.home_offers_home_offer_id_seq OWNER TO postgres;

--
-- Name: home_offers_home_offer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE home_offers_home_offer_id_seq OWNED BY home_offers.home_offer_id;


SET default_with_oids = true;

--
-- Name: hoursepower; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE hoursepower (
    hourse_power_id bigint NOT NULL,
    hourse_power_range text
);


ALTER TABLE public.hoursepower OWNER TO postgres;

--
-- Name: hoursepower_hourse_power_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE hoursepower_hourse_power_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.hoursepower_hourse_power_id_seq OWNER TO postgres;

--
-- Name: hoursepower_hourse_power_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE hoursepower_hourse_power_id_seq OWNED BY hoursepower.hourse_power_id;


SET default_with_oids = false;

--
-- Name: how_it_work; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE how_it_work (
    work_id bigint NOT NULL,
    title character varying(100),
    title_arabic character varying(100),
    work_desc text,
    work_desc_arbic text,
    work_status integer,
    created_date timestamp without time zone,
    updated_date timestamp without time zone,
    icon character varying(30)
);


ALTER TABLE public.how_it_work OWNER TO postgres;

--
-- Name: how_it_work_work_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE how_it_work_work_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.how_it_work_work_id_seq OWNER TO postgres;

--
-- Name: how_it_work_work_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE how_it_work_work_id_seq OWNED BY how_it_work.work_id;


--
-- Name: journey; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE journey (
    journey_id integer NOT NULL,
    journey_location character varying(1000),
    journey_lattitude character varying(30),
    journey_longitude character varying(30),
    journey_status integer,
    journey_driver_id integer NOT NULL,
    journey_order_id character varying(30),
    journey_start_time timestamp without time zone,
    journey_heading character varying(300)
);


ALTER TABLE public.journey OWNER TO postgres;

--
-- Name: journey_journey_driver_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE journey_journey_driver_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.journey_journey_driver_id_seq OWNER TO postgres;

--
-- Name: journey_journey_driver_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE journey_journey_driver_id_seq OWNED BY journey.journey_driver_id;


--
-- Name: journey_journey_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE journey_journey_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.journey_journey_id_seq OWNER TO postgres;

--
-- Name: journey_journey_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE journey_journey_id_seq OWNED BY journey.journey_id;


--
-- Name: journey_journey_lattitude_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE journey_journey_lattitude_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.journey_journey_lattitude_seq OWNER TO postgres;

--
-- Name: journey_journey_lattitude_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE journey_journey_lattitude_seq OWNED BY journey.journey_lattitude;


--
-- Name: journey_journey_location_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE journey_journey_location_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.journey_journey_location_seq OWNER TO postgres;

--
-- Name: journey_journey_location_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE journey_journey_location_seq OWNED BY journey.journey_location;


--
-- Name: journey_journey_longitude_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE journey_journey_longitude_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.journey_journey_longitude_seq OWNER TO postgres;

--
-- Name: journey_journey_longitude_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE journey_journey_longitude_seq OWNED BY journey.journey_longitude;


--
-- Name: journey_journey_status_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE journey_journey_status_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.journey_journey_status_seq OWNER TO postgres;

--
-- Name: journey_journey_status_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE journey_journey_status_seq OWNED BY journey.journey_status;


--
-- Name: mall; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE mall (
    mall_id integer NOT NULL,
    mall_name character varying(100),
    mall_language_code integer NOT NULL,
    mall_status integer
);


ALTER TABLE public.mall OWNER TO postgres;

--
-- Name: measurement_point; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE measurement_point (
    point_id bigint NOT NULL,
    point_name character varying(100) NOT NULL,
    point_name_arabic character varying(1000),
    point_status integer DEFAULT 1,
    point_uid character varying(100) NOT NULL,
    point_is_required integer,
    category_id bigint NOT NULL,
    point_created_date timestamp without time zone
);


ALTER TABLE public.measurement_point OWNER TO postgres;

--
-- Name: measurement_point_point_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE measurement_point_point_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.measurement_point_point_id_seq OWNER TO postgres;

--
-- Name: measurement_point_point_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE measurement_point_point_id_seq OWNED BY measurement_point.point_id;


--
-- Name: measurement_point_values; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE measurement_point_values (
    point_val_id bigint NOT NULL,
    point_val_value double precision,
    point_val_status integer DEFAULT 1,
    measurement_point_id bigint
);


ALTER TABLE public.measurement_point_values OWNER TO postgres;

--
-- Name: measurement_point_values_point_val_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE measurement_point_values_point_val_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.measurement_point_values_point_val_id_seq OWNER TO postgres;

--
-- Name: measurement_point_values_point_val_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE measurement_point_values_point_val_id_seq OWNED BY measurement_point_values.point_val_id;


--
-- Name: mechanical_condition; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE mechanical_condition (
    mechanical_condition_id integer,
    mechanical_condition text,
    mc_language_code integer,
    mc_status integer,
    created_at timestamp without time zone,
    vehicle_type integer
);


ALTER TABLE public.mechanical_condition OWNER TO postgres;

--
-- Name: menu_permission; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE menu_permission (
    menu_perm_id bigint NOT NULL,
    menu_id integer,
    admin_user_id integer,
    perm_view integer DEFAULT 0,
    perm_add integer DEFAULT 0,
    perm_delete integer DEFAULT 0,
    perm_edit integer DEFAULT 0,
    perm_date timestamp without time zone
);


ALTER TABLE public.menu_permission OWNER TO postgres;

--
-- Name: menu_permission_menu_perm_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE menu_permission_menu_perm_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.menu_permission_menu_perm_id_seq OWNER TO postgres;

--
-- Name: menu_permission_menu_perm_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE menu_permission_menu_perm_id_seq OWNED BY menu_permission.menu_perm_id;


--
-- Name: meta_tags; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE meta_tags (
    meta_tags_id integer NOT NULL,
    meta_title text,
    meta_keyword text,
    meta_description text,
    meta_type integer
);


ALTER TABLE public.meta_tags OWNER TO postgres;

--
-- Name: meta_tags_meta_tags_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE meta_tags_meta_tags_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.meta_tags_meta_tags_id_seq OWNER TO postgres;

--
-- Name: meta_tags_meta_tags_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE meta_tags_meta_tags_id_seq OWNED BY meta_tags.meta_tags_id;


--
-- Name: module_master; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE module_master (
    module_id bigint NOT NULL,
    module_name character varying(100),
    module_status integer
);


ALTER TABLE public.module_master OWNER TO postgres;

--
-- Name: module_master_module_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE module_master_module_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.module_master_module_id_seq OWNER TO postgres;

--
-- Name: module_master_module_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE module_master_module_id_seq OWNED BY module_master.module_id;


--
-- Name: newsletter; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE newsletter (
    newsletter_id bigint NOT NULL,
    newsletter_email character varying(100),
    newsletter_date timestamp without time zone DEFAULT now()
);


ALTER TABLE public.newsletter OWNER TO postgres;

--
-- Name: newsletter_newsletter_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE newsletter_newsletter_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.newsletter_newsletter_id_seq OWNER TO postgres;

--
-- Name: newsletter_newsletter_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE newsletter_newsletter_id_seq OWNED BY newsletter.newsletter_id;


--
-- Name: notification; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE notification (
    id integer NOT NULL,
    title text,
    message text NOT NULL,
    type text,
    booking_id text,
    to_id text,
    from_id text,
    notification_date date,
    bulk_notification_id bigint,
    status bigint
);


ALTER TABLE public.notification OWNER TO postgres;

--
-- Name: notification_groups; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE notification_groups (
    notification_group_id integer NOT NULL,
    group_name character varying(200) NOT NULL,
    topic_id character varying(2048) NOT NULL,
    user_type character varying(50)
);


ALTER TABLE public.notification_groups OWNER TO postgres;

--
-- Name: COLUMN notification_groups.user_type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN notification_groups.user_type IS '1-all users';


--
-- Name: notification_groups_notification_group_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE notification_groups_notification_group_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.notification_groups_notification_group_id_seq OWNER TO postgres;

--
-- Name: notification_groups_notification_group_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE notification_groups_notification_group_id_seq OWNED BY notification_groups.notification_group_id;


--
-- Name: notification_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE notification_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.notification_id_seq OWNER TO postgres;

--
-- Name: notification_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE notification_id_seq OWNED BY notification.id;


--
-- Name: notification_message_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE notification_message_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.notification_message_seq OWNER TO postgres;

--
-- Name: notification_message_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE notification_message_seq OWNED BY notification.message;


--
-- Name: notifications; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE notifications (
    id bigint NOT NULL,
    notification_message text,
    user_id bigint,
    date timestamp without time zone,
    notification_type character varying(30)
);


ALTER TABLE public.notifications OWNER TO postgres;

--
-- Name: notifications_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE notifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.notifications_id_seq OWNER TO postgres;

--
-- Name: notifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE notifications_id_seq OWNED BY notifications.id;


--
-- Name: notify_dragon_drivers_auto_id_seq; Type: SEQUENCE; Schema: public; Owner: jarsite
--

CREATE SEQUENCE notify_dragon_drivers_auto_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.notify_dragon_drivers_auto_id_seq OWNER TO jarsite;

--
-- Name: notify_dragon_drivers; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE notify_dragon_drivers (
    nsd_id bigint,
    nsd_product_id integer,
    nsd_product_attribute_id integer,
    nsd_user_id integer,
    nsd_address_id integer,
    nsd_status integer,
    nsd_created_date timestamp without time zone,
    auto_id bigint DEFAULT nextval('notify_dragon_drivers_auto_id_seq'::regclass) NOT NULL,
    nsd_selected_driver_id integer,
    nsd_driver_accept_status integer,
    purchase_group_id bigint,
    nsd_cancel_status integer DEFAULT 1,
    nsd_purchase_status integer DEFAULT 0,
    nsd_start_status integer DEFAULT 0
);


ALTER TABLE public.notify_dragon_drivers OWNER TO postgres;

--
-- Name: offer; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE offer (
    offer_id bigint NOT NULL,
    offer_image character varying(1000),
    offer_product_id integer
);


ALTER TABLE public.offer OWNER TO postgres;

--
-- Name: offer_bank_master; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE offer_bank_master (
    bank_id bigint DEFAULT nextval('bank_master_bank_id_seq'::regclass) NOT NULL,
    bank_name character varying(100) NOT NULL,
    bank_name_arabic character varying(500),
    bank_image text
);


ALTER TABLE public.offer_bank_master OWNER TO postgres;

--
-- Name: offer_banners_app; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE offer_banners_app (
    si_id integer,
    si_name character varying(100) NOT NULL,
    si_target character varying(100) NOT NULL,
    si_url character varying(100) NOT NULL,
    si_language_code integer,
    si_status integer,
    si_created_date timestamp without time zone,
    si_image character varying(100),
    si_type integer DEFAULT 0,
    si_type_id character varying(200)
);


ALTER TABLE public.offer_banners_app OWNER TO postgres;

--
-- Name: offer_offer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE offer_offer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.offer_offer_id_seq OWNER TO postgres;

--
-- Name: offer_offer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE offer_offer_id_seq OWNED BY offer.offer_id;


--
-- Name: order_reported_issue; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE order_reported_issue (
    order_id bigint NOT NULL,
    created_date timestamp without time zone NOT NULL,
    report_issue_id bigint NOT NULL,
    issue_text text
);


ALTER TABLE public.order_reported_issue OWNER TO postgres;

--
-- Name: order_reported_issue_report_issue_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE order_reported_issue_report_issue_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.order_reported_issue_report_issue_id_seq OWNER TO postgres;

--
-- Name: order_reported_issue_report_issue_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE order_reported_issue_report_issue_id_seq OWNED BY order_reported_issue.report_issue_id;


--
-- Name: own_shipping_temp; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE own_shipping_temp (
    temp_id bigint NOT NULL,
    vendor_id integer,
    shipping_price double precision,
    order_block_id integer,
    created_date timestamp without time zone,
    user_id integer
);


ALTER TABLE public.own_shipping_temp OWNER TO postgres;

--
-- Name: own_shipping_temp_temp_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE own_shipping_temp_temp_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.own_shipping_temp_temp_id_seq OWNER TO postgres;

--
-- Name: own_shipping_temp_temp_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE own_shipping_temp_temp_id_seq OWNED BY own_shipping_temp.temp_id;


--
-- Name: own_shipping; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE own_shipping (
    temp_id bigint DEFAULT nextval('own_shipping_temp_temp_id_seq'::regclass) NOT NULL,
    vendor_id integer,
    shipping_price double precision,
    order_block_id integer,
    created_date timestamp without time zone,
    user_id integer
);


ALTER TABLE public.own_shipping OWNER TO postgres;

--
-- Name: package; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE package (
    package_id bigint NOT NULL,
    package_name character varying,
    package_status integer,
    created_at timestamp without time zone,
    package_type character varying,
    package_price double precision DEFAULT 0,
    package_description text,
    validity integer,
    package_for character varying(10),
    is_default integer DEFAULT 0
);


ALTER TABLE public.package OWNER TO postgres;

--
-- Name: package_active_features; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE package_active_features (
    active_feature_id bigint NOT NULL,
    package_id bigint,
    feature_id bigint,
    feature_value character varying
);


ALTER TABLE public.package_active_features OWNER TO postgres;

--
-- Name: package_active_features_active_feature_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE package_active_features_active_feature_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.package_active_features_active_feature_id_seq OWNER TO postgres;

--
-- Name: package_active_features_active_feature_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE package_active_features_active_feature_id_seq OWNED BY package_active_features.active_feature_id;


--
-- Name: package_features; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE package_features (
    package_id integer,
    "limit" integer DEFAULT 0,
    has_sub integer DEFAULT 0,
    sub_limit integer DEFAULT 0,
    package_option_status integer DEFAULT 1,
    option_uuid character varying(100),
    has_limt_check integer DEFAULT 0,
    feature_id integer NOT NULL
);


ALTER TABLE public.package_features OWNER TO postgres;

--
-- Name: package_features_feature_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE package_features_feature_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.package_features_feature_id_seq OWNER TO postgres;

--
-- Name: package_features_feature_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE package_features_feature_id_seq OWNED BY package_features.feature_id;


--
-- Name: package_package_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE package_package_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.package_package_id_seq OWNER TO postgres;

--
-- Name: package_package_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE package_package_id_seq OWNED BY package.package_id;


--
-- Name: partner; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE partner (
    partner_id integer NOT NULL,
    name character varying,
    image character varying,
    status integer,
    created_date timestamp without time zone
);


ALTER TABLE public.partner OWNER TO postgres;

--
-- Name: partner_partner_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE partner_partner_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.partner_partner_id_seq OWNER TO postgres;

--
-- Name: partner_partner_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE partner_partner_id_seq OWNED BY partner.partner_id;


--
-- Name: password_reset; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE password_reset (
    reset_id bigint NOT NULL,
    user_id integer,
    reset_request_date timestamp without time zone,
    reset_code character varying(20)
);


ALTER TABLE public.password_reset OWNER TO postgres;

--
-- Name: password_reset_reset_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE password_reset_reset_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.password_reset_reset_id_seq OWNER TO postgres;

--
-- Name: password_reset_reset_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE password_reset_reset_id_seq OWNED BY password_reset.reset_id;


--
-- Name: payment_refund; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE payment_refund (
    payment_refund_id bigint NOT NULL,
    order_block_id integer,
    product_attribute_id integer,
    refunded_amount double precision,
    refunded_by integer,
    refunded_date timestamp without time zone,
    refund_note text
);


ALTER TABLE public.payment_refund OWNER TO postgres;

--
-- Name: payment_refund_payment_refund_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE payment_refund_payment_refund_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.payment_refund_payment_refund_id_seq OWNER TO postgres;

--
-- Name: payment_refund_payment_refund_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE payment_refund_payment_refund_id_seq OWNED BY payment_refund.payment_refund_id;


--
-- Name: payment_type; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE payment_type (
    payment_type_id bigint NOT NULL,
    payment_type character varying(100)
);


ALTER TABLE public.payment_type OWNER TO postgres;

--
-- Name: payment_type_payment_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE payment_type_payment_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.payment_type_payment_type_id_seq OWNER TO postgres;

--
-- Name: payment_type_payment_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE payment_type_payment_type_id_seq OWNED BY payment_type.payment_type_id;


--
-- Name: post_images; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE post_images (
    post_id integer,
    post_title character varying(100) NOT NULL,
    post_description text,
    youtube_link text,
    twitter_link text,
    facebook_link text,
    instagram_link text,
    post_language_code integer,
    post_status integer,
    post_created_date timestamp without time zone,
    post_image character varying(100),
    created_by bigint,
    popular_post integer DEFAULT 0
);


ALTER TABLE public.post_images OWNER TO postgres;

--
-- Name: privacy_policy; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE privacy_policy (
    privacy_policy_id integer NOT NULL,
    pp_title text,
    pp_description text,
    pp_title_arabic text,
    pp_description_arabic text,
    updated_at timestamp without time zone,
    status smallint DEFAULT 0,
    meta_title text,
    meta_keyword text,
    meta_description text
);


ALTER TABLE public.privacy_policy OWNER TO postgres;

--
-- Name: privacy_policy_privacy_policy_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE privacy_policy_privacy_policy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.privacy_policy_privacy_policy_id_seq OWNER TO postgres;

--
-- Name: privacy_policy_privacy_policy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE privacy_policy_privacy_policy_id_seq OWNED BY privacy_policy.privacy_policy_id;


--
-- Name: product; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product (
    product_id bigint NOT NULL,
    product_type integer,
    product_desc_full text,
    product_desc_short text,
    product_sale_from date,
    product_sale_to date,
    product_featured_image character varying(100),
    product_tag character varying(1000),
    product_created_by integer,
    product_created_date timestamp without time zone,
    product_updated_by integer,
    product_updated_date timestamp without time zone,
    product_status integer,
    product_deleted integer,
    product_name character varying(5000),
    product_variation_type integer,
    product_taxable integer DEFAULT 1 NOT NULL,
    product_vender_id integer,
    product_image character varying(100),
    product_unique_iden character varying(50),
    product_brand_id integer,
    product_name_arabic character varying(200),
    product_desc_full_arabic character varying(2000),
    product_desc_short_arabic character varying(2000),
    cash_points integer,
    offer_enabled integer DEFAULT 0,
    deal_enabled integer DEFAULT 0,
    is_today_offer integer DEFAULT 0,
    today_offer_date date,
    thanku_perc double precision,
    custom_status integer,
    meta_title text,
    meta_keyword text,
    meta_description text,
    product_vendor_status integer,
    product_gender character(1),
    is_kandora smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.product OWNER TO postgres;

--
-- Name: COLUMN product.custom_status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN product.custom_status IS '1=new,2=hot,3=sale';


--
-- Name: product_attribute; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_attribute (
    product_attribute_id bigint NOT NULL,
    product_id integer,
    manage_stock integer,
    stock_quantity double precision,
    allow_back_order integer,
    stock_status integer,
    sold_individually integer,
    weight double precision,
    length double precision,
    height double precision,
    shipping_class integer,
    sale_price double precision,
    regular_price double precision,
    taxable integer,
    image character varying(100),
    width double precision,
    shipping_note character varying(2000),
    title character varying(1000),
    rating double precision DEFAULT 0,
    rated_users integer DEFAULT 0
);


ALTER TABLE public.product_attribute OWNER TO postgres;

--
-- Name: TABLE product_attribute; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE product_attribute IS '1=new,2=hot,3=sale';


--
-- Name: product_attribute_change_history; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_attribute_change_history (
    change_id bigint NOT NULL,
    product_attribute_id bigint NOT NULL,
    product_id integer,
    manage_stock integer,
    stock_quantity double precision,
    allow_back_order integer,
    stock_status integer,
    sold_individually integer,
    weight double precision,
    length double precision,
    height double precision,
    shipping_class integer,
    sale_price double precision,
    regular_price double precision,
    taxable integer,
    image character varying(100),
    width double precision,
    shipping_note character varying(2000),
    title character varying(1000),
    product_for smallint DEFAULT 0,
    rating double precision DEFAULT 0,
    rated_users integer DEFAULT 0,
    cloth_type_id integer DEFAULT 0,
    dress_type_id integer DEFAULT 0,
    stitching_days integer DEFAULT 0
);


ALTER TABLE public.product_attribute_change_history OWNER TO postgres;

--
-- Name: product_attribute_product_attribute_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_attribute_product_attribute_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_attribute_product_attribute_id_seq OWNER TO postgres;

--
-- Name: product_attribute_product_attribute_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_attribute_product_attribute_id_seq OWNED BY product_attribute.product_attribute_id;


--
-- Name: product_category; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_category (
    product_category_id bigint NOT NULL,
    product_id integer,
    category_id integer
);


ALTER TABLE public.product_category OWNER TO postgres;

--
-- Name: product_category_change_history; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_category_change_history (
    change_id bigint NOT NULL,
    product_id integer,
    category_id integer
);


ALTER TABLE public.product_category_change_history OWNER TO postgres;

--
-- Name: product_category_product_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_category_product_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_category_product_category_id_seq OWNER TO postgres;

--
-- Name: product_category_product_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_category_product_category_id_seq OWNED BY product_category.product_category_id;


--
-- Name: product_celebrity_perc; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_celebrity_perc (
    perc_id bigint NOT NULL,
    vendor_id integer,
    product_id integer,
    perc_added_date timestamp without time zone,
    perc double precision,
    perc_from_date date,
    perc_to_date date,
    celebrity_id integer,
    perc_status integer
);


ALTER TABLE public.product_celebrity_perc OWNER TO postgres;

--
-- Name: product_celebrity_perc_perc_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_celebrity_perc_perc_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_celebrity_perc_perc_id_seq OWNER TO postgres;

--
-- Name: product_celebrity_perc_perc_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_celebrity_perc_perc_id_seq OWNED BY product_celebrity_perc.perc_id;


--
-- Name: product_change_history; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_change_history (
    change_id bigint NOT NULL,
    product_id bigint NOT NULL,
    product_type integer,
    product_desc_full text,
    product_desc_short text,
    product_sale_from date,
    product_sale_to date,
    product_featured_image character varying(100),
    product_tag character varying(1000),
    product_created_by integer,
    product_created_date timestamp without time zone,
    product_updated_by integer,
    product_updated_date timestamp without time zone,
    product_status integer,
    product_deleted integer,
    product_name character varying(5000),
    product_variation_type integer,
    product_taxable integer,
    product_vender_id integer,
    product_image character varying(100),
    product_unique_iden character varying(50),
    product_brand_id integer,
    product_name_arabic character varying(200),
    product_desc_full_arabic character varying(2000),
    product_desc_short_arabic character varying(2000),
    cash_points integer,
    offer_enabled integer DEFAULT 0,
    deal_enabled integer DEFAULT 0,
    is_today_offer integer DEFAULT 0,
    today_offer_date date,
    changed_by integer,
    changed_time timestamp without time zone,
    thanku_perc double precision,
    custom_status integer,
    meta_title text,
    meta_keyword text,
    meta_description text,
    product_gender character(1)
);


ALTER TABLE public.product_change_history OWNER TO postgres;

--
-- Name: product_change_history_chanage_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_change_history_chanage_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_change_history_chanage_id_seq OWNER TO postgres;

--
-- Name: product_change_history_chanage_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_change_history_chanage_id_seq OWNED BY product_change_history.change_id;


--
-- Name: product_checkout; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_checkout (
    checkout_id bigint NOT NULL,
    product_id integer,
    product_attribute_id integer,
    checkout_qty integer,
    unit_price double precision,
    checkout_date timestamp without time zone,
    payment_status integer,
    discount_price double precision,
    user_id integer,
    purchase_group_id integer,
    coupon_code character varying(100),
    cart_id integer,
    celebrity_id integer
);


ALTER TABLE public.product_checkout OWNER TO postgres;

--
-- Name: product_checkout_checkout_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_checkout_checkout_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_checkout_checkout_id_seq OWNER TO postgres;

--
-- Name: product_checkout_checkout_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_checkout_checkout_id_seq OWNED BY product_checkout.checkout_id;


--
-- Name: product_order_driver_view_log; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_order_driver_view_log (
    product_order_driver_view_log_id bigint NOT NULL,
    order_block_id bigint NOT NULL,
    driver_id bigint NOT NULL,
    seller_id bigint NOT NULL,
    viewed bigint NOT NULL
);


ALTER TABLE public.product_order_driver_view_log OWNER TO postgres;

--
-- Name: product_order_driver_view_log_product_order_driver_view_log_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_order_driver_view_log_product_order_driver_view_log_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_order_driver_view_log_product_order_driver_view_log_seq OWNER TO postgres;

--
-- Name: product_order_driver_view_log_product_order_driver_view_log_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_order_driver_view_log_product_order_driver_view_log_seq OWNED BY product_order_driver_view_log.product_order_driver_view_log_id;


--
-- Name: product_order_report_issue; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_order_report_issue (
    order_issue_id bigint NOT NULL,
    issue_type integer NOT NULL,
    issue_comment text,
    issue_date timestamp without time zone,
    order_block_id bigint NOT NULL,
    store_id bigint NOT NULL,
    issue_reply text,
    issue_reply_date timestamp without time zone
);


ALTER TABLE public.product_order_report_issue OWNER TO postgres;

--
-- Name: product_order_report_issue_order_issue_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_order_report_issue_order_issue_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_order_report_issue_order_issue_id_seq OWNER TO postgres;

--
-- Name: product_order_report_issue_order_issue_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_order_report_issue_order_issue_id_seq OWNED BY product_order_report_issue.order_issue_id;


--
-- Name: product_order_status_history; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_order_status_history (
    order_status_id bigint NOT NULL,
    order_status integer,
    order_block_id integer,
    product_attribute_id integer,
    changed_by integer,
    changed_date timestamp without time zone,
    changed_user_type character(1),
    driver_status integer DEFAULT 0 NOT NULL,
    driver_comment character varying(500),
    vendor_comment text,
    note_to_admin text,
    history_id integer
);


ALTER TABLE public.product_order_status_history OWNER TO postgres;

--
-- Name: product_order_status_history_order_status_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_order_status_history_order_status_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_order_status_history_order_status_id_seq OWNER TO postgres;

--
-- Name: product_order_status_history_order_status_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_order_status_history_order_status_id_seq OWNED BY product_order_status_history.order_status_id;


--
-- Name: product_order_user_attribute; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_order_user_attribute (
    product_order_user_attribute_id bigint NOT NULL,
    history_id bigint NOT NULL,
    attribute_id bigint NOT NULL,
    attribute_value_id bigint NOT NULL,
    attribute_value character varying(100) NOT NULL,
    extra_price double precision DEFAULT 0
);


ALTER TABLE public.product_order_user_attribute OWNER TO postgres;

--
-- Name: product_order_user_attribute_product_order_user_attribute_i_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_order_user_attribute_product_order_user_attribute_i_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_order_user_attribute_product_order_user_attribute_i_seq OWNER TO postgres;

--
-- Name: product_order_user_attribute_product_order_user_attribute_i_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_order_user_attribute_product_order_user_attribute_i_seq OWNED BY product_order_user_attribute.product_order_user_attribute_id;


--
-- Name: product_product_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_product_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_product_id_seq OWNER TO postgres;

--
-- Name: product_product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_product_id_seq OWNED BY product.product_id;


--
-- Name: product_selected_attributes; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_selected_attributes (
    product_selected_attributes_id bigint NOT NULL,
    attribute_id integer,
    attribute_values_id integer,
    product_id integer
);


ALTER TABLE public.product_selected_attributes OWNER TO postgres;

--
-- Name: product_selected_attributes_product_selected_attributes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_selected_attributes_product_selected_attributes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_selected_attributes_product_selected_attributes_id_seq OWNER TO postgres;

--
-- Name: product_selected_attributes_product_selected_attributes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_selected_attributes_product_selected_attributes_id_seq OWNED BY product_selected_attributes.product_selected_attributes_id;


--
-- Name: product_specifications; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_specifications (
    prod_spec_id bigint NOT NULL,
    product_id integer NOT NULL,
    spec_title text,
    spec_descp text,
    lang smallint DEFAULT 1,
    spec_title_arabic text,
    spec_descp_arabic text
);


ALTER TABLE public.product_specifications OWNER TO postgres;

--
-- Name: product_specifications_prod_spec_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_specifications_prod_spec_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_specifications_prod_spec_id_seq OWNER TO postgres;

--
-- Name: product_specifications_prod_spec_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_specifications_prod_spec_id_seq OWNED BY product_specifications.prod_spec_id;


--
-- Name: product_stores; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_stores (
    product_store_id integer NOT NULL,
    product_id integer,
    vendor_store_id integer
);


ALTER TABLE public.product_stores OWNER TO postgres;

--
-- Name: product_stores_product_store_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_stores_product_store_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_stores_product_store_id_seq OWNER TO postgres;

--
-- Name: product_stores_product_store_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_stores_product_store_id_seq OWNED BY product_stores.product_store_id;


--
-- Name: product_tracking_status; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_tracking_status (
    product_tracking_status_id bigint NOT NULL,
    status_id integer,
    status_date timestamp without time zone,
    status_note character varying(2000),
    order_block_id integer,
    product_attribute_id integer,
    changed_by integer,
    delivery_date date
);


ALTER TABLE public.product_tracking_status OWNER TO postgres;

--
-- Name: product_tracking_status_product_tracking_status_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_tracking_status_product_tracking_status_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_tracking_status_product_tracking_status_id_seq OWNER TO postgres;

--
-- Name: product_tracking_status_product_tracking_status_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_tracking_status_product_tracking_status_id_seq OWNED BY product_tracking_status.product_tracking_status_id;


--
-- Name: product_variations; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE product_variations (
    product_variations_id bigint NOT NULL,
    attribute_id integer,
    attribute_values_id integer,
    product_attribute_id integer,
    product_id integer
);


ALTER TABLE public.product_variations OWNER TO postgres;

--
-- Name: product_variations_product_variations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE product_variations_product_variations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_variations_product_variations_id_seq OWNER TO postgres;

--
-- Name: product_variations_product_variations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE product_variations_product_variations_id_seq OWNED BY product_variations.product_variations_id;


--
-- Name: project; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE project (
    project_id bigint NOT NULL,
    property_type_id bigint NOT NULL,
    user_id bigint NOT NULL,
    project_title character varying(100) NOT NULL,
    description text,
    uploads text,
    post_date timestamp without time zone NOT NULL,
    closing_date timestamp without time zone NOT NULL,
    status integer NOT NULL,
    request_status integer DEFAULT 0 NOT NULL,
    action_time timestamp without time zone,
    location text,
    latitude double precision,
    longitude double precision,
    city bigint NOT NULL,
    skip_architect_status integer DEFAULT 0 NOT NULL,
    contractor_type_id bigint
);


ALTER TABLE public.project OWNER TO postgres;

--
-- Name: project_documents; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE project_documents (
    doc_id bigint NOT NULL,
    "Project_id" bigint NOT NULL,
    uploads character varying(500),
    status smallint DEFAULT 1 NOT NULL
);


ALTER TABLE public.project_documents OWNER TO postgres;

--
-- Name: project_documents_doc; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE project_documents_doc (
    doc_id bigint NOT NULL,
    "Project_id" bigint NOT NULL,
    documents text,
    status smallint DEFAULT 1 NOT NULL
);


ALTER TABLE public.project_documents_doc OWNER TO postgres;

--
-- Name: project_documents_doc_doc_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE project_documents_doc_doc_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.project_documents_doc_doc_id_seq OWNER TO postgres;

--
-- Name: project_documents_doc_doc_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE project_documents_doc_doc_id_seq OWNED BY project_documents_doc.doc_id;


--
-- Name: project_documents_doc_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE project_documents_doc_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.project_documents_doc_id_seq OWNER TO postgres;

--
-- Name: project_documents_doc_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE project_documents_doc_id_seq OWNED BY project_documents.doc_id;


--
-- Name: project_project_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE project_project_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.project_project_id_seq OWNER TO postgres;

--
-- Name: project_project_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE project_project_id_seq OWNED BY project.project_id;


--
-- Name: promo_details; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE promo_details (
    promo_details_id integer NOT NULL,
    promo_details_cart_id integer,
    promo_details_promo_code character varying(30),
    promo_details_date timestamp without time zone
);


ALTER TABLE public.promo_details OWNER TO postgres;

--
-- Name: promo_details_promo_details_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE promo_details_promo_details_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.promo_details_promo_details_id_seq OWNER TO postgres;

--
-- Name: promo_details_promo_details_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE promo_details_promo_details_id_seq OWNED BY promo_details.promo_details_id;


--
-- Name: property; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE property (
    property_id integer NOT NULL,
    property_type character varying,
    property_name character varying,
    property_bedroom integer,
    property_bathroom integer,
    property_sqft character varying,
    property_desc text,
    property_amenities text,
    property_location text,
    property_language_code integer,
    property_status integer,
    property_created_date timestamp without time zone,
    latitude character varying,
    longitude character varying,
    category_type integer,
    bedroom_maids integer,
    is_premium integer,
    is_sale integer,
    service_charges character varying,
    completion_level character varying,
    featured integer,
    rent_type character varying,
    property_price double precision DEFAULT 0.00
);


ALTER TABLE public.property OWNER TO postgres;

--
-- Name: property_amenities; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE property_amenities (
    property_amenities_id bigint NOT NULL,
    property_id integer,
    amenities_id integer
);


ALTER TABLE public.property_amenities OWNER TO postgres;

--
-- Name: property_amenities_property_amenities_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE property_amenities_property_amenities_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.property_amenities_property_amenities_id_seq OWNER TO postgres;

--
-- Name: property_amenities_property_amenities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE property_amenities_property_amenities_id_seq OWNED BY property_amenities.property_amenities_id;


--
-- Name: property_bkp; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE property_bkp (
    property_id integer,
    property_name character varying(100) NOT NULL,
    property_size character varying(100),
    property_price character varying(100),
    property_bedroom character varying(100),
    property_bathroom character varying(100),
    property_language_code integer,
    property_status integer,
    property_created_date timestamp without time zone,
    property_logo character varying(100),
    vehicle_type_id bigint,
    vehicle_category_id bigint,
    property_desc text
);


ALTER TABLE public.property_bkp OWNER TO postgres;

--
-- Name: property_images; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE property_images (
    property_images_id integer NOT NULL,
    property_id integer,
    property_images_name character varying,
    sort_order integer
);


ALTER TABLE public.property_images OWNER TO postgres;

--
-- Name: property_images_property_images_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE property_images_property_images_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.property_images_property_images_id_seq OWNER TO postgres;

--
-- Name: property_images_property_images_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE property_images_property_images_id_seq OWNED BY property_images.property_images_id;


--
-- Name: property_property_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE property_property_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.property_property_id_seq OWNER TO postgres;

--
-- Name: property_property_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE property_property_id_seq OWNED BY property.property_id;


--
-- Name: property_types; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE property_types (
    pk_id bigint NOT NULL,
    id bigint NOT NULL,
    language_code smallint NOT NULL,
    property_types text,
    arr_property_types text,
    status smallint DEFAULT 1 NOT NULL,
    added_date timestamp without time zone
);


ALTER TABLE public.property_types OWNER TO postgres;

--
-- Name: property_types_pk_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE property_types_pk_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.property_types_pk_id_seq OWNER TO postgres;

--
-- Name: property_types_pk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE property_types_pk_id_seq OWNED BY property_types.pk_id;


--
-- Name: search_history; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE search_history (
    search_history_id integer NOT NULL,
    keyword text,
    search_date timestamp without time zone DEFAULT now(),
    search_user_id integer,
    language smallint DEFAULT 1
);


ALTER TABLE public.search_history OWNER TO postgres;

--
-- Name: search_history_search_history_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE search_history_search_history_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.search_history_search_history_id_seq OWNER TO postgres;

--
-- Name: search_history_search_history_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE search_history_search_history_id_seq OWNED BY search_history.search_history_id;


--
-- Name: seller_images; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE seller_images (
    seller_image_id integer NOT NULL,
    seller_id integer NOT NULL,
    image character varying(256) NOT NULL,
    default_image smallint DEFAULT 0 NOT NULL
);


ALTER TABLE public.seller_images OWNER TO postgres;

--
-- Name: seller_images_seller_image_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE seller_images_seller_image_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.seller_images_seller_image_id_seq OWNER TO postgres;

--
-- Name: seller_images_seller_image_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE seller_images_seller_image_id_seq OWNED BY seller_images.seller_image_id;


--
-- Name: sent_rating_email; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE sent_rating_email (
    id bigint NOT NULL,
    user_id integer,
    product_attribute_id integer,
    response_date timestamp without time zone
);


ALTER TABLE public.sent_rating_email OWNER TO postgres;

--
-- Name: sent_rating_email_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE sent_rating_email_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.sent_rating_email_id_seq OWNER TO postgres;

--
-- Name: sent_rating_email_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE sent_rating_email_id_seq OWNED BY sent_rating_email.id;


--
-- Name: shipping_charge; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE shipping_charge (
    ship_charge_id bigint NOT NULL,
    vendor_id integer,
    ship_method_name character varying(100),
    min_weight integer,
    max_weight integer,
    ship_cost integer,
    ship_created_date timestamp without time zone,
    ship_updated_date timestamp without time zone
);


ALTER TABLE public.shipping_charge OWNER TO postgres;

--
-- Name: shipping_class; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE shipping_class (
    shipping_class_id integer NOT NULL,
    shipping_class_name character varying(100),
    status integer
);


ALTER TABLE public.shipping_class OWNER TO postgres;

--
-- Name: shipping_class_shipping_class_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE shipping_class_shipping_class_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.shipping_class_shipping_class_id_seq OWNER TO postgres;

--
-- Name: shipping_class_shipping_class_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE shipping_class_shipping_class_id_seq OWNED BY shipping_class.shipping_class_id;


--
-- Name: shipping_type_desc; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE shipping_type_desc (
    shipping_desc_id integer NOT NULL,
    shipping_desc character varying(500),
    shipping_desc_arabic character varying(1000)
);


ALTER TABLE public.shipping_type_desc OWNER TO postgres;

--
-- Name: TABLE shipping_type_desc; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE shipping_type_desc IS 'description of product_order_details shipping_type column';


--
-- Name: shipping_type_master; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE shipping_type_master (
    shipping_type_master_id bigint NOT NULL,
    shipping_type_master_name character varying(100),
    shipping_type_master_status integer
);


ALTER TABLE public.shipping_type_master OWNER TO postgres;

--
-- Name: shipping_type_master_shipping_type_master_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE shipping_type_master_shipping_type_master_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.shipping_type_master_shipping_type_master_id_seq OWNER TO postgres;

--
-- Name: shipping_type_master_shipping_type_master_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE shipping_type_master_shipping_type_master_id_seq OWNED BY shipping_type_master.shipping_type_master_id;


--
-- Name: slider_images; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE slider_images (
    si_id integer,
    si_name character varying(100) NOT NULL,
    si_target character varying(100) NOT NULL,
    si_url character varying(2000) NOT NULL,
    si_language_code integer,
    si_status integer,
    si_created_date timestamp without time zone,
    si_image character varying(100)
);


ALTER TABLE public.slider_images OWNER TO postgres;

--
-- Name: slider_images_app; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE slider_images_app (
    si_id integer,
    si_name character varying(100) NOT NULL,
    si_target character varying(100) NOT NULL,
    si_url character varying(100) NOT NULL,
    si_language_code integer,
    si_status integer,
    si_created_date timestamp without time zone,
    si_image character varying(100),
    si_type integer DEFAULT 0,
    si_type_id character varying(200)
);


ALTER TABLE public.slider_images_app OWNER TO postgres;

--
-- Name: status_master; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE status_master (
    id bigint NOT NULL,
    status_english character varying(2000),
    status_arabic character varying(200)
);


ALTER TABLE public.status_master OWNER TO postgres;

--
-- Name: status_master_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE status_master_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.status_master_id_seq OWNER TO postgres;

--
-- Name: status_master_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE status_master_id_seq OWNED BY status_master.id;


--
-- Name: subscribe_email; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE subscribe_email (
    subscribe_id integer NOT NULL,
    subscribe_email character varying,
    created_date timestamp without time zone
);


ALTER TABLE public.subscribe_email OWNER TO postgres;

--
-- Name: subscribe_email_subscribe_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE subscribe_email_subscribe_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.subscribe_email_subscribe_id_seq OWNER TO postgres;

--
-- Name: subscribe_email_subscribe_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE subscribe_email_subscribe_id_seq OWNED BY subscribe_email.subscribe_id;


--
-- Name: suggections_sugg_id_seq; Type: SEQUENCE; Schema: public; Owner: jarsite
--

CREATE SEQUENCE suggections_sugg_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.suggections_sugg_id_seq OWNER TO jarsite;

--
-- Name: suggections; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE suggections (
    sugg_id bigint DEFAULT nextval('suggections_sugg_id_seq'::regclass) NOT NULL,
    user_id integer,
    user_message character varying(300),
    date timestamp without time zone DEFAULT now()
);


ALTER TABLE public.suggections OWNER TO postgres;

--
-- Name: temp_car_images; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE temp_car_images (
    id integer NOT NULL,
    image text,
    is_default integer,
    user_id bigint,
    status integer
);


ALTER TABLE public.temp_car_images OWNER TO postgres;

--
-- Name: temp_car_images_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE temp_car_images_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.temp_car_images_id_seq OWNER TO postgres;

--
-- Name: temp_car_images_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE temp_car_images_id_seq OWNED BY temp_car_images.id;


--
-- Name: temp_product_order_details; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE temp_product_order_details (
    product_order_id integer NOT NULL,
    order_block_id integer,
    shipping_charge double precision,
    discount_price double precision,
    vat_price double precision,
    total_price double precision,
    payment_status integer,
    delivery_status integer,
    shipping_address_id integer,
    transaction_id_no character varying(100),
    order_placed_date timestamp without time zone,
    payment_date timestamp without time zone,
    payment_type integer,
    user_id integer,
    coupon_code character varying(100),
    driver_order_id character varying(200),
    actual_amount_paid double precision DEFAULT 0,
    redeemed_amount double precision DEFAULT 0,
    shipping_type integer,
    buy_mode integer,
    sub_total double precision DEFAULT 0,
    actual_amount_paid_uc double precision DEFAULT 0,
    redeemed_amount_uc double precision DEFAULT 0,
    vat_price_uc double precision DEFAULT 0,
    sub_total_uc double precision DEFAULT 0,
    shipping_charge_uc double precision DEFAULT 0,
    discount_price_uc double precision DEFAULT 0,
    total_price_uc double precision DEFAULT 0,
    currency_code character varying(10) DEFAULT 0,
    used_cash_points double precision DEFAULT 0,
    earned_cash_points double precision DEFAULT 0,
    order_no character varying(256),
    pay_with_points smallint DEFAULT 0,
    "store_id " integer,
    measurement_charge double precision DEFAULT 0 NOT NULL,
    measurement_charge_uc double precision DEFAULT 0 NOT NULL,
    vat_perc double precision DEFAULT 0 NOT NULL,
    coupon_code_id bigint,
    billing_address_id bigint
);


ALTER TABLE public.temp_product_order_details OWNER TO postgres;

--
-- Name: temp_product_order_details_product_order_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE temp_product_order_details_product_order_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.temp_product_order_details_product_order_id_seq OWNER TO postgres;

--
-- Name: temp_product_order_details_product_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE temp_product_order_details_product_order_id_seq OWNED BY temp_product_order_details.product_order_id;


--
-- Name: temp_product_order_history; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE temp_product_order_history (
    history_id integer NOT NULL,
    order_block_id integer,
    product_id integer,
    product_attribute_id integer,
    purchase_qty double precision,
    unit_price double precision,
    teyar_commission double precision,
    category_commission double precision,
    product_sub_price double precision,
    unit_shipping_charge double precision,
    shipping_type integer,
    user_id integer,
    driver_order_id character varying(200),
    delivery_type integer,
    product_total_shipping_charge double precision DEFAULT 0,
    product_total_tax double precision DEFAULT 0,
    product_total double precision DEFAULT 0,
    created_at timestamp without time zone DEFAULT now(),
    unit_price_uc double precision DEFAULT 0,
    unit_shipping_charge_uc double precision DEFAULT 0,
    product_sub_price_uc double precision DEFAULT 0,
    product_total_tax_uc double precision DEFAULT 0,
    product_total_shipping_charge_uc double precision DEFAULT 0,
    product_total_uc double precision DEFAULT 0,
    product_cash_point double precision DEFAULT 0,
    total_cash_points double precision DEFAULT 0,
    store_id integer,
    tailor_request smallint DEFAULT 0 NOT NULL,
    measurement_id bigint,
    vendor_commission double precision DEFAULT 0 NOT NULL,
    khiat_commission double precision DEFAULT 0 NOT NULL,
    unit_measurement_charge double precision DEFAULT 0 NOT NULL,
    unit_measurement_charge_uc double precision DEFAULT 0 NOT NULL,
    comment text,
    driver_earnings double precision
);


ALTER TABLE public.temp_product_order_history OWNER TO postgres;

--
-- Name: temp_product_order_history_history_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE temp_product_order_history_history_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.temp_product_order_history_history_id_seq OWNER TO postgres;

--
-- Name: temp_product_order_history_history_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE temp_product_order_history_history_id_seq OWNED BY temp_product_order_history.history_id;


--
-- Name: temp_product_order_user_attribute; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE temp_product_order_user_attribute (
    temp_product_order_user_attribute_id bigint NOT NULL,
    history_id bigint NOT NULL,
    attribute_id bigint NOT NULL,
    attribute_value_id bigint NOT NULL,
    attribute_value character varying(100) NOT NULL,
    extra_price double precision
);


ALTER TABLE public.temp_product_order_user_attribute OWNER TO postgres;

--
-- Name: temp_product_order_user_attri_temp_product_order_user_attri_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE temp_product_order_user_attri_temp_product_order_user_attri_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.temp_product_order_user_attri_temp_product_order_user_attri_seq OWNER TO postgres;

--
-- Name: temp_product_order_user_attri_temp_product_order_user_attri_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE temp_product_order_user_attri_temp_product_order_user_attri_seq OWNED BY temp_product_order_user_attribute.temp_product_order_user_attribute_id;


--
-- Name: temp_reviews; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE temp_reviews (
    type bigint NOT NULL,
    rating bigint NOT NULL,
    review text NOT NULL,
    created_date timestamp without time zone
);


ALTER TABLE public.temp_reviews OWNER TO postgres;

--
-- Name: tender_uploads; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE tender_uploads (
    upload_id bigint NOT NULL,
    tender_id bigint NOT NULL,
    tender_file character varying(120) NOT NULL,
    status smallint DEFAULT 1 NOT NULL,
    action_time timestamp without time zone NOT NULL
);


ALTER TABLE public.tender_uploads OWNER TO postgres;

--
-- Name: tender_uploads_upload_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE tender_uploads_upload_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tender_uploads_upload_id_seq OWNER TO postgres;

--
-- Name: tender_uploads_upload_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE tender_uploads_upload_id_seq OWNED BY tender_uploads.upload_id;


--
-- Name: tenders; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE tenders (
    tender_id bigint NOT NULL,
    tender_no character varying(100) NOT NULL,
    request_id bigint NOT NULL,
    opening_date timestamp without time zone,
    closing_date timestamp without time zone,
    description text,
    "tenderBudget" double precision,
    status smallint DEFAULT 1 NOT NULL,
    expire_notify_status smallint DEFAULT 0 NOT NULL,
    action_time timestamp without time zone
);


ALTER TABLE public.tenders OWNER TO postgres;

--
-- Name: tenders_tender_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE tenders_tender_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tenders_tender_id_seq OWNER TO postgres;

--
-- Name: tenders_tender_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE tenders_tender_id_seq OWNED BY tenders.tender_id;


--
-- Name: terms_and_conditions; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE terms_and_conditions (
    tc_id integer NOT NULL,
    tc_title text NOT NULL,
    tc_description text,
    tc_title_arabic text,
    tc_description_arabic text,
    updated_at timestamp without time zone,
    status smallint DEFAULT 1
);


ALTER TABLE public.terms_and_conditions OWNER TO postgres;

--
-- Name: terms_and_conditions_tc_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE terms_and_conditions_tc_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.terms_and_conditions_tc_id_seq OWNER TO postgres;

--
-- Name: terms_and_conditions_tc_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE terms_and_conditions_tc_id_seq OWNED BY terms_and_conditions.tc_id;


--
-- Name: testimonial; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE testimonial (
    testimonial_id bigint NOT NULL,
    first_name character varying(100),
    last_name character varying,
    user_type integer,
    testimonial_status integer,
    testimonial character varying(1000),
    testimonial_arabic character varying(1000),
    profile_image character varying(100),
    testimonial_created_by integer,
    testimonial_created_time timestamp without time zone,
    testimonial_updated_by integer,
    testimonial_updated_time timestamp without time zone
);


ALTER TABLE public.testimonial OWNER TO postgres;

--
-- Name: testimonial_testimonial_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE testimonial_testimonial_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.testimonial_testimonial_id_seq OWNER TO postgres;

--
-- Name: testimonial_testimonial_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE testimonial_testimonial_id_seq OWNED BY testimonial.testimonial_id;


--
-- Name: tracking_driver_autoid; Type: SEQUENCE; Schema: public; Owner: jarsite
--

CREATE SEQUENCE tracking_driver_autoid
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tracking_driver_autoid OWNER TO jarsite;

--
-- Name: tracking_order_driver; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE tracking_order_driver (
    id integer DEFAULT nextval('tracking_driver_autoid'::regclass),
    order_id character varying,
    remark character varying,
    driver_id integer,
    entry_date timestamp without time zone,
    status character varying(200)
);


ALTER TABLE public.tracking_order_driver OWNER TO postgres;

--
-- Name: TABLE tracking_order_driver; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE tracking_order_driver IS '111';


--
-- Name: transmission_type; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE transmission_type (
    transmission_id integer,
    transmission_name text,
    transmission_language_code integer,
    transmission_status integer,
    transmission_created_date timestamp without time zone,
    transmission_icon text
);


ALTER TABLE public.transmission_type OWNER TO postgres;

--
-- Name: user_docs; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE user_docs (
    doc_id integer NOT NULL,
    user_id integer,
    image_path text,
    created_at timestamp without time zone
);


ALTER TABLE public.user_docs OWNER TO postgres;

--
-- Name: user_docs_doc_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE user_docs_doc_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_docs_doc_id_seq OWNER TO postgres;

--
-- Name: user_docs_doc_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE user_docs_doc_id_seq OWNED BY user_docs.doc_id;


--
-- Name: user_otp; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE user_otp (
    id bigint NOT NULL,
    otp_user_id bigint,
    otp character varying(20),
    otp_time timestamp without time zone
);


ALTER TABLE public.user_otp OWNER TO postgres;

--
-- Name: user_otp_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE user_otp_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_otp_id_seq OWNER TO postgres;

--
-- Name: user_otp_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE user_otp_id_seq OWNED BY user_otp.id;


--
-- Name: user_packages; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE user_packages (
    user_package_id integer NOT NULL,
    user_id integer,
    package_id integer,
    from_date date,
    to_date date,
    user_package_status integer DEFAULT 1,
    created_date timestamp without time zone
);


ALTER TABLE public.user_packages OWNER TO postgres;

--
-- Name: user_packages_user_package_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE user_packages_user_package_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_packages_user_package_id_seq OWNER TO postgres;

--
-- Name: user_packages_user_package_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE user_packages_user_package_id_seq OWNED BY user_packages.user_package_id;


--
-- Name: user_rating_for_seller; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE user_rating_for_seller (
    id bigint NOT NULL,
    user_id integer,
    seller_id integer,
    user_rating double precision,
    feedback text,
    date timestamp without time zone DEFAULT now(),
    title character varying(500)
);


ALTER TABLE public.user_rating_for_seller OWNER TO postgres;

--
-- Name: user_rating_for_seller_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE user_rating_for_seller_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_rating_for_seller_id_seq OWNER TO postgres;

--
-- Name: user_rating_for_seller_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE user_rating_for_seller_id_seq OWNED BY user_rating_for_seller.id;


--
-- Name: user_ratings; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE user_ratings (
    id bigint NOT NULL,
    user_id integer,
    product_id integer,
    product_attribute_id integer,
    user_rating double precision,
    feedback text,
    date timestamp without time zone DEFAULT now(),
    title character varying(500)
);


ALTER TABLE public.user_ratings OWNER TO postgres;

--
-- Name: user_ratings_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE user_ratings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_ratings_id_seq OWNER TO postgres;

--
-- Name: user_ratings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE user_ratings_id_seq OWNED BY user_ratings.id;


--
-- Name: user_shiping_details; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE user_shiping_details (
    user_shiping_details_phone character varying(20),
    user_shiping_details_loc character varying(300),
    user_shiping_details_street character varying(100),
    user_shiping_details_building character varying(100),
    user_shiping_details_landmark character varying(300),
    user_shiping_details_status integer DEFAULT 1,
    user_shiping_details_floorno character varying(200),
    user_shiping_details_flatno character varying(250),
    user_shiping_details_note character varying(250),
    user_shiping_details_city integer,
    user_shiping_details_area integer,
    user_shiping_details_user_id integer,
    user_shiping_details_id bigint NOT NULL,
    user_shiping_details_loc_type integer,
    user_shiping_details_latitude character varying(30),
    user_shiping_details_longitude character varying(30),
    user_shiping_country_id integer,
    first_name character varying(200),
    last_name character varying(200),
    user_shiping_zipcode character varying(100),
    default_address_status bigint DEFAULT 0,
    user_shipping_email character varying(100),
    remind_address integer DEFAULT 0,
    user_shiping_details_dial_code character varying(10)
);


ALTER TABLE public.user_shiping_details OWNER TO postgres;

--
-- Name: user_shiping_details_user_shiping_details_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE user_shiping_details_user_shiping_details_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_shiping_details_user_shiping_details_id_seq OWNER TO postgres;

--
-- Name: user_shiping_details_user_shiping_details_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE user_shiping_details_user_shiping_details_id_seq OWNED BY user_shiping_details.user_shiping_details_id;


--
-- Name: user_table; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE user_table (
    user_id bigint NOT NULL,
    user_first_name character varying(100),
    user_last_name character varying(100),
    user_country_id integer,
    user_email_id character varying(100),
    user_password character varying(100),
    user_gender integer DEFAULT 1,
    user_status integer,
    user_device_token character varying(500),
    user_device_type character varying(20),
    user_created_by character(1),
    user_created_date timestamp without time zone DEFAULT now(),
    user_deleted integer,
    user_type character(1),
    image character varying(500),
    facebook_link character varying(200),
    twitter_link character varying(200),
    instagram_link character varying(200),
    snapchat_link character varying(200),
    telegram_link character varying(200),
    login_type character varying(50),
    background_image character varying(500),
    fcm_token character varying(300),
    fcm_followers_group character varying(300),
    about_me text,
    social_key character varying(50),
    user_custom_id character varying(100),
    specialization character varying(2000),
    acces_token character varying(100),
    user_last_login timestamp without time zone,
    user_access_token character varying(100),
    dial_code character varying(5),
    phone_number character varying(20),
    referal_code character varying(100),
    firebase_user_key character varying(128),
    user_phone_otp character varying(10),
    phone_verified smallint DEFAULT 0,
    temp_dial_code character varying(5),
    temp_phone_number character varying(20),
    user_points double precision DEFAULT 0,
    used_points double precision DEFAULT 0,
    registration_type character varying(2) DEFAULT 'U'::character varying,
    company_name character varying(512),
    trn_no character varying(50),
    invitation_code character varying(10),
    user_city_id bigint,
    user_location character varying(500),
    user_latitude character varying(30),
    user_longitude character varying(30),
    trade_license_no character varying(100),
    youtube_link text,
    website_link text,
    terms_and_conditions integer DEFAULT 0,
    slug character varying(1000),
    is_suspended integer DEFAULT 0
);


ALTER TABLE public.user_table OWNER TO postgres;

--
-- Name: COLUMN user_table.is_suspended; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN user_table.is_suspended IS '0-Active, 1-Suspended';


--
-- Name: user_table_temp; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE user_table_temp (
    temp_user_id integer NOT NULL,
    user_first_name character varying(100),
    user_last_name character varying(100),
    user_country_id integer,
    user_email_id character varying(256),
    user_password character varying(128),
    user_gender integer DEFAULT 1,
    user_status integer,
    user_device_token character varying(500),
    user_device_type character varying(20),
    user_created_by character(1),
    user_created_date timestamp without time zone,
    user_deleted integer,
    user_type character(1),
    image character varying(500),
    login_type character varying(50),
    background_image character varying(500),
    fcm_token character varying(300),
    fcm_followers_group character varying(300),
    about_me text,
    social_key character varying(50),
    user_custom_id character varying(100),
    user_last_login timestamp without time zone,
    user_access_token character varying(100),
    dial_code character varying(5),
    phone_number character varying(20),
    referal_code character varying(100),
    firebase_user_key character varying(128),
    user_phone_otp character varying(10),
    phone_verified smallint DEFAULT 0,
    temp_dial_code character varying(5),
    temp_phone_number character varying(20),
    user_points double precision DEFAULT 0,
    used_points double precision DEFAULT 0,
    registration_type character varying(2) DEFAULT 'U'::character varying,
    company_name character varying(512),
    trn_no character varying(50),
    location character varying(500),
    latitude character varying(30),
    longitude character varying(30),
    invitation_code character varying(10),
    user_city_id integer
);


ALTER TABLE public.user_table_temp OWNER TO postgres;

--
-- Name: user_table_temp_temp_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE user_table_temp_temp_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_table_temp_temp_user_id_seq OWNER TO postgres;

--
-- Name: user_table_temp_temp_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE user_table_temp_temp_user_id_seq OWNED BY user_table_temp.temp_user_id;


--
-- Name: user_type; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE user_type (
    user_type_id bigint NOT NULL,
    user_type_name_eng character varying(100),
    user_type_name_arb character varying(100),
    user_type_status integer
);


ALTER TABLE public.user_type OWNER TO postgres;

--
-- Name: user_type_user_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE user_type_user_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_type_user_type_id_seq OWNER TO postgres;

--
-- Name: user_type_user_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE user_type_user_type_id_seq OWNED BY user_type.user_type_id;


--
-- Name: user_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE user_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_user_id_seq OWNER TO postgres;

--
-- Name: user_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE user_user_id_seq OWNED BY user_table.user_id;


--
-- Name: vat_percentage; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE vat_percentage (
    vat_id bigint NOT NULL,
    vat_perc double precision,
    status integer,
    vat_added_date timestamp without time zone,
    included_in_price smallint DEFAULT 1 NOT NULL
);


ALTER TABLE public.vat_percentage OWNER TO postgres;

--
-- Name: vat_percentage_vat_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE vat_percentage_vat_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.vat_percentage_vat_id_seq OWNER TO postgres;

--
-- Name: vat_percentage_vat_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE vat_percentage_vat_id_seq OWNED BY vat_percentage.vat_id;


--
-- Name: vehicle_category; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE vehicle_category (
    vehicle_category_id integer NOT NULL,
    vehicle_category_name character varying,
    vehicle_category_parent_id bigint,
    vehicle_category_status bigint,
    vehicle_category_language_code bigint,
    vehicle_category_created_at timestamp without time zone,
    vehicle_type_id bigint
);


ALTER TABLE public.vehicle_category OWNER TO postgres;

--
-- Name: vehicle_category_list; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE vehicle_category_list (
    list_id integer NOT NULL,
    car_id bigint,
    vehicle_category_id bigint
);


ALTER TABLE public.vehicle_category_list OWNER TO postgres;

--
-- Name: vehicle_category_list_list_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE vehicle_category_list_list_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.vehicle_category_list_list_id_seq OWNER TO postgres;

--
-- Name: vehicle_category_list_list_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE vehicle_category_list_list_id_seq OWNED BY vehicle_category_list.list_id;


--
-- Name: vehicle_category_vehicle_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE vehicle_category_vehicle_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.vehicle_category_vehicle_category_id_seq OWNER TO postgres;

--
-- Name: vehicle_category_vehicle_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE vehicle_category_vehicle_category_id_seq OWNED BY vehicle_category.vehicle_category_id;


--
-- Name: vehicle_type; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE vehicle_type (
    id integer,
    vehicle_type character varying(60),
    language_type integer
);


ALTER TABLE public.vehicle_type OWNER TO postgres;

--
-- Name: vehicle_types; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE vehicle_types (
    vehicle_type_id integer NOT NULL,
    vehicle_type_name character varying,
    vehicle_created_on timestamp without time zone,
    vehicle_type_name_arabic character varying,
    vehicle_status integer,
    vehicle_uid character varying
);


ALTER TABLE public.vehicle_types OWNER TO postgres;

--
-- Name: vehicle_types_vehicle_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE vehicle_types_vehicle_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.vehicle_types_vehicle_type_id_seq OWNER TO postgres;

--
-- Name: vehicle_types_vehicle_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE vehicle_types_vehicle_type_id_seq OWNED BY vehicle_types.vehicle_type_id;


--
-- Name: vehicle_year; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE vehicle_year (
    year_id integer NOT NULL,
    vehicle_year integer,
    status integer,
    created_date_time timestamp without time zone
);


ALTER TABLE public.vehicle_year OWNER TO postgres;

--
-- Name: vehicle_year_year_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE vehicle_year_year_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.vehicle_year_year_id_seq OWNER TO postgres;

--
-- Name: vehicle_year_year_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE vehicle_year_year_id_seq OWNED BY vehicle_year.year_id;


--
-- Name: vendor_stores; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE vendor_stores (
    vendor_user_id integer,
    store_name_english text,
    store_name_arabic text,
    address text,
    phone character varying(120),
    email character varying(150),
    location character varying(200),
    latitude character varying(150),
    longitude character varying(150),
    store_status integer DEFAULT 1,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    street text,
    about_store_arabic text,
    about_store_english text,
    building text,
    dial_code character varying(20),
    vendor_store_id integer NOT NULL
);


ALTER TABLE public.vendor_stores OWNER TO postgres;

--
-- Name: vendor_stores_vendor_store_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE vendor_stores_vendor_store_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.vendor_stores_vendor_store_id_seq OWNER TO postgres;

--
-- Name: vendor_stores_vendor_store_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE vendor_stores_vendor_store_id_seq OWNED BY vendor_stores.vendor_store_id;


--
-- Name: wallet_token; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE wallet_token (
    wallet_token_id integer NOT NULL,
    card_number character varying(40),
    expiry_month character varying(2),
    expiry_year character varying(4),
    token_number character varying(40),
    card_type character varying(4),
    token_date timestamp without time zone,
    token_amount double precision,
    user_id integer,
    card_number_org character varying(50),
    card_cvv character varying(6),
    profile_id character varying(100),
    token_updated_date timestamp without time zone
);


ALTER TABLE public.wallet_token OWNER TO postgres;

--
-- Name: wallet_token_wallet_token_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE wallet_token_wallet_token_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.wallet_token_wallet_token_id_seq OWNER TO postgres;

--
-- Name: wallet_token_wallet_token_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE wallet_token_wallet_token_id_seq OWNED BY wallet_token.wallet_token_id;


--
-- Name: wheels; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE wheels (
    wheel_id integer NOT NULL,
    wheel_name character varying,
    wheel_status bigint,
    wheel_created timestamp without time zone,
    wheel_language_code bigint,
    vehicle_type integer
);


ALTER TABLE public.wheels OWNER TO postgres;

--
-- Name: wheels_wheel_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE wheels_wheel_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.wheels_wheel_id_seq OWNER TO postgres;

--
-- Name: wheels_wheel_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE wheels_wheel_id_seq OWNED BY wheels.wheel_id;


--
-- Name: witdrawal; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE witdrawal (
    witdrawal_id bigint NOT NULL,
    order_block_id integer,
    witdrawal_status integer,
    witdrawal_request_date timestamp without time zone,
    witdrawal_response_date timestamp without time zone
);


ALTER TABLE public.witdrawal OWNER TO postgres;

--
-- Name: witdrawal_witdrawal_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE witdrawal_witdrawal_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.witdrawal_witdrawal_id_seq OWNER TO postgres;

--
-- Name: witdrawal_witdrawal_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE witdrawal_witdrawal_id_seq OWNED BY witdrawal.witdrawal_id;


--
-- Name: youtube_video; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE youtube_video (
    video_id integer NOT NULL,
    youtube_video_link text,
    youtube_video_id character varying,
    status integer,
    created_date timestamp without time zone
);


ALTER TABLE public.youtube_video OWNER TO postgres;

--
-- Name: youtube_video_video_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE youtube_video_video_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.youtube_video_video_id_seq OWNER TO postgres;

--
-- Name: youtube_video_video_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE youtube_video_video_id_seq OWNED BY youtube_video.video_id;


--
-- Name: request_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY account_delete_request ALTER COLUMN request_id SET DEFAULT nextval('account_delete_request_request_id_seq'::regclass);


--
-- Name: action_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY action_master ALTER COLUMN action_id SET DEFAULT nextval('action_master_action_id_seq'::regclass);


--
-- Name: audit_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY admin_audit_trial ALTER COLUMN audit_id SET DEFAULT nextval('admin_audit_trial_audit_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY admin_basics ALTER COLUMN id SET DEFAULT nextval('admin_basics_id_seq'::regclass);


--
-- Name: admin_menu_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY admin_menu ALTER COLUMN admin_menu_id SET DEFAULT nextval('admin_menu_admin_menu_id_seq'::regclass);


--
-- Name: admin_user_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY admin_user ALTER COLUMN admin_user_id SET DEFAULT nextval('admin_user_admin_user_seq'::regclass);


--
-- Name: amenities_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY amenities ALTER COLUMN amenities_id SET DEFAULT nextval('amenities_amenities_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY api_currency_values ALTER COLUMN id SET DEFAULT nextval('api_currency_values_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY app_user ALTER COLUMN id SET DEFAULT nextval('app_user_id_seq'::regclass);


--
-- Name: request_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY architect_request ALTER COLUMN request_id SET DEFAULT nextval('architect_request_request_id_seq'::regclass);


--
-- Name: request_image_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY architect_request_images ALTER COLUMN request_image_id SET DEFAULT nextval('architect_request_images_request_image_id_seq'::regclass);


--
-- Name: article_type_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY article_type ALTER COLUMN article_type_id SET DEFAULT nextval('article_type_article_type_id_seq'::regclass);


--
-- Name: attribute_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY attribute ALTER COLUMN attribute_id SET DEFAULT nextval('attribute_attribute_id_seq'::regclass);


--
-- Name: attribute_category_map_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY attribute_category_map ALTER COLUMN attribute_category_map_id SET DEFAULT nextval('attribute_category_map_attribute_category_map_id_seq'::regclass);


--
-- Name: attribute_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY attribute_category_map ALTER COLUMN attribute_id SET DEFAULT nextval('attribute_category_map_attribute_id_seq'::regclass);


--
-- Name: category_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY attribute_category_map ALTER COLUMN category_id SET DEFAULT nextval('attribute_category_map_category_id_seq'::regclass);


--
-- Name: attribute_type_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY attribute_type ALTER COLUMN attribute_type_id SET DEFAULT nextval('attribute_type_attribute_type_id_seq'::regclass);


--
-- Name: attribute_values_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY attribute_values ALTER COLUMN attribute_values_id SET DEFAULT nextval('attribute_values_attribute_values_id_seq'::regclass);


--
-- Name: bank_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY bank_master ALTER COLUMN bank_id SET DEFAULT nextval('bank_master_bank_id_seq'::regclass);


--
-- Name: offer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY bank_offers ALTER COLUMN offer_id SET DEFAULT nextval('bank_offers_offer_id_seq'::regclass);


--
-- Name: bidding_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY bidding ALTER COLUMN bidding_id SET DEFAULT nextval('bidding_bidding_id_seq'::regclass);


--
-- Name: architect_upload_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY boq_design_architect ALTER COLUMN architect_upload_id SET DEFAULT nextval('boq_design_architect_architect_upload_id_seq'::regclass);


--
-- Name: boq_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY boq_uploads ALTER COLUMN boq_id SET DEFAULT nextval('boq_uploads_boq_id_seq'::regclass);


--
-- Name: boq_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY boq_uploads_doc ALTER COLUMN boq_id SET DEFAULT nextval('boq_uploads_doc_boq_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY bulk_notifications ALTER COLUMN id SET DEFAULT nextval('bulk_notifications_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY buy_a_car ALTER COLUMN id SET DEFAULT nextval('buy_a_car_id_seq'::regclass);


--
-- Name: cart_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY buynow_cart ALTER COLUMN cart_id SET DEFAULT nextval('buynow_cart_cart_id_seq'::regclass);


--
-- Name: campaigns_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY campaigns ALTER COLUMN campaigns_id SET DEFAULT nextval('campaigns_campaigns_id_seq'::regclass);


--
-- Name: car_extras_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY car_extras ALTER COLUMN car_extras_id SET DEFAULT nextval('car_extras_car_extras_id_seq'::regclass);


--
-- Name: car_feature_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY car_features_list ALTER COLUMN car_feature_id SET DEFAULT nextval('car_features_list_car_feature_id_seq'::regclass);


--
-- Name: car_image_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY car_image ALTER COLUMN car_image_id SET DEFAULT nextval('car_image_car_image_id_seq'::regclass);


--
-- Name: property_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY car_property_master ALTER COLUMN property_id SET DEFAULT nextval('car_property_master_property_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY car_specs ALTER COLUMN id SET DEFAULT nextval('car_specs_id_seq'::regclass);


--
-- Name: car_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY cars ALTER COLUMN car_id SET DEFAULT nextval('cars_car_id_seq'::regclass);


--
-- Name: cart_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY cart ALTER COLUMN cart_id SET DEFAULT nextval('cart_cart_id_seq'::regclass);


--
-- Name: cart_user_attribute_value_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY cart_user_attribute_value ALTER COLUMN cart_user_attribute_value_id SET DEFAULT nextval('cart_user_attribute_value_cart_user_attribute_value_id_seq'::regclass);


--
-- Name: cp_transaction_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY cash_point_transaction ALTER COLUMN cp_transaction_id SET DEFAULT nextval('cash_point_transaction_cp_transaction_id_seq'::regclass);


--
-- Name: cash_points_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY cash_points ALTER COLUMN cash_points_id SET DEFAULT nextval('cash_points_cash_points_id_seq'::regclass);


--
-- Name: cp_transfer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY cash_points_transfer ALTER COLUMN cp_transfer_id SET DEFAULT nextval('cash_points_transfer_cp_transfer_id_seq'::regclass);


--
-- Name: chat_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY chat ALTER COLUMN chat_id SET DEFAULT nextval('chat_chat_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY chat_messages ALTER COLUMN id SET DEFAULT nextval('chat_messages_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY contact_us ALTER COLUMN id SET DEFAULT nextval('contact_us_id_seq'::regclass);


--
-- Name: contractor_type_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY contractor_type ALTER COLUMN contractor_type_id SET DEFAULT nextval('contractor_type_contractor_type_id_seq'::regclass);


--
-- Name: coupon_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY coupon ALTER COLUMN coupon_id SET DEFAULT nextval('coupon_coupon_id_seq'::regclass);


--
-- Name: coupon_products_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY coupon_products ALTER COLUMN coupon_products_id SET DEFAULT nextval('coupon_products_coupon_products_id_seq'::regclass);


--
-- Name: coupon_usage_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY coupon_usage ALTER COLUMN coupon_usage_id SET DEFAULT nextval('coupon_usage_coupon_usage_id_seq'::regclass);


--
-- Name: currency_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY currencies ALTER COLUMN currency_id SET DEFAULT nextval('currencies_currency_id_seq'::regclass);


--
-- Name: currency_rate_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY currency_rates ALTER COLUMN currency_rate_id SET DEFAULT nextval('currency_rates_currency_rate_id_seq'::regclass);


--
-- Name: si_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY default_cms_content ALTER COLUMN si_id SET DEFAULT nextval('default_cms_content_si_id_seq'::regclass);


--
-- Name: design_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY design_upload_doc ALTER COLUMN design_id SET DEFAULT nextval('design_upload_doc_design_id_seq'::regclass);


--
-- Name: design_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY design_uploads ALTER COLUMN design_id SET DEFAULT nextval('design_uploads_design_id_seq'::regclass);


--
-- Name: designation_master_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY designation_master ALTER COLUMN designation_master_id SET DEFAULT nextval('designation_master_designation_master_id_seq'::regclass);


--
-- Name: draw_slip_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY draw_slip ALTER COLUMN draw_slip_id SET DEFAULT nextval('draw_slip_draw_slip_id_seq'::regclass);


--
-- Name: drive_system_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY drive_system ALTER COLUMN drive_system_id SET DEFAULT nextval('drive_system_drive_system_id_seq'::regclass);


--
-- Name: earning_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY driver_earning ALTER COLUMN earning_id SET DEFAULT nextval('driver_earning_earning_id_seq'::regclass);


--
-- Name: enquiry_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY enquiry ALTER COLUMN enquiry_id SET DEFAULT nextval('enquiry_enquiry_id_seq'::regclass);


--
-- Name: exchange_rate_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY exchange_rates ALTER COLUMN exchange_rate_id SET DEFAULT nextval('exchange_rates_exchange_rate_id_seq'::regclass);


--
-- Name: rating_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY external_rating ALTER COLUMN rating_id SET DEFAULT nextval('external_rating_rating_id_seq'::regclass);


--
-- Name: faq_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY faq ALTER COLUMN faq_id SET DEFAULT nextval('faq_faq_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY favourate ALTER COLUMN id SET DEFAULT nextval('favourate_id_seq'::regclass);


--
-- Name: fav_seller_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY favourate_sellers ALTER COLUMN fav_seller_id SET DEFAULT nextval('favourate_sellers_fav_seller_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY followers ALTER COLUMN id SET DEFAULT nextval('followers_id_seq'::regclass);


--
-- Name: enquiry_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY freelance_project_enquiry ALTER COLUMN enquiry_id SET DEFAULT nextval('freelance_project_enquiry_enquiry_id_seq'::regclass);


--
-- Name: freelance_project_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY freelance_projects ALTER COLUMN freelance_project_id SET DEFAULT nextval('freelance_projects_freelance_project_id_seq'::regclass);


--
-- Name: qutote_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY get_a_quote ALTER COLUMN qutote_id SET DEFAULT nextval('get_a_quote_qutote_id_seq'::regclass);


--
-- Name: home_banner_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY home_banners ALTER COLUMN home_banner_id SET DEFAULT nextval('home_banners_home_banner_id_seq'::regclass);


--
-- Name: home_offer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY home_offers ALTER COLUMN home_offer_id SET DEFAULT nextval('home_offers_home_offer_id_seq'::regclass);


--
-- Name: hourse_power_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY hoursepower ALTER COLUMN hourse_power_id SET DEFAULT nextval('hoursepower_hourse_power_id_seq'::regclass);


--
-- Name: work_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY how_it_work ALTER COLUMN work_id SET DEFAULT nextval('how_it_work_work_id_seq'::regclass);


--
-- Name: journey_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY journey ALTER COLUMN journey_id SET DEFAULT nextval('journey_journey_id_seq'::regclass);


--
-- Name: point_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY measurement_point ALTER COLUMN point_id SET DEFAULT nextval('measurement_point_point_id_seq'::regclass);


--
-- Name: point_val_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY measurement_point_values ALTER COLUMN point_val_id SET DEFAULT nextval('measurement_point_values_point_val_id_seq'::regclass);


--
-- Name: menu_perm_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY menu_permission ALTER COLUMN menu_perm_id SET DEFAULT nextval('menu_permission_menu_perm_id_seq'::regclass);


--
-- Name: meta_tags_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY meta_tags ALTER COLUMN meta_tags_id SET DEFAULT nextval('meta_tags_meta_tags_id_seq'::regclass);


--
-- Name: module_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY module_master ALTER COLUMN module_id SET DEFAULT nextval('module_master_module_id_seq'::regclass);


--
-- Name: newsletter_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY newsletter ALTER COLUMN newsletter_id SET DEFAULT nextval('newsletter_newsletter_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY notification ALTER COLUMN id SET DEFAULT nextval('notification_id_seq'::regclass);


--
-- Name: message; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY notification ALTER COLUMN message SET DEFAULT nextval('notification_message_seq'::regclass);


--
-- Name: notification_group_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY notification_groups ALTER COLUMN notification_group_id SET DEFAULT nextval('notification_groups_notification_group_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY notifications ALTER COLUMN id SET DEFAULT nextval('notifications_id_seq'::regclass);


--
-- Name: offer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY offer ALTER COLUMN offer_id SET DEFAULT nextval('offer_offer_id_seq'::regclass);


--
-- Name: report_issue_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY order_reported_issue ALTER COLUMN report_issue_id SET DEFAULT nextval('order_reported_issue_report_issue_id_seq'::regclass);


--
-- Name: temp_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY own_shipping_temp ALTER COLUMN temp_id SET DEFAULT nextval('own_shipping_temp_temp_id_seq'::regclass);


--
-- Name: package_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY package ALTER COLUMN package_id SET DEFAULT nextval('package_package_id_seq'::regclass);


--
-- Name: active_feature_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY package_active_features ALTER COLUMN active_feature_id SET DEFAULT nextval('package_active_features_active_feature_id_seq'::regclass);


--
-- Name: feature_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY package_features ALTER COLUMN feature_id SET DEFAULT nextval('package_features_feature_id_seq'::regclass);


--
-- Name: partner_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY partner ALTER COLUMN partner_id SET DEFAULT nextval('partner_partner_id_seq'::regclass);


--
-- Name: reset_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY password_reset ALTER COLUMN reset_id SET DEFAULT nextval('password_reset_reset_id_seq'::regclass);


--
-- Name: payment_refund_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY payment_refund ALTER COLUMN payment_refund_id SET DEFAULT nextval('payment_refund_payment_refund_id_seq'::regclass);


--
-- Name: payment_type_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY payment_type ALTER COLUMN payment_type_id SET DEFAULT nextval('payment_type_payment_type_id_seq'::regclass);


--
-- Name: privacy_policy_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY privacy_policy ALTER COLUMN privacy_policy_id SET DEFAULT nextval('privacy_policy_privacy_policy_id_seq'::regclass);


--
-- Name: product_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product ALTER COLUMN product_id SET DEFAULT nextval('product_product_id_seq'::regclass);


--
-- Name: product_attribute_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_attribute ALTER COLUMN product_attribute_id SET DEFAULT nextval('product_attribute_product_attribute_id_seq'::regclass);


--
-- Name: product_category_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_category ALTER COLUMN product_category_id SET DEFAULT nextval('product_category_product_category_id_seq'::regclass);


--
-- Name: perc_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_celebrity_perc ALTER COLUMN perc_id SET DEFAULT nextval('product_celebrity_perc_perc_id_seq'::regclass);


--
-- Name: change_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_change_history ALTER COLUMN change_id SET DEFAULT nextval('product_change_history_chanage_id_seq'::regclass);


--
-- Name: checkout_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_checkout ALTER COLUMN checkout_id SET DEFAULT nextval('product_checkout_checkout_id_seq'::regclass);


--
-- Name: product_order_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_order_details ALTER COLUMN product_order_id SET DEFAULT nextval('product_order_details_product_order_id_seq'::regclass);


--
-- Name: product_order_driver_view_log_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_order_driver_view_log ALTER COLUMN product_order_driver_view_log_id SET DEFAULT nextval('product_order_driver_view_log_product_order_driver_view_log_seq'::regclass);


--
-- Name: history_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_order_history ALTER COLUMN history_id SET DEFAULT nextval('product_order_history_history_id_seq'::regclass);


--
-- Name: order_issue_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_order_report_issue ALTER COLUMN order_issue_id SET DEFAULT nextval('product_order_report_issue_order_issue_id_seq'::regclass);


--
-- Name: order_status_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_order_status_history ALTER COLUMN order_status_id SET DEFAULT nextval('product_order_status_history_order_status_id_seq'::regclass);


--
-- Name: product_order_user_attribute_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_order_user_attribute ALTER COLUMN product_order_user_attribute_id SET DEFAULT nextval('product_order_user_attribute_product_order_user_attribute_i_seq'::regclass);


--
-- Name: product_selected_attributes_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_selected_attributes ALTER COLUMN product_selected_attributes_id SET DEFAULT nextval('product_selected_attributes_product_selected_attributes_id_seq'::regclass);


--
-- Name: prod_spec_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_specifications ALTER COLUMN prod_spec_id SET DEFAULT nextval('product_specifications_prod_spec_id_seq'::regclass);


--
-- Name: product_store_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_stores ALTER COLUMN product_store_id SET DEFAULT nextval('product_stores_product_store_id_seq'::regclass);


--
-- Name: product_tracking_status_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_tracking_status ALTER COLUMN product_tracking_status_id SET DEFAULT nextval('product_tracking_status_product_tracking_status_id_seq'::regclass);


--
-- Name: product_variations_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY product_variations ALTER COLUMN product_variations_id SET DEFAULT nextval('product_variations_product_variations_id_seq'::regclass);


--
-- Name: project_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY project ALTER COLUMN project_id SET DEFAULT nextval('project_project_id_seq'::regclass);


--
-- Name: doc_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY project_documents ALTER COLUMN doc_id SET DEFAULT nextval('project_documents_doc_id_seq'::regclass);


--
-- Name: doc_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY project_documents_doc ALTER COLUMN doc_id SET DEFAULT nextval('project_documents_doc_doc_id_seq'::regclass);


--
-- Name: promo_details_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY promo_details ALTER COLUMN promo_details_id SET DEFAULT nextval('promo_details_promo_details_id_seq'::regclass);


--
-- Name: property_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY property ALTER COLUMN property_id SET DEFAULT nextval('property_property_id_seq'::regclass);


--
-- Name: property_images_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY property_images ALTER COLUMN property_images_id SET DEFAULT nextval('property_images_property_images_id_seq'::regclass);


--
-- Name: pk_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY property_types ALTER COLUMN pk_id SET DEFAULT nextval('property_types_pk_id_seq'::regclass);


--
-- Name: search_history_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY search_history ALTER COLUMN search_history_id SET DEFAULT nextval('search_history_search_history_id_seq'::regclass);


--
-- Name: seller_details_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY seller_details ALTER COLUMN seller_details_id SET DEFAULT nextval('seller_details_seller_details_id_seq'::regclass);


--
-- Name: seller_image_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY seller_images ALTER COLUMN seller_image_id SET DEFAULT nextval('seller_images_seller_image_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY sent_rating_email ALTER COLUMN id SET DEFAULT nextval('sent_rating_email_id_seq'::regclass);


--
-- Name: shipping_class_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY shipping_class ALTER COLUMN shipping_class_id SET DEFAULT nextval('shipping_class_shipping_class_id_seq'::regclass);


--
-- Name: shipping_type_master_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY shipping_type_master ALTER COLUMN shipping_type_master_id SET DEFAULT nextval('shipping_type_master_shipping_type_master_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY status_master ALTER COLUMN id SET DEFAULT nextval('status_master_id_seq'::regclass);


--
-- Name: subscribe_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY subscribe_email ALTER COLUMN subscribe_id SET DEFAULT nextval('subscribe_email_subscribe_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY temp_car_images ALTER COLUMN id SET DEFAULT nextval('temp_car_images_id_seq'::regclass);


--
-- Name: product_order_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY temp_product_order_details ALTER COLUMN product_order_id SET DEFAULT nextval('temp_product_order_details_product_order_id_seq'::regclass);


--
-- Name: history_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY temp_product_order_history ALTER COLUMN history_id SET DEFAULT nextval('temp_product_order_history_history_id_seq'::regclass);


--
-- Name: temp_product_order_user_attribute_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY temp_product_order_user_attribute ALTER COLUMN temp_product_order_user_attribute_id SET DEFAULT nextval('temp_product_order_user_attri_temp_product_order_user_attri_seq'::regclass);


--
-- Name: upload_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY tender_uploads ALTER COLUMN upload_id SET DEFAULT nextval('tender_uploads_upload_id_seq'::regclass);


--
-- Name: tender_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY tenders ALTER COLUMN tender_id SET DEFAULT nextval('tenders_tender_id_seq'::regclass);


--
-- Name: tc_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY terms_and_conditions ALTER COLUMN tc_id SET DEFAULT nextval('terms_and_conditions_tc_id_seq'::regclass);


--
-- Name: testimonial_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY testimonial ALTER COLUMN testimonial_id SET DEFAULT nextval('testimonial_testimonial_id_seq'::regclass);


--
-- Name: doc_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY user_docs ALTER COLUMN doc_id SET DEFAULT nextval('user_docs_doc_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY user_otp ALTER COLUMN id SET DEFAULT nextval('user_otp_id_seq'::regclass);


--
-- Name: user_package_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY user_packages ALTER COLUMN user_package_id SET DEFAULT nextval('user_packages_user_package_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY user_rating_for_seller ALTER COLUMN id SET DEFAULT nextval('user_rating_for_seller_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY user_ratings ALTER COLUMN id SET DEFAULT nextval('user_ratings_id_seq'::regclass);


--
-- Name: user_shiping_details_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY user_shiping_details ALTER COLUMN user_shiping_details_id SET DEFAULT nextval('user_shiping_details_user_shiping_details_id_seq'::regclass);


--
-- Name: user_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY user_table ALTER COLUMN user_id SET DEFAULT nextval('user_user_id_seq'::regclass);


--
-- Name: temp_user_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY user_table_temp ALTER COLUMN temp_user_id SET DEFAULT nextval('user_table_temp_temp_user_id_seq'::regclass);


--
-- Name: user_type_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY user_type ALTER COLUMN user_type_id SET DEFAULT nextval('user_type_user_type_id_seq'::regclass);


--
-- Name: vat_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY vat_percentage ALTER COLUMN vat_id SET DEFAULT nextval('vat_percentage_vat_id_seq'::regclass);


--
-- Name: vehicle_category_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY vehicle_category ALTER COLUMN vehicle_category_id SET DEFAULT nextval('vehicle_category_vehicle_category_id_seq'::regclass);


--
-- Name: list_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY vehicle_category_list ALTER COLUMN list_id SET DEFAULT nextval('vehicle_category_list_list_id_seq'::regclass);


--
-- Name: vehicle_type_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY vehicle_types ALTER COLUMN vehicle_type_id SET DEFAULT nextval('vehicle_types_vehicle_type_id_seq'::regclass);


--
-- Name: year_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY vehicle_year ALTER COLUMN year_id SET DEFAULT nextval('vehicle_year_year_id_seq'::regclass);


--
-- Name: vendor_store_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY vendor_stores ALTER COLUMN vendor_store_id SET DEFAULT nextval('vendor_stores_vendor_store_id_seq'::regclass);


--
-- Name: wallet_token_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY wallet_token ALTER COLUMN wallet_token_id SET DEFAULT nextval('wallet_token_wallet_token_id_seq'::regclass);


--
-- Name: wheel_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY wheels ALTER COLUMN wheel_id SET DEFAULT nextval('wheels_wheel_id_seq'::regclass);


--
-- Name: witdrawal_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY witdrawal ALTER COLUMN witdrawal_id SET DEFAULT nextval('witdrawal_witdrawal_id_seq'::regclass);


--
-- Name: video_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY youtube_video ALTER COLUMN video_id SET DEFAULT nextval('youtube_video_video_id_seq'::regclass);


--
-- Data for Name: account_delete_request; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY account_delete_request (request_id, user_id, request_date, request_key, status) FROM stdin;
9	446	2021-01-20 08:30:43	SzhwbFpubUNKcStURjFvL284djBIQT09	1
\.


--
-- Name: account_delete_request_request_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('account_delete_request_request_id_seq', 9, true);


--
-- Data for Name: action_master; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY action_master (action_id, action_name, action_status) FROM stdin;
1	add	1
2	edit	1
3	delete	1
4	approve	1
5	refuse	1
6	verify	1
7	refute	1
\.


--
-- Name: action_master_action_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('action_master_action_id_seq', 7, true);


--
-- Data for Name: admin_audit_trial; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY admin_audit_trial (audit_id, admin_id, entity_id, audit_time, audit_note, module_id, action_id, menu_id) FROM stdin;
2783	1	2	2020-06-12 10:37:15		6	2	5
2784	1	2	2020-06-12 10:41:37		6	2	5
2785	1	10	2020-06-12 10:42:09		7	2	5
2786	1	7	2020-06-12 10:42:23		7	2	5
2787	1	5	2020-06-12 10:42:41		7	2	5
2788	1	6	2020-06-12 10:42:57		7	2	5
2789	1	16	2020-06-12 10:43:11		7	2	5
2790	1	9	2020-06-12 10:43:25		7	2	5
2791	1	8	2020-06-12 10:43:38		7	2	5
2793	1	308	2020-06-12 13:19:32	vendor creation from admin module	2	1	3
2794	1	308	2020-06-12 13:21:14		2	4	3
2795	1	308	2020-06-12 13:28:26	vendor updation from admin module	2	2	3
2796	1	309	2020-06-15 07:49:43	User creation by admin module	1	1	3
2797	1	\N	2020-06-15 12:17:45	Customer updation from admin module	1	1	3
2798	1	309	2020-06-15 12:19:34	Customer updation from admin module	1	1	3
2799	1	309	2020-06-15 12:31:29	Customer updation from admin module	1	1	3
2800	1	309	2020-06-15 12:31:37	Customer updation from admin module	1	1	3
2801	1	309	2020-06-15 12:34:05		\N	4	3
2802	1	309	2020-06-15 12:34:24	Customer updation from admin module	1	1	3
2803	1	309	2020-06-15 12:45:36	Customer updation from admin module	1	1	3
2804	1	310	2020-06-15 13:14:13	Customer creation by admin module	1	1	3
2805	1	310	2020-06-15 13:15:09	Customer updation from admin module	1	1	3
2806	1	310	2020-06-15 13:15:21	Customer updation from admin module	1	1	3
2807	1	310	2020-06-15 13:18:51		\N	4	3
2808	1	310	2020-06-15 13:19:00	Customer updation from admin module	1	1	3
2809	1	311	2020-06-15 13:28:04	Customer creation by admin module	1	1	3
2810	1	311	2020-06-15 13:28:14	Customer updation from admin module	1	1	3
2811	1	311	2020-06-15 13:28:21	Customer updation from admin module	1	1	3
2812	1	311	2020-06-15 13:28:23		3	4	3
2813	1	308	2020-06-15 13:29:58	vendor updation from admin module	2	2	3
2814	1	1	2020-06-15 13:41:40		8	1	5
2815	1	309	2020-06-15 13:51:13	Customer updation from admin module	1	1	3
2816	1	309	2020-06-15 13:51:24	Customer updation from admin module	1	1	3
2817	1	308	2020-06-15 13:55:19		2	4	3
2818	1	308	2020-06-15 13:55:23		2	6	3
2819	1	1	2020-06-15 13:59:30		8	2	5
2820	1	2	2020-06-15 14:00:57		8	1	5
2821	1	348	2020-06-15 14:14:40	product creation by admin module	5	1	4
2822	1	348	2020-06-15 14:16:37	product creation by admin module	5	2	4
2823	1	348	2020-06-15 14:17:58	product creation by admin module	5	2	4
2824	1	348	2020-06-15 14:25:58		5	4	4
2825	1	312	2020-06-16 05:25:52	Customer creation by admin module	1	1	3
2826	1	310	2020-06-16 14:17:10	Customer updation from admin module	1	1	3
2827	1	312	2020-06-16 14:17:21	Customer updation from admin module	1	1	3
2828	1	309	2020-06-16 14:17:38	Customer updation from admin module	1	1	3
2829	1	311	2020-06-16 14:17:59	Customer updation from admin module	1	1	3
2830	1	349	2020-06-22 15:24:36	product creation by admin module	5	1	4
2831	1	349	2020-06-22 15:24:51		5	4	4
2832	1	2	2020-06-24 07:54:49		8	2	5
2833	1	314	2020-06-24 11:04:08		\N	4	3
2834	1	1	2020-06-24 12:00:15		17	1	5
2835	1	2	2020-06-24 12:01:44		17	1	5
2836	1	315	2020-06-26 13:19:21		\N	4	3
2837	1	349	2020-06-30 08:36:05		5	5	4
2838	1	349	2020-06-30 08:36:59	product creation by admin module	5	2	4
2839	1	349	2020-06-30 08:37:06		5	4	4
2840	1	348	2020-06-30 08:37:10		5	5	4
2841	1	348	2020-06-30 08:37:50	product creation by admin module	5	2	4
2842	1	348	2020-06-30 08:37:58		5	4	4
2843	1	313	2020-06-30 15:36:27	User deletion from admin module	3	3	3
2844	1	317	2020-06-30 15:36:32	User deletion from admin module	3	3	3
2845	1	320	2020-07-01 07:31:59	vendor creation from admin module	2	1	3
2846	1	320	2020-07-01 07:32:03		2	4	3
2847	1	320	2020-07-01 07:32:05		2	6	3
2848	1	320	2020-07-01 07:32:10		2	7	3
2849	1	3	2020-07-01 07:38:06		8	1	5
2850	1	350	2020-07-01 07:41:42	product creation by admin module	5	1	4
2851	1	350	2020-07-01 07:41:49		5	4	4
2852	1	321	2020-07-01 08:01:03		\N	4	3
2853	1	322	2020-07-01 10:01:34		\N	4	3
2854	1	350	2020-07-01 10:35:54		5	5	4
2855	1	350	2020-07-01 10:37:23	product creation by admin module	5	2	4
2856	1	350	2020-07-01 10:37:30		5	4	4
2857	1	349	2020-07-01 18:09:58		5	5	4
2858	1	349	2020-07-01 18:10:38		5	4	4
2859	1	323	2020-07-02 05:45:21		2	4	3
2860	1	323	2020-07-02 05:45:23		2	7	3
2861	1	323	2020-07-02 05:45:23		2	6	3
2862	1	4	2020-07-02 05:48:11		8	1	5
2863	1	5	2020-07-02 05:54:32		8	1	5
2864	1	352	2020-07-02 06:01:50		5	4	4
2865	1	351	2020-07-02 06:01:51		5	4	4
2866	1	351	2020-07-02 06:27:59		5	5	4
2867	1	351	2020-07-02 06:28:17		5	4	4
2868	1	349	2020-07-02 06:32:13		5	5	4
2869	1	348	2020-07-02 06:32:14		5	5	4
2870	1	1	2020-07-02 06:32:49		8	2	5
2871	1	2	2020-07-02 06:33:09	country delete from admin module	8	3	5
2872	1	6	2020-07-02 06:37:43		8	1	5
2873	1	324	2020-07-02 06:44:55		2	4	3
2874	1	324	2020-07-02 06:44:57		2	6	3
2875	\N	324	2020-07-02 06:45:03		2	7	3
2876	1	7	2020-07-02 06:51:23		8	1	5
2877	1	8	2020-07-02 06:54:42		8	1	5
2878	1	353	2020-07-02 07:29:00		5	4	4
2879	1	354	2020-07-02 07:29:01		5	4	4
2880	1	355	2020-07-02 07:41:34		5	4	4
2881	1	9	2020-07-02 09:44:25		8	1	5
2882	1	323	2020-07-02 10:24:40	vendor updation from admin module	2	2	3
2883	1	324	2020-07-02 10:26:12	vendor updation from admin module	2	2	3
2884	1	324	2020-07-02 10:35:12		2	4	3
2885	1	323	2020-07-02 10:35:14		2	4	3
2886	1	325	2020-07-03 08:53:04		2	4	3
2887	1	325	2020-07-03 08:53:07		2	7	3
2888	1	325	2020-07-03 08:53:07		2	6	3
2889	1	357	2020-07-03 09:04:08		5	4	4
2890	1	356	2020-07-03 09:04:08		5	4	4
2891	1	326	2020-07-03 09:06:38		3	4	3
2892	1	356	2020-07-03 11:04:49		5	5	4
2893	1	356	2020-07-03 11:05:13	product creation by admin module	5	2	4
2894	1	356	2020-07-03 11:05:20	product creation by admin module	5	2	4
2895	1	356	2020-07-03 11:05:44		5	4	4
2896	1	325	2020-07-03 13:11:53		2	5	3
2897	1	325	2020-07-03 13:11:54		2	4	3
2898	1	358	2020-07-04 06:55:51		5	4	4
2899	1	358	2020-07-04 06:57:35		5	5	4
2900	1	358	2020-07-04 06:57:45		5	4	4
2901	1	358	2020-07-04 06:59:45		5	5	4
2902	1	358	2020-07-04 07:00:28		5	4	4
2903	1	359	2020-07-04 09:13:18		5	4	4
2904	1	359	2020-07-04 09:14:31		5	5	4
2905	1	358	2020-07-04 09:15:22		5	5	4
2906	1	358	2020-07-04 09:16:00		5	4	4
2907	1	817	2020-07-06 03:36:23	attribute value creation/updation from admin module	10	1	5
2908	1	355	2020-07-06 03:42:21		5	5	4
2909	1	360	2020-07-06 07:04:34		5	4	4
2910	1	365	2020-07-06 08:34:11		5	4	4
2911	1	364	2020-07-06 08:34:11		5	4	4
2912	1	363	2020-07-06 08:34:14		5	4	4
2913	1	362	2020-07-06 08:34:15		5	4	4
2914	1	361	2020-07-06 08:34:16		5	4	4
2915	1	369	2020-07-06 09:33:26		5	4	4
2916	1	368	2020-07-06 09:33:26		5	4	4
2917	1	367	2020-07-06 09:33:27		5	4	4
2918	1	366	2020-07-06 09:33:29		5	4	4
2919	1	370	2020-07-06 09:57:42		5	4	4
2920	1	371	2020-07-06 09:57:42		5	4	4
2921	1	372	2020-07-06 09:57:43		5	4	4
2922	1	373	2020-07-06 09:57:44		5	4	4
2923	1	374	2020-07-06 10:50:01		5	4	4
2924	1	375	2020-07-06 10:50:02		5	4	4
2925	\N	375	2020-07-06 10:53:51		5	5	4
2926	1	375	2020-07-06 10:55:26	product creation by admin module	5	2	4
2927	1	375	2020-07-06 10:56:07		5	4	4
2928	1	361	2020-07-06 11:01:08		5	5	4
2929	1	361	2020-07-06 11:02:49	product creation by admin module	5	2	4
2930	1	361	2020-07-06 11:03:35		5	4	4
2931	1	361	2020-07-06 11:06:37		5	5	4
2932	1	361	2020-07-06 11:07:19	product creation by admin module	5	2	4
2933	1	361	2020-07-06 11:07:35	product creation by admin module	5	2	4
2934	1	361	2020-07-06 11:07:48		5	4	4
2935	1	362	2020-07-06 11:08:38		5	5	4
2936	1	362	2020-07-06 11:13:54	product creation by admin module	5	2	4
2937	1	362	2020-07-06 11:17:26		5	4	4
2938	1	363	2020-07-06 11:21:53		5	5	4
2939	1	366	2020-07-06 11:22:36		5	5	4
2940	1	366	2020-07-06 11:23:55	product creation by admin module	5	2	4
2941	1	366	2020-07-06 11:24:30		5	4	4
2942	1	356	2020-07-06 11:25:17		5	5	4
2943	1	356	2020-07-06 11:25:21		5	4	4
2944	1	363	2020-07-06 11:26:08		5	4	4
2945	1	363	2020-07-06 11:27:51		5	5	4
2946	1	363	2020-07-06 11:29:37	product creation by admin module	5	2	4
2947	1	363	2020-07-06 11:31:33		5	4	4
2948	1	364	2020-07-06 11:35:24		5	5	4
2949	1	364	2020-07-06 11:37:01	product creation by admin module	5	2	4
2950	1	364	2020-07-06 11:38:42		5	4	4
2951	1	365	2020-07-06 11:38:43		5	5	4
2952	1	365	2020-07-06 11:42:51	product creation by admin module	5	2	4
2953	1	365	2020-07-06 11:43:11		5	4	4
2954	1	376	2020-07-06 12:28:06		5	4	4
2955	1	377	2020-07-06 12:28:07		5	4	4
2956	1	93	2020-07-06 12:36:22	\N	9	3	5
2957	1	87	2020-07-06 12:36:30	\N	9	3	5
2958	1	89	2020-07-06 12:36:37	\N	9	3	5
2959	1	3	2020-07-06 12:37:12		8	2	5
2960	1	378	2020-07-06 12:38:59		5	4	4
2961	1	817	2020-07-06 12:39:19	attribute value creation/updation from admin module	10	2	5
2962	1	818	2020-07-06 12:39:28	attribute value creation/updation from admin module	10	1	5
2963	1	379	2020-07-06 12:41:22		5	4	4
2964	1	91	2020-07-06 12:48:13	attribute creation/updation from admin module	9	2	5
2965	1	324	2020-07-06 12:50:54	vendor updation from admin module	2	2	3
2966	1	324	2020-07-06 12:51:01		2	4	3
2967	1	324	2020-07-06 12:51:28		2	7	3
2968	1	324	2020-07-06 12:51:29		2	7	3
2969	1	324	2020-07-06 12:51:30		2	7	3
2970	1	324	2020-07-06 12:51:31		2	6	3
2971	1	324	2020-07-06 12:51:32		2	5	3
2972	1	324	2020-07-06 12:51:33		2	4	3
2973	1	324	2020-07-06 12:51:57	vendor updation from admin module	2	2	3
2974	1	324	2020-07-06 12:52:00		2	4	3
2975	1	308	2020-07-06 12:53:26		2	7	3
2976	1	308	2020-07-06 12:53:27		2	7	3
2977	1	324	2020-07-06 13:09:49		2	7	3
2978	1	324	2020-07-06 13:09:50		2	7	3
2979	1	324	2020-07-06 13:09:51		2	5	3
2980	1	325	2020-07-06 13:10:55		2	5	3
2981	1	325	2020-07-06 13:10:56		2	4	3
2982	1	324	2020-07-06 13:11:58	vendor updation from admin module	2	2	3
2983	1	324	2020-07-06 13:12:02		2	4	3
2984	1	324	2020-07-06 13:12:04		2	7	3
2985	1	324	2020-07-06 13:12:04		2	6	3
2986	1	324	2020-07-06 13:22:14		2	5	3
2987	1	324	2020-07-06 13:22:15		2	7	3
2988	1	324	2020-07-06 13:22:15		2	7	3
2989	1	324	2020-07-06 13:22:37	vendor updation from admin module	2	2	3
2990	1	324	2020-07-06 13:22:40		2	4	3
2991	1	324	2020-07-06 13:22:42		2	6	3
2992	1	324	2020-07-06 13:22:42		2	7	3
2993	1	378	2020-07-06 13:23:33		5	5	4
2994	1	377	2020-07-06 13:23:35		5	5	4
2995	1	376	2020-07-06 13:23:36		5	5	4
2996	1	375	2020-07-06 13:23:44		5	5	4
2997	1	378	2020-07-06 13:24:02	product creation by admin module	5	2	4
2998	1	376	2020-07-06 13:24:23	product creation by admin module	5	2	4
2999	1	377	2020-07-06 13:24:46	product creation by admin module	5	2	4
3000	1	375	2020-07-06 13:24:52		5	4	4
3001	1	376	2020-07-06 13:24:53		5	4	4
3002	1	377	2020-07-06 13:24:53		5	4	4
3003	1	378	2020-07-06 13:24:54		5	4	4
3004	1	5	2020-07-06 13:41:48		8	2	5
3005	1	5	2020-07-06 13:44:15		8	2	5
3006	1	348	2020-07-06 13:45:06		5	4	4
3007	1	5	2020-07-06 13:50:56		8	2	5
3008	1	5	2020-07-06 13:56:02		8	2	5
3009	1	350	2020-07-06 14:12:25		5	5	4
3010	1	350	2020-07-06 14:12:25		5	4	4
3011	1	350	2020-07-06 14:12:25		5	5	4
3012	1	350	2020-07-06 14:13:00	product creation by admin module	5	2	4
3013	1	350	2020-07-06 14:13:45	product creation by admin module	5	2	4
3014	1	348	2020-07-06 14:14:22		5	5	4
3015	1	348	2020-07-06 14:14:22		5	4	4
3016	1	348	2020-07-06 14:14:23		5	5	4
3017	1	350	2020-07-06 14:14:34		5	4	4
3018	1	348	2020-07-06 14:14:55		5	4	4
3019	1	348	2020-07-06 14:14:55		5	5	4
3020	1	350	2020-07-06 14:21:25		5	5	4
3021	1	350	2020-07-06 14:21:51	product creation by admin module	5	2	4
3022	1	355	2020-07-06 14:22:14		5	4	4
3023	1	350	2020-07-06 14:22:52		5	4	4
3024	1	324	2020-07-07 04:19:52		2	5	3
3026	1	324	2020-07-07 04:22:31	vendor updation from admin module	2	2	3
3027	1	324	2020-07-07 04:22:39		2	4	3
3028	1	320	2020-07-07 04:22:55		2	5	3
3029	1	320	2020-07-07 04:23:00		2	5	3
3030	1	320	2020-07-07 04:23:01		2	4	3
3031	1	320	2020-07-07 04:23:03		2	4	3
3032	1	323	2020-07-07 04:23:07		2	5	3
3033	1	323	2020-07-07 04:26:34	vendor updation from admin module	2	2	3
3034	1	323	2020-07-07 04:26:37		2	4	3
3035	1	95	2020-07-07 05:05:20	attribute creation/updation from admin module	9	1	5
3036	1	819	2020-07-07 05:05:46	attribute value creation/updation from admin module	10	1	5
3037	1	820	2020-07-07 05:05:55	attribute value creation/updation from admin module	10	1	5
3038	1	336	2020-07-07 05:33:11		2	4	3
3039	1	336	2020-07-07 05:33:13		2	7	3
3040	1	336	2020-07-07 05:33:13		2	6	3
3041	1	381	2020-07-07 05:35:43		5	4	4
3042	1	380	2020-07-07 05:35:44		5	4	4
3043	1	4	2020-07-07 05:45:03		8	2	5
3044	1	382	2020-07-07 05:49:31		5	4	4
3045	1	336	2020-07-07 05:50:32		2	5	3
3046	1	336	2020-07-07 05:52:05	vendor updation from admin module	2	2	3
3047	1	336	2020-07-07 05:52:10		2	4	3
3048	1	337	2020-07-07 06:09:40		\N	4	3
3049	1	383	2020-07-07 06:28:14		5	4	4
3050	1	384	2020-07-07 07:18:46		5	4	4
3051	1	385	2020-07-07 07:18:47		5	4	4
3052	1	386	2020-07-07 07:18:47		5	4	4
3053	1	387	2020-07-07 07:51:02		5	4	4
3054	1	388	2020-07-07 07:51:02		5	4	4
3055	1	389	2020-07-07 07:51:03		5	4	4
3056	1	390	2020-07-07 07:51:04		5	4	4
3057	1	391	2020-07-07 07:51:06		5	4	4
3058	1	392	2020-07-07 09:05:56		5	4	4
3059	1	393	2020-07-07 09:05:57		5	4	4
3060	1	395	2020-07-07 09:30:11		5	4	4
3061	1	394	2020-07-07 09:30:12		5	4	4
3062	1	396	2020-07-07 09:30:14		5	4	4
3063	1	354	2020-07-07 09:32:20		5	5	4
3064	1	399	2020-07-07 13:49:06		5	4	4
3065	1	398	2020-07-07 13:49:08		5	4	4
3066	1	397	2020-07-07 13:49:09		5	4	4
3067	1	354	2020-07-08 03:48:06		5	5	4
3068	1	354	2020-07-08 03:48:07		5	4	4
3069	1	400	2020-07-08 04:16:51		5	4	4
3070	1	401	2020-07-08 04:16:52		5	4	4
3071	1	402	2020-07-08 04:16:53		5	4	4
3072	1	403	2020-07-08 04:38:36		5	4	4
3073	1	405	2020-07-08 04:38:39		5	4	4
3074	1	404	2020-07-08 04:38:39		5	4	4
3075	1	406	2020-07-08 07:50:06		5	4	4
3076	1	407	2020-07-08 08:23:54		5	4	4
3077	1	408	2020-07-08 09:09:24		5	4	4
3078	1	409	2020-07-08 09:09:25		5	4	4
3079	1	1	2020-07-09 13:04:29		13	1	5
3080	1	1	2020-07-09 13:07:17	slider delete from admin module	13	3	5
3081	1	1	2020-07-09 13:13:27		13	1	5
3082	1	1	2020-07-09 13:21:31	slider delete from admin module	13	3	5
3083	1	1	2020-07-09 13:37:21		13	1	5
3084	1	1	2020-07-09 13:37:48		13	2	5
3085	1	2	2020-07-09 13:46:51		13	1	5
3086	1	2	2020-07-09 13:48:08		13	2	5
3087	1	3	2020-07-09 13:53:19		13	1	5
3088	1	3	2020-07-09 13:53:50		13	2	5
3089	1	344	2020-07-10 06:04:11		\N	4	3
3090	1	3	2020-07-10 16:29:55	slider delete from admin module	13	3	5
3091	1	3	2020-07-10 16:41:10		13	1	5
3092	1	3	2020-07-10 16:41:45		13	2	5
3093	1	2	2020-07-10 17:04:12		13	2	5
3094	1	2	2020-07-10 17:04:24	slider delete from admin module	13	3	5
3095	1	4	2020-07-10 17:13:29		13	1	5
3096	1	4	2020-07-10 17:20:06	slider delete from admin module	13	3	5
3097	1	4	2020-07-10 17:20:29		13	1	5
3098	1	4	2020-07-10 17:20:51		13	2	5
3099	1	1	2020-07-10 17:23:50	slider delete from admin module	13	3	5
3100	1	353	2020-07-14 05:16:36	User deletion from admin module	\N	3	3
3101	1	354	2020-07-14 05:22:43	User deletion from admin module	\N	3	3
3102	1	355	2020-07-14 05:23:47	User deletion from admin module	\N	3	3
3103	1	410	2020-07-14 09:40:54		5	4	4
3104	1	361	2020-07-17 04:59:56		\N	4	3
3105	1	356	2020-07-17 05:00:30		\N	4	3
3106	1	351	2020-07-17 12:08:05		5	5	4
3107	1	351	2020-07-17 12:08:51		5	4	4
3108	1	91	2020-07-18 09:30:06	attribute creation/updation from admin module	9	2	5
3109	1	411	2020-07-18 10:05:11		5	4	4
3110	1	91	2020-07-18 10:06:01	attribute creation/updation from admin module	9	2	5
3111	1	17	2020-07-19 13:09:37		23	3	2
3112	1	13	2020-07-19 13:09:42		23	3	2
3113	1	4	2020-07-23 05:00:38		13	2	5
3114	1	3	2020-07-23 05:02:35		13	2	5
3115	1	5	2020-07-23 05:04:30		13	1	5
3116	1	5	2020-07-23 05:22:10		13	2	5
3117	1	3	2020-07-23 05:22:37		13	2	5
3118	1	4	2020-07-23 05:23:12		13	2	5
3119	1	4	2020-07-23 06:36:14		13	2	5
3120	1	3	2020-07-23 06:36:34		13	2	5
3121	1	5	2020-07-23 06:37:28		13	2	5
3122	1	2	2020-07-23 10:49:29		17	2	5
3123	1	1	2020-07-23 10:49:47		17	2	5
3124	1	3	2020-07-23 10:51:28		17	1	5
3125	1	375	2020-07-28 07:30:10	Customer creation by admin module	1	1	3
3126	1	4	2020-07-28 07:35:40		8	2	5
3127	1	4	2020-07-28 07:36:39		8	2	5
3128	1	1	2020-07-28 07:40:55		8	2	5
3129	1	6	2020-07-28 07:44:52		8	2	5
3130	1	7	2020-07-28 08:48:03		8	2	5
3131	1	8	2020-07-28 08:53:21		8	2	5
3132	1	9	2020-07-28 08:55:17		8	2	5
3133	1	3	2020-07-28 09:03:31		8	2	5
3134	1	5	2020-07-28 09:13:42		8	2	5
3135	1	4	2020-07-28 09:16:25		8	2	5
3136	1	3	2020-07-28 09:17:56		8	2	5
3137	1	6	2020-07-28 09:19:19		8	2	5
3138	1	7	2020-07-28 09:20:24		8	2	5
3139	1	8	2020-07-28 09:21:28		8	2	5
3140	1	410	2020-07-28 11:39:27		5	5	4
3141	1	411	2020-07-28 11:39:28		5	5	4
3142	1	411	2020-07-28 11:47:55	product creation by admin module	5	2	4
3143	1	411	2020-07-28 11:48:09		5	4	4
3144	1	411	2020-07-28 11:48:34		5	5	4
3145	1	411	2020-07-28 11:48:49	product creation by admin module	5	2	4
3146	1	411	2020-07-29 04:14:03		5	4	4
3147	1	411	2020-07-29 04:14:55		5	5	4
3148	1	348	2020-07-29 04:20:49		5	3	4
3149	1	403	2020-07-29 04:20:57		5	3	4
3150	1	402	2020-07-29 04:21:04		5	3	4
3151	1	401	2020-07-29 04:21:13		5	3	4
3152	1	400	2020-07-29 04:21:20		5	3	4
3153	1	399	2020-07-29 04:21:34		5	5	4
3154	1	399	2020-07-29 04:21:38		5	4	4
3155	1	349	2020-07-29 04:21:56		5	3	4
3156	\N	336	2020-07-29 04:28:21		2	5	3
3157	\N	336	2020-07-29 04:28:23		2	7	3
3158	\N	325	2020-07-29 04:28:36		2	5	3
3159	\N	325	2020-07-29 04:28:37		2	7	3
3160	\N	336	2020-07-29 04:28:40		2	4	3
3161	\N	336	2020-07-29 04:28:42		2	6	3
3162	\N	336	2020-07-29 04:28:43		2	5	3
3163	\N	336	2020-07-29 04:28:44		2	7	3
3164	\N	325	2020-07-29 04:31:24		2	4	3
3165	\N	325	2020-07-29 04:31:26		2	6	3
3166	\N	325	2020-07-29 04:31:46		2	5	3
3167	\N	325	2020-07-29 04:31:47		2	4	3
3168	\N	325	2020-07-29 04:31:49		2	5	3
3169	\N	325	2020-07-29 04:31:49		2	7	3
3170	\N	325	2020-07-29 04:31:50		2	7	3
3171	1	409	2020-07-29 04:35:13		5	5	4
3172	1	408	2020-07-29 04:35:13		5	5	4
3173	1	407	2020-07-29 04:35:14		5	5	4
3174	1	406	2020-07-29 04:35:15		5	5	4
3175	1	405	2020-07-29 04:35:16		5	5	4
3176	1	404	2020-07-29 04:35:17		5	5	4
3177	1	404	2020-07-29 04:35:17		5	4	4
3178	1	404	2020-07-29 04:35:18		5	5	4
3179	1	399	2020-07-29 04:35:19		5	5	4
3180	1	389	2020-07-29 04:35:21		5	5	4
3181	1	390	2020-07-29 04:35:22		5	5	4
3182	1	391	2020-07-29 04:35:23		5	5	4
3183	1	392	2020-07-29 04:35:24		5	5	4
3184	1	393	2020-07-29 04:35:25		5	5	4
3185	1	394	2020-07-29 04:35:26		5	5	4
3186	1	395	2020-07-29 04:35:27		5	5	4
3187	1	396	2020-07-29 04:35:28		5	5	4
3188	1	397	2020-07-29 04:35:29		5	5	4
3189	1	398	2020-07-29 04:35:30		5	5	4
3190	1	379	2020-07-29 04:35:34		5	5	4
3191	1	380	2020-07-29 04:35:35		5	5	4
3192	1	381	2020-07-29 04:35:36		5	5	4
3193	1	382	2020-07-29 04:35:37		5	5	4
3194	1	383	2020-07-29 04:35:38		5	5	4
3195	1	384	2020-07-29 04:35:39		5	5	4
3196	1	385	2020-07-29 04:35:40		5	5	4
3197	1	386	2020-07-29 04:35:41		5	5	4
3198	1	387	2020-07-29 04:35:43		5	5	4
3199	1	388	2020-07-29 04:35:43		5	5	4
3200	1	369	2020-07-29 04:35:52		5	5	4
3201	1	370	2020-07-29 04:35:52		5	5	4
3202	1	371	2020-07-29 04:35:53		5	5	4
3203	1	372	2020-07-29 04:35:54		5	5	4
3204	1	373	2020-07-29 04:35:55		5	5	4
3205	1	374	2020-07-29 04:35:56		5	5	4
3206	1	375	2020-07-29 04:35:57		5	5	4
3207	1	376	2020-07-29 04:35:58		5	5	4
3208	1	377	2020-07-29 04:35:59		5	5	4
3209	1	378	2020-07-29 04:35:59		5	5	4
3210	1	358	2020-07-29 04:36:06		5	5	4
3211	1	360	2020-07-29 04:36:07		5	5	4
3212	1	361	2020-07-29 04:36:07		5	5	4
3213	1	362	2020-07-29 04:36:09		5	5	4
3214	1	363	2020-07-29 04:36:10		5	5	4
3215	1	364	2020-07-29 04:36:10		5	5	4
3216	1	365	2020-07-29 04:36:12		5	5	4
3217	1	366	2020-07-29 04:36:13		5	5	4
3218	1	367	2020-07-29 04:36:14		5	5	4
3219	1	368	2020-07-29 04:36:15		5	5	4
3220	1	350	2020-07-29 04:36:19		5	5	4
3221	1	351	2020-07-29 04:36:20		5	5	4
3222	1	352	2020-07-29 04:36:20		5	5	4
3223	1	354	2020-07-29 04:36:22		5	5	4
3224	1	353	2020-07-29 04:36:22		5	5	4
3225	1	355	2020-07-29 04:36:24		5	5	4
3226	1	356	2020-07-29 04:36:25		5	5	4
3227	1	357	2020-07-29 04:36:25		5	5	4
3228	1	325	2020-07-29 04:41:19		2	4	3
3229	1	325	2020-07-29 04:41:21		2	7	3
3230	1	325	2020-07-29 04:41:21		2	6	3
3231	1	356	2020-07-29 05:30:31		5	4	4
3232	1	357	2020-07-29 05:30:32		5	4	4
3233	1	358	2020-07-29 05:30:39		5	4	4
3234	1	360	2020-07-29 05:30:40		5	4	4
3235	1	361	2020-07-29 05:30:40		5	4	4
3236	1	362	2020-07-29 05:30:42		5	4	4
3237	1	363	2020-07-29 05:30:44		5	4	4
3238	1	364	2020-07-29 05:30:45		5	4	4
3239	1	365	2020-07-29 05:30:46		5	4	4
3240	1	365	2020-07-29 05:30:48		5	5	4
3241	1	356	2020-07-29 05:35:43		5	5	4
3242	1	356	2020-07-29 05:35:43		5	4	4
3243	1	356	2020-07-29 05:35:44		5	5	4
3244	1	357	2020-07-29 05:37:56		5	5	4
3245	1	358	2020-07-29 05:37:57		5	5	4
3246	1	360	2020-07-29 05:37:57		5	5	4
3247	1	361	2020-07-29 05:37:58		5	5	4
3248	1	362	2020-07-29 05:37:59		5	5	4
3249	1	363	2020-07-29 05:38:00		5	5	4
3250	1	364	2020-07-29 05:38:02		5	5	4
3251	1	357	2020-07-29 06:35:46		5	4	4
3252	1	358	2020-07-29 06:35:47		5	4	4
3253	1	356	2020-07-29 06:35:54		5	4	4
3254	1	367	2020-07-29 06:36:00		5	4	4
3255	1	366	2020-07-29 06:36:01		5	4	4
3256	1	365	2020-07-29 06:36:01		5	4	4
3257	1	364	2020-07-29 06:36:02		5	4	4
3258	1	363	2020-07-29 06:36:04		5	4	4
3259	1	362	2020-07-29 06:36:05		5	4	4
3260	1	361	2020-07-29 06:36:05		5	4	4
3261	1	360	2020-07-29 06:36:06		5	4	4
3262	1	368	2020-07-29 06:36:11		5	4	4
3263	1	369	2020-07-29 06:36:12		5	4	4
3264	1	370	2020-07-29 06:36:14		5	4	4
3265	1	371	2020-07-29 06:36:15		5	4	4
3266	1	372	2020-07-29 06:36:16		5	4	4
3267	1	373	2020-07-29 06:36:17		5	4	4
3268	1	374	2020-07-29 06:36:19		5	4	4
3269	1	375	2020-07-29 06:36:20		5	4	4
3270	1	377	2020-07-29 06:36:21		5	4	4
3271	1	411	2020-07-29 10:28:39		5	4	4
3272	1	392	2020-07-29 10:29:20		5	4	4
3273	1	393	2020-07-29 10:29:21		5	4	4
3274	1	394	2020-07-29 10:29:23		5	4	4
3275	1	395	2020-07-29 10:29:24		5	4	4
3276	1	396	2020-07-29 10:29:25		5	4	4
3277	1	1	2020-08-04 12:01:36	app  slider  delete from admin module	17	3	5
3278	1	2	2020-08-04 12:01:39	app  slider  delete from admin module	17	3	5
3279	1	3	2020-08-04 12:01:42	app  slider  delete from admin module	17	3	5
3280	1	1	2020-08-04 12:25:45		17	1	5
3281	1	2	2020-08-04 12:26:32		17	1	5
3282	1	3	2020-08-04 12:26:49		17	1	5
3283	1	1	2020-08-04 12:26:54		17	2	5
3284	1	5	2020-08-08 12:32:43	slider delete from admin module	13	3	5
3285	1	4	2020-08-08 12:32:46	slider delete from admin module	13	3	5
3286	1	3	2020-08-08 12:32:49	slider delete from admin module	13	3	5
3287	1	10	2020-08-10 05:01:20		8	1	5
3288	1	375	2020-08-10 06:01:40		\N	4	3
3289	1	375	2020-08-10 06:01:40		\N	5	3
3290	1	375	2020-08-10 06:01:42		\N	4	3
3291	1	375	2020-08-10 06:01:43		\N	5	3
3292	1	2	2020-08-11 08:51:28		11	2	5
3293	1	2	2020-08-11 08:52:00	brand delete from admin module	11	3	5
3294	1	2	2020-08-11 08:52:11		11	1	5
3295	1	3	2020-08-11 08:52:28		11	1	5
3296	1	1	2020-08-11 10:34:47		\N	1	5
3297	1	1	2020-08-11 10:35:27		\N	2	5
3298	1	2	2020-08-11 10:35:50		\N	1	5
3299	1	412	2020-08-13 06:44:41		5	4	4
3300	1	412	2020-08-13 06:44:42		5	5	4
3301	1	409	2020-08-13 06:45:14		5	4	4
3302	1	407	2020-08-13 06:45:22		5	4	4
3303	1	353	2020-08-13 06:46:26		5	4	4
3304	1	354	2020-08-13 06:46:26		5	4	4
3305	1	355	2020-08-13 06:46:26		5	4	4
3306	1	336	2020-08-13 06:48:36		2	4	3
3307	1	336	2020-08-13 06:48:38		2	6	3
3308	1	336	2020-08-13 06:48:38		2	4	3
3309	1	336	2020-08-13 06:48:40		2	6	3
3310	\N	336	2020-08-13 06:50:03		2	7	3
3311	\N	336	2020-08-13 06:50:04		2	5	3
3312	\N	336	2020-08-13 06:50:12		2	4	3
3313	\N	336	2020-08-13 06:50:14		2	6	3
3314	1	11	2020-08-13 06:55:43		8	1	5
3315	1	12	2020-08-13 06:57:35		8	1	5
3316	1	13	2020-08-13 06:58:37		8	1	5
3317	1	14	2020-08-13 06:59:20		8	1	5
3318	1	411	2020-08-13 07:00:36		5	5	4
3319	1	411	2020-08-13 07:01:07		5	4	4
3320	1	413	2020-08-13 07:16:16		5	3	4
3321	1	414	2020-08-13 07:16:19		5	4	4
3322	1	419	2020-08-13 07:32:29		5	4	4
3323	1	418	2020-08-13 07:32:30		5	4	4
3324	1	417	2020-08-13 07:32:30		5	4	4
3325	1	421	2020-08-13 07:32:30		5	4	4
3326	1	420	2020-08-13 07:32:31		5	4	4
3327	1	416	2020-08-13 07:32:31		5	4	4
3328	1	415	2020-08-13 07:32:32		5	4	4
3329	1	336	2020-08-14 04:03:30	vendor updation from admin module	2	2	3
3330	1	336	2020-08-14 04:04:37	vendor updation from admin module	2	2	3
3331	1	336	2020-08-14 04:05:12		2	7	3
3332	1	336	2020-08-14 04:05:15		2	7	3
3333	1	336	2020-08-14 04:05:16		2	7	3
3334	1	336	2020-08-14 04:05:18		2	7	3
3335	1	336	2020-08-14 04:05:57	vendor updation from admin module	2	2	3
3336	\N	336	2020-08-14 04:39:11		2	4	3
3337	\N	336	2020-08-14 04:39:13		2	4	3
3338	\N	336	2020-08-14 04:39:15		2	6	3
3339	\N	336	2020-08-14 04:39:15		2	6	3
3340	\N	336	2020-08-14 04:39:15		2	7	3
3341	\N	336	2020-08-14 04:39:16		2	7	3
3342	1	3	2020-08-14 06:06:00		6	1	5
3343	1	3	2020-08-14 06:06:23		6	2	5
3344	1	17	2020-08-14 06:07:39		7	1	5
3345	1	2	2020-08-14 06:09:50	country delete from admin module	6	3	5
3346	1	4	2020-08-14 06:10:47		6	1	5
3347	1	18	2020-08-14 06:11:24		7	1	5
3348	1	19	2020-08-14 06:11:41		7	1	5
3349	1	20	2020-08-14 06:11:55		7	1	5
3350	1	21	2020-08-14 06:12:07		7	1	5
3351	1	22	2020-08-14 06:12:56		7	1	5
3352	1	23	2020-08-14 06:13:24		7	1	5
3353	1	24	2020-08-14 06:13:45		7	1	5
3354	1	25	2020-08-14 06:14:21		7	1	5
3355	1	377	2020-08-14 06:39:22		2	4	3
3356	\N	377	2020-08-14 06:41:04		2	6	3
3357	1	422	2020-08-14 07:02:27		5	4	4
3358	1	422	2020-08-14 07:06:27		5	5	4
3359	1	422	2020-08-14 07:09:45		5	4	4
3360	1	422	2020-08-14 07:11:04		5	5	4
3361	1	422	2020-08-14 07:13:04		5	4	4
3362	1	812	2020-08-14 08:53:45	attribute value creation/updation from admin module	10	2	5
3363	1	423	2020-08-14 09:16:39		5	4	4
3364	1	379	2020-08-14 09:21:56		\N	4	3
3365	1	380	2020-08-14 10:06:04		\N	4	3
3366	1	4	2020-08-14 12:18:34		11	1	5
3367	1	5	2020-08-15 05:43:59		11	1	5
3368	1	2	2020-08-15 05:44:07	brand delete from admin module	11	3	5
3369	1	4	2020-08-15 05:44:11	brand delete from admin module	11	3	5
3370	1	3	2020-08-15 05:44:15	brand delete from admin module	11	3	5
3371	1	6	2020-08-15 05:50:08		11	1	5
3372	1	6	2020-08-15 05:50:45		11	2	5
3373	1	7	2020-08-15 05:51:22		11	1	5
3374	1	8	2020-08-15 05:51:56		11	1	5
3375	1	9	2020-08-15 05:52:22		11	1	5
3376	1	8	2020-08-15 06:32:31		8	2	5
3377	1	9	2020-08-15 06:32:48		8	2	5
3378	1	7	2020-08-15 06:33:10		8	2	5
3379	1	4	2020-08-15 06:33:27		8	2	5
3380	1	6	2020-08-15 06:33:42		8	2	5
3381	1	1	2020-08-15 06:34:00		8	2	5
3382	1	3	2020-08-15 06:34:14		8	2	5
3383	1	15	2020-08-15 06:38:06		8	1	5
3384	1	16	2020-08-15 06:41:36		8	1	5
3385	1	12	2020-08-15 06:42:04		8	2	5
3386	1	17	2020-08-15 06:43:30		8	1	5
3387	1	5	2020-08-15 06:44:26		8	2	5
3388	1	18	2020-08-15 06:45:00		8	1	5
3389	1	19	2020-08-15 06:45:30		8	1	5
3390	1	20	2020-08-15 06:46:18		8	1	5
3391	1	13	2020-08-15 06:48:10		8	2	5
3392	1	5	2020-08-15 06:49:11		8	2	5
3393	1	15	2020-08-15 06:50:16	country delete from admin module	8	3	5
3394	1	16	2020-08-15 06:51:18		8	2	5
3395	1	17	2020-08-15 06:51:36		8	2	5
3396	1	19	2020-08-15 06:51:52		8	2	5
3397	1	20	2020-08-15 06:52:10		8	2	5
3398	1	18	2020-08-15 06:52:28		8	2	5
3399	1	12	2020-08-15 06:53:46	country delete from admin module	8	3	5
3400	1	21	2020-08-15 06:55:21		8	1	5
3401	1	22	2020-08-15 06:55:55		8	1	5
3402	1	23	2020-08-15 06:56:09		8	1	5
3403	1	24	2020-08-15 06:57:05		8	1	5
3404	1	25	2020-08-15 06:57:39		8	1	5
3405	1	26	2020-08-15 06:58:02		8	1	5
3406	1	27	2020-08-15 06:58:31		8	1	5
3407	1	28	2020-08-15 07:01:45		8	1	5
3408	1	29	2020-08-15 07:04:36		8	1	5
3409	1	22	2020-08-15 07:08:25	country delete from admin module	8	3	5
3410	1	28	2020-08-15 07:08:44	country delete from admin module	8	3	5
3411	1	27	2020-08-15 07:08:58	country delete from admin module	8	3	5
3412	1	26	2020-08-15 07:09:08	country delete from admin module	8	3	5
3413	1	25	2020-08-15 07:09:20	country delete from admin module	8	3	5
3414	1	24	2020-08-15 07:09:41	country delete from admin module	8	3	5
3415	1	23	2020-08-15 07:09:57	country delete from admin module	8	3	5
3416	1	30	2020-08-15 07:11:59		8	1	5
3417	1	31	2020-08-15 07:12:28		8	1	5
3418	1	32	2020-08-15 07:13:06		8	1	5
3419	1	33	2020-08-15 07:13:52		8	1	5
3420	1	34	2020-08-15 07:14:44		8	1	5
3421	1	35	2020-08-15 07:15:40		8	1	5
3422	1	36	2020-08-15 07:16:13		8	1	5
3423	1	30	2020-08-15 07:18:26	country delete from admin module	8	3	5
3424	1	13	2020-08-15 07:18:45	country delete from admin module	8	3	5
3425	\N	336	2020-08-15 07:26:30		2	5	3
3426	\N	336	2020-08-15 07:26:30		2	5	3
3427	\N	336	2020-08-15 07:26:32		2	7	3
3428	\N	336	2020-08-15 07:26:33		2	7	3
3429	\N	336	2020-08-15 07:26:35		2	7	3
3430	\N	336	2020-08-15 07:26:36		2	7	3
3431	1	1	2020-08-15 07:36:33		13	1	5
3432	1	2	2020-08-15 07:40:12		13	1	5
3433	1	10	2020-08-15 07:43:25		11	1	5
3434	1	11	2020-08-15 07:58:29		11	1	5
3435	1	12	2020-08-15 08:02:55		11	1	5
3436	1	428	2020-08-15 08:13:56		5	4	4
3437	1	429	2020-08-15 08:13:57		5	4	4
3438	1	426	2020-08-15 08:13:59		5	4	4
3439	1	427	2020-08-15 08:13:59		5	4	4
3440	1	424	2020-08-15 08:14:01		5	4	4
3441	1	425	2020-08-15 08:14:01		5	4	4
3442	1	37	2020-08-15 08:15:45		8	1	5
3443	1	38	2020-08-15 08:16:18		8	1	5
3444	1	39	2020-08-15 08:19:34		8	1	5
3445	1	13	2020-08-15 08:25:30		11	1	5
3446	1	14	2020-08-15 08:27:13		11	1	5
3447	1	432	2020-08-15 08:36:24		5	4	4
3448	1	431	2020-08-15 08:36:25		5	4	4
3449	1	430	2020-08-15 08:36:26		5	4	4
3450	1	437	2020-08-15 09:20:11		5	4	4
3451	1	436	2020-08-15 09:20:11		5	4	4
3452	1	435	2020-08-15 09:20:13		5	4	4
3453	1	434	2020-08-15 09:20:13		5	4	4
3454	1	433	2020-08-15 09:20:14		5	4	4
3455	1	40	2020-08-15 09:25:35		8	1	5
3456	1	40	2020-08-15 09:25:57	country delete from admin module	8	3	5
3457	1	442	2020-08-15 09:42:14		5	4	4
3458	1	443	2020-08-15 09:42:15		5	4	4
3459	1	441	2020-08-15 09:42:15		5	4	4
3460	1	440	2020-08-15 09:42:16		5	4	4
3461	1	439	2020-08-15 09:42:18		5	4	4
3462	1	438	2020-08-15 09:42:19		5	4	4
3463	1	15	2020-08-15 09:51:25		11	1	5
3464	1	16	2020-08-15 09:52:59		11	1	5
3465	1	17	2020-08-15 09:54:55		11	1	5
3466	1	18	2020-08-15 09:56:01		11	1	5
3467	1	452	2020-08-15 10:20:16		5	4	4
3468	1	451	2020-08-15 10:20:17		5	4	4
3469	1	448	2020-08-15 10:20:19		5	4	4
3470	1	447	2020-08-15 10:20:20		5	4	4
3471	1	445	2020-08-15 10:20:22		5	4	4
3472	1	446	2020-08-15 10:20:23		5	4	4
3473	1	444	2020-08-15 10:20:23		5	4	4
3474	1	450	2020-08-15 10:20:23		5	4	4
3475	1	449	2020-08-15 10:20:24		5	4	4
3476	1	21	2020-08-15 10:25:59	country delete from admin module	8	3	5
3477	1	35	2020-08-15 10:26:36	country delete from admin module	8	3	5
3478	1	457	2020-08-15 10:43:36		5	4	4
3479	1	456	2020-08-15 10:43:37		5	4	4
3480	1	455	2020-08-15 10:43:38		5	4	4
3481	1	454	2020-08-15 10:43:38		5	4	4
3482	1	453	2020-08-15 10:43:40		5	4	4
3483	1	37	2020-08-15 10:44:48	country delete from admin module	8	3	5
3484	1	34	2020-08-15 10:46:02	country delete from admin module	8	3	5
3485	1	40	2020-08-15 10:46:45		8	1	5
3486	1	459	2020-08-15 10:58:22		5	4	4
3487	1	458	2020-08-15 10:58:23		5	4	4
3488	1	463	2020-08-15 13:25:53		5	4	4
3489	1	462	2020-08-15 13:25:54		5	4	4
3490	1	461	2020-08-15 13:25:55		5	4	4
3491	1	460	2020-08-15 13:25:56		5	4	4
3492	1	464	2020-08-15 13:32:43		5	4	4
3493	\N	377	2020-08-15 13:46:09		2	7	3
3494	\N	377	2020-08-15 13:46:12		2	6	3
3495	\N	377	2020-08-15 13:46:17		2	7	3
3496	1	377	2020-08-17 06:11:36		2	6	3
3497	1	377	2020-08-17 06:37:15		2	7	3
3498	1	381	2020-08-17 06:49:04		\N	4	3
3499	1	382	2020-08-17 06:55:39		\N	4	3
3500	1	41	2020-08-17 10:32:23		8	1	5
3501	1	42	2020-08-17 10:33:26		8	1	5
3502	1	43	2020-08-17 10:33:50		8	1	5
3503	1	44	2020-08-17 10:34:21		8	1	5
3504	1	45	2020-08-17 10:34:51		8	1	5
3505	1	46	2020-08-17 10:35:20		8	1	5
3506	1	47	2020-08-17 10:35:50		8	1	5
3507	1	48	2020-08-17 10:36:28		8	1	5
3508	1	49	2020-08-17 10:36:58		8	1	5
3509	1	50	2020-08-17 10:37:46		8	1	5
3510	1	50	2020-08-17 10:38:02		8	2	5
3511	1	472	2020-08-17 11:12:06		5	4	4
3512	1	471	2020-08-17 11:12:06		5	4	4
3513	1	470	2020-08-17 11:12:07		5	4	4
3514	1	469	2020-08-17 11:12:09		5	4	4
3515	1	468	2020-08-17 11:12:09		5	4	4
3516	1	467	2020-08-17 11:12:10		5	4	4
3517	1	466	2020-08-17 11:12:11		5	4	4
3518	1	465	2020-08-17 11:12:11		5	4	4
3519	1	482	2020-08-17 11:51:42		5	4	4
3520	1	480	2020-08-17 11:51:44		5	4	4
3521	1	479	2020-08-17 11:51:45		5	4	4
3522	1	481	2020-08-17 11:51:45		5	4	4
3523	1	478	2020-08-17 11:51:46		5	4	4
3524	1	477	2020-08-17 11:51:47		5	4	4
3525	1	476	2020-08-17 11:51:48		5	4	4
3526	1	475	2020-08-17 11:51:48		5	4	4
3527	1	474	2020-08-17 11:51:49		5	4	4
3528	1	473	2020-08-17 11:51:51		5	4	4
3529	1	484	2020-08-17 11:58:45		5	4	4
3530	1	483	2020-08-17 11:58:45		5	4	4
3531	1	488	2020-08-17 12:55:20		5	4	4
3532	1	487	2020-08-17 12:55:21		5	4	4
3533	1	486	2020-08-17 12:55:25		5	4	4
3534	1	485	2020-08-17 12:55:25		5	4	4
3535	1	1	2020-08-18 03:07:21	app  slider  delete from admin module	17	3	5
3536	1	96	2020-08-18 12:17:10	attribute creation/updation from admin module	9	1	5
3537	1	97	2020-08-18 12:17:32	attribute creation/updation from admin module	9	1	5
3538	1	98	2020-08-19 05:39:30	attribute creation/updation from admin module	9	1	5
3539	1	821	2020-08-19 05:40:03	attribute value creation/updation from admin module	10	1	5
3540	1	822	2020-08-19 05:40:14	attribute value creation/updation from admin module	10	1	5
3541	1	823	2020-08-19 05:40:19	attribute value creation/updation from admin module	10	1	5
3542	1	490	2020-08-19 06:48:10		5	4	4
3543	1	14	2020-08-19 08:22:51		8	2	5
3544	1	51	2020-08-19 08:29:35		8	1	5
3545	1	490	2020-08-19 08:31:07		5	5	4
3546	1	490	2020-08-19 08:34:06		5	4	4
3547	1	99	2020-08-19 08:35:24	attribute creation/updation from admin module	9	1	5
3548	1	824	2020-08-19 08:36:25	attribute value creation/updation from admin module	10	1	5
3549	1	825	2020-08-19 08:36:41	attribute value creation/updation from admin module	10	1	5
3550	1	491	2020-08-19 08:46:52		5	4	4
3551	1	491	2020-08-19 08:47:29		5	5	4
3552	1	99	2020-08-19 08:48:01	attribute creation/updation from admin module	9	2	5
3553	1	491	2020-08-19 08:48:17		5	4	4
3554	1	816	2020-08-19 08:49:34	attribute value creation/updation from admin module	10	2	5
3555	1	813	2020-08-19 08:49:46	attribute value creation/updation from admin module	10	2	5
3556	1	91	2020-08-19 08:50:46	attribute creation/updation from admin module	9	2	5
3675	\N	410	2020-08-21 07:34:15		5	4	4
3557	1	91	2020-08-19 08:51:18	attribute creation/updation from admin module	9	2	5
3558	1	19	2020-08-19 09:04:26		11	1	5
3559	1	492	2020-08-19 09:06:07		5	4	4
3560	1	433	2020-08-19 11:40:52		5	5	4
3561	1	433	2020-08-19 11:42:28		5	4	4
3562	1	410	2020-08-20 05:14:31		5	4	4
3563	1	491	2020-08-21 02:20:19		5	5	4
3564	1	491	2020-08-21 02:20:47		5	4	4
3565	1	491	2020-08-21 02:21:14		5	5	4
3566	1	491	2020-08-21 02:21:21	product creation by admin module	5	2	4
3567	1	1	2020-08-21 02:54:18		\N	2	5
3568	1	1	2020-08-21 02:58:31		\N	2	5
3569	1	389	2020-08-21 03:52:50		2	4	3
3570	1	389	2020-08-21 03:52:52		2	6	3
3571	1	389	2020-08-21 03:52:56		2	7	3
3572	1	422	2020-08-21 07:04:50		5	5	4
3573	1	3	2020-08-21 07:09:22		17	2	5
3574	1	492	2020-08-21 07:18:02		5	5	4
3575	1	490	2020-08-21 07:18:04		5	5	4
3576	1	487	2020-08-21 07:18:04		5	5	4
3577	1	488	2020-08-21 07:18:08		5	5	4
3578	1	492	2020-08-21 07:18:10		5	5	4
3579	1	490	2020-08-21 07:18:11		5	5	4
3580	1	488	2020-08-21 07:18:12		5	5	4
3581	1	486	2020-08-21 07:18:15		5	5	4
3582	1	485	2020-08-21 07:18:17		5	5	4
3583	1	482	2020-08-21 07:18:17		5	5	4
3584	1	484	2020-08-21 07:18:18		5	5	4
3585	1	481	2020-08-21 07:18:19		5	5	4
3586	1	480	2020-08-21 07:18:20		5	5	4
3587	1	479	2020-08-21 07:18:20		5	5	4
3588	1	477	2020-08-21 07:18:22		5	5	4
3589	1	478	2020-08-21 07:18:24		5	5	4
3590	1	476	2020-08-21 07:18:25		5	5	4
3591	1	474	2020-08-21 07:18:25		5	5	4
3592	1	473	2020-08-21 07:18:27		5	5	4
3593	1	475	2020-08-21 07:18:29		5	5	4
3594	1	471	2020-08-21 07:18:30		5	5	4
3595	1	470	2020-08-21 07:18:30		5	5	4
3596	1	469	2020-08-21 07:18:31		5	5	4
3597	1	468	2020-08-21 07:18:32		5	5	4
3598	1	467	2020-08-21 07:18:33		5	5	4
3599	1	472	2020-08-21 07:18:33		5	5	4
3600	1	466	2020-08-21 07:18:34		5	5	4
3601	1	465	2020-08-21 07:18:34		5	5	4
3602	1	464	2020-08-21 07:18:35		5	5	4
3603	1	463	2020-08-21 07:18:36		5	5	4
3604	1	462	2020-08-21 07:18:37		5	5	4
3605	1	461	2020-08-21 07:18:37		5	5	4
3606	1	460	2020-08-21 07:18:38		5	5	4
3607	1	459	2020-08-21 07:18:39		5	5	4
3608	1	458	2020-08-21 07:18:41		5	5	4
3609	1	457	2020-08-21 07:18:42		5	5	4
3610	1	456	2020-08-21 07:18:42		5	5	4
3611	1	454	2020-08-21 07:18:44		5	5	4
3612	1	455	2020-08-21 07:18:44		5	5	4
3613	1	452	2020-08-21 07:18:45		5	5	4
3614	1	450	2020-08-21 07:18:47		5	5	4
3615	1	449	2020-08-21 07:18:48		5	5	4
3616	1	451	2020-08-21 07:18:48		5	5	4
3617	1	448	2020-08-21 07:18:49		5	5	4
3618	1	447	2020-08-21 07:18:50		5	5	4
3619	1	445	2020-08-21 07:18:50		5	5	4
3620	1	444	2020-08-21 07:18:51		5	5	4
3621	1	442	2020-08-21 07:18:53		5	5	4
3622	1	443	2020-08-21 07:18:54		5	5	4
3623	1	441	2020-08-21 07:18:54		5	5	4
3624	1	437	2020-08-21 07:18:57		5	5	4
3625	1	439	2020-08-21 07:18:59		5	5	4
3626	1	435	2020-08-21 07:18:59		5	5	4
3627	1	440	2020-08-21 07:19:00		5	5	4
3628	1	436	2020-08-21 07:19:01		5	5	4
3629	1	434	2020-08-21 07:19:01		5	5	4
3630	1	433	2020-08-21 07:19:02		5	5	4
3631	1	423	2020-08-21 07:19:02		5	5	4
3632	1	395	2020-08-21 07:20:04		5	5	4
3633	1	394	2020-08-21 07:20:05		5	5	4
3634	1	393	2020-08-21 07:20:06		5	5	4
3635	1	392	2020-08-21 07:20:08		5	5	4
3636	1	355	2020-08-21 07:20:09		5	5	4
3637	1	354	2020-08-21 07:20:09		5	5	4
3638	1	353	2020-08-21 07:20:10		5	5	4
3639	1	375	2020-08-21 07:21:00		5	5	4
3640	1	377	2020-08-21 07:21:01		5	5	4
3641	1	374	2020-08-21 07:21:01		5	5	4
3642	1	373	2020-08-21 07:21:01		5	5	4
3643	1	372	2020-08-21 07:21:02		5	5	4
3644	1	371	2020-08-21 07:21:03		5	5	4
3645	1	370	2020-08-21 07:21:03		5	5	4
3646	1	369	2020-08-21 07:21:04		5	5	4
3647	1	368	2020-08-21 07:21:06		5	5	4
3648	1	366	2020-08-21 07:21:07		5	5	4
3649	1	367	2020-08-21 07:21:07		5	5	4
3650	1	365	2020-08-21 07:21:08		5	5	4
3651	1	364	2020-08-21 07:21:08		5	5	4
3652	1	363	2020-08-21 07:21:10		5	5	4
3653	1	362	2020-08-21 07:21:12		5	5	4
3654	1	361	2020-08-21 07:21:13		5	5	4
3655	1	360	2020-08-21 07:21:14		5	5	4
3656	1	358	2020-08-21 07:21:14		5	5	4
3657	1	357	2020-08-21 07:21:15		5	5	4
3658	1	356	2020-08-21 07:21:17		5	5	4
3659	1	432	2020-08-21 07:21:53		5	5	4
3660	1	431	2020-08-21 07:21:54		5	5	4
3661	1	429	2020-08-21 07:21:55		5	5	4
3662	1	428	2020-08-21 07:21:55		5	5	4
3663	1	427	2020-08-21 07:21:57		5	5	4
3664	1	425	2020-08-21 07:21:57		5	5	4
3665	1	411	2020-08-21 07:21:57		5	5	4
3666	1	410	2020-08-21 07:22:03		5	5	4
3667	1	483	2020-08-21 07:27:54		5	5	4
3668	\N	432	2020-08-21 07:34:06		5	4	4
3669	\N	431	2020-08-21 07:34:07		5	4	4
3670	\N	429	2020-08-21 07:34:07		5	4	4
3671	\N	428	2020-08-21 07:34:11		5	4	4
3672	\N	427	2020-08-21 07:34:13		5	4	4
3673	\N	425	2020-08-21 07:34:13		5	4	4
3674	\N	412	2020-08-21 07:34:13		5	4	4
3676	\N	352	2020-08-21 07:34:16		5	4	4
3677	\N	411	2020-08-21 07:34:16		5	4	4
3678	1	353	2020-08-21 07:35:05		5	4	4
3679	1	354	2020-08-21 07:35:06		5	4	4
3680	1	355	2020-08-21 07:35:06		5	4	4
3681	1	392	2020-08-21 07:35:13		5	4	4
3682	1	393	2020-08-21 07:35:13		5	4	4
3683	1	394	2020-08-21 07:35:13		5	4	4
3684	1	395	2020-08-21 07:35:15		5	4	4
3685	1	423	2020-08-21 08:39:43		5	4	4
3686	1	434	2020-08-21 08:39:43		5	4	4
3687	1	433	2020-08-21 08:39:44		5	4	4
3688	1	435	2020-08-21 08:39:45		5	4	4
3689	1	437	2020-08-21 08:39:47		5	4	4
3690	1	439	2020-08-21 08:39:48		5	4	4
3691	1	436	2020-08-21 08:39:54		5	4	4
3692	1	440	2020-08-21 08:47:42		5	4	4
3693	1	441	2020-08-21 08:47:42		5	4	4
3694	1	442	2020-08-21 08:47:58		5	4	4
3695	1	444	2020-08-21 09:06:53		5	4	4
3696	1	445	2020-08-21 09:11:37		5	4	4
3697	1	447	2020-08-21 09:13:33		5	4	4
3698	1	3	2020-08-21 09:24:48	app  slider  delete from admin module	17	3	5
3699	1	3	2020-08-21 09:25:38		17	1	5
3700	1	491	2020-08-21 09:26:03		5	4	4
3701	1	490	2020-08-21 09:26:17		5	4	4
3702	1	2	2020-08-21 09:26:28		17	2	5
3703	1	2	2020-08-21 09:26:40	app  slider  delete from admin module	17	3	5
3704	1	4	2020-08-21 09:27:44		17	1	5
3705	1	448	2020-08-21 09:28:04		5	4	4
3706	1	449	2020-08-21 09:28:04		5	4	4
3707	1	450	2020-08-21 09:28:06		5	4	4
3708	1	2	2020-08-21 09:29:01		\N	2	5
3709	1	443	2020-08-21 09:29:27		5	4	4
3710	1	5	2020-08-21 09:32:07		17	1	5
3711	1	3	2020-08-21 09:32:37		17	2	5
3712	1	3	2020-08-21 09:33:12		17	2	5
3713	1	6	2020-08-21 09:38:11		17	1	5
3714	1	451	2020-08-21 09:44:47		5	4	4
3715	1	452	2020-08-21 09:44:49		5	4	4
3716	1	454	2020-08-21 09:44:52		5	4	4
3717	1	455	2020-08-21 09:44:52		5	4	4
3718	1	456	2020-08-21 09:44:53		5	4	4
3719	1	457	2020-08-21 09:44:55		5	4	4
3720	1	458	2020-08-21 09:44:57		5	4	4
3721	1	459	2020-08-21 09:44:58		5	4	4
3722	1	460	2020-08-21 09:44:59		5	4	4
3723	1	461	2020-08-21 09:45:02		5	4	4
3724	1	462	2020-08-21 10:04:10		5	4	4
3725	1	463	2020-08-21 10:04:10		5	4	4
3726	1	464	2020-08-21 10:04:10		5	4	4
3727	1	465	2020-08-21 10:04:11		5	4	4
3728	1	466	2020-08-21 10:04:12		5	4	4
3729	1	467	2020-08-21 10:04:13		5	4	4
3730	1	468	2020-08-21 10:04:14		5	4	4
3731	1	469	2020-08-21 10:04:16		5	4	4
3732	1	470	2020-08-21 10:04:17		5	4	4
3733	1	471	2020-08-21 10:04:19		5	4	4
3734	1	492	2020-08-21 10:04:40		5	4	4
3735	1	492	2020-08-21 10:04:41		5	5	4
3736	1	492	2020-08-21 10:05:49		5	4	4
3737	1	492	2020-08-21 10:06:10		5	5	4
3738	1	492	2020-08-21 10:06:22	product creation by admin module	5	2	4
3739	1	492	2020-08-21 10:06:30		5	4	4
3740	1	492	2020-08-21 10:34:47		5	5	4
3741	1	492	2020-08-21 10:34:57	product creation by admin module	5	2	4
3742	1	492	2020-08-21 10:35:07		5	4	4
3743	1	472	2020-08-21 10:36:43		5	4	4
3744	1	474	2020-08-21 10:36:43		5	4	4
3745	1	473	2020-08-21 10:36:43		5	4	4
3746	1	475	2020-08-21 10:36:44		5	4	4
3747	1	477	2020-08-21 10:36:45		5	4	4
3748	1	476	2020-08-21 10:36:46		5	4	4
3749	1	479	2020-08-21 10:36:48		5	4	4
3750	1	480	2020-08-21 10:36:49		5	4	4
3751	1	478	2020-08-21 10:36:51		5	4	4
3752	1	481	2020-08-21 10:36:56		5	4	4
3753	1	482	2020-08-21 10:36:56		5	4	4
3754	1	486	2020-08-21 10:37:03		5	4	4
3755	1	485	2020-08-21 10:37:03		5	4	4
3756	1	484	2020-08-21 10:37:03		5	4	4
3757	1	487	2020-08-21 10:37:04		5	4	4
3758	1	488	2020-08-21 10:37:04		5	4	4
3759	1	489	2020-08-21 10:37:10		5	4	4
3760	1	491	2020-08-21 10:50:35		5	5	4
3761	1	491	2020-08-21 10:50:58		5	4	4
3762	1	490	2020-08-21 10:51:42		5	5	4
3763	1	490	2020-08-21 10:52:25		5	4	4
3764	1	487	2020-08-21 10:52:41		5	5	4
3765	1	487	2020-08-21 10:53:14		5	4	4
3766	1	490	2020-08-21 10:54:01		5	5	4
3767	1	490	2020-08-21 10:55:04		5	4	4
3768	1	490	2020-08-21 10:57:38		5	5	4
3769	1	490	2020-08-21 11:01:00	product creation by admin module	5	2	4
3770	1	490	2020-08-21 11:01:24		5	4	4
3771	1	493	2020-08-21 11:40:06		5	4	4
3772	1	7	2020-08-21 11:51:04		17	1	5
3773	1	2	2020-08-21 11:51:34		\N	2	5
3774	1	3	2020-08-21 12:35:00		6	2	5
3775	1	3	2020-08-21 12:35:55		6	2	5
3776	1	40	2020-08-21 13:02:11		8	2	5
3777	1	31	2020-08-21 13:08:01		8	2	5
3778	1	33	2020-08-21 13:14:30		8	2	5
3779	1	32	2020-08-21 13:17:46		8	2	5
3780	1	392	2020-08-22 03:07:54		2	4	3
3781	1	392	2020-08-22 03:07:56		2	6	3
3782	1	392	2020-08-22 03:08:01		2	7	3
3783	1	392	2020-08-22 05:24:41		2	7	3
3784	1	392	2020-08-22 05:24:48		2	6	3
3785	1	1	2020-08-22 08:26:14		\N	2	5
3786	1	2	2020-08-22 13:44:30		\N	2	5
3787	1	2	2020-08-22 13:49:54		\N	2	5
3788	1	493	2020-08-22 14:56:23		5	5	4
3789	1	493	2020-08-22 14:58:52	product creation by admin module	5	2	4
3790	1	493	2020-08-22 14:59:08		5	4	4
3791	1	1	2020-08-25 03:46:15		8	1	5
3792	1	2	2020-08-25 03:47:34		8	1	5
3793	1	3	2020-08-25 03:49:24		8	1	5
3794	1	1	2020-09-02 08:23:08		11	1	5
3795	1	1	2020-09-02 08:33:24		\N	1	5
3796	1	2	2020-09-02 08:35:04		\N	1	5
3797	1	1	2020-09-02 09:56:06		11	1	5
3798	1	1	2020-09-05 03:59:24		\N	1	5
3799	1	2	2020-09-05 06:04:17		11	1	5
3800	1	1	2020-09-05 06:04:21		\N	1	5
3801	1	2	2020-09-05 06:04:57		\N	1	5
3802	1	1	2020-09-05 06:12:22		\N	1	5
3803	1	1	2020-09-05 06:22:24		\N	1	5
3804	1	1	2020-09-05 06:31:03		\N	1	5
3805	1	2	2020-09-05 06:31:17		\N	1	5
3806	1	3	2020-09-05 06:31:28		\N	1	5
3807	1	4	2020-09-05 06:31:39		\N	1	5
3808	1	5	2020-09-05 06:31:52		\N	1	5
3809	1	1	2020-09-05 06:32:10		\N	2	5
3810	1	1	2020-09-05 06:50:21		\N	1	5
3811	1	2	2020-09-05 06:50:31		\N	1	5
3812	1	3	2020-09-05 06:50:42		\N	1	5
3813	1	4	2020-09-05 06:50:56		\N	1	5
3814	1	2	2020-09-05 08:11:38		\N	1	5
3815	1	3	2020-09-05 08:12:39		\N	1	5
3816	1	4	2020-09-05 08:14:11		\N	1	5
3817	1	4	2020-09-05 08:14:49		\N	2	5
3818	1	5	2020-09-05 08:15:50		\N	1	5
3819	1	2	2020-09-05 08:18:33		\N	1	5
3820	1	3	2020-09-05 08:19:08		\N	1	5
3821	1	4	2020-09-05 08:20:07		\N	1	5
3822	1	5	2020-09-05 08:21:45		\N	1	5
3823	1	6	2020-09-05 08:22:18		\N	1	5
3824	1	7	2020-09-05 08:22:58		\N	1	5
3825	1	8	2020-09-05 08:23:24		\N	1	5
3826	1	9	2020-09-05 08:32:53		\N	1	5
3827	1	10	2020-09-05 08:33:39		\N	1	5
3828	1	11	2020-09-05 08:34:17		\N	1	5
3829	1	12	2020-09-05 08:34:50		\N	1	5
3830	1	12	2020-09-05 08:35:26		\N	2	5
3831	1	13	2020-09-05 08:35:54		\N	1	5
3832	1	14	2020-09-05 08:36:28		\N	1	5
3833	1	1	2020-09-05 08:58:44		\N	1	5
3834	1	2	2020-09-05 08:58:57		\N	1	5
3835	1	3	2020-09-05 09:01:21		\N	1	5
3836	1	4	2020-09-05 09:01:40		\N	1	5
3837	1	5	2020-09-05 09:02:21		\N	1	5
3838	1	6	2020-09-05 09:02:35		\N	1	5
3839	1	7	2020-09-05 09:02:54		\N	1	5
3840	1	8	2020-09-05 09:03:18		\N	1	5
3841	1	9	2020-09-05 09:05:30		\N	1	5
3842	1	10	2020-09-05 09:05:43		\N	1	5
3843	1	11	2020-09-05 09:05:54		\N	1	5
3844	1	12	2020-09-05 09:06:04		\N	1	5
3845	1	13	2020-09-05 09:06:16		\N	1	5
3846	1	14	2020-09-05 09:06:31		\N	1	5
3847	1	15	2020-09-05 09:06:59		\N	1	5
3848	1	16	2020-09-05 09:07:08		\N	1	5
3849	1	17	2020-09-05 09:07:17		\N	1	5
3850	1	18	2020-09-05 09:07:28		\N	1	5
3851	1	19	2020-09-05 09:07:40		\N	1	5
3852	1	20	2020-09-05 09:07:50		\N	1	5
3853	1	21	2020-09-05 09:07:59		\N	1	5
3854	1	22	2020-09-05 09:08:12		\N	1	5
3855	1	23	2020-09-05 09:08:22		\N	1	5
3856	1	24	2020-09-05 09:08:34		\N	1	5
3857	1	25	2020-09-05 09:08:48		\N	1	5
3858	1	26	2020-09-05 09:08:59		\N	1	5
3859	1	27	2020-09-05 09:09:16		\N	1	5
3860	1	28	2020-09-05 09:09:33		\N	1	5
3861	1	29	2020-09-05 09:09:42		\N	1	5
3862	1	30	2020-09-05 09:12:06		\N	1	5
3863	1	31	2020-09-05 09:12:20		\N	1	5
3864	1	32	2020-09-05 09:12:31		\N	1	5
3865	1	33	2020-09-05 09:12:39		\N	1	5
3866	1	34	2020-09-05 09:12:51		\N	1	5
3867	1	35	2020-09-05 09:13:04		\N	1	5
3868	1	36	2020-09-05 09:13:16		\N	1	5
3869	1	37	2020-09-05 09:13:25		\N	1	5
3870	1	38	2020-09-05 09:13:35		\N	1	5
3871	1	39	2020-09-05 09:13:46		\N	1	5
3872	1	40	2020-09-05 09:13:56		\N	1	5
3873	1	41	2020-09-05 09:14:08		\N	1	5
3874	1	42	2020-09-05 09:14:20		\N	1	5
3875	1	43	2020-09-05 09:15:30		\N	1	5
3876	1	44	2020-09-05 09:16:56		\N	1	5
3877	1	45	2020-09-05 09:17:09		\N	1	5
3878	1	46	2020-09-05 09:17:20		\N	1	5
3879	1	47	2020-09-05 09:17:30		\N	1	5
3880	1	48	2020-09-05 09:17:43		\N	1	5
3881	1	49	2020-09-05 09:17:51		\N	1	5
3882	1	50	2020-09-05 09:18:02		\N	1	5
3883	1	51	2020-09-05 09:18:10		\N	1	5
3884	1	52	2020-09-05 09:18:24		\N	1	5
3885	1	53	2020-09-05 09:18:34		\N	1	5
3886	1	2	2020-09-05 09:37:40		\N	1	5
3887	1	3	2020-09-05 09:53:54		\N	1	5
3888	1	\N	2020-09-07 05:02:39	product creation by admin module	5	1	4
3889	1	\N	2020-09-07 05:13:42	product creation by admin module	5	1	4
3890	1	\N	2020-09-07 05:15:32	product creation by admin module	5	1	4
3891	1	\N	2020-09-07 05:16:32	product creation by admin module	5	1	4
3892	1	\N	2020-09-07 05:17:08	product creation by admin module	5	1	4
3893	1	\N	2020-09-07 05:30:42	product creation by admin module	5	1	4
3894	1	\N	2020-09-07 05:30:42	product creation by admin module	5	1	4
3895	1	\N	2020-09-07 05:37:20	product creation by admin module	5	1	4
3896	1	\N	2020-09-07 05:40:20	product creation by admin module	5	1	4
3897	1	\N	2020-09-07 06:54:50	product creation by admin module	5	1	4
3898	1	12	2020-09-07 12:14:05		5	5	4
3899	1	12	2020-09-07 12:14:06		5	4	4
3900	1	\N	2020-09-07 13:28:21	product creation by admin module	13	1	4
3901	1	400	2020-09-08 04:52:44	Customer creation by admin module	1	1	3
3902	1	13	2020-09-08 06:50:03		5	5	4
3903	1	13	2020-09-08 06:50:04		5	4	4
3904	1	13	2020-09-08 06:50:22		5	3	4
3905	1	11	2020-09-08 07:54:49		5	3	4
3906	1	\N	2020-09-08 07:57:08	product creation by admin module	14	1	4
3907	1	11	2020-09-08 08:24:40		5	3	4
3908	1	\N	2020-09-08 08:24:59		5	3	4
3909	1	12	2020-09-08 08:25:24		5	3	4
3910	1	14	2020-09-08 12:17:46		5	5	4
3911	1	14	2020-09-08 12:17:58		5	5	4
3912	1	\N	2020-09-08 12:19:46		5	5	4
3913	1	\N	2020-09-08 12:26:13		5	5	4
3914	1	1	2020-12-01 03:41:14		21	1	5
3915	1	401	2020-12-01 03:43:32	vendor creation from admin module	2	1	3
3916	1	401	2020-12-01 03:43:38		2	4	3
3917	1	401	2020-12-01 03:43:40		2	7	3
3918	1	401	2020-12-01 03:43:40		2	6	3
3919	1	\N	2020-12-01 03:46:36	product creation by admin module	15	1	4
3920	1	402	2020-12-04 03:56:26	vendor creation from admin module	2	1	3
3921	1	402	2020-12-04 03:57:52		2	4	3
3922	1	402	2020-12-04 03:57:54		2	6	3
3923	1	3	2020-12-04 07:43:44	country delete from admin module	6	3	5
3924	1	4	2020-12-04 07:45:26		6	2	5
3925	1	5	2020-12-04 07:46:53		6	1	5
3926	1	4	2020-12-04 07:47:20		6	2	5
3927	1	6	2020-12-04 07:48:04		6	1	5
3928	1	7	2020-12-04 07:49:24		6	1	5
3929	1	8	2020-12-04 07:50:22		6	1	5
3930	1	9	2020-12-04 07:51:17		6	1	5
3931	1	10	2020-12-04 07:52:25		6	1	5
3932	1	11	2020-12-04 07:53:11		6	1	5
3933	1	12	2020-12-04 07:54:10		6	1	5
3934	1	13	2020-12-04 07:55:15		6	1	5
3935	1	403	2020-12-04 12:49:07	vendor creation from admin module	2	1	3
3936	1	403	2020-12-04 12:49:10		2	4	3
3937	1	403	2020-12-04 12:49:12		2	6	3
3938	1	403	2020-12-04 12:49:17		2	7	3
3939	1	404	2020-12-04 12:58:36	vendor creation from admin module	2	1	3
3940	1	404	2020-12-04 12:58:45		2	4	3
3941	1	404	2020-12-04 12:58:48		2	6	3
3942	1	404	2020-12-04 12:58:53		2	7	3
3943	1	\N	2020-12-04 13:04:17	product creation by admin module	17	1	4
3944	1	1	2020-12-04 14:15:58	post delete from admin module	21	3	5
3945	1	1	2020-12-04 14:18:56		21	1	5
3946	1	2	2020-12-04 14:22:33		21	1	5
3947	1	3	2020-12-04 14:23:28		21	1	5
3948	1	4	2020-12-04 14:24:28		21	1	5
3949	1	5	2020-12-04 14:26:19		21	1	5
3950	1	\N	2020-12-04 14:38:42	product creation by admin module	18	1	4
3951	1	\N	2020-12-04 14:46:25	product creation by admin module	19	1	4
3952	1	\N	2020-12-04 14:53:19	product creation by admin module	20	1	4
3953	1	\N	2020-12-04 15:02:19	product creation by admin module	21	1	4
3954	1	405	2020-12-05 07:00:59	vendor creation from admin module	2	1	3
3955	1	405	2020-12-05 09:27:54		2	7	3
3956	1	405	2020-12-05 09:27:56		2	4	3
3957	1	405	2020-12-05 09:27:58		2	7	3
3958	1	6	2020-12-05 12:22:19		21	1	5
3959	1	6	2020-12-05 12:22:48	post delete from admin module	21	3	5
3960	1	3	2020-12-05 12:58:33		11	1	5
3961	1	4	2020-12-05 13:09:53		11	1	5
3962	1	5	2020-12-05 13:54:54		11	1	5
3963	1	3	2020-12-05 14:00:10		\N	1	5
3964	1	4	2020-12-05 14:01:56		\N	1	5
3965	1	401	2020-12-05 14:51:46	vendor updation from admin module	2	2	3
3966	1	402	2020-12-05 14:52:10	vendor updation from admin module	2	2	3
3967	1	403	2020-12-05 14:52:36	vendor updation from admin module	2	2	3
3968	1	404	2020-12-05 14:53:05	vendor updation from admin module	2	2	3
3969	1	405	2020-12-05 14:53:50	vendor updation from admin module	2	2	3
3970	1	406	2020-12-05 14:55:03	vendor creation from admin module	2	1	3
3971	1	4	2020-12-05 14:55:45		\N	2	5
3972	1	404	2020-12-05 14:57:05		2	4	3
3973	1	\N	2020-12-05 15:42:59	product creation by admin module	22	1	4
3974	1	\N	2020-12-05 15:48:48	product creation by admin module	23	1	4
3975	1	3	2020-12-05 16:18:37		\N	1	5
3976	1	3	2020-12-05 16:18:52		\N	2	5
3977	1	3	2020-12-05 16:18:59	Transmission delete from admin module	34	3	5
3978	1	4	2020-12-05 16:22:30		\N	1	5
3979	1	4	2020-12-05 16:22:36		\N	2	5
3980	1	4	2020-12-05 16:22:41	Body Type delete from admin module	31	3	5
3981	1	6	2020-12-05 16:25:34		\N	1	5
3982	1	6	2020-12-05 16:25:44		\N	2	5
3983	1	6	2020-12-05 16:25:51	Fuel Type delete from admin module	32	3	5
3984	1	6	2020-12-05 16:26:06	Fuel Type delete from admin module	32	3	5
3985	1	6	2020-12-05 16:28:35		\N	1	5
3986	1	6	2020-12-05 16:28:40	Fuel Type delete from admin module	32	3	5
3987	1	15	2020-12-05 16:30:28		\N	1	5
3988	1	15	2020-12-05 16:30:47		\N	2	5
3989	1	15	2020-12-05 16:30:55	Color delete from admin module	33	3	5
3990	1	3	2020-12-05 17:05:18		\N	1	5
3991	1	406	2020-12-05 17:16:15		2	4	3
3992	1	405	2020-12-05 17:16:17		2	4	3
3993	1	402	2020-12-07 04:17:13		2	4	3
3994	1	403	2020-12-07 06:13:06		2	4	3
3995	1	5	2020-12-08 04:01:42		6	2	5
3996	1	6	2020-12-08 04:02:45		6	2	5
3997	1	10	2020-12-08 04:03:28		6	2	5
3998	1	7	2020-12-08 04:04:52		6	2	5
3999	1	8	2020-12-08 04:06:39		6	2	5
4000	1	9	2020-12-08 04:07:54		6	2	5
4001	1	11	2020-12-08 04:09:03		6	2	5
4002	1	12	2020-12-08 04:10:21		6	2	5
4003	1	13	2020-12-08 04:17:13		6	2	5
4004	1	13	2020-12-08 04:17:35		6	2	5
4005	1	401	2020-12-08 07:06:23		2	4	3
4006	1	401	2020-12-08 07:06:26		2	5	3
4007	1	\N	2020-12-09 12:23:35		5	4	4
4008	1	\N	2020-12-09 12:29:39		5	4	4
4009	1	\N	2020-12-09 12:29:40		5	5	4
4010	1	\N	2020-12-09 12:35:16		5	4	4
4011	1	\N	2020-12-09 12:35:36		5	5	4
4012	1	\N	2020-12-09 12:41:51		5	4	4
4013	1	\N	2020-12-09 12:52:09		5	4	4
4014	1	\N	2020-12-09 12:52:34		5	4	4
4015	1	\N	2020-12-09 13:23:40		5	5	4
4016	1	\N	2020-12-09 13:43:59		5	4	4
4017	1	\N	2020-12-09 13:46:14		5	5	4
4018	1	\N	2020-12-09 13:52:34		5	4	4
4019	1	\N	2020-12-09 15:03:39		5	5	4
4020	1	\N	2020-12-09 15:06:58		5	4	4
4021	1	\N	2020-12-09 15:21:55		5	4	4
4022	1	5	2020-12-10 06:03:09	app  slider  delete from admin module	17	3	5
4023	1	7	2020-12-10 06:03:20	app  slider  delete from admin module	17	3	5
4024	1	6	2020-12-10 06:03:24	app  slider  delete from admin module	17	3	5
4025	1	4	2020-12-10 06:03:34	app  slider  delete from admin module	17	3	5
4026	1	4	2020-12-10 06:33:17		17	1	5
4027	1	3	2020-12-10 06:33:39		17	2	5
4028	1	4	2020-12-10 06:55:19		17	2	5
4029	1	3	2020-12-10 06:55:51		17	2	5
4030	1	8	2020-12-10 12:33:09		22	2	5
4031	1	2	2020-12-11 03:25:01		21	2	5
4032	1	1	2020-12-11 03:25:11		21	2	5
4033	1	3	2020-12-11 03:25:20		21	2	5
4034	1	4	2020-12-11 03:25:28		21	2	5
4035	1	5	2020-12-11 03:25:35		21	2	5
4036	1	\N	2020-12-11 04:01:04		5	5	4
4037	1	\N	2020-12-11 04:31:21		5	5	4
4038	1	\N	2020-12-11 04:31:44		5	4	4
4039	1	\N	2020-12-11 04:31:48		5	5	4
4040	1	8	2020-12-11 07:02:47		22	2	5
4041	1	8	2020-12-11 07:04:22		22	2	5
4042	1	4	2020-12-11 17:13:06		6	2	5
4043	1	12	2020-12-11 17:14:27		6	2	5
4044	1	11	2020-12-11 17:14:44		6	2	5
4045	1	10	2020-12-11 17:14:59		6	2	5
4046	1	9	2020-12-11 17:15:14		6	2	5
4047	1	8	2020-12-11 17:15:31		6	2	5
4048	1	7	2020-12-11 17:15:47		6	2	5
4049	1	6	2020-12-11 17:16:01		6	2	5
4050	1	5	2020-12-11 17:16:15		6	2	5
4051	1	2	2020-12-12 03:36:08		11	2	5
4052	1	\N	2020-12-12 09:34:39		5	5	4
4053	1	22	2020-12-12 09:35:23		5	3	4
4054	1	407	2020-12-13 12:15:06		2	4	3
4055	1	\N	2020-12-13 12:19:08		5	4	4
4056	1	404	2020-12-15 03:01:10		2	5	3
4057	1	404	2020-12-15 03:01:15		2	4	3
4058	1	404	2020-12-15 03:03:15		2	5	3
4059	1	404	2020-12-15 03:03:19		2	4	3
4060	1	\N	2020-12-15 03:11:33		5	4	4
4061	1	\N	2020-12-15 03:18:49		5	5	4
4062	1	\N	2020-12-15 03:21:43		5	4	4
4063	1	\N	2020-12-15 03:23:15		5	5	4
4064	1	\N	2020-12-15 03:23:17		5	5	4
4065	1	\N	2020-12-15 03:23:21		5	4	4
4066	1	8	2020-12-15 15:23:32		22	2	5
4067	1	407	2020-12-15 17:07:40	User deletion from admin module	2	3	3
4068	1	412	2020-12-15 17:33:14		2	4	3
4069	1	5	2020-12-15 19:57:13		\N	1	5
4070	1	\N	2020-12-15 20:07:10		5	4	4
4071	1	46	2020-12-16 09:15:15	Extras delete from admin module	36	3	5
4072	1	51	2020-12-16 09:15:20	Extras delete from admin module	36	3	5
4073	1	53	2020-12-16 09:15:26	Extras delete from admin module	36	3	5
4074	1	15	2020-12-16 09:15:51	Extras delete from admin module	36	3	5
4075	1	21	2020-12-16 09:16:59	Extras delete from admin module	36	3	5
4076	1	47	2020-12-16 09:17:04	Extras delete from admin module	36	3	5
4077	1	12	2020-12-16 09:17:12	Extras delete from admin module	36	3	5
4078	1	42	2020-12-16 09:19:41	Extras delete from admin module	36	3	5
4079	1	41	2020-12-16 09:19:47	Extras delete from admin module	36	3	5
4080	1	44	2020-12-16 09:19:54	Extras delete from admin module	36	3	5
4081	1	\N	2020-12-16 11:55:26		5	5	4
4082	1	36	2020-12-16 13:58:34		5	3	4
4083	1	37	2020-12-16 13:59:12		5	3	4
4084	1	6	2020-12-16 14:57:34		11	1	5
4085	1	6	2020-12-16 14:57:58		\N	1	5
4086	1	\N	2020-12-16 15:44:25		5	4	4
4087	1	\N	2020-12-17 18:07:26		5	4	4
4088	1	\N	2020-12-19 08:06:59		5	4	4
4089	1	\N	2020-12-19 08:07:39		5	5	4
4090	1	26	2020-12-19 08:57:47		7	1	5
4091	1	\N	2020-12-19 09:01:45		5	4	4
4092	1	\N	2020-12-21 05:58:07		5	4	4
4093	1	\N	2020-12-21 06:26:23		5	4	4
4094	1	\N	2020-12-21 06:28:08		5	4	4
4095	1	\N	2020-12-21 06:37:43	product creation by admin module	56	1	4
4096	1	\N	2020-12-21 07:22:37		5	4	4
4097	1	\N	2020-12-21 07:36:51		5	5	4
4098	1	\N	2020-12-21 07:36:52		5	4	4
4099	1	\N	2020-12-21 07:50:45		5	4	4
4100	1	\N	2020-12-21 09:21:09		5	5	4
4101	1	\N	2020-12-21 09:21:40		5	4	4
4102	1	\N	2020-12-21 09:22:02		5	5	4
4103	1	\N	2020-12-21 09:22:58		5	4	4
4104	1	8	2020-12-21 09:31:17		22	2	5
4105	1	13	2020-12-22 06:40:04		6	2	5
4106	1	\N	2020-12-28 15:08:13		5	5	4
4107	1	\N	2020-12-28 15:08:14		5	4	4
4108	1	67	2020-12-29 14:12:03		5	3	4
4109	1	\N	2020-12-29 14:12:06		5	4	4
4110	1	\N	2020-12-29 14:13:15		5	4	4
4111	1	\N	2020-12-31 11:21:59		5	4	4
4112	1	5	2020-12-31 13:57:02		17	1	5
4113	1	\N	2020-12-31 16:23:11	product creation by admin module	80	1	4
4114	1	\N	2020-12-31 16:23:18	product creation by admin module	81	1	4
4115	1	80	2020-12-31 16:23:30		5	3	4
4116	1	\N	2021-01-01 02:27:32		5	4	4
4117	1	5	2021-01-01 02:29:22		17	2	5
4118	1	\N	2021-01-01 11:22:25		5	4	4
4119	1	\N	2021-01-01 11:24:46		5	4	4
4120	1	\N	2021-01-01 11:26:04		5	4	4
4121	1	\N	2021-01-01 11:28:44		5	5	4
4122	1	\N	2021-01-01 11:29:05		5	5	4
4123	1	5	2021-01-01 12:53:26		17	2	5
4124	1	\N	2021-01-01 15:44:27		5	4	4
4125	1	\N	2021-01-01 15:44:32		5	5	4
4126	1	3	2021-01-01 15:55:45	Transmission delete from admin module	34	3	5
4127	1	88	2021-01-01 16:06:54		5	3	4
4128	1	87	2021-01-01 16:07:08		5	3	4
4129	1	444	2021-01-09 08:10:46		2	4	3
4130	1	444	2021-01-09 08:10:52		2	6	3
4131	1	444	2021-01-09 08:10:57		2	7	3
4132	1	\N	2021-01-09 08:43:45	product creation by admin module	90	1	4
4133	1	445	2021-01-09 08:47:21		2	4	3
4134	1	445	2021-01-09 08:47:27		2	6	3
4135	\N	445	2021-01-09 08:47:32		2	7	3
4136	1	\N	2021-01-09 09:19:07		5	4	4
4137	1	\N	2021-01-09 10:02:33		5	4	4
4138	1	\N	2021-01-09 10:02:48		5	5	4
4139	1	8	2021-01-16 11:55:49		22	2	5
4140	1	8	2021-01-16 11:56:00		22	2	5
4141	1	4	2021-01-17 05:15:04		6	2	5
4142	1	\N	2021-01-17 10:59:47		5	4	4
4143	1	15	2021-01-17 11:01:16		\N	1	5
4144	1	16	2021-01-17 11:59:04		\N	1	5
4145	1	16	2021-01-17 11:59:53	Color delete from admin module	33	3	5
4146	1	446	2021-01-20 08:22:36		2	4	3
4147	1	446	2021-01-20 08:22:42		2	6	3
4148	\N	446	2021-01-20 08:22:47		2	7	3
4149	1	446	2021-01-20 08:29:12		2	4	3
4150	1	446	2021-01-20 08:32:21		2	4	3
4151	1	\N	2021-01-25 11:22:25		5	4	4
4152	1	\N	2021-01-25 11:22:29		5	4	4
4153	1	\N	2021-01-25 11:22:34		5	4	4
4154	1	\N	2021-01-25 11:22:39		5	4	4
4155	1	7	2021-01-26 05:08:37		\N	1	5
4156	1	\N	2021-01-26 05:14:42		5	4	4
4157	1	\N	2021-01-26 05:24:36		5	4	4
4158	1	\N	2021-01-26 05:48:08		5	4	4
4159	1	8	2021-01-26 05:54:48		\N	1	5
4160	1	9	2021-01-26 05:55:01		\N	1	5
4161	1	\N	2021-01-26 06:02:27		5	4	4
4162	1	\N	2021-01-26 06:02:31		5	4	4
4163	1	\N	2021-01-26 06:06:47		5	4	4
4164	1	447	2021-01-26 07:59:25		4	4	3
4165	1	447	2021-01-26 07:59:27		2	6	3
4166	1	447	2021-01-26 07:59:29		2	7	3
4167	1	\N	2021-01-26 08:01:45		5	4	4
4168	1	448	2021-01-26 11:19:34		\N	4	3
4169	1	448	2021-01-26 11:19:35		2	6	3
4170	1	448	2021-01-26 11:19:35		2	7	3
4171	1	449	2021-01-26 12:17:49	vendor creation from admin module	2	1	3
4172	1	449	2021-01-26 12:17:52		2	4	3
4173	1	449	2021-01-26 12:22:00		2	6	3
4174	1	449	2021-01-26 12:22:05		2	7	3
4175	1	\N	2021-01-26 14:01:45		5	4	4
4176	1	4	2021-01-27 05:08:52		6	2	5
4177	1	12	2021-01-27 05:09:19		6	2	5
4178	1	11	2021-01-27 05:09:47		6	2	5
4179	1	10	2021-01-27 05:10:08		6	2	5
4180	1	9	2021-01-27 05:10:40		6	2	5
4181	1	8	2021-01-27 05:11:04		6	2	5
4182	1	7	2021-01-27 05:11:26		6	2	5
4183	1	6	2021-01-27 05:11:45		6	2	5
4184	1	5	2021-01-27 05:12:16		6	2	5
4185	1	452	2021-01-27 06:07:39		4	4	3
4186	1	452	2021-01-27 06:07:45		2	6	3
4187	1	\N	2021-01-27 06:14:40		5	4	4
4188	1	\N	2021-01-28 04:39:33		5	5	4
4189	1	\N	2021-01-28 04:39:53		5	5	4
4190	1	\N	2021-01-28 04:39:59		5	5	4
4191	1	\N	2021-01-28 04:40:00		5	5	4
4192	1	\N	2021-01-28 04:40:10		5	5	4
4193	1	\N	2021-01-28 06:17:09		5	5	4
4194	1	\N	2021-01-28 06:17:10		5	5	4
4195	1	\N	2021-01-28 06:17:49		5	4	4
4196	1	\N	2021-01-28 06:17:53		5	5	4
4197	1	\N	2021-01-28 07:14:19		5	4	4
4198	1	\N	2021-01-28 07:25:32		5	4	4
4199	1	\N	2021-01-28 07:35:49		5	4	4
4200	1	\N	2021-01-28 08:08:50		5	4	4
4201	1	\N	2021-01-28 08:09:47		5	4	4
4202	1	\N	2021-01-28 08:12:33		5	4	4
4203	1	\N	2021-01-28 08:13:58		5	4	4
4204	1	\N	2021-01-28 08:16:25		5	4	4
4205	1	\N	2021-01-28 08:16:35		5	4	4
4206	1	\N	2021-01-28 08:16:45		5	4	4
4207	1	\N	2021-01-28 08:17:06		5	4	4
4208	1	453	2021-01-31 09:24:52		2	6	3
4209	1	453	2021-01-31 09:24:56		2	4	3
4210	1	453	2021-01-31 09:25:03		2	5	3
4211	1	453	2021-01-31 09:25:03		2	4	3
4212	1	453	2021-01-31 09:25:09		2	5	3
4213	1	453	2021-01-31 09:25:09		2	7	3
4214	1	454	2021-02-01 08:30:11		\N	4	3
4215	1	454	2021-02-01 08:30:15		2	6	3
4216	1	454	2021-02-01 08:30:19		2	7	3
4217	1	\N	2021-02-01 08:58:13		5	4	4
4218	1	\N	2021-02-01 08:58:17		5	5	4
4219	1	\N	2021-02-01 08:58:18		5	4	4
4220	1	453	2021-02-01 09:06:55		2	4	3
4221	1	453	2021-02-01 09:07:02		2	6	3
4222	1	453	2021-02-01 09:07:02		2	7	3
4223	1	453	2021-02-01 09:07:05		2	5	3
4224	1	453	2021-02-01 09:07:18		2	4	3
4225	1	\N	2021-02-01 09:53:40		5	4	4
4226	1	4	2021-02-02 07:50:37		\N	2	5
4227	1	8	2021-02-02 09:26:09		22	2	5
4228	1	455	2021-02-03 04:45:49		2	4	3
4229	1	456	2021-02-03 04:59:29		4	4	3
4230	1	456	2021-02-03 04:59:48		2	6	3
4231	1	456	2021-02-03 05:07:06		2	7	3
4232	1	456	2021-02-03 05:07:22		2	6	3
4233	1	456	2021-02-03 05:08:06		2	7	3
4234	1	456	2021-02-03 05:08:13		2	6	3
4235	1	456	2021-02-03 05:08:25		2	7	3
4236	1	456	2021-02-03 05:11:28		2	6	3
4237	1	\N	2021-02-04 11:49:17		5	4	4
4238	1	10	2021-02-06 09:13:20		\N	1	5
4239	1	\N	2021-02-06 09:17:51		5	4	4
4240	1	14	2021-02-08 13:07:09		6	1	5
4241	1	14	2021-02-08 13:07:33		6	2	5
4242	1	14	2021-02-08 13:09:21	country delete from admin module	6	3	5
4243	1	466	2021-02-09 06:13:48		2	7	3
4244	1	466	2021-02-09 06:13:49		2	6	3
4245	1	466	2021-02-09 06:13:53		2	4	3
4246	1	467	2021-02-09 06:20:16		2	7	3
4247	1	467	2021-02-09 06:20:17		2	6	3
4248	1	467	2021-02-09 06:20:21		4	4	3
4249	1	468	2021-02-09 06:23:52		\N	4	3
4250	1	468	2021-02-09 06:23:56		2	6	3
4251	1	468	2021-02-09 06:24:00		2	7	3
4252	1	469	2021-02-18 09:31:53		\N	4	3
4253	1	469	2021-02-18 09:31:58		2	6	3
4254	1	469	2021-02-18 09:32:02		2	7	3
4255	1	469	2021-02-18 09:32:06		2	7	3
4256	1	469	2021-02-18 09:32:08		2	7	3
4257	1	469	2021-02-18 09:32:14		2	7	3
4258	1	469	2021-02-18 09:32:15		2	7	3
4259	1	469	2021-02-18 09:32:25		\N	5	3
4260	1	469	2021-02-18 09:32:27		\N	4	3
4261	1	469	2021-02-18 09:32:35		2	7	3
4262	1	469	2021-02-18 09:32:36		2	7	3
4263	1	469	2021-02-18 09:33:00		\N	5	3
4264	1	469	2021-02-18 09:33:03		\N	4	3
4265	1	469	2021-02-18 09:33:59		\N	5	3
4266	1	469	2021-02-18 09:34:05		\N	4	3
4267	1	469	2021-02-18 15:00:20		2	7	3
4268	1	469	2021-02-18 15:00:21		\N	5	3
4269	1	469	2021-02-18 15:01:40		2	6	3
4270	1	469	2021-02-18 15:01:41		\N	4	3
4271	1	\N	2021-02-23 07:25:15	product creation by admin module	111	1	4
4272	1	469	2021-04-17 10:52:36		2	7	3
4273	1	469	2021-04-17 10:52:38		2	7	3
4274	1	5	2021-04-28 15:23:49		11	2	5
4275	1	6	2021-04-28 15:23:57		11	2	5
4276	1	4	2021-04-28 15:24:06		11	2	5
4277	1	3	2021-04-28 15:24:15		11	2	5
4278	1	1	2021-04-28 15:24:24		11	2	5
4279	1	2	2021-04-28 15:24:33		11	2	5
4280	1	1	2021-04-28 15:30:24		\N	1	5
4281	1	2	2021-04-28 15:30:48		\N	1	5
4282	1	3	2021-04-28 15:31:12		\N	1	5
4283	1	4	2021-04-28 15:31:33		\N	1	5
4284	1	7	2021-05-04 10:50:15		11	1	5
4285	1	8	2021-05-04 10:51:09		11	1	5
4286	1	9	2021-05-04 11:17:13		11	1	5
4287	1	10	2021-05-04 11:18:34		11	1	5
4288	1	11	2021-05-04 11:20:43		11	1	5
4289	1	11	2021-05-04 11:21:51		\N	1	5
4290	1	12	2021-05-04 11:22:08		\N	1	5
4291	1	13	2021-05-04 11:22:55		\N	1	5
4292	1	14	2021-05-04 11:23:08		\N	1	5
4293	1	15	2021-05-04 11:23:23		\N	1	5
4294	1	16	2021-05-04 11:24:38		\N	1	5
4295	1	17	2021-05-04 11:24:59		\N	1	5
4296	1	18	2021-05-04 11:25:37		\N	1	5
4297	1	19	2021-05-04 11:25:49		\N	1	5
4298	1	20	2021-05-04 11:26:03		\N	1	5
4299	1	21	2021-05-04 11:27:00		\N	1	5
4300	1	22	2021-05-04 11:27:17		\N	1	5
4301	1	23	2021-05-04 11:27:34		\N	1	5
4302	1	5	2021-05-05 02:19:15		\N	2	5
4303	1	4	2021-05-05 02:19:22		\N	2	5
4304	1	3	2021-05-05 02:19:31		\N	2	5
4305	1	2	2021-05-05 02:19:39		\N	2	5
4306	1	1	2021-05-05 02:19:48		\N	2	5
4307	1	6	2021-05-05 02:20:12		\N	1	5
4308	1	7	2021-05-05 02:20:28		\N	1	5
4309	1	8	2021-05-05 02:20:45		\N	1	5
4310	1	1	2021-05-05 04:11:33		\N	1	5
4311	1	2	2021-05-05 04:11:48		\N	1	5
4312	1	3	2021-05-05 04:12:03		\N	1	5
4313	1	4	2021-05-05 04:12:23		\N	1	5
4314	1	5	2021-05-05 04:12:39		\N	1	5
4315	1	6	2021-05-05 04:12:53		\N	1	5
4316	1	7	2021-05-05 04:13:06		\N	1	5
4317	1	5	2021-05-05 11:30:16		\N	2	5
4318	1	4	2021-05-05 11:32:21		\N	2	5
4319	1	3	2021-05-05 11:32:31		\N	2	5
4320	1	2	2021-05-05 11:32:43		\N	2	5
4321	1	1	2021-05-05 11:33:03		\N	2	5
4322	1	6	2021-05-05 11:37:24		\N	1	5
4323	1	\N	2021-05-06 02:59:15	product creation by admin module	112	1	4
4324	1	\N	2021-05-06 03:17:16	product creation by admin module	113	1	4
4325	1	\N	2021-05-06 03:20:03	product creation by admin module	114	1	4
4326	1	\N	2021-05-06 03:22:19	product creation by admin module	115	1	4
4327	1	\N	2021-06-12 09:53:53		5	5	4
4328	1	\N	2021-06-12 09:53:54		5	4	4
4329	1	27	2021-06-12 10:01:13		7	1	5
4330	1	10	2021-06-12 10:06:29		11	2	5
4331	1	\N	2021-06-14 11:01:50		5	5	4
4332	1	\N	2021-06-14 11:01:51		5	4	4
4333	1	\N	2021-06-14 11:01:53		5	5	4
4334	1	\N	2021-06-14 11:01:53		5	4	4
4335	1	28	2021-06-14 11:05:03		7	1	5
4336	1	5	2021-06-14 11:33:41		\N	1	5
4337	1	470	2021-06-17 04:58:09		\N	4	3
4338	1	\N	2021-06-28 04:43:12	product creation by admin module	116	1	4
4339	1	\N	2021-06-28 04:48:55	product creation by admin module	117	1	4
4340	1	\N	2021-06-28 04:49:28	product creation by admin module	118	1	4
4341	1	\N	2021-06-28 04:50:12	product creation by admin module	119	1	4
4342	1	452	2021-07-04 11:50:33		2	7	3
4343	1	6	2021-07-08 07:35:36		\N	1	5
4344	1	7	2021-07-08 07:36:18		\N	1	5
4345	1	8	2021-07-08 07:37:03		\N	1	5
4346	1	9	2021-07-08 07:38:25		\N	1	5
4347	1	12	2021-07-08 07:40:36		11	1	5
4348	1	1	2021-07-08 07:41:40		\N	2	5
4349	1	3	2021-07-08 07:41:51		\N	2	5
4350	1	9	2021-07-08 07:42:34		\N	1	5
4351	1	4	2021-07-08 07:43:07		\N	2	5
4352	1	3	2021-07-08 07:43:13		\N	2	5
4353	1	2	2021-07-08 07:43:19		\N	2	5
4354	1	1	2021-07-08 07:43:26		\N	2	5
4355	1	5	2021-07-08 07:43:44		\N	1	5
4356	1	6	2021-07-08 07:43:56		\N	1	5
4357	1	7	2021-07-08 07:44:04		\N	1	5
4358	1	8	2021-07-08 07:44:17		\N	1	5
4359	1	13	2021-07-09 09:56:07		6	2	5
4360	1	4	2021-07-09 09:56:23		6	2	5
4361	1	\N	2021-07-09 12:02:24		5	4	4
4362	1	24	2021-07-09 12:18:47		\N	1	5
4363	1	13	2021-07-09 12:33:41		11	1	5
4364	1	10	2021-07-09 12:37:35		\N	1	5
4365	1	\N	2021-07-09 14:38:54		5	4	4
4366	1	\N	2021-07-09 14:39:06		5	4	4
4367	1	\N	2021-07-09 14:39:18		5	4	4
4368	1	\N	2021-07-10 04:49:06	product creation by admin module	125	1	4
4369	1	121	2021-07-10 04:49:25		5	3	4
4370	1	\N	2021-07-10 04:49:37		5	4	4
4371	1	\N	2021-07-10 05:06:18	product creation by admin module	126	1	4
4372	1	\N	2021-07-10 05:06:31		5	4	4
4373	1	\N	2021-07-10 05:19:15	product creation by admin module	127	1	4
4374	1	\N	2021-07-10 05:19:31		5	4	4
4375	1	\N	2021-07-10 05:27:27	product creation by admin module	128	1	4
4376	1	\N	2021-07-10 05:31:20		5	4	4
4377	1	464	2021-07-10 10:21:44		2	6	3
4378	1	464	2021-07-10 10:21:46		2	7	3
4379	1	11	2021-10-06 11:56:34		\N	1	5
4380	1	10	2021-10-06 11:59:22		\N	2	5
4381	1	10	2021-10-06 11:59:43		\N	2	5
4382	1	\N	2021-10-06 14:36:24		5	4	4
4383	\N	14	2021-10-07 03:43:24		11	1	5
4384	1	1	2021-10-07 04:05:31		0	1	5
4385	1	\N	2021-10-07 04:34:20		\N	1	5
4386	1	2	2021-10-07 04:35:38		\N	2	5
4387	1	2	2021-10-07 04:36:14		\N	2	5
4388	1	\N	2021-10-07 04:36:37		\N	1	5
4389	1	2	2021-10-07 04:36:45		\N	2	5
4390	1	2	2021-10-07 04:38:28		\N	2	5
4391	1	2	2021-10-07 05:14:13		0	1	5
4392	1	3	2021-10-07 05:28:32		0	1	5
4393	1	4	2021-10-07 05:36:39		0	1	5
4394	1	4	2021-10-07 06:43:44		0	2	5
4395	1	4	2021-10-07 06:49:58		0	2	5
4396	1	4	2021-10-07 06:51:19		0	2	5
4397	1	4	2021-10-07 06:58:41		0	2	5
4398	1	4	2021-10-07 07:00:57		0	2	5
4399	1	4	2021-10-07 07:01:14		0	2	5
4400	1	4	2021-10-07 07:01:43		0	2	5
4401	1	4	2021-10-07 07:02:00		0	2	5
4402	1	1	2021-10-07 07:51:23	property delete from admin module	11	3	5
4403	1	4	2021-10-07 08:17:35		0	2	5
4404	1	4	2021-10-07 08:20:06		0	2	5
4405	1	4	2021-10-07 09:28:08	property delete from admin module	11	3	5
4406	1	2	2021-10-07 09:31:44		0	2	5
4407	1	4	2021-10-07 09:33:13		0	1	5
4408	1	5	2021-10-07 09:45:46		0	1	5
4409	1	6	2021-10-07 10:53:08		0	1	5
4410	1	4	2021-10-08 15:06:47		0	2	5
4411	1	4	2021-10-08 15:07:19		0	2	5
4412	1	7	2021-10-09 08:43:43		0	1	5
4413	1	9	2021-10-27 05:16:46	property delete from admin module	11	3	5
4414	1	2	2021-10-28 05:13:27	Youtube Video delete from admin module	6	3	5
4415	1	5	2021-11-09 10:02:54	Youtube Video delete from admin module	6	3	5
4416	1	6	2021-11-09 10:03:10	Youtube Video delete from admin module	6	3	5
4417	1	7	2021-11-09 11:33:59	Youtube Video delete from admin module	6	3	5
4418	1	14	2021-11-11 05:08:44	property delete from admin module	11	3	5
4419	1	21	2021-11-11 05:08:55	property delete from admin module	11	3	5
4420	1	22	2021-11-11 11:14:58	property delete from admin module	11	3	5
\.


--
-- Name: admin_audit_trial_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('admin_audit_trial_audit_id_seq', 4420, true);


--
-- Data for Name: admin_basics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY admin_basics (id, email_id, address, phone_no, date, fb_link, twitter_link, google_link, youtube_link, insta_link, android_app_link, ios_app_link, whatsapp_no, linked_in, download_content, download_content_arabic, business_hours, holidays, min_car_price) FROM stdin;
8	automarkuae@gmail.com	P.O Box: 1234, Dubai, United Arab Emirates	971-502076024	2021-02-02 09:26:09	http://www.facebook.com/	http://www.twitter.com/	\N	http://www.youtube.com/	http://www.instagram.com/	http://www.android.com/	http://www.ios.com/	1234567	https://www.linkedin.com/	contentasdasda	content arabiczcsasf	Mon - Sun: 8:00 am - 17:00 pm	Friday is closed	1000
8	automarkuae@gmail.com	P.O Box: 1234, Dubai, United Arab Emirates	971-502076024	2021-02-02 09:26:09	http://www.facebook.com/	http://www.twitter.com/	\N	http://www.youtube.com/	http://www.instagram.com/	http://www.android.com/	http://www.ios.com/	1234567	https://www.linkedin.com/	contentasdasda	content arabiczcsasf	Mon - Sun: 8:00 am - 17:00 pm	Friday is closed	1000
\.


--
-- Name: admin_basics_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('admin_basics_id_seq', 8, true);


--
-- Data for Name: admin_menu; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY admin_menu (admin_menu_id, admin_menu_name, admin_menu_status) FROM stdin;
1	Dashboard	1
2	Admin user control panel	1
3	Users	1
4	Products	1
5	Master tables	1
6	Contents	1
7	Reports	1
8	Notification	1
9	Customers	1
11	Projects	1
\.


--
-- Name: admin_menu_admin_menu_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('admin_menu_admin_menu_id_seq', 10, true);


--
-- Data for Name: admin_user; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY admin_user (admin_user_id, admin_user_email, admin_user_status, admin_user_created_date, admin_user_password, admin_user_name, admin_first_name, admin_last_name, designation_id, is_root_user) FROM stdin;
11	ajeshcd@gmail.com	1	2019-01-16 08:51:54	25d55ad283aa400af464c76d713c07ad	ajeshcd@gmail.com	Ajesh	Kumar	2	0
9	admin2@admin.com	1	2019-01-11 06:09:07	6c3d31e35742caced5518e35269f7991	admin2	syam	c	2	0
12	sajeer@fimsforsales.com	1	2019-11-25 13:13:23	d4f84b54f9fb2c83a8e4464763de7fb7	sajeervs	Sajeer	VS	2	0
14	testadmin@pramopack.com	1	2019-11-26 11:51:11	df014f04b7e13046a2d057c9f2ce3e2b	Testadmin	Admin	Admin	2	0
15	anilnavis@gmail.com	1	2019-11-29 08:11:48	c1069805af721686523773f4faf3c5f9	anilnavis	anil	sales	2	0
16	navis@gmail.com	1	2019-11-30 07:36:29	ca99879aecb3a384e723f728d0f6d838	navisanil	navis	p	2	0
18	sunil@gmail.com	1	2019-11-30 14:09:26	deb3b3982b74d4be582e4b25d87521f3	sunilnavis	sunil	navis	2	0
19	vysakh@gmail.com	1	2019-11-30 14:42:38	26b5c3f86027614d7c3bbec4238a97f8	vysakhcvcv	vysakh	cv	2	0
20	nirupamadmin@test.com	1	2021-01-09 09:54:27	6c6a1bbdbb04a1ea5bd2832d5b0160b9	nirupamadmin	Nirupam	Admin	2	0
1	admin@admin.com	1	2017-01-01 00:00:00	c93ccd78b2076528346216b3b2f701e6	Admin	admin	admin	1	1
21	admin3@admin.com	1	2022-01-01 00:00:00	$2y$10$MobrUt8ASnz/UyqRkfzqsOrzjVdAww3u.2w2lKSglhbSh9Q1eGrry	Admin	Laravel	Admin	1	1
\.


--
-- Name: admin_user_admin_user_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('admin_user_admin_user_seq', 21, true);


--
-- Data for Name: amenities; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY amenities (amenities_id, amenities_name, status, created_date) FROM stdin;
1	Balcony	1	07:03:24+05:30
2	Central A/C	1	07:03:53+05:30
3	Concierge	1	07:04:04+05:30
4	Lobby in building	1	07:04:14+05:30
5	Pets Allowed	1	07:04:21+05:30
6	Private Jacuzzy	1	07:04:31+05:30
7	Shared Gym	1	07:04:43+05:30
8	Study	1	07:04:50+05:30
9	View of water	1	07:04:58+05:30
10	Barbeque Area	1	07:05:06+05:30
11	Childrens Play Area	1	07:05:16+05:30
12	Covered Parking	1	07:05:24+05:30
13	Maid Service	1	07:05:32+05:30
14	Private Garden	1	07:05:42+05:30
15	Private Pool	1	07:05:50+05:30
16	Shared Poo	1	07:05:58+05:30
17	Vastu Compliant	1	07:06:06+05:30
18	Walk in closet	1	07:06:13+05:30
19	Built in wardrobes	1	07:06:22+05:30
20	Children's Pool	1	07:06:29+05:30
21	Kitchen Appliances	1	07:06:45+05:30
22	Maids Room	1	07:06:53+05:30
23	Private Gym	1	07:07:02+05:30
24	Security	1	07:07:10+05:30
25	Shared Spa	1	07:07:18+05:30
26	View of Landmark	0	07:10:54+05:30
27	Private Beach	1	04:34:20+00
28	Beach View	1	04:50:15+00
29	Beach View	1	08:41:30+00
30	Private Beach 2	1	11:30:27+00
\.


--
-- Name: amenities_amenities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('amenities_amenities_id_seq', 30, true);


--
-- Data for Name: api_currency_values; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY api_currency_values (id, currency_name, currency_value, updated_date_time, is_base_currency, status) FROM stdin;
53	GHS	1.647242638772	2021-10-03 14:00:01	0	0
54	GIP	0.1966980130883	2021-10-03 14:00:01	0	0
64	IDR	3885.5948814671	2021-10-03 14:00:01	0	0
87	LRD	46.555521719285	2021-10-03 14:00:01	0	0
88	LSL	4.1193062714131	2021-10-03 14:00:01	0	0
10	AZN	0.463912561234	2021-10-03 14:00:01	0	0
50	GBP	0.2009996543848	2021-10-03 14:00:01	0	0
51	GEL	0.84681616089139	2021-10-03 14:00:01	0	0
78	KMF	115.61274803525	2021-10-03 14:00:01	0	0
79	KPW	245.02856655159	2021-10-03 14:00:01	0	0
80	KRW	321.97308075562	2021-10-03 14:00:01	0	0
82	KYD	0.22684213838132	2021-10-03 14:00:01	0	0
83	KZT	116.14865397908	2021-10-03 14:00:01	0	0
96	MMK	509.41171457069	2021-10-03 14:00:01	0	0
97	MNT	772.99372609808	2021-10-03 14:00:01	0	0
98	MOP	2.1827644613662	2021-10-03 14:00:01	0	0
145	TTD	1.848912626976	2021-10-03 14:00:01	0	0
104	MYR	1.1397921894723	2021-10-03 14:00:01	0	0
135	STD	5635.1072602201	2021-10-03 14:00:01	0	0
111	NZD	0.39172124819679	2021-10-03 14:00:01	0	0
102	MWK	221.88707000023	2021-10-03 14:00:01	0	0
103	MXN	5.5678396608463	2021-10-03 14:00:01	0	0
148	UAH	7.2490915861483	2021-10-03 14:00:01	0	0
149	UGX	963.54761365856	2021-10-03 14:00:01	0	0
129	SEK	2.3854295020136	2021-10-03 14:00:01	0	0
122	RSD	27.631836230991	2021-10-03 14:00:01	0	0
156	WST	0.69705701148044	2021-10-03 14:00:01	0	0
157	XAF	154.14756430509	2021-10-03 14:00:01	0	0
160	XCD	0.7357800009016	2021-10-03 14:00:01	0	0
161	XDR	0.19319067627878	2021-10-03 14:00:01	0	0
141	TMT	0.95288879831099	2021-10-03 14:00:01	0	0
142	TND	0.77116047815111	2021-10-03 14:00:01	0	0
143	TOP	0.61815367291278	2021-10-03 14:00:01	0	0
146	TWD	7.5605925422252	2021-10-03 14:00:01	0	0
147	TZS	627.54546553803	2021-10-03 14:00:01	0	0
131	SHP	0.3750037566869	2021-10-03 14:00:01	0	0
139	THB	9.189670425858	2021-10-03 14:00:01	0	0
99	MRO	97.194616338958	2021-10-03 14:00:01	0	0
100	MUR	11.624289281797	2021-10-03 14:00:01	0	0
81	KWD	0.082071164798341	2021-10-03 14:00:01	0	1
6	AOA	163.08022123129	2021-10-03 14:00:01	0	0
7	ARS	26.873567997911	2021-10-03 14:00:01	0	0
8	AUD	0.37513312759211	2021-10-03 14:00:01	0	0
9	AWG	0.49005722373325	2021-10-03 14:00:01	0	0
55	GMD	14.034797721194	2021-10-03 14:00:01	0	0
56	GNF	2659.9212704082	2021-10-03 14:00:01	0	0
57	GTQ	2.1065081783074	2021-10-03 14:00:01	0	0
58	GYD	56.946197434559	2021-10-03 14:00:01	0	0
59	HKD	2.1195107760564	2021-10-03 14:00:01	0	0
60	HNL	6.5832063886217	2021-10-03 14:00:01	0	0
61	HRK	1.7609669430336	2021-10-03 14:00:01	0	0
62	HTG	26.8112145087	2021-10-03 14:00:01	0	0
63	HUF	84.004064500436	2021-10-03 14:00:01	0	0
84	LAK	2723.9009488452	2021-10-03 14:00:01	0	0
89	LTL	0.8038953086494	2021-10-03 14:00:01	0	0
90	LVL	0.16468376209653	2021-10-03 14:00:01	0	0
85	LBP	415.73188948203	2021-10-03 14:00:01	0	0
86	LKR	54.370751891492	2021-10-03 14:00:01	0	0
91	LYD	1.2415817342369	2021-10-03 14:00:01	0	0
92	MAD	2.4681193461862	2021-10-03 14:00:01	0	0
93	MDL	4.7812617396466	2021-10-03 14:00:01	0	0
94	MGA	1075.4032300933	2021-10-03 14:00:01	0	0
95	MKD	14.479805929555	2021-10-03 14:00:01	0	0
140	TJS	3.0840589217557	2021-10-03 14:00:01	0	0
101	MVR	4.2064266582016	2021-10-03 14:00:01	0	0
154	VND	6195.9555851603	2021-10-03 14:00:01	0	0
108	NIO	9.5970547105097	2021-10-03 14:00:01	0	0
109	NOK	2.3468701632656	2021-10-03 14:00:01	0	0
130	SGD	0.36974134271503	2021-10-03 14:00:01	0	0
155	VUV	30.392180972757	2021-10-03 14:00:01	0	0
133	SOS	159.2686578203	2021-10-03 14:00:01	0	0
134	SRD	5.8451573488309	2021-10-03 14:00:01	0	0
162	XOF	152.59932421898	2021-10-03 14:00:01	0	0
138	SZL	4.1193029843121	2021-10-03 14:00:01	0	0
5	ANG	0.48858108057342	2021-10-03 14:00:01	0	0
105	MZN	17.378072969886	2021-10-03 14:00:01	0	0
121	RON	1.1612731599748	2021-10-03 14:00:01	0	0
110	NPR	32.290391662785	2021-10-03 14:00:01	0	0
106	NAD	4.1193050974485	2021-10-03 14:00:01	0	0
107	NGN	111.83386122611	2021-10-03 14:00:01	0	0
123	RUB	19.785404191336	2021-10-03 14:00:01	0	0
124	RWF	271.57332348455	2021-10-03 14:00:01	0	0
126	SBD	2.194720352227	2021-10-03 14:00:01	0	0
127	SCR	3.6740259380447	2021-10-03 14:00:01	0	0
128	SDG	120.06408813939	2021-10-03 14:00:01	0	0
158	XAG	0.012081270286109	2021-10-03 14:00:01	0	0
159	XAU	0.00015472854180441	2021-10-03 14:00:01	0	0
136	SVC	2.3816890158232	2021-10-03 14:00:01	0	0
137	SYP	342.34253259865	2021-10-03 14:00:01	0	0
163	XPF	28.164771105067	2021-10-03 14:00:01	0	0
164	YER	68.131652153333	2021-10-03 14:00:01	0	0
165	ZAR	4.0465460551031	2021-10-03 14:00:01	0	0
113	PAB	0.27219403663521	2021-10-03 14:00:01	0	0
114	PEN	1.1267240844954	2021-10-03 14:00:01	0	0
115	PGK	0.96242820032157	2021-10-03 14:00:01	0	0
116	PHP	13.814379752209	2021-10-03 14:00:01	0	0
117	PKR	46.487465344563	2021-10-03 14:00:01	0	0
118	PLN	1.0754713702891	2021-10-03 14:00:01	0	0
119	PYG	1880.1125719406	2021-10-03 14:00:01	0	0
151	UYU	11.677208321437	2021-10-03 14:00:01	0	0
152	UZS	2913.117446007	2021-10-03 14:00:01	0	0
153	VEF	58216124455.943	2021-10-03 14:00:01	0	0
1	AED	1	2021-10-03 14:00:01	1	1
11	BAM	0.45962899899321	2021-10-03 14:00:01	0	0
12	BBD	0.54958145812045	2021-10-03 14:00:01	0	0
13	BDT	23.316136003336	2021-10-03 14:00:01	0	0
14	BGN	0.45920684130252	2021-10-03 14:00:01	0	0
16	BIF	543.41890087794	2021-10-03 14:00:01	0	0
17	BMD	0.27225390883272	2021-10-03 14:00:01	0	0
18	BND	0.36964930388592	2021-10-03 14:00:01	0	0
19	BOB	1.8795016848741	2021-10-03 14:00:01	0	0
20	BRL	1.4609431350304	2021-10-03 14:00:01	0	0
21	BSD	0.27219403663521	2021-10-03 14:00:01	0	0
22	BTC	5.6636760308349E-6	2021-10-03 14:00:01	0	0
23	BTN	20.181565373865	2021-10-03 14:00:01	0	0
24	BWP	3.0774664058274	2021-10-03 14:00:01	0	0
25	BYN	0.68430986844082	2021-10-03 14:00:01	0	0
26	BYR	5336.1775844597	2021-10-03 14:00:01	0	0
27	BZD	0.54866975716776	2021-10-03 14:00:01	0	0
28	CAD	0.34439591535433	2021-10-03 14:00:01	0	0
29	CDF	545.05252317876	2021-10-03 14:00:01	0	0
30	CHF	0.25340214957625	2021-10-03 14:00:01	0	0
31	CLF	0.0079256701929434	2021-10-03 14:00:01	0	0
2	AFN	24.367816040677	2021-10-03 14:00:01	0	0
3	ALL	28.62761348012	2021-10-03 14:00:01	0	0
4	AMD	132.1304009418	2021-10-03 14:00:01	0	0
65	ILS	0.87635945107291	2021-10-03 14:00:01	0	1
68	IQD	397.35465237498	2021-10-03 14:00:01	0	1
66	IMP	0.1966980130883	2021-10-03 14:00:01	0	0
69	IRR	11486.394600749	2021-10-03 14:00:01	0	0
70	ISK	35.297830842024	2021-10-03 14:00:01	0	0
71	JEP	0.1966980130883	2021-10-03 14:00:01	0	0
72	JMD	39.834247695273	2021-10-03 14:00:01	0	0
132	SLL	2881.8082417954	2021-10-03 14:00:01	0	0
144	TRY	2.4124525248693	2021-10-03 14:00:01	0	0
74	JPY	30.241017996409	2021-10-03 14:00:01	0	0
75	KES	30.085097880477	2021-10-03 14:00:01	0	0
76	KGS	23.086674045426	2021-10-03 14:00:01	0	0
77	KHR	1114.8800550918	2021-10-03 14:00:01	0	0
32	CLP	218.69082231998	2021-10-03 14:00:01	0	0
33	CNY	1.7551407912334	2021-10-03 14:00:01	0	0
34	COP	1031.8425023104	2021-10-03 14:00:01	0	0
35	CRC	170.39592357208	2021-10-03 14:00:01	0	0
36	CUC	0.27225390883272	2021-10-03 14:00:01	0	0
37	CUP	7.2147298754283	2021-10-03 14:00:01	0	0
38	CVE	25.986747582572	2021-10-03 14:00:01	0	0
39	CZK	5.9451563627006	2021-10-03 14:00:01	0	0
40	DJF	48.385080599718	2021-10-03 14:00:01	0	0
41	DKK	1.7463757363106	2021-10-03 14:00:01	0	0
42	DOP	15.368843024959	2021-10-03 14:00:01	0	0
43	DZD	37.394188217527	2021-10-03 14:00:01	0	0
44	EGP	4.2799267070385	2021-10-03 14:00:01	0	0
45	ERN	4.0851582222606	2021-10-03 14:00:01	0	0
46	ETB	12.579188142393	2021-10-03 14:00:01	0	0
47	EUR	0.23479293141792	2021-10-03 14:00:01	0	0
48	FJD	0.5773156687654	2021-10-03 14:00:01	0	0
49	FKP	0.1966980130883	2021-10-03 14:00:01	0	0
52	GGP	0.1966980130883	2021-10-03 14:00:01	0	0
15	BHD	0.10264865210074	2021-10-03 14:00:01	0	1
67	INR	20.186280485514	2021-10-03 14:00:01	0	1
73	JOD	0.19303876525215	2021-10-03 14:00:01	0	1
166	ZMK	2450.613308486	2021-10-03 14:00:01	0	0
167	ZMW	4.5592600923394	2021-10-03 14:00:01	0	0
168	ZWL	87.665663552999	2021-10-03 14:00:01	0	0
125	SAR	1.0211630608734	2021-10-03 14:00:01	0	1
150	USD	0.27225390883272	2021-10-03 14:00:01	0	1
120	QAR	0.99128706910801	2021-10-03 14:00:01	0	1
112	OMR	0.10482823488309	2021-10-03 14:00:01	0	1
\.


--
-- Name: api_currency_values_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('api_currency_values_id_seq', 168, true);


--
-- Data for Name: app_homer_offer_popup; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY app_homer_offer_popup (ahop_id, ahop_name, ahop_target, ahop_url, ahop_language_code, ahop_status, ahop_brand_id, ahop_created_date, ahop_image, ahop_type, ahop_type_id) FROM stdin;
1	Teyaar app home pop up banner	1	http://ishelf.com/teyaar_final/	1	1	1	2019-01-23 13:20:10	923588.jpg	1	320,777
1	Teyaar app home pop up banner	1	http://ishelf.com/teyaar_final/	1	1	1	2019-01-23 13:20:10	923588.jpg	1	320,777
\.


--
-- Data for Name: app_user; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY app_user (id, user_id, password) FROM stdin;
1	bunyanik-app	b87c01a9f1fbc6a6d2960992eae27d1e
\.


--
-- Name: app_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('app_user_id_seq', 1, true);


--
-- Data for Name: architect_request; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY architect_request (request_id, project_id, architect_user_id, price, description, status, cancel_status, boq_status, design_status, boq_design_approval_status, boq_design_cancel_status, tender_upload_status, action_time, price_type) FROM stdin;
6	1	314	500	I'm interested	0	0	0	0	0	0	0	2020-07-06 15:18:48	0
5	7	328	999	I will submit the details and send them a check.	1	0	0	0	0	0	0	2020-07-03 15:45:43	0
4	5	314	500	I'm interested	0	1	0	0	0	0	0	2020-07-03 15:44:19	0
33	26	351	123	Mmmmmm has to come tomorrow tomorrow night and 	1	0	0	0	0	0	0	2020-07-13 12:54:50	1
27	13	330	98000	Aaa is not working on my work und this week aayi 	2	0	0	0	0	0	0	2020-07-10 08:22:57	0
23	4	314	500	I'm interested	0	0	0	0	0	0	0	2020-07-08 10:24:50	0
43	3	0	0		1	0	0	0	1	0	1	2020-07-14 07:30:44	0
31	21	349	100	Nxndjdjdjd sjsjsksjw has come to be a good one for me tomorrow night and tomorrow night for tomorrow night and tomorrow night for 	1	0	1	1	1	0	1	2020-07-13 09:32:48	1
28	9	328	58	Hi there I have 	0	0	0	0	0	0	0	2020-07-10 12:23:28	0
29	15	328	80	Hi there are 	0	0	0	0	0	0	0	2020-07-10 12:25:56	0
30	17	328	877	Hi I just 	0	0	0	0	0	0	0	2020-07-10 12:29:12	0
25	12	330	5000	I am not sure if you were going on a date 	2	1	0	0	0	0	0	2020-07-09 11:42:24	0
44	1	0	0		1	0	1	1	1	0	1	2020-07-14 08:09:56	0
26	13	328	86000	Dark is the first ever German language Netflix original series; it debuted on Netflix's streaming service on 1 December 2017. The second season was released on 21 June 2019,[8][9] while the third and final season was released on 27 June 2020.[10][11]\n\nDark has received critical acclaim throughout its three seasons, with praise for the performances, tone, visuals, and the ambition and complexity of its narrative.	1	0	1	1	1	0	1	2020-07-10 06:12:18	1
45	1	0	0		1	0	1	1	1	0	1	2020-07-14 08:43:29	0
24	12	328	9999	I I will be home tomorrow night for you and you have some rest 	1	0	1	1	1	0	1	2020-07-09 11:40:37	0
48	32	333	1000	this is a function of the year again when we all pledge to change the end of the year again when we	2	0	0	0	0	0	0	2020-07-14 13:46:54	1
49	29	0	0		1	0	1	1	1	0	1	2020-07-14 17:07:39	0
50	33	0	0		1	0	1	1	1	0	1	2020-07-14 17:49:22	0
46	31	333	50	This is a function of the year again when we all pledge to change the end of	1	0	1	1	1	0	1	2020-07-14 08:46:57	0
64	44	328	40	I am not going home because of a good time for review I just got a call from 	0	0	0	0	0	0	0	2020-07-16 12:16:29	0
40	30	349	40	40% commission need for the project dnndjdj ndndjdj ndnkjddj has a great night night at work tomorrow night for tomorrow night and 	2	1	0	0	0	0	0	2020-07-14 07:02:12	0
61	39	328	90000000000	I am going on the app 	2	1	0	0	0	0	0	2020-07-15 14:04:54	1
65	44	330	80000	Hi I am working out tomorrow morning and then I have sent again for you some days and then I 	0	0	0	0	0	0	0	2020-07-16 12:17:25	1
42	3	0	0		1	0	0	0	1	0	1	2020-07-14 07:26:35	0
35	3	314	5000	I'm interested	0	0	0	0	0	0	0	2020-07-13 13:24:21	1
41	30	351	400	400 dirhams need for this project tomorrow night and tomorrow night for tomorrow night and tomorrow night for hdhdhd I 	1	0	1	1	1	0	1	2020-07-14 07:04:01	1
34	27	328	900000	Hi there are we working today I have sent you a text and 	1	0	1	1	1	0	1	2020-07-13 13:20:49	1
37	12	314	5000	I'm interested	2	0	0	0	0	0	0	2020-07-13 14:49:46	1
38	18	314	2000	test	0	0	0	0	0	0	0	2020-07-13 14:52:26	1
39	14	333	99	Test	0	0	0	0	0	0	0	2020-07-13 14:59:30	0
32	26	349	50	Hshs has a new one and I have the 	2	1	0	0	0	0	0	2020-07-13 12:49:32	0
59	38	333	99	this is a function of the year again when we all pledge to change the end of the year again	1	1	1	1	1	0	1	2020-07-15 12:05:09	0
60	38	328	5880	I will submit it for the details 	2	0	0	0	0	0	0	2020-07-15 12:19:51	0
52	35	333	0.1	There are no meanings for the year again when we all pledge to change the end of the year again when we	1	0	1	1	1	0	1	2020-07-15 07:48:10	0
66	45	328	35	Huihiuhiuhihih	1	0	1	1	1	0	1	2020-07-16 17:42:07	0
47	32	349	369	Dhhdhd hdhdhd dhdhhd morning session 	1	0	1	1	1	0	1	2020-07-14 12:14:55	1
51	34	333	1000	this is a function of the year again when we all pledge to change the end of the year again when we all pledge to change	2	1	0	0	0	0	0	2020-07-15 07:42:04	1
3	8	328	588	Hi I am working out today and will have a meeting with the seller tomorrow morning I have a time for review.	0	1	0	0	0	0	0	2020-07-03 15:43:51	0
53	36	333	10	this is a function of the year again when we all	1	0	1	1	1	0	1	2020-07-15 07:59:42	1
55	37	328	50	Hi there are you working today or are 	2	1	0	0	0	0	0	2020-07-15 09:05:45	0
56	37	330	45	I have uploaded some 	1	0	0	0	0	0	0	2020-07-15 09:06:54	0
62	39	333	10	this is a function of the year again when we	1	0	1	1	1	0	1	2020-07-15 16:02:11	0
54	34	328	40	I have a lot going to ooooo this app is the 	1	1	1	1	1	0	1	2020-07-15 08:13:31	0
57	35	328	58	Hi am working 	2	0	0	0	0	0	0	2020-07-15 09:30:30	0
58	37	333	10	this is a function of the year again when we all pledge to change the end of the year	2	0	0	0	0	0	0	2020-07-15 11:48:55	1
67	47	328	48	Hi there are we working today or tomorrow 	1	0	1	1	1	0	1	2020-07-17 15:57:42	0
63	41	328	18	I am working uuiii	0	0	0	0	0	0	0	2020-07-16 04:49:57	0
70	52	333	10000	this is a function of the year again when we all pledge to change	0	0	0	0	0	0	0	2020-07-18 08:14:08	1
71	60	333	50	this is a function of the year again when we all pledge to change the	0	0	0	0	0	0	0	2020-07-18 16:09:06	0
72	62	0	0		1	0	1	1	1	0	1	2020-07-23 05:16:51	0
75	65	333	100	this is a function of the year	1	0	0	0	0	0	0	2020-07-23 07:29:48	0
74	64	333	40	this is a function of the year again when we all	1	0	1	1	1	0	1	2020-07-23 06:58:22	1
73	64	328	49	Hi there are I just 	2	1	0	0	0	0	0	2020-07-23 06:37:38	0
76	66	328	65	Faisal requests descriptition here wwwwwwqqwwww app has not a very happy day for you but it would have a better chance 	1	1	1	1	1	0	1	2020-07-23 07:29:57	0
78	67	0	0		1	0	1	1	1	0	1	2020-07-23 09:02:32	0
79	68	0	0		1	0	1	1	1	0	1	2020-07-23 10:09:53	0
80	69	0	0		1	0	1	1	1	0	1	2020-07-23 10:24:57	0
81	71	328	47	Aaa is not working on 	1	0	1	1	1	0	1	2020-07-23 12:25:22	0
82	72	333	1000	this is a function of the year again when we all pledge to change the ends of the year	1	0	1	1	1	0	1	2020-07-23 12:49:22	1
77	66	330	60000	Karl request description here ers app app app morning I have uploaded my photo of a few pictures and then I’m not working 	2	1	0	0	0	0	0	2020-07-23 07:30:59	1
83	74	333	35	this is a function of the year again when we all pledge to change	1	0	1	1	1	0	1	2020-07-23 15:48:46	0
84	76	333	25	this is a function	1	0	1	1	1	0	1	2020-07-23 17:41:43	0
\.


--
-- Data for Name: architect_request_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY architect_request_images (request_image_id, request_id, image_path, created_at) FROM stdin;
15	22	670ee1e540044a029a2c20c58150a459.jpg	2020-07-08 15:40:40
17	23	f72fae9b475f24a917b7fdd74422c561.jpg	2020-07-08 15:53:09
18	23	36246bad0757e9e18e9e63e4e7fbf52e.jpg	2020-07-08 15:53:09
19	23	515871177fd0542c70f0acb7a279fbf0.jpg	2020-07-08 15:54:50
20	23	5850fa4209057d558b523ede06b6732b.jpg	2020-07-08 15:54:50
21	26	7b02cda555f603e378ee9252943d659d.jpg	2020-07-10 11:42:18
22	27	ba6d528fc791d69d877203f42274ce29.jpg	2020-07-10 13:52:57
23	31	ddef449d73e4805c5f278117b2681e98.jpg	2020-07-13 15:02:48
24	31	0fe59c60dee76bfa7286decc7d9eaa8e.jpg	2020-07-13 15:02:48
25	32	3390e7a1a39e18abca3c81e966229bf9.jpg	2020-07-13 18:19:32
26	33	5228a15e586d4de5f134a7c9b8f160ee.jpg	2020-07-13 18:24:50
27	33	0db67fb3c2b07d6415a0e5980d39ac07.jpg	2020-07-13 18:24:50
28	34	b15ee2844a730d37711a1f030b687983.jpg	2020-07-13 18:50:49
29	38	a27c3f76dcdab07c50b4616b907f2d34.png	2020-07-13 20:22:26
30	38	0da06da5d263aabfb8f14aee8fb0739c.jpeg	2020-07-13 20:22:26
31	39	d8788302f40be7b11a547506850ec262.png	2020-07-13 20:29:30
32	40	e353060657748153c229da2687f0910f.jpg	2020-07-14 12:32:12
33	40	b64a92e1b43dda2027aa92046d5910c1.jpg	2020-07-14 12:32:12
34	41	03d811bfbfe22fadb6e44cbe8b37dc84.jpg	2020-07-14 12:34:01
35	41	8c0dd1ac56b758389c704f7bd196d67b.jpg	2020-07-14 12:34:01
36	46	72cbf7dd3eb91150b946cfeb04378af8.jpeg	2020-07-14 14:16:57
37	46	484a79fc0bafdafefb1535ae8d5b81f6.jpeg	2020-07-14 14:16:57
38	47	b616ea831cbdd5bb31ab3d9f8f09c8b1.jpg	2020-07-14 17:44:55
39	47	022781a2d8148190afd36c5be4117bee.jpg	2020-07-14 17:44:55
40	48	3a5e021d38fd35ca41b2f9c77bc00a92.jpg	2020-07-14 19:16:54
41	48	c97d3886f0ae647b1b698a3b7cfa3395.jpg	2020-07-14 19:16:54
42	51	3d9bb76822528e1002ea8813bac5a80b.jpeg	2020-07-15 13:12:04
43	51	f8f4f5e6a7ff69c2fba7b1a5ec1a902a.jpeg	2020-07-15 13:12:04
44	52	7997574ac8fd57fe32b2c5a4f8a6218b.png	2020-07-15 13:18:10
45	53	408952b0e4433161a14104965bc6546d.png	2020-07-15 13:29:42
46	54	f459853843de658cf11b164c4b76e0ca.jpg	2020-07-15 13:43:31
47	55	258938c4f84595d95c7d8e820f048676.jpg	2020-07-15 14:35:45
48	56	9ae27213e536870b5d3f6ab0cd38be8a.jpg	2020-07-15 14:36:54
49	58	1e824394f2b81f9c98d1ae24aa51bb96.png	2020-07-15 17:18:55
50	58	ac2148d52bced525b8404fc14630898c.jpg	2020-07-15 17:18:55
51	59	20c72ebd4e4448d3d55c121dfe4a7886.png	2020-07-15 17:35:09
52	59	39addb07bef9b370ac10d9f745e85271.jpg	2020-07-15 17:35:09
53	60	066b67f77ba4d14e00a9fe0fc8c6bfad.jpg	2020-07-15 17:49:51
54	62	b152bd8a25e837b935f3c248f1ed8742.png	2020-07-15 21:32:11
55	68	c78ac1f41e016ffb9cb7015e2c632822.jpeg	2020-07-18 11:54:47
56	68	f1f195aa1a3c91abb106c222b58e1b4f.png	2020-07-18 11:54:47
57	69	5078414c32f4f2f4fabed210859d0d2c.jpeg	2020-07-18 12:40:00
58	69	284a3413fa79ea8e6a6511c7a2ba87d2.jpeg	2020-07-18 12:40:00
59	70	b7c288689715c9fe31d258742abd6a49.jpeg	2020-07-18 13:44:08
60	70	370d4af41223137ec9d42c8730064d3e.jpeg	2020-07-18 13:44:08
61	71	987a1ed01351cbb61cbf80d1f70ce847.jpeg	2020-07-18 21:39:06
62	74	b771c199922b533029f16398b8f3c326.jpeg	2020-07-23 06:58:22
63	74	317cfd00641da1b1f342bf03fd476510.jpeg	2020-07-23 06:58:22
64	74	cd067d4367f16e28e43aba450b1fcdb2.jpeg	2020-07-23 06:58:22
65	75	aaa8f908cbdabdaca5f8a41f0f1fdbe5.jpeg	2020-07-23 07:29:48
66	76	827b98c50aff47c7e3228934ddeadab2.jpg	2020-07-23 07:29:57
67	77	4ca6c61f0486774940b7fd79748655f1.jpg	2020-07-23 07:30:59
68	82	78242fe4c1e3752678bdc01f145d90b8.png	2020-07-23 12:49:22
69	83	222bbeba0078dd907d6c578f84b65fbb.jpeg	2020-07-23 15:48:46
70	83	05838e7583cbf41789ca7a4ae5da9fbd.jpeg	2020-07-23 15:48:46
71	84	6d80d799368ab1053bd4b38389b78161.jpeg	2020-07-23 17:41:43
72	84	7a9e56c4a28e4a31f88e92a3195c6efa.jpeg	2020-07-23 17:41:43
15	22	670ee1e540044a029a2c20c58150a459.jpg	2020-07-08 15:40:40
17	23	f72fae9b475f24a917b7fdd74422c561.jpg	2020-07-08 15:53:09
18	23	36246bad0757e9e18e9e63e4e7fbf52e.jpg	2020-07-08 15:53:09
19	23	515871177fd0542c70f0acb7a279fbf0.jpg	2020-07-08 15:54:50
20	23	5850fa4209057d558b523ede06b6732b.jpg	2020-07-08 15:54:50
21	26	7b02cda555f603e378ee9252943d659d.jpg	2020-07-10 11:42:18
22	27	ba6d528fc791d69d877203f42274ce29.jpg	2020-07-10 13:52:57
23	31	ddef449d73e4805c5f278117b2681e98.jpg	2020-07-13 15:02:48
24	31	0fe59c60dee76bfa7286decc7d9eaa8e.jpg	2020-07-13 15:02:48
25	32	3390e7a1a39e18abca3c81e966229bf9.jpg	2020-07-13 18:19:32
26	33	5228a15e586d4de5f134a7c9b8f160ee.jpg	2020-07-13 18:24:50
27	33	0db67fb3c2b07d6415a0e5980d39ac07.jpg	2020-07-13 18:24:50
28	34	b15ee2844a730d37711a1f030b687983.jpg	2020-07-13 18:50:49
29	38	a27c3f76dcdab07c50b4616b907f2d34.png	2020-07-13 20:22:26
30	38	0da06da5d263aabfb8f14aee8fb0739c.jpeg	2020-07-13 20:22:26
31	39	d8788302f40be7b11a547506850ec262.png	2020-07-13 20:29:30
32	40	e353060657748153c229da2687f0910f.jpg	2020-07-14 12:32:12
33	40	b64a92e1b43dda2027aa92046d5910c1.jpg	2020-07-14 12:32:12
34	41	03d811bfbfe22fadb6e44cbe8b37dc84.jpg	2020-07-14 12:34:01
35	41	8c0dd1ac56b758389c704f7bd196d67b.jpg	2020-07-14 12:34:01
36	46	72cbf7dd3eb91150b946cfeb04378af8.jpeg	2020-07-14 14:16:57
37	46	484a79fc0bafdafefb1535ae8d5b81f6.jpeg	2020-07-14 14:16:57
38	47	b616ea831cbdd5bb31ab3d9f8f09c8b1.jpg	2020-07-14 17:44:55
39	47	022781a2d8148190afd36c5be4117bee.jpg	2020-07-14 17:44:55
40	48	3a5e021d38fd35ca41b2f9c77bc00a92.jpg	2020-07-14 19:16:54
41	48	c97d3886f0ae647b1b698a3b7cfa3395.jpg	2020-07-14 19:16:54
42	51	3d9bb76822528e1002ea8813bac5a80b.jpeg	2020-07-15 13:12:04
43	51	f8f4f5e6a7ff69c2fba7b1a5ec1a902a.jpeg	2020-07-15 13:12:04
44	52	7997574ac8fd57fe32b2c5a4f8a6218b.png	2020-07-15 13:18:10
45	53	408952b0e4433161a14104965bc6546d.png	2020-07-15 13:29:42
46	54	f459853843de658cf11b164c4b76e0ca.jpg	2020-07-15 13:43:31
47	55	258938c4f84595d95c7d8e820f048676.jpg	2020-07-15 14:35:45
48	56	9ae27213e536870b5d3f6ab0cd38be8a.jpg	2020-07-15 14:36:54
49	58	1e824394f2b81f9c98d1ae24aa51bb96.png	2020-07-15 17:18:55
50	58	ac2148d52bced525b8404fc14630898c.jpg	2020-07-15 17:18:55
51	59	20c72ebd4e4448d3d55c121dfe4a7886.png	2020-07-15 17:35:09
52	59	39addb07bef9b370ac10d9f745e85271.jpg	2020-07-15 17:35:09
53	60	066b67f77ba4d14e00a9fe0fc8c6bfad.jpg	2020-07-15 17:49:51
54	62	b152bd8a25e837b935f3c248f1ed8742.png	2020-07-15 21:32:11
55	68	c78ac1f41e016ffb9cb7015e2c632822.jpeg	2020-07-18 11:54:47
56	68	f1f195aa1a3c91abb106c222b58e1b4f.png	2020-07-18 11:54:47
57	69	5078414c32f4f2f4fabed210859d0d2c.jpeg	2020-07-18 12:40:00
58	69	284a3413fa79ea8e6a6511c7a2ba87d2.jpeg	2020-07-18 12:40:00
59	70	b7c288689715c9fe31d258742abd6a49.jpeg	2020-07-18 13:44:08
60	70	370d4af41223137ec9d42c8730064d3e.jpeg	2020-07-18 13:44:08
61	71	987a1ed01351cbb61cbf80d1f70ce847.jpeg	2020-07-18 21:39:06
62	74	b771c199922b533029f16398b8f3c326.jpeg	2020-07-23 06:58:22
63	74	317cfd00641da1b1f342bf03fd476510.jpeg	2020-07-23 06:58:22
64	74	cd067d4367f16e28e43aba450b1fcdb2.jpeg	2020-07-23 06:58:22
65	75	aaa8f908cbdabdaca5f8a41f0f1fdbe5.jpeg	2020-07-23 07:29:48
66	76	827b98c50aff47c7e3228934ddeadab2.jpg	2020-07-23 07:29:57
67	77	4ca6c61f0486774940b7fd79748655f1.jpg	2020-07-23 07:30:59
68	82	78242fe4c1e3752678bdc01f145d90b8.png	2020-07-23 12:49:22
69	83	222bbeba0078dd907d6c578f84b65fbb.jpeg	2020-07-23 15:48:46
70	83	05838e7583cbf41789ca7a4ae5da9fbd.jpeg	2020-07-23 15:48:46
71	84	6d80d799368ab1053bd4b38389b78161.jpeg	2020-07-23 17:41:43
72	84	7a9e56c4a28e4a31f88e92a3195c6efa.jpeg	2020-07-23 17:41:43
\.


--
-- Name: architect_request_images_request_image_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('architect_request_images_request_image_id_seq', 72, true);


--
-- Name: architect_request_request_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('architect_request_request_id_seq', 84, true);


--
-- Data for Name: article_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY article_type (article_type_id, article_type_language_code, article_type_status, article_type_desc, article_type_uid) FROM stdin;
1	1	1	About us	ABOUT_US
36	1	1	Order information	ORDER_INFORMATION
37	1	1	Shipping & returns	SHIPPING_RETURNS
35	1	1	Help & Support	HELP_SUPPORT
41	1	1	Terms And Condition	TERMS_AND_CONDITION
42	1	1	Refund Policy	REFUND_POLICY
43	1	1	Cancellation Policy	CANCELLATION_POLICY
44	1	1	Delivery Policy	DELIVERY_POLICY
45	1	1	FAQ	FAQ
46	1	1	Payment Confirmation	PAYMENT_CONFIRM
47	1	1	Privacy Policy	PRIVACY_POLICY
48	1	1	Terms Of Use	TERMS_OF_USE
49	1	1	Terms Of Sale	TERMS_OF_SALE
50	1	1	Warranty Policy	WARRANTY_POLICY
51	1	1	Return Policy	RETURN_POLICY
52	1	1	User Agreement	USER_AGREEMENT
\.


--
-- Name: article_type_article_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('article_type_article_type_id_seq', 52, true);


--
-- Data for Name: articles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY articles (articles_type_id, articles_language_code, articles_desc, articles_status, articles_created_date, articles_updated_date, articles_id, meta_title, meta_keyword, meta_description) FROM stdin;
1	1	<h2>Oak Street Real Estate</h2>\n\n<p>Oak Street is a licensed real estate brokerage providing property services in Dubai, UAE. Oak Street’s founding partners originate from the UK and have been operating in the UAE since 2010 with an extensive background in sales, leasing and surveying.</p>\n\n<p>Oak Street specialises in residential freehold communities throughout Dubai with a strong emphasis on operating to the highest professional and ethical standards. With a key focus on client satisfaction and transactional transparency, Oak Street prides itself on a vast network of repeat clients.</p>	1	2021-11-03 08:27:32	2021-11-04 04:49:43	1			
1	2	<h2>Oak Street Real Estate</h2>\n\n<p>Oak Street is a licensed real estate brokerage providing property services in Dubai, UAE. Oak Street’s founding partners originate from the UK and have been operating in the UAE since 2010 with an extensive background in sales, leasing and surveying.</p>\n\n<p>Oak Street specialises in residential freehold communities throughout Dubai with a strong emphasis on operating to the highest professional and ethical standards. With a key focus on client satisfaction and transactional transparency, Oak Street prides itself on a vast network of repeat clients.</p>	1	2021-11-03 08:27:32	2021-11-04 04:49:43	1			
37	1	<p>sfasfafafa</p>	1	2022-01-07 05:08:59	\N	\N	\N	\N	\N
\.


--
-- Data for Name: articles_social; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY articles_social (articles_type_id, articles_language_code, articles_desc, articles_status, articles_created_date, articles_updated_date, articles_id) FROM stdin;
28	1	<p><strong>About Teyaar.com</strong></p>\n\n<p>Welcome to Teyaar.com Ã¢â‚¬â€œ the Middle EastÃ¢â‚¬â„¢s online marketplace. </p>\n\n<p>We connect people and products Ã¢â‚¬â€œ opening up a world of possibility. From bracelets and backpacks to tablets and toy cars Ã¢â‚¬â€œ we give you access to everything you need and want. Our range is unparalleled, and our prices unbeatable. </p>\n\n<p>Driven by smart technology, everything we do is designed to put the power directly in your hands Ã¢â‚¬â€œ giving you the freedom to shop however, whenever and wherever you like. </p>\n\n<p>WeÃ¢â‚¬â„¢re trusted by millions, because we donÃ¢â‚¬â„¢t just deliver to your doorstep, we were born here. With Teyaar.com youÃ¢â‚¬â„¢ll always be getting a good deal Ã¢â‚¬â€œ with exceptional service that makes your shopping experience as easy and seamless as possible. </p>\n\n<p>This is Teyaar.com Ã¢â‚¬â€œ the power is in your hands. </p>\n\n	1	2018-12-22 05:53:52	2018-12-22 06:08:14	2
28	2	<p><strong>About Teyaar.com</strong></p>\n\n<p>Welcome to Teyaar.com Ã¢â‚¬â€œ the Middle EastÃ¢â‚¬â„¢s online marketplace. </p>\n\n<p>We connect people and products Ã¢â‚¬â€œ opening up a world of possibility. From bracelets and backpacks to tablets and toy cars Ã¢â‚¬â€œ we give you access to everything you need and want. Our range is unparalleled, and our prices unbeatable. </p>\n\n<p>Driven by smart technology, everything we do is designed to put the power directly in your hands Ã¢â‚¬â€œ giving you the freedom to shop however, whenever and wherever you like. </p>\n\n<p>WeÃ¢â‚¬â„¢re trusted by millions, because we donÃ¢â‚¬â„¢t just deliver to your doorstep, we were born here. With Teyaar.com youÃ¢â‚¬â„¢ll always be getting a good deal Ã¢â‚¬â€œ with exceptional service that makes your shopping experience as easy and seamless as possible. </p>\n\n<p>This is Teyaar.com Ã¢â‚¬â€œ the power is in your hands. </p>\n\n	1	2018-12-22 05:53:52	2018-12-22 06:08:14	2
29	1	<p><strong>About Teyaar.com</strong></p>\n\n<p>Welcome to Teyaar.com Ã¢â‚¬â€œ the Middle EastÃ¢â‚¬â„¢s online marketplace. </p>\n\n<p>We connect people and products Ã¢â‚¬â€œ opening up a world of possibility. From bracelets and backpacks to tablets and toy cars Ã¢â‚¬â€œ we give you access to everything you need and want. Our range is unparalleled, and our prices unbeatable. </p>\n\n<p>Driven by smart technology, everything we do is designed to put the power directly in your hands Ã¢â‚¬â€œ giving you the freedom to shop however, whenever and wherever you like. </p>\n\n<p>WeÃ¢â‚¬â„¢re trusted by millions, because we donÃ¢â‚¬â„¢t just deliver to your doorstep, we were born here. With Teyaar.com youÃ¢â‚¬â„¢ll always be getting a good deal Ã¢â‚¬â€œ with exceptional service that makes your shopping experience as easy and seamless as possible. </p>\n\n<p>This is Teyaar.com Ã¢â‚¬â€œ the power is in your hands. </p>\n\n	1	2018-12-22 05:54:07	\N	3
29	2	<p><strong>About Teyaar.com</strong></p>\n\n<p>Welcome to Teyaar.com Ã¢â‚¬â€œ the Middle EastÃ¢â‚¬â„¢s online marketplace. </p>\n\n<p>We connect people and products Ã¢â‚¬â€œ opening up a world of possibility. From bracelets and backpacks to tablets and toy cars Ã¢â‚¬â€œ we give you access to everything you need and want. Our range is unparalleled, and our prices unbeatable. </p>\n\n<p>Driven by smart technology, everything we do is designed to put the power directly in your hands Ã¢â‚¬â€œ giving you the freedom to shop however, whenever and wherever you like. </p>\n\n<p>WeÃ¢â‚¬â„¢re trusted by millions, because we donÃ¢â‚¬â„¢t just deliver to your doorstep, we were born here. With Teyaar.com youÃ¢â‚¬â„¢ll always be getting a good deal Ã¢â‚¬â€œ with exceptional service that makes your shopping experience as easy and seamless as possible. </p>\n\n<p>This is Teyaar.com Ã¢â‚¬â€œ the power is in your hands. </p>\n\n	1	2018-12-22 05:54:07	\N	3
27	1	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:05:41	2018-12-22 06:08:24	4
27	2	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:05:41	2018-12-22 06:08:24	4
25	1	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:08:00	\N	5
25	2	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:08:00	\N	5
31	1	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:08:59	\N	6
31	2	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:08:59	\N	6
32	1	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:09:22	\N	7
32	2	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:09:22	\N	7
30	1	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:09:45	\N	8
30	2	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:09:45	\N	8
26	1	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:10:02	\N	9
26	2	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:10:02	\N	9
33	1	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:10:28	\N	10
33	2	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:10:28	\N	10
28	1	<p><strong>About Teyaar.com</strong></p>\n\n<p>Welcome to Teyaar.com Ã¢â‚¬â€œ the Middle EastÃ¢â‚¬â„¢s online marketplace. </p>\n\n<p>We connect people and products Ã¢â‚¬â€œ opening up a world of possibility. From bracelets and backpacks to tablets and toy cars Ã¢â‚¬â€œ we give you access to everything you need and want. Our range is unparalleled, and our prices unbeatable. </p>\n\n<p>Driven by smart technology, everything we do is designed to put the power directly in your hands Ã¢â‚¬â€œ giving you the freedom to shop however, whenever and wherever you like. </p>\n\n<p>WeÃ¢â‚¬â„¢re trusted by millions, because we donÃ¢â‚¬â„¢t just deliver to your doorstep, we were born here. With Teyaar.com youÃ¢â‚¬â„¢ll always be getting a good deal Ã¢â‚¬â€œ with exceptional service that makes your shopping experience as easy and seamless as possible. </p>\n\n<p>This is Teyaar.com Ã¢â‚¬â€œ the power is in your hands. </p>\n\n	1	2018-12-22 05:53:52	2018-12-22 06:08:14	2
32	2	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:09:22	\N	7
28	2	<p><strong>About Teyaar.com</strong></p>\n\n<p>Welcome to Teyaar.com Ã¢â‚¬â€œ the Middle EastÃ¢â‚¬â„¢s online marketplace. </p>\n\n<p>We connect people and products Ã¢â‚¬â€œ opening up a world of possibility. From bracelets and backpacks to tablets and toy cars Ã¢â‚¬â€œ we give you access to everything you need and want. Our range is unparalleled, and our prices unbeatable. </p>\n\n<p>Driven by smart technology, everything we do is designed to put the power directly in your hands Ã¢â‚¬â€œ giving you the freedom to shop however, whenever and wherever you like. </p>\n\n<p>WeÃ¢â‚¬â„¢re trusted by millions, because we donÃ¢â‚¬â„¢t just deliver to your doorstep, we were born here. With Teyaar.com youÃ¢â‚¬â„¢ll always be getting a good deal Ã¢â‚¬â€œ with exceptional service that makes your shopping experience as easy and seamless as possible. </p>\n\n<p>This is Teyaar.com Ã¢â‚¬â€œ the power is in your hands. </p>\n\n	1	2018-12-22 05:53:52	2018-12-22 06:08:14	2
29	1	<p><strong>About Teyaar.com</strong></p>\n\n<p>Welcome to Teyaar.com Ã¢â‚¬â€œ the Middle EastÃ¢â‚¬â„¢s online marketplace. </p>\n\n<p>We connect people and products Ã¢â‚¬â€œ opening up a world of possibility. From bracelets and backpacks to tablets and toy cars Ã¢â‚¬â€œ we give you access to everything you need and want. Our range is unparalleled, and our prices unbeatable. </p>\n\n<p>Driven by smart technology, everything we do is designed to put the power directly in your hands Ã¢â‚¬â€œ giving you the freedom to shop however, whenever and wherever you like. </p>\n\n<p>WeÃ¢â‚¬â„¢re trusted by millions, because we donÃ¢â‚¬â„¢t just deliver to your doorstep, we were born here. With Teyaar.com youÃ¢â‚¬â„¢ll always be getting a good deal Ã¢â‚¬â€œ with exceptional service that makes your shopping experience as easy and seamless as possible. </p>\n\n<p>This is Teyaar.com Ã¢â‚¬â€œ the power is in your hands. </p>\n\n	1	2018-12-22 05:54:07	\N	3
29	2	<p><strong>About Teyaar.com</strong></p>\n\n<p>Welcome to Teyaar.com Ã¢â‚¬â€œ the Middle EastÃ¢â‚¬â„¢s online marketplace. </p>\n\n<p>We connect people and products Ã¢â‚¬â€œ opening up a world of possibility. From bracelets and backpacks to tablets and toy cars Ã¢â‚¬â€œ we give you access to everything you need and want. Our range is unparalleled, and our prices unbeatable. </p>\n\n<p>Driven by smart technology, everything we do is designed to put the power directly in your hands Ã¢â‚¬â€œ giving you the freedom to shop however, whenever and wherever you like. </p>\n\n<p>WeÃ¢â‚¬â„¢re trusted by millions, because we donÃ¢â‚¬â„¢t just deliver to your doorstep, we were born here. With Teyaar.com youÃ¢â‚¬â„¢ll always be getting a good deal Ã¢â‚¬â€œ with exceptional service that makes your shopping experience as easy and seamless as possible. </p>\n\n<p>This is Teyaar.com Ã¢â‚¬â€œ the power is in your hands. </p>\n\n	1	2018-12-22 05:54:07	\N	3
27	1	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:05:41	2018-12-22 06:08:24	4
27	2	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:05:41	2018-12-22 06:08:24	4
25	1	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:08:00	\N	5
25	2	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:08:00	\N	5
31	1	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:08:59	\N	6
31	2	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:08:59	\N	6
32	1	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:09:22	\N	7
30	1	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:09:45	\N	8
30	2	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:09:45	\N	8
26	1	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:10:02	\N	9
26	2	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:10:02	\N	9
33	1	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:10:28	\N	10
33	2	<p><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry&#39;s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>\n\n	1	2018-12-22 06:10:28	\N	10
\.


--
-- Data for Name: articles_type_social; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY articles_type_social (article_type_id, article_type_language_code, article_type_status, article_type_desc) FROM stdin;
25	1	1	about us
26	1	1	leasing
27	1	1	submit route
28	1	1	how does it work?
29	1	1	agent listings
30	1	1	view All
31	1	1	terms & Conditions
32	1	1	RSS syndication
33	1	1	Sitemap
34	1	1	Contact us
\.


--
-- Data for Name: attribute; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY attribute (attribute_id, attribute_name, attribute_status, attribute_created_date, attribute_name_arabic, attribute_type, is_deleted) FROM stdin;
94	Sleeve	1	2020-03-17 07:40:40	Sleeve	2	1
92	Weight	1	2020-01-21 09:53:20	Weight	2	0
93	Sleeve	1	2020-01-23 06:11:15	sleeve	2	1
87	Shoe Size	1	2019-09-18 14:03:39	Shoe Size	2	1
89	Dress Size	1	2019-09-24 08:20:37	Dress Size	3	1
95	Length	1	2020-07-07 05:05:20	Length	2	0
96	Blue	1	2020-08-18 12:17:10	Blue	3	0
97	Green	1	2020-08-18 12:17:32	Green	3	0
98	Size	1	2020-08-19 05:39:30	Size	2	0
99	Memory	1	2020-08-19 08:35:24	Memory	2	0
91	Color	1	2019-12-23 15:17:35	color	3	0
\.


--
-- Name: attribute_attribute_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('attribute_attribute_id_seq', 99, true);


--
-- Data for Name: attribute_category_map; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY attribute_category_map (attribute_category_map_id, attribute_id, category_id) FROM stdin;
24	91	4
\.


--
-- Name: attribute_category_map_attribute_category_map_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('attribute_category_map_attribute_category_map_id_seq', 24, true);


--
-- Name: attribute_category_map_attribute_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('attribute_category_map_attribute_id_seq', 1, false);


--
-- Name: attribute_category_map_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('attribute_category_map_category_id_seq', 1, false);


--
-- Data for Name: attribute_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY attribute_type (attribute_type_id, attribute_type_name, attribute_type_uid, attribute_type_status) FROM stdin;
3	Button	radio	1
1	Switch	bool	0
2	Dropdown	dropdown	1
6	Color Box	color_box	0
4	Image Selection	radio_image	1
5	Button Group	radio_button_group	0
\.


--
-- Name: attribute_type_attribute_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('attribute_type_attribute_type_id_seq', 6, true);


--
-- Data for Name: attribute_values; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY attribute_values (attribute_values_id, attribute_id, attribute_values, attribute_values_arabic, attribute_value_in, attribute_value_color, attribute_value_label, attribute_value_label_arabic, attribute_value_image, is_deleted, attribute_value_sort_order) FROM stdin;
814	93	Full Sleeve	Full Sleeve	1		\N	\N	\N	1	1
815	93	Half sleeve	Half sleeve	1		\N	\N	\N	1	1
808	87	11	11	1		\N	\N	\N	1	1
809	87	10	10	1		\N	\N	\N	1	2
810	87	9	9	1		\N	\N	\N	1	3
796	87	8	8	1		Large	Large	\N	1	4
797	87	7	7	1		\N	\N	\N	1	5
798	87	6	6	1		\N	\N	\N	1	6
799	87	5	5	1		\N	\N	\N	1	7
800	87	4	4	1	1			\N	1	8
807	89	S	S	1		\N	\N	\N	1	1
806	89	M	M	1		\N	\N	\N	1	1
803	89	L	L	1		\N	\N	\N	1	1
802	89	XL	XL	1		\N	\N	\N	1	1
801	89	XXL	XXL	1		\N	\N	\N	1	1
817	92	2000	2000	1	1			\N	0	0
818	92	3000	3000	1	1			\N	0	0
819	95	10 ft	10 ft	1	1			\N	0	0
820	95	20 ft	20 ft	1	1			\N	0	2
812	91	Pure White	Pure White	2	#fafafa			830390.jpg	0	1
821	98	32	32	1	1			\N	0	0
822	98	40	40	1	1			\N	0	0
823	98	55	55	1	1			\N	0	0
824	99	4GB/ 64GB	4 GB	1	1			\N	0	0
825	99	6GB/ 128GB	6GB/ 128GB	1	1			\N	0	0
816	91	Red	Red	2	#ff0000			244835.png	0	0
813	91	Blue	Ã˜Â£Ã˜Â²Ã˜Â±Ã™â€š	2	#1e00ff			563343.jpg	0	3
\.


--
-- Name: attribute_values_attribute_values_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('attribute_values_attribute_values_id_seq', 825, true);


--
-- Data for Name: bank_master; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY bank_master (bank_id, bank_name, bank_name_arabic) FROM stdin;
1	Emirates NBD	Emirates NBD
2	National Bank of Abu Dhabi	National Bank of Abu Dhabi
4	First Gulf Bank	First Gulf Bank
5	Dubai Islamic Bank	Dubai Islamic Bank
6	Mashreq Bank	Mashreq Bank
7	Abu Dhabi Islamic Bank	Abu Dhabi Islamic Bank
8	Union National Bank	Union National Bank
9	Commercial Bank of Dubai	Commercial Bank of Dubai
10	RAK Bank	RAK Bank
3	Abu Dhabi Commercial Bank	Abu Dhabi Commercial Bank
1	Emirates NBD	Emirates NBD
2	National Bank of Abu Dhabi	National Bank of Abu Dhabi
4	First Gulf Bank	First Gulf Bank
5	Dubai Islamic Bank	Dubai Islamic Bank
6	Mashreq Bank	Mashreq Bank
7	Abu Dhabi Islamic Bank	Abu Dhabi Islamic Bank
8	Union National Bank	Union National Bank
9	Commercial Bank of Dubai	Commercial Bank of Dubai
10	RAK Bank	RAK Bank
3	Abu Dhabi Commercial Bank	Abu Dhabi Commercial Bank
\.


--
-- Name: bank_master_bank_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('bank_master_bank_id_seq', 13, true);


--
-- Data for Name: bank_offers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY bank_offers (offer_id, bank_id, offer_title, offer_description, offer_image, offer_status, created_at, updated_at) FROM stdin;
2	13	ADCB launches Travel Credit Card	is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popular	929374.jpg	0	\N	\N
1	12	Smart Banking App	Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled	863193.jpg	0	\N	\N
2	13	ADCB launches Travel Credit Card	is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popular	929374.jpg	0	\N	\N
1	12	Smart Banking App	Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled	863193.jpg	0	\N	\N
\.


--
-- Name: bank_offers_offer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('bank_offers_offer_id_seq', 2, true);


--
-- Data for Name: banner_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY banner_images (bi_id, bi_name, bi_target, bi_url, bi_language_code, bi_status, bi_created_date, bi_image) FROM stdin;
4	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:40	261608.jpg
6	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:57	447803.jpg
7	banner1	1	http://yahoo.com	2	1	2018-08-28 19:35:06	453338.jpg
4	Banner4	1	https://yahoo.com/	1	1	2018-09-01 13:16:29	236757.jpg
6	Banner6	1	https://www.google.com/	1	1	2018-09-01 13:17:26	029233.jpg
7	Banner7	1	https://www.google.com/	1	1	2018-09-12 11:57:08	415236.jpg
8	BannerDragon	1	https://www.dragonmart.ae/en/	1	1	2019-01-17 10:20:06	904974.png
8	arabic	1	https://www.dragonmart.ae/en/	2	1	2019-01-17 10:20:06	904974.png
8	arabic	1	https://www.dragonmart.ae/en/	2	1	2019-01-17 10:20:06	904974.png
4	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:40	261608.jpg
6	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:57	447803.jpg
7	banner1	1	http://yahoo.com	2	1	2018-08-28 19:35:06	453338.jpg
4	Banner4	1	https://yahoo.com/	1	1	2018-09-01 13:16:29	236757.jpg
6	Banner6	1	https://www.google.com/	1	1	2018-09-01 13:17:26	029233.jpg
7	Banner7	1	https://www.google.com/	1	1	2018-09-12 11:57:08	415236.jpg
8	BannerDragon	1	https://www.dragonmart.ae/en/	1	1	2019-01-17 10:20:06	904974.png
8	arabic	1	https://www.dragonmart.ae/en/	2	1	2019-01-17 10:20:06	904974.png
8	arabic	1	https://www.dragonmart.ae/en/	2	1	2019-01-17 10:20:06	904974.png
\.


--
-- Data for Name: banner_images_app; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY banner_images_app (bi_id, bi_name, bi_target, bi_url, bi_language_code, bi_status, bi_created_date, bi_image, bi_type, bi_type_id) FROM stdin;
2	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:23	405031.jpg	0	1
4	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:40	261608.jpg	0	1
6	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:57	447803.jpg	0	1
7	banner1	1	http://yahoo.com	2	1	2018-08-28 19:35:06	453338.jpg	0	1
2	Banner2	1	https://yahoo.com/	1	1	2018-09-10 12:55:35	763832.jpg	0	1
6	Banner6	1	https://www.google.com/	1	1	2018-09-11 12:35:35	917819.jpg	0	1
7	Banner7	1	https://www.google.com/	1	1	2018-09-11 12:36:24	356954.jpg	0	1
4	Banner4	1	https://yahoo.com/	1	1	2018-09-11 12:51:58	768832.jpg	0	1
1	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:14	883748.jpg	0	1
3	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:31	641145.jpg	0	6
3	Banner3	1	https://yahoo.com/	1	1	2018-09-10 12:56:49	260182.jpg	0	6
5	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:49	336380.jpg	1	248,751
5	Banner5	1	https://www.google.com/	1	1	2018-09-11 11:58:48	628217.jpg	1	248,751
1	Banner1	1	https://yahoo.com/	1	1	2018-10-22 09:55:31	922265.jpg	0	278,629
8	BannerDragon	1	https://www.dragonmart.ae/en/	1	1	2019-01-23 12:42:56	478030.png	0	287,667
8	banner1	1	https://www.dragonmart.ae/en/	2	1	2019-01-23 12:42:56	208734.jpg	0	1
2	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:23	405031.jpg	0	1
4	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:40	261608.jpg	0	1
6	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:57	447803.jpg	0	1
7	banner1	1	http://yahoo.com	2	1	2018-08-28 19:35:06	453338.jpg	0	1
2	Banner2	1	https://yahoo.com/	1	1	2018-09-10 12:55:35	763832.jpg	0	1
6	Banner6	1	https://www.google.com/	1	1	2018-09-11 12:35:35	917819.jpg	0	1
7	Banner7	1	https://www.google.com/	1	1	2018-09-11 12:36:24	356954.jpg	0	1
4	Banner4	1	https://yahoo.com/	1	1	2018-09-11 12:51:58	768832.jpg	0	1
1	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:14	883748.jpg	0	1
3	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:31	641145.jpg	0	6
3	Banner3	1	https://yahoo.com/	1	1	2018-09-10 12:56:49	260182.jpg	0	6
5	banner1	1	http://yahoo.com	2	1	2018-08-28 19:34:49	336380.jpg	1	248,751
5	Banner5	1	https://www.google.com/	1	1	2018-09-11 11:58:48	628217.jpg	1	248,751
1	Banner1	1	https://yahoo.com/	1	1	2018-10-22 09:55:31	922265.jpg	0	278,629
8	BannerDragon	1	https://www.dragonmart.ae/en/	1	1	2019-01-23 12:42:56	478030.png	0	287,667
8	banner1	1	https://www.dragonmart.ae/en/	2	1	2019-01-23 12:42:56	208734.jpg	0	1
\.


--
-- Name: banner_images_app_bi_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('banner_images_app_bi_type_id_seq', 16, true);


--
-- Data for Name: bidding; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY bidding (bidding_id, tender_id, contractor_id, bidding_amount, bid_status, action_time) FROM stdin;
1	4	340	50000	0	2020-07-10 14:07:05
2	4	340	600000	0	2020-07-10 14:34:23
3	5	350	500	0	2020-07-13 09:39:39
4	17	340	100	0	2020-07-14 08:44:33
5	19	350	500	0	2020-07-14 09:27:31
6	19	350	400	0	2020-07-14 09:27:56
7	19	352	600	0	2020-07-14 09:29:53
8	19	352	450	0	2020-07-14 09:30:08
9	18	340	900	0	2020-07-14 12:07:50
10	18	335	1000	0	2020-07-14 12:15:12
11	20	350	300	0	2020-07-14 12:31:49
12	18	335	25000	0	2020-07-14 14:58:36
13	21	340	69000	0	2020-07-14 17:31:55
14	21	340	80000	0	2020-07-14 17:32:51
15	21	359	90000	0	2020-07-14 17:57:07
16	22	359	60000	0	2020-07-14 17:57:41
17	23	335	100	0	2020-07-15 07:54:54
18	24	335	10	0	2020-07-15 08:03:55
19	25	340	9000	0	2020-07-15 09:14:56
20	27	335	100	0	2020-07-15 12:15:01
21	29	340	5000	0	2020-07-15 14:07:57
22	29	340	6867657657657	0	2020-07-15 14:08:02
23	29	340	685068	0	2020-07-15 14:08:06
24	29	340	5637327327	0	2020-07-15 14:08:10
25	29	340	65423723	0	2020-07-15 14:08:16
26	29	340	58688	0	2020-07-15 14:08:22
27	29	335	15000	0	2020-07-15 14:08:28
28	29	335	1	0	2020-07-15 14:08:33
29	29	335	9.99999999999999955e-07	0	2020-07-15 14:08:50
30	29	340	1	0	2020-07-15 14:09:22
31	30	335	100	0	2020-07-15 16:07:17
32	30	335	200	0	2020-07-15 16:07:25
33	30	335	5000	0	2020-07-15 16:07:34
34	18	335	500	0	2020-07-16 07:10:25
35	31	340	8000000	0	2020-07-16 18:05:28
36	34	340	500	0	2020-07-23 07:06:47
37	34	340	580	0	2020-07-23 07:06:55
38	35	340	1500	0	2020-07-23 07:10:30
39	35	335	100	0	2020-07-23 07:25:59
40	37	335	100	0	2020-07-23 09:14:10
41	37	369	1000	0	2020-07-23 09:14:55
42	37	369	900	0	2020-07-23 09:15:08
43	37	340	500	0	2020-07-23 09:43:06
44	37	340	600	0	2020-07-23 09:43:25
45	39	369	100	0	2020-07-23 10:25:44
46	39	369	50	0	2020-07-23 10:25:49
47	39	369	10	0	2020-07-23 10:25:57
48	40	340	12000	0	2020-07-23 12:33:29
49	40	340	30000	0	2020-07-23 12:33:44
50	41	335	100	0	2020-07-23 12:55:38
51	41	335	200	0	2020-07-23 12:56:00
52	41	335	10	0	2020-07-23 12:56:11
53	42	340	50000	0	2020-07-23 15:54:35
54	42	335	49999	0	2020-07-23 15:56:34
55	44	335	1000	0	2020-07-23 18:10:17
\.


--
-- Name: bidding_bidding_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('bidding_bidding_id_seq', 55, true);


--
-- Data for Name: body_conditions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY body_conditions (body_condition_id, body_condition, bc_language_code, bc_status, created_at, vehicle_type) FROM stdin;
4	Normal wear & tear, a few issues	1	1	2021-07-08 07:43:07	1
4	Normal wear & tear, a few issues	2	1	2021-07-08 07:43:07	1
3	A bit of wear & tear, all repaired	1	1	2021-07-08 07:43:13	1
3	A bit of wear & tear, all repaired	2	1	2021-07-08 07:43:13	1
2	No accidents, very few faults	1	1	2021-07-08 07:43:19	1
2	No accidents, very few faults	2	1	2021-07-08 07:43:19	1
1	Perfect inside and out	1	1	2021-07-08 07:43:26	1
1	Perfect inside and out	2	1	2021-07-08 07:43:26	1
5	A bit of wear & tear, all repaired	1	1	2021-07-08 07:43:44	2
5	A bit of wear & tear, all repaired	2	1	2021-07-08 07:43:44	2
6	No accidents, very few faults	1	1	2021-07-08 07:43:56	2
6	No accidents, very few faults	2	1	2021-07-08 07:43:56	2
7	No accidents, very few faults	1	1	2021-07-08 07:44:04	3
7	No accidents, very few faults	2	1	2021-07-08 07:44:04	3
8	Perfect inside and out	1	1	2021-07-08 07:44:17	3
8	Perfect inside and out	2	1	2021-07-08 07:44:17	3
\.


--
-- Data for Name: boq_design_architect; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY boq_design_architect (architect_upload_id, architect_req_id, upload_type, uploads, status, action_time) FROM stdin;
\.


--
-- Name: boq_design_architect_architect_upload_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('boq_design_architect_architect_upload_id_seq', 1, false);


--
-- Data for Name: boq_uploads; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY boq_uploads (boq_id, request_id, boq_upload, status, action_time) FROM stdin;
1	3	boq_741544.jpg	1	2020-07-07 14:41:37
2	24	boq_474109.jpg	1	2020-07-09 11:44:35
3	24	boq_410012.jpg	1	2020-07-09 11:56:54
4	24	boq_461758.jpg	1	2020-07-10 05:50:20
6	26	boq_258870.jpg	1	2020-07-10 12:13:28
7	31	boq_319615.jpg	1	2020-07-13 09:36:46
8	34	boq_747246.jpg	1	2020-07-13 13:23:53
9	44	boq_113663.jpeg	1	2020-07-14 08:09:56
10	44	boq_279493.png	1	2020-07-14 08:09:56
11	45	boq_284767.jpg	1	2020-07-14 08:43:29
12	45	boq_426674.jpg	1	2020-07-14 08:43:29
13	46	boq_414487.jpg	1	2020-07-14 08:48:49
14	41	boq_241759.jpg	1	2020-07-14 09:03:52
15	41	boq_868535.jpg	1	2020-07-14 09:03:52
16	47	boq_960592.jpg	0	2020-07-14 12:17:38
17	47	boq_722112.jpg	1	2020-07-14 12:24:24
18	49	boq_245518.jpg	1	2020-07-14 17:07:39
19	50	boq_982140.jpg	1	2020-07-14 17:49:22
20	52	boq_595796.jpg	1	2020-07-15 07:51:15
21	52	boq_409078.png	1	2020-07-15 07:51:15
22	53	boq_563518.png	1	2020-07-15 08:02:22
23	53	boq_483041.jpeg	1	2020-07-15 08:02:22
24	55	boq_758559.jpg	1	2020-07-15 09:13:14
25	54	boq_179577.jpg	0	2020-07-15 11:46:09
26	51	boq_362830.jpeg	0	2020-07-15 11:50:59
27	51	boq_796658.jpeg	0	2020-07-15 11:50:59
28	51	boq_592753.jpeg	0	2020-07-15 11:50:59
29	51	boq_179776.jpeg	1	2020-07-15 11:53:02
30	51	boq_435977.jpeg	1	2020-07-15 11:53:02
31	54	boq_663354.jpg	1	2020-07-15 11:55:48
32	54	boq_511508.jpg	1	2020-07-15 11:56:11
33	54	boq_859297.jpg	1	2020-07-15 11:58:45
34	59	boq_701245.jpeg	0	2020-07-15 12:10:39
35	59	boq_032735.jpeg	1	2020-07-15 12:11:17
36	59	boq_555186.jpg	1	2020-07-15 12:12:49
37	59	boq_763038.png	1	2020-07-15 12:12:49
38	54	boq_577399.jpg	1	2020-07-15 12:20:53
39	61	boq_049242.jpg	1	2020-07-15 14:06:19
40	62	boq_627400.jpeg	1	2020-07-15 16:05:25
41	66	boq_478062.jpg	1	2020-07-16 17:49:36
42	67	boq_167519.jpg	1	2020-07-17 16:02:38
43	72	boq_749275.jpg	1	2020-07-23 05:16:51
44	73	boq_423995.jpg	0	2020-07-23 06:59:28
45	73	boq_005984.jpg	1	2020-07-23 07:00:55
46	73	boq_454112.jpg	1	2020-07-23 07:03:18
47	76	boq_860026.jpg	0	2020-07-23 07:33:38
48	76	boq_592810.jpg	0	2020-07-23 07:34:25
49	76	boq_223446.jpg	1	2020-07-23 07:35:54
50	76	boq_522910.jpg	1	2020-07-23 07:37:30
51	76	boq_127520.jpg	1	2020-07-23 07:43:28
52	78	boq_929640.jpg	1	2020-07-23 09:02:32
53	79	boq_525022.jpg	1	2020-07-23 10:09:53
54	80	boq_962772.jpg	1	2020-07-23 10:24:57
55	81	boq_096218.jpg	1	2020-07-23 12:26:25
56	82	boq_146558.png	1	2020-07-23 12:50:53
57	82	boq_303422.jpg	1	2020-07-23 12:50:53
58	83	boq_069548.jpeg	1	2020-07-23 15:51:15
59	84	boq_418829.jpeg	1	2020-07-23 17:45:49
60	74	boq_026120.jpeg	1	2020-07-23 17:49:10
\.


--
-- Name: boq_uploads_boq_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('boq_uploads_boq_id_seq', 60, true);


--
-- Data for Name: boq_uploads_doc; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY boq_uploads_doc (boq_id, request_id, boq_upload_doc, status, action_time) FROM stdin;
1	3	boq_831436.pdf	1	2020-07-07 14:41:37
2	24	boq_871203.pdf	1	2020-07-09 11:44:35
3	24	boq_426547.pdf	1	2020-07-09 11:56:54
4	24	boq_856280.pdf	1	2020-07-10 05:50:20
5	26	boq_220531.pdf	1	2020-07-10 09:57:04
6	26	boq_825792.pdf	1	2020-07-10 12:13:28
7	34	boq_466368.pdf	1	2020-07-13 13:23:53
8	44	boq_149113.pdf	1	2020-07-14 08:09:56
9	44	boq_736012.pdf	1	2020-07-14 08:09:56
10	45	boq_291906.pdf	1	2020-07-14 08:43:29
11	46	boq_076578.pdf	1	2020-07-14 08:48:49
12	41	boq_980743.pdf	1	2020-07-14 09:03:52
13	41	boq_589329.pdf	1	2020-07-14 09:03:52
14	47	boq_907721.pdf	0	2020-07-14 12:17:38
15	47	boq_236105.pdf	1	2020-07-14 12:24:24
16	49	boq_516391.pdf	1	2020-07-14 17:07:39
17	50	boq_294098.pdf	1	2020-07-14 17:49:22
18	52	boq_684055.pdf	1	2020-07-15 07:51:15
19	52	boq_445456.pdf	1	2020-07-15 07:51:15
20	53	boq_269164.pdf	1	2020-07-15 08:02:22
21	55	boq_450087.pdf	1	2020-07-15 09:13:14
22	54	boq_796268.pdf	0	2020-07-15 11:46:09
23	51	boq_337843.pdf	0	2020-07-15 11:50:59
24	51	boq_288382.pdf	0	2020-07-15 11:50:59
25	51	boq_962465.pdf	1	2020-07-15 11:53:02
26	51	boq_442539.pdf	1	2020-07-15 11:53:02
27	54	boq_891667.pdf	1	2020-07-15 11:55:48
28	54	boq_533148.pdf	1	2020-07-15 11:56:11
29	54	boq_690073.pdf	1	2020-07-15 11:58:45
30	59	boq_852756.pdf	0	2020-07-15 12:10:39
31	59	boq_638246.pdf	1	2020-07-15 12:11:17
32	59	boq_961154.pdf	1	2020-07-15 12:12:49
33	54	boq_717586.pdf	1	2020-07-15 12:20:53
34	61	boq_734641.pdf	1	2020-07-15 14:06:19
35	62	boq_248208.pdf	1	2020-07-15 16:05:25
36	66	boq_174708.pdf	1	2020-07-16 17:49:36
37	67	boq_888406.pdf	1	2020-07-17 16:02:38
38	72	boq_294989.pdf	1	2020-07-23 05:16:51
39	73	boq_056037.pdf	0	2020-07-23 06:59:28
40	73	boq_067323.pdf	1	2020-07-23 07:00:55
41	73	boq_695819.pdf	1	2020-07-23 07:03:18
42	76	boq_369852.pdf	0	2020-07-23 07:33:38
43	76	boq_641929.pdf	0	2020-07-23 07:34:25
44	76	boq_964059.pdf	1	2020-07-23 07:35:54
45	76	boq_553179.pdf	1	2020-07-23 07:37:30
46	76	boq_834179.pdf	1	2020-07-23 07:43:28
47	78	boq_240848.pdf	1	2020-07-23 09:02:32
48	79	boq_780013.pdf	1	2020-07-23 10:09:53
49	80	boq_645990.pdf	1	2020-07-23 10:24:57
50	81	boq_663147.pdf	1	2020-07-23 12:26:25
51	82	boq_811918.pdf	1	2020-07-23 12:50:53
52	83	boq_210183.pdf	1	2020-07-23 15:51:15
53	84	boq_841831.pdf	1	2020-07-23 17:45:49
54	74	boq_181374.pdf	1	2020-07-23 17:49:10
\.


--
-- Name: boq_uploads_doc_boq_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('boq_uploads_doc_boq_id_seq', 54, true);


--
-- Data for Name: brand; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY brand (brand_id, brand_name, brand_language_code, brand_status, brand_created_date, brand_logo, vehicle_type_id) FROM stdin;
5	Toyota	1	1	2020-12-05 13:54:54	789719.jpg	1
5	تويوتا	2	1	2020-12-05 13:54:54	789719.jpg	1
6	Infinity	1	1	2020-12-16 14:57:34	171032.jpg	1
6	Infinity	2	1	2020-12-16 14:57:34	171032.jpg	1
4	Ford	1	1	2020-12-05 13:09:53	787589.jpg	1
4	معقل	2	1	2020-12-05 13:09:53	787589.jpg	1
3	Ferrari	1	1	2020-12-05 12:58:33	442281.png	1
3	فيراري	2	1	2020-12-05 12:58:33	442281.png	1
1	BMW	1	1	2020-09-02 09:56:06	286901.png	1
1	BMW	2	1	2020-09-02 09:56:06	286901.png	1
2	Audi	1	1	2020-09-05 06:04:17	164321.png	1
2	audi	2	1	2020-09-05 06:04:17	164321.png	1
7	Honda	1	1	2021-05-04 10:50:15	806761.png	2
7	Honda	2	1	2021-05-04 10:50:15	806761.png	2
8	Ducati	1	1	2021-05-04 10:51:09	069805.png	2
8	Ducati	2	1	2021-05-04 10:51:09	069805.png	2
9	TATA	1	1	2021-05-04 11:17:13	680714.png	3
9	TATA	2	1	2021-05-04 11:17:13	680714.png	3
11	Sindbad Marine LLC	1	1	2021-05-04 11:20:43	845849.png	4
11	Sindbad Marine LLC	2	1	2021-05-04 11:20:43	845849.png	4
10	Volvo	1	1	2021-05-04 11:18:34	865634.jpg	3
10	Volvo	2	1	2021-05-04 11:18:34	865634.jpg	3
12	Ocean Boats	1	1	2021-07-08 07:40:36	413009.png	4
12	Ocean Boats	2	1	2021-07-08 07:40:36	413009.png	4
13	KTM	1	1	2021-07-09 12:33:41	916908.PNG	2
13	KTM	2	1	2021-07-09 12:33:41	916908.PNG	2
14	Villa 1000	1	1	2021-10-07 03:43:23	527006.jpg	11
14	10000	2	1	2021-10-07 03:43:23	527006.jpg	11
\.


--
-- Data for Name: brand_slider_images_app; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY brand_slider_images_app (bsi_id, bsi_name, bsi_target, bsi_url, bsi_language_code, bsi_status, bsi_brand_id, bsi_created_date, bsi_image, bsi_type, bsi_type_id) FROM stdin;
1	brand_slider1	0	0	1	1	10	2018-09-13 19:34:40	002705.jpg	0	3
2	slider2	1	1	1	1	5	2018-09-13 19:34:40	242368.jpg	0	10
1	brand_slider1	0	0	1	1	10	2018-09-13 19:34:40	002705.jpg	0	3
2	slider2	1	1	1	1	5	2018-09-13 19:34:40	242368.jpg	0	10
\.


--
-- Data for Name: brandbanner_images_app; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY brandbanner_images_app (bi_id, bi_name, bi_target, bi_url, bi_language_code, bi_status, bi_created_date, bi_image, bi_type, bi_type_id) FROM stdin;
1	brand_banner			1	1	2018-08-28 19:34:40	002705.jpg	0	5
1	brand_banner			1	1	2018-08-28 19:34:40	002705.jpg	0	5
\.


--
-- Name: brandbanner_images_app_bi_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('brandbanner_images_app_bi_type_id_seq', 1, false);


--
-- Data for Name: bulk_notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY bulk_notifications (id, title, description, image, date, status, url) FROM stdin;
3	Highcharts Demo	Highcharts Demo	type815049.jpg	2019-08-01	1	\N
4	Nice	Tailor	\N	2019-08-03	1	\N
5	test	test	\N	2019-08-03	1	\N
11	Notification Title	Notification	\N	2019-09-10	1	\N
12	Notification	Notification Details	\N	2019-09-10	1	\N
13	Apple Watch Series 5	"Apple Watch has become the most advanced and most loved smart watch in the world," Apple CEO Tim Cook said on the occassion.\n\nThe Apple Watch Series 5 is powered by WatchOS 6 and it comes with a new Always on Display feature which displays time and "complications" or in simple words your vitals all the time. It comes with an LTPO display that dynamically switches between a screen refresh rate ranging between 60Hz to 1Hz for saving power. The newly launched smart watch comes with bunch of new sensors and drivers including an ambient light sensor, a power driver and a power management integrated circuit. This new system would allow the Apple Watch Series to deliver 18 hours of battery life.	type961092.jpg	2019-09-11	1	\N
14	 iPhone 11, iPhone 11 Pro and iPhone 11 Pro Max	Apple announced the iPhone 11, iPhone 11 Pro and iPhone 11 Pro Max at a presser on Tuesday in Cupertino, California. The phones have new features like a 12-megapixel front-facing camera and a faster A13 Bionic processor. They'll be available for preorder on Friday with an in-store availability on Sept. 20. In addition to the new iPhones, the tech company also unveiled the Apple Watch Series 5 smartwatch.	type220266.png	2019-09-13	1	\N
15	Chocolate Cake	Master the chocolate cake with an airy, light sponge and rich buttercream filling. It's simple enough for an afternoon tea but special enough for a party too.	type783882.jpg	2019-09-13	1	\N
17	testing rejeesh	123455652555	type800555.png	2019-09-21	1	\N
18	testing rejeesh	1235445855	type507764.png	2019-09-21	1	\N
19	testing rejeesh	46552652	type454497.png	2019-09-21	1	\N
20	testing rejeesh	1254698555	type552446.png	2019-09-21	1	\N
21	testing rejeesh	125455	\N	2019-09-21	1	\N
22	testing rejeesh	12546745	\N	2019-09-21	1	\N
23	testing rejeesh	dfbzdfnhzdfnzd	\N	2019-09-21	1	\N
24	testing rejeesh	123654789	type200395.png	2019-09-21	1	\N
25	Test	This is test	type618489.jpeg	2019-09-21	1	\N
26	Special Offer	Combo Offer for all users	type628849.jpeg	2019-09-23	1	\N
27	Combo Offer	Combo offer till this weekend	type429243.jpg	2019-09-24	1	\N
28	Test	Black Rice Offer	type031999.jpg	2019-09-26	1	\N
29	Test	Two for AED 50	type172479.jpg	2019-09-26	1	\N
31	Assorted Cold Drinks Offer	Assorted Cold Drinks Offer at AED 50	type788309.jpg	2019-09-29	1	\N
32	Weekend Offer	Buy products worth AED 100 and get a sports bottle free. 	type681760.jpg	2019-09-29	1	\N
33	Test	this is test	\N	2019-09-30	1	\N
34	Icecream	\n\n1*4 Icecream\n\n	type095091.jpg	2019-10-01	1	\N
35	test	https://pramopack.com/lusine-sliced-white-bread-600g/pt/UWRic3NBTEZ5UktmeFNDSkF0UjFUUT09/ZTRuNjZMd1pRWU1jRzYzS2VFcGRRZz09	type644857.jpg	2019-11-27	1	\N
37	testing rejeesh	https://pramopack.com/lusine-sliced-white-bread-600g/pt/UWRic3NBTEZ5UktmeFNDSkF0UjFUUT09/ZTRuNjZMd1pRWU1jRzYzS2VFcGRRZz09	type583749.png	2019-11-30	1	\N
38	test url	test url	\N	2019-11-30	1	https://jqueryvalidation.org/url-method/
39	testing rejeesh	test	type344039.png	2019-11-30	1	https://stackoverflow.com/questions/28289477/transparent-status-bar-not-working-with-windowtranslucentnavigation-false
40	testing rejeesh	test	type324045.png	2019-11-30	1	https://stackoverflow.com/questions/28289477/transparent-status-bar-not-working-with-windowtranslucentnavigation-false
41	Sliced White Bread	Sliced White Bread	\N	2019-11-30	1	https://pramopack.com/lusine-sliced-white-bread-600g/pt/UWRic3NBTEZ5UktmeFNDSkF0UjFUUT09/ZTRuNjZMd1pRWU1jRzYzS2VFcGRRZz09
42	water	sfs sdfsdf f ssfsfsfsf  sf	type810945.jpg	2019-12-02	1	https://pramopack.com/al-rawabi-full-cream-milk-1-ltr/pt/RUpCeGhETXcxSXBqOUZUdFdFcE9mZz09/NEF0MmViR1h4a3RvRCt2SWZZMkdJZz09
43	testing reo	testtttttttt	type588561.png	2020-03-03	1	https://stackoverflow.com/questions/28289477/transparent-status-bar-not-working-with-windowtranslucentnavigation-false
44	Test	testing	\N	2020-03-30	1	http://www.google.com
45	Test Notification	test description	type828127.jpg	2020-08-21	1	https://loyaltyhubapp.com/ishelf
46	test	test	\N	2020-12-28	1	https://google.com
47	Chevrolet Corvette	The all American sports car, Chevrolet Corvette, was first produced by Chevrolet in the year 1953; the car was an answer to growing popularity of European sports cars in USA and it did what was expected from it. Now the company wants to introduce it in India through special outlets in a small number.	\N	2020-12-29	1	https://www.cardekho.com/carmodels/Chevrolet/Chevrolet_Corvette
48	G70 Car	G70 is pushing the limits on the road and making a name for itself in the headlines. For the second consecutive year, J.D. Power named the Genesis G70 the Highest Ranked Compact Premium Car in Initial Quality.	\N	2020-12-30	1	https://www.genesis.com/us/en/2020/genesis-g70.html
49	Automark	The all American sports car, Chevrolet Corvette, was first produced by Chevrolet in the year 1953; the car was an answer to growing popularity of European sports cars in USA and it did what was expected from it. Now the company wants to introduce it in India through special outlets in a small number.	\N	2020-12-30	1	https://google.com
50	test	sdf	type897878.jpg	2020-12-30	1	https://google.com
51	test	jgjhjhggkg	\N	2020-12-31	1	https://foistore.com/whole-chicken/pt/Y0lhZGRYZzREM3RoYmw5bWdJdU1WZz09/
52	sdsd	asdadasd	\N	2020-12-31	1	https://test.com
\.


--
-- Name: bulk_notifications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('bulk_notifications_id_seq', 52, true);


--
-- Data for Name: buy_a_car; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY buy_a_car (id, first_name, last_name, email, phone, message, status, created_at, enquiry_from) FROM stdin;
1	vinayaka	moorthi	vinayakamoorthi@gmail.com	9659851447	Need a BMW Car with following spec\n\nModel 2015, 10 Cylinder, Green Color	1	2020-12-10 00:00:00	1
2	sdadad	asdad	asda@sdf.com	3433463643	xvdvsdsdgsg	1	2020-12-17 00:00:00	1
3	vinayakamoorthi	v	vinayakdevi@gmail.com	9659851447	Test buy a car email	1	2020-12-17 06:27:23	1
4	nirubam	singh	nirubam@gmail.com	9658741230	test message	1	2021-02-04 05:46:20	2
\.


--
-- Name: buy_a_car_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('buy_a_car_id_seq', 4, true);


--
-- Data for Name: buynow_cart; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY buynow_cart (cart_id, user_id, product_id, product_attribute_id, order_placed, quantity, cart_created_date, anonimous_id, celebrity_id) FROM stdin;
\.


--
-- Name: buynow_cart_cart_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('buynow_cart_cart_id_seq', 1, false);


--
-- Data for Name: campaigns; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY campaigns (campaigns_id, campaigns_title, campaigns_date, campaigns_time, campaigns_qty, campaigns_desc, campaigns_image, product_id, campaigns_title_arabic, country_id, campaigns_status) FROM stdin;
14	Win a Jaguar	2019-06-15	00:30:00	0	Win a Jaguar  when you buy a cap.	\N	575	Ã˜Â§Ã˜Â±Ã˜Â¨Ã˜Â­ Ã˜Â³Ã™Å Ã˜Â§Ã˜Â±Ã˜Â©	2	0
\.


--
-- Name: campaigns_campaigns_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('campaigns_campaigns_id_seq', 14, true);


--
-- Data for Name: car_body_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY car_body_type (body_id, body_type, body_type_icon, body_type_status, body_type_language_code, created_at) FROM stdin;
2	Coupe	833560.png	1	1	2020-09-05 09:37:40
2	Coupe	833560.png	1	2	2020-09-05 09:37:40
1	SUV	582474.png	1	1	2021-07-08 07:41:40
1	SUV	582474.png	1	2	2021-07-08 07:41:40
3	Crossover	276621.jpg	1	1	2021-07-08 07:41:51
3	Crossover	276621.jpg	1	2	2021-07-08 07:41:51
\.


--
-- Data for Name: car_extras; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY car_extras (car_extras_id, car_id, extras_id) FROM stdin;
1	7	1
2	8	5
3	9	5
4	10	2
56	0	2
57	0	3
58	0	4
66	14	2
67	14	3
68	14	4
584	31	1
585	31	4
586	29	2
587	29	3
1082	104	1
1083	104	2
1084	104	3
511	33	10
956	68	3
957	68	4
86	26	10
87	16	10
512	33	12
513	24	16
514	24	15
515	24	13
516	24	12
960	70	1
961	70	2
962	70	3
598	20	1
599	20	4
600	19	2
601	19	3
602	18	1
603	18	2
604	18	3
972	21	1
609	47	10
610	48	10
109	25	10
110	26	10
111	26	11
112	26	12
113	26	13
114	26	14
115	26	15
116	26	16
117	26	18
118	26	1
119	26	2
120	26	23
121	26	24
122	26	29
123	26	6
124	26	40
125	26	41
126	26	42
127	26	45
128	26	50
129	27	10
130	28	10
611	50	10
973	21	3
977	86	1
612	51	10
613	52	1
614	52	3
615	52	2
147	17	1
148	17	2
149	17	3
150	30	10
151	30	11
152	30	12
153	30	13
154	30	14
616	52	4
534	38	10
535	32	10
536	32	27
537	32	28
538	32	53
539	39	10
620	54	2
621	54	3
622	54	4
543	40	10
544	40	12
545	40	14
623	54	1
624	55	1
625	55	2
626	55	3
627	55	4
546	40	10
547	40	12
548	40	14
557	13	1
558	13	6
559	13	8
560	13	10
561	13	11
562	13	17
563	13	19
564	13	21
565	13	24
566	41	3
567	41	5
651	15	2
652	15	3
575	42	2
653	15	4
654	46	1
580	35	1
655	34	1
656	34	2
657	34	1
658	34	2
581	35	4
659	57	4
660	57	3
661	57	2
662	57	1
663	53	4
664	53	4
665	43	1
666	43	4
667	43	1
668	43	4
669	43	1
670	43	4
671	43	1
672	43	4
673	44	2
674	44	4
675	44	2
676	44	4
677	58	4
678	59	10
679	60	1
680	61	10
682	63	2
685	62	1
686	62	1
687	62	1
688	62	1
689	62	2
694	65	3
695	64	1
696	56	2
1085	100	3
719	71	1
720	71	2
721	71	3
846	79	1
847	79	1
848	79	3
849	74	1
850	74	2
851	74	3
952	85	1
953	85	2
852	74	1
853	74	2
854	74	3
954	85	3
955	85	4
958	66	1
959	66	2
963	78	1
964	78	3
965	78	4
969	69	2
970	69	3
971	69	4
1094	99	2
1095	99	3
1096	98	1
1097	98	2
1098	107	1
982	89	1
983	89	2
984	89	3
985	89	4
986	90	1
987	90	2
988	90	3
989	90	4
1099	107	2
1100	107	3
1101	108	4
1102	83	1
1105	109	1
1106	109	2
1107	105	1
1108	105	2
1109	105	3
1110	105	4
1111	110	1
1112	110	2
1113	110	3
1114	110	4
776	73	1
777	73	2
778	73	3
779	72	1
780	72	2
781	72	3
1116	111	2
1117	112	2
785	76	10
786	77	1
787	77	2
788	77	3
789	77	4
1119	116	1
1120	117	3
793	75	1
794	75	2
795	75	3
796	75	1
797	75	2
798	75	3
1121	118	3
1122	119	3
899	84	1
1123	103	2
1124	103	3
1014	93	2
1015	94	1
1016	94	4
1017	95	4
1018	96	2
1019	96	4
1128	125	2
826	82	1
827	82	2
1035	81	1
1036	81	2
1062	101	2
1063	101	3
1076	106	1
1077	106	2
1078	106	3
1079	106	4
1080	102	2
1081	102	3
\.


--
-- Name: car_extras_car_extras_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('car_extras_car_extras_id_seq', 1130, true);


--
-- Data for Name: car_features; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY car_features (features_id, feature, feature_language_code, feature_status, created_at) FROM stdin;
2	Front Airbags	1	1	2020-09-05 09:34:53
2	Front Airbags	2	1	2020-09-05 09:34:53
3	Front Wheel Drive	1	1	2021-02-02 07:50:00
3	Front Wheel Drive	2	1	2021-02-02 07:50:00
4	Four Wheel Drive	1	1	2021-02-02 09:17:07
4	Four Wheel Drive	2	1	2021-02-02 09:17:07
1	Rear Wheel Drive	1	1	2021-02-03 06:14:43
1	Rear Wheel Drive	2	1	2021-02-03 06:14:43
\.


--
-- Data for Name: car_features_list; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY car_features_list (car_feature_id, car_id, feature_id) FROM stdin;
1	10	1
17	0	1
18	0	2
24	14	1
25	14	2
461	85	1
462	85	2
463	68	1
464	68	2
465	66	1
466	66	2
32	26	2
33	16	2
186	33	1
187	33	2
188	24	2
189	24	1
467	70	2
468	78	2
471	69	1
260	20	1
261	19	1
262	18	1
47	25	2
48	26	2
49	26	1
50	27	2
51	28	2
382	73	1
383	72	1
472	69	2
385	76	2
386	77	2
387	77	1
473	21	1
389	75	2
60	17	1
61	30	2
62	30	1
390	75	2
474	21	2
268	47	2
269	48	2
270	50	2
271	51	2
272	52	2
273	52	1
477	86	2
277	54	2
278	54	1
279	55	1
280	55	2
482	89	2
483	89	1
216	38	2
217	32	2
218	32	1
219	39	2
484	90	2
404	82	1
221	40	2
222	40	2
405	82	2
227	13	1
228	13	2
229	41	1
230	41	2
414	79	1
415	79	1
416	74	1
417	74	1
304	15	1
238	42	1
305	15	2
306	46	2
307	46	2
308	34	1
309	34	2
310	34	1
311	34	2
312	57	1
243	35	1
244	35	2
247	31	1
248	31	2
249	29	2
313	57	2
314	53	2
315	53	2
316	43	1
317	43	2
318	43	1
319	43	2
320	43	1
321	43	2
322	43	1
323	43	2
324	44	1
325	44	2
326	44	1
327	44	2
328	58	1
329	59	2
330	60	2
331	61	2
333	63	2
497	93	2
336	62	1
337	62	1
338	62	1
339	62	1
498	94	1
499	95	1
500	96	1
344	65	1
345	64	1
346	56	2
363	71	1
434	84	2
511	81	1
522	101	1
523	101	2
527	106	2
528	102	1
529	104	2
530	100	2
538	99	1
539	98	1
540	98	2
541	107	1
542	107	2
543	108	1
544	83	2
548	109	2
549	109	4
550	109	1
551	105	2
552	105	3
553	110	2
554	110	3
555	110	4
557	111	2
558	112	2
560	116	2
561	117	2
562	118	2
563	119	2
564	103	1
568	125	2
\.


--
-- Name: car_features_list_car_feature_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('car_features_list_car_feature_id_seq', 569, true);


--
-- Data for Name: car_image; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY car_image (car_image_id, car_id, image, is_default, is_vip_image, status, is_app_image) FROM stdin;
1	3	\N	0	0	1	0
2	4	\N	0	0	1	0
3	5	\N	0	0	1	0
4	6	\N	0	0	1	0
5	7	\N	0	0	1	0
6	8	\N	0	0	1	0
7	9	\N	0	0	1	0
12	14	347890.png	0	0	1	0
13	15	952575.jpg	0	0	1	0
14	15	751623.jpg	0	0	1	0
15	15	394186.jpg	0	0	1	0
17	15	141274.jpg	0	0	1	0
16	15	637663.jpg	1	0	1	0
18	26	554528.jpg	0	0	1	0
19	26	059158.jpg	1	0	1	0
20	26	095709.jpg	0	0	1	0
21	16	880773.jpg	0	0	1	0
22	16	688954.jpg	1	0	1	0
23	16	758144.jpg	0	0	1	0
24	17	846192.jpg	1	0	1	0
25	17	301655.jpg	0	0	1	0
26	17	567061.jpg	0	0	1	0
27	17	743279.jpg	0	0	1	0
28	17	731865.jpg	0	0	1	0
29	18	725836.jpg	1	0	1	0
30	18	744522.jpg	0	0	1	0
31	18	412159.jpg	0	0	1	0
32	18	157992.jpg	0	0	1	0
33	18	470983.jpg	0	0	1	0
212	56	051233.jpg	1	0	1	0
214	56	940025.jpg	0	0	1	0
216	56	648609.jpg	1	1	1	0
39	19	620482.jpg	1	0	1	0
40	19	816060.jpg	0	0	1	0
41	19	714677.jpg	0	0	1	0
42	19	838596.jpg	0	0	1	0
43	19	841396.jpg	0	0	1	0
170	46	602751.jpg	0	0	1	0
218	46	994756.jpg	0	0	1	0
115	34	907986.png	0	0	1	0
221	57	997564.jpg	0	0	1	0
222	57	379984.jpg	1	0	1	0
49	20	711703.jpg	1	0	1	0
50	20	469410.jpg	0	0	1	0
51	20	647534.jpg	0	0	1	0
179	53	759863.jpg	0	0	1	0
225	59	232191.jpg	0	0	1	0
157	43	485619.jpg	0	0	1	0
226	59	949741.jpg	1	0	1	0
224	58	385635.jpg	1	0	1	0
228	61	839976.jpg	0	0	1	0
229	61	277765.jpg	1	0	1	0
76	25	476332.jpg	0	0	1	0
77	26	849910.jpeg	0	0	1	0
78	26	136066.jpeg	1	0	1	0
79	27	323067.gif	0	0	1	0
80	28	359108.gif	0	0	1	0
85	30	955247.jpeg	1	0	1	0
232	63	241971.jpg	1	0	1	0
233	64	829674.jpg	1	0	1	0
234	64	794670.jpg	0	0	1	0
117	33	197801.png	0	0	1	0
120	33	146728.png	0	0	1	0
121	33	774276.png	0	0	1	0
122	33	191430.png	0	0	1	0
129	33	146656.jpg	1	0	1	0
75	24	242439.jpg	0	0	1	0
130	24	123685.jpg	1	0	1	0
136	38	336015.png	0	0	1	0
137	38	422235.png	0	0	1	0
138	38	077586.png	0	0	1	0
134	32	094167.jpg	0	0	1	0
139	32	252189.jpg	1	0	1	0
140	39	103413.jpg	0	0	1	0
141	40	602824.jpg	0	0	1	0
142	40	613505.jpg	1	0	1	0
143	41	243939.jpg	0	0	1	0
144	41	989771.jpg	1	0	1	0
145	42	494095.jpeg	1	0	1	0
146	42	454795.jpeg	0	0	1	0
147	42	578466.jpeg	0	0	1	0
123	31	931451.png	0	0	1	0
110	35	671454.png	1	0	1	0
124	31	553418.png	1	0	1	0
171	47	137399.jpg	0	0	1	0
172	48	311208.jpg	0	0	1	0
173	49	951494.jpg	0	0	1	0
174	50	153731.jpg	0	0	1	0
175	51	341348.jpg	0	0	1	0
176	52	863995.jpg	1	0	1	0
177	52	887674.jpg	0	0	1	0
182	54	358018.jpg	0	0	1	0
183	54	377115.jpg	0	0	1	0
184	54	381978.jpg	0	0	1	0
185	55	134540.jpg	0	0	1	0
186	55	245043.jpg	0	0	1	0
187	55	093883.jpg	1	0	1	0
188	55	549462.jpg	0	0	1	0
189	55	637292.jpg	0	0	1	0
213	56	900953.jpg	0	0	1	0
217	21	667590.jpg	1	1	1	0
219	34	307815.jpg	0	0	1	0
220	34	336437.jpg	0	0	1	0
207	53	131714.jpg	0	0	1	0
166	44	025411.jpg	0	0	1	0
165	44	727884.jpg	0	0	1	0
164	44	526093.jpg	0	0	1	0
215	44	347135.jpg	0	0	1	0
206	44	784458.jpg	0	1	1	0
227	60	772907.jpg	1	0	1	0
230	62	061506.jpg	0	0	1	0
231	62	347774.jpg	0	0	1	0
235	65	352273.jpg	1	0	1	0
236	65	558683.jpg	0	0	1	0
251	71	156684.jpg	1	0	1	0
252	71	337718.jpg	0	0	1	0
253	71	440548.jpg	0	0	1	0
254	72	484687.jpg	1	0	1	0
255	72	669064.jpg	0	0	1	0
256	72	836582.jpg	0	0	1	0
257	73	530503.jpg	1	0	1	0
258	73	965023.jpg	0	0	1	0
259	73	306844.jpg	0	0	1	0
267	76	514611.jpg	0	0	1	0
268	77	332550.jpeg	0	0	1	0
269	77	886116.jpeg	1	0	1	0
270	77	691554.jpeg	0	0	1	0
263	75	396631.jpg	0	0	1	0
264	75	228553.jpg	0	0	1	0
265	75	995466.jpg	0	0	1	0
266	75	258026.jpg	0	1	1	0
282	81	093358.jpg	1	1	1	0
285	82	416867.jpg	0	0	1	0
286	82	008135.jpg	1	0	1	0
287	82	691554.jpg	0	0	1	0
288	82	588894.jpg	0	0	1	0
272	78	622487.jpg	1	0	1	0
307	69	529014.jpg	0	0	1	0
306	69	735463.jpg	1	0	1	0
290	83	868282.jpg	0	0	1	0
291	83	498694.jpg	1	0	1	0
292	83	343474.jpg	0	0	1	0
274	79	304160.jpg	0	0	1	0
275	79	568173.jpg	0	0	1	0
260	74	046942.jpg	0	0	1	0
261	74	323484.jpg	0	0	1	0
262	74	703281.jpg	0	0	1	0
308	21	346091.jpg	1	0	1	0
309	21	234566.jpg	0	0	1	0
310	21	859823.jpg	1	1	1	1
313	81	231139.jpg	1	1	1	1
293	84	154003.jpg	1	0	1	0
294	84	835778.jpg	0	0	1	0
295	84	893904.jpg	0	0	1	0
300	68	424132.jpg	1	0	1	0
301	68	955695.jpg	0	0	1	0
302	66	952379.jpg	1	0	1	0
303	66	410999.jpg	0	0	1	0
304	70	254410.jpg	1	0	1	0
305	70	543560.jpg	0	0	1	0
271	78	624699.jpg	0	0	1	0
273	78	025534.jpg	0	0	1	0
312	81	470865.jpg	0	0	1	0
311	81	781068.jpg	1	0	1	0
314	86	334247.jpg	1	0	1	0
315	86	334784.jpg	0	0	1	0
320	89	290336.jpeg	0	0	1	0
321	89	050676.jpeg	1	0	1	0
322	89	083615.jpeg	0	0	1	0
323	90	219793.jpg	1	0	1	0
326	93	485782.jpg	1	0	1	0
327	94	389339.png	1	0	1	0
328	95	914211.png	1	0	1	0
329	96	414187.jpg	1	0	1	0
336	103	495508.jpg	1	0	1	0
341	105	081881.png	1	0	1	0
342	101	249965.png	1	0	1	0
344	106	711888.png	1	0	1	0
345	102	530166.png	1	0	1	0
346	104	608587.png	1	0	1	0
347	100	537839.png	1	0	1	0
348	99	703796.png	1	0	1	0
350	107	796174.png	1	0	1	0
351	108	919140.jpg	0	0	1	0
352	108	181853.jpg	1	0	1	0
353	109	004302.jpg	1	0	1	0
354	110	594374.png	1	0	1	0
355	110	203949.png	0	0	1	0
356	111	441534.jpg	1	0	1	0
357	112	690133.jpg	0	0	1	0
358	112	509695.jpg	1	0	1	0
359	112	054876.jpg	1	1	1	1
360	112	294888.jpg	1	1	1	0
361	113	063199.jpg	0	0	1	0
362	113	691873.jpg	1	0	1	0
363	113	207321.jpg	1	1	1	1
364	113	988307.jpg	1	1	1	0
365	114	690845.jpg	1	0	1	0
366	114	486648.jpg	1	1	1	1
367	114	371867.jpg	1	1	1	0
368	115	288289.jpg	1	0	1	0
369	115	340938.jpg	1	1	1	1
370	115	095310.jpg	1	1	1	0
296	85	508139.jpg	0	0	1	0
298	85	287557.jpg	0	0	1	0
299	85	397716.jpg	0	0	1	0
297	85	956927.jpg	1	0	1	0
372	116	426659.jpg	0	0	1	0
373	117	765422.jpg	1	0	1	0
374	118	295121.jpg	1	0	1	0
375	119	447533.jpg	1	0	1	0
376	120	206941.jpg	1	0	1	0
379	122	689368.jpg	1	0	1	0
380	122	828236.jpg	0	0	1	0
381	122	382357.jpg	0	0	1	0
382	123	316887.jpg	1	0	1	0
383	123	568860.jpg	0	0	1	0
384	123	130650.jpg	0	0	1	0
385	124	151825.png	0	0	1	0
386	124	318641.png	0	0	1	0
387	124	784003.png	1	0	1	0
388	125	050041.png	1	0	1	0
389	126	695048.jpg	1	0	1	0
390	127	467849.jpg	1	0	1	0
391	128	519609.png	1	0	1	0
349	98	109109.png	1	0	1	0
\.


--
-- Name: car_image_car_image_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('car_image_car_image_id_seq', 391, true);


--
-- Data for Name: car_models; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY car_models (model_id, title, make_id, created_at, model_language_code, model_status) FROM stdin;
1	M3	1	2020-09-05 03:59:24	1	1
1	M3	1	2020-09-05 03:59:24	2	1
2	Q3	2	2020-09-05 06:04:57	1	1
2	Q3	2	2020-09-05 06:04:57	2	1
3	Fortuner	5	2020-12-05 14:00:10	1	1
3	فورتشنر	5	2020-12-05 14:00:10	2	1
4	Innova Crysta	5	2020-12-05 14:01:56	1	1
4	إينوفا كريستا	5	2020-12-05 14:01:56	2	1
5	A7	2	2020-12-15 19:57:13	1	1
5	A7	2	2020-12-15 19:57:13	2	1
6	Q50	6	2020-12-16 14:57:58	1	1
6	Q50	6	2020-12-16 14:57:58	2	1
7	X7	1	2021-01-26 05:08:37	1	1
7	X7	1	2021-01-26 05:08:37	2	1
8	Q6	2	2021-01-26 05:54:48	1	1
8	Q6	2	2021-01-26 05:54:48	2	1
9	Q5	2	2021-01-26 05:55:01	1	1
9	Q5	2	2021-01-26 05:55:01	2	1
10	Q7	2	2021-02-06 09:13:20	1	1
10	Q7	2	2021-02-06 09:13:20	2	1
11	Unicorn 160	7	2021-05-04 11:21:51	1	1
11	Unicorn 160	7	2021-05-04 11:21:51	2	1
12	CB Shine	7	2021-05-04 11:22:08	1	1
12	CB Shine	7	2021-05-04 11:22:08	2	1
13	Panigale V2	8	2021-05-04 11:22:55	1	1
13	Panigale V2	8	2021-05-04 11:22:55	2	1
14	Scrambler Icon	8	2021-05-04 11:23:08	1	1
14	Scrambler Icon	8	2021-05-04 11:23:08	2	1
15	Scrambler 1100	8	2021-05-04 11:23:23	1	1
15	Scrambler 1100	8	2021-05-04 11:23:23	2	1
16	TATA 407 Gold SFC	9	2021-05-04 11:24:38	1	1
16	TATA 407 Gold SFC	9	2021-05-04 11:24:38	2	1
17	Tata 912 LPK	9	2021-05-04 11:24:59	1	1
17	Tata 912 LPK	9	2021-05-04 11:24:59	2	1
18	Volvo FH16	10	2021-05-04 11:25:37	1	1
18	Volvo FH16	10	2021-05-04 11:25:37	2	1
19	Volvo FH	10	2021-05-04 11:25:49	1	1
19	Volvo FH	10	2021-05-04 11:25:49	2	1
20	Volvo FMX	10	2021-05-04 11:26:03	1	1
20	Volvo FMX	10	2021-05-04 11:26:03	2	1
21	13ft Fisher	11	2021-05-04 11:27:00	1	1
21	13ft Fisher	11	2021-05-04 11:27:00	2	1
22	28ft Cruiser	11	2021-05-04 11:27:17	1	1
22	28ft Cruiser	11	2021-05-04 11:27:17	2	1
23	38ft Voyager	11	2021-05-04 11:27:34	1	1
23	38ft Voyager	11	2021-05-04 11:27:34	2	1
24	Ford Figo	4	2021-07-09 12:18:47	1	1
24	Ford Figo	4	2021-07-09 12:18:47	2	1
\.


--
-- Data for Name: car_property_master; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY car_property_master (property_id, property_name, property_image, order_id, status) FROM stdin;
3	Specs	576847.png	3	1
4	Transmission	060368.png	4	1
6	Warranty	042024.png	6	1
7	Body Condition	215662.png	7	1
8	Mechanical Condition	987748.png	8	1
9	Fuel Type	194741.png	0	1
10	Color	563598.png	9	1
11	Cylinders	027517.png	11	1
12	Horsepower	219250.png	12	1
13	Fuel Economy	334790.png	13	1
2	Kilometer	047995.png	0	1
5	Vehicle Type	305843.png	1	1
1	Model	995639.png	2	1
\.


--
-- Name: car_property_master_property_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('car_property_master_property_id_seq', 1, false);


--
-- Data for Name: car_specs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY car_specs (id, spec_language_id, spec_name, status) FROM stdin;
1	1	European Specs	1
1	2	European Specs	1
2	1	GCC Specs	1
2	2	GCC Specs	1
3	1	Japanese Specs	1
3	2	Japanese Specs\n\n	1
4	1	North American Specs	1
4	2	North American Specs	1
5	1	Other	1
5	2	Other	1
\.


--
-- Name: car_specs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('car_specs_id_seq', 1, false);


--
-- Data for Name: cars; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY cars (car_id, title_eng, title_arb, make_id, model_id, body_type_id, fuel_type_id, color_id, cylinders, hoursepower, warranty, country_id, transmission_id, description_eng, desciption_arb, created_at, kilometer, price, car_status, car_type, year_of_model, body_condition_id, mechanical_condition_id, user_id, fuel_economy, car_vender_id, is_featured_ad, is_vip_ad, is_latest_car, car_spec, doors, seater, is_deleted, city_id, vip_title, terms_and_conditions, mileage_unit, phone_number, wheels_id, drive_system_id, vehicle_location, engine_cc_id, seller_type, capacity_weight, boat_age, boat_length, vehicle_category) FROM stdin;
14	M3  New	m3 new	1	1	1	1	2	3	1	No	4	2	<p>This is new model</p>	<p>This is a new modelk olkjoef;w;knflnkl</p>	2020-09-08 08:09:39	\N	4500	0	1	2019	\N	\N	\N	\N	\N	0	0	0	1	4	5	0	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
26	Audi Q7	\N	2	2	1	1	2	6	5	Yes	2	2	Audi Q7 6 cylinder 3 litre engine	\N	2020-12-07 14:26:54	12000	997890	\N	\N	2020	1	1	402	20	402	0	0	0	0	\N	\N	0	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
28	API CAr edited	\N	1	1	2	3	2	6	1	Yes	4	2	decription	\N	2020-12-08 06:54:51	65000000	1500000	\N	\N	2016	3	4	402	350	402	0	0	0	0	4	6	1	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
27	API CAr edited	\N	1	1	2	3	2	6	1	Yes	4	2	decription	\N	2020-12-08 06:54:30	65000000	1500000	\N	\N	2016	3	4	402	350	402	0	0	0	0	4	6	1	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
16	API CAr edited	\N	2	2	2	3	2	6	1	Yes	1	2	decription	\N	2020-12-04 03:59:36	2500000	1500000	\N	\N	2016	3	4	402	350	402	0	0	0	1	4	5	1	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
25	API CAr edited	\N	2	2	2	3	2	6	1	Yes	1	2	decription	\N	2020-12-07 13:57:08	2500000	1500000	\N	\N	2016	3	4	402	350	402	0	0	0	0	\N	\N	1	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
24	API CAr	\N	2	2	2	3	2	1	1	Yes	4	2	decription	\N	2020-12-10 06:11:14	2500000	1500000	0	\N	2015	3	4	402	350	402	0	0	0	0	4	4	0	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
30	Bmw m3	\N	1	1	2	1	1	6	4	Yes	2	2	Bmw m3 coupe	\N	2020-12-08 11:06:06	10000	156789	0	\N	2020	1	1	402	20	402	0	0	0	0	\N	\N	0	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
38	BMW	\N	1	1	2	3	2	6	1	Yes	4	2	<p>decription</p>	\N	2020-12-11 05:03:01	65000000	1500000	0	1	2016	3	4	402	350	402	0	0	0	5	4	6	0	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
13	M3	m3 new	5	3	1	1	2	3	1	No	4	2	<p>This is new model</p>	<p>This is a new modelk olkjoef;w;knflnkl</p>	2020-12-12 09:36:10	15000	4500	0	1	2019	1	3	\N	16	\N	0	0	0	1	4	5	0	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
29	BMW	\N	1	1	2	3	1	6	1	Yes	4	2	<p>decription</p>	\N	2020-12-16 11:54:47	65000000	1500000	0	1	2016	3	4	402	350	402	0	0	0	5	4	6	0	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
17	ALFA ROMEO STELVIO TOYOTA	الفا روميو ستيلفيو تويوتا	1	1	1	2	2	6	10	Does not apply	4	2	<p>Toyota car price starts at Rs 7.08 Lakh for the cheapest model which is Glanza and the price of most expensive model, which is Vellfire starts at Rs 83.54 Lakh. Toyota offers 7 car models in India, including 4 cars in SUV/MUV category, 2 cars in Sedan category, 1 car in Hatchback category.</p>	<p>يبدأ سعر سيارة تويوتا من 7.08 روبية لكح لأرخص طراز وهو جلانزا وسعر أغلى موديل وهو فيل فاير يبدأ من 83.54 روبية لكح. تقدم تويوتا 7 موديلات سيارات في الهند ، منها 4 سيارات من فئة SUV / MUV ، سيارتان من فئة سيدان ، سيارة واحدة في فئة هاتشباك.</p>	2020-12-08 08:41:41	15000	22000	1	1	2011	1	2	404	19	404	1	0	0	3	4	5	0	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
32	API CAr edited	\N	1	1	2	3	4	4	1	Yes	4	2	decription	\N	2020-12-11 05:33:17	65000000	1500000	0	\N	2015	3	4	402	350	402	0	0	0	0	4	4	0	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
39	Volvo	\N	1	1	2	3	2	6	1	Yes	4	2	decription	\N	2020-12-11 09:02:39	65000000	1500000	0	\N	2016	3	4	402	350	402	0	0	0	0	4	6	0	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
33	zfvzfzf	\N	2	2	2	5	3	4	5	Yes	4	1	adadrfafa. Sfsfsfsfsfsf adasdad aidghiauhdiahdihaidhiahdiaihdiuahdiuhaiudhiiuahduihaiudsh iuahdiuahduiha aiuuhfiuahdfiuh iahdfuihaiudhiahdiuhaiuh iuahdiuahiduhaiu	\N	2020-12-10 06:09:47	45	525	0	\N	2015	2	4	402	350	402	0	0	0	5	4	4	0	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
55	Toyota	\N	5	3	1	1	1	12	10	Yes	18	2	Innova crysta good in condition ,smooth drive	\N	2020-12-19 11:55:15	5000	1023025	0	\N	2015	1	1	414	350	414	0	0	0	0	4	4	0	4	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
42	Toyota Innova Crysta	TOYOTA INNOVA CRYSTA	5	4	2	3	1	10	10	No	4	1	innova crysta with new condition	INNOVA CRYSTA WITH NEW CONDITION	2020-12-16 10:47:34	60000	51000	0	1	2017	2	3	404	20	404	0	0	0	1	4	6	0	21	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
57	sfsfsfsfsfsf	\N	2	5	3	5	3	4	3	Yes	21	1	Sfsfsfsfsfsf	\N	2020-12-23 15:50:37	6469456416541654	6465464654646	0	\N	2015	4	2	414	350	414	0	0	0	0	4	4	0	4	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
46	Volvo	\N	1	1	2	3	2	4	1	Yes	18	2	decription	\N	2020-12-23 15:33:45	65000000	1500000	0	\N	2015	3	4	402	350	402	0	0	0	0	4	4	0	4	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
41	jhghghg	jhgjhgjhg	5	3	2	2	5	8	6	Yes	4	1	fjfhjhfjhfjhfjhjh	hvhjjhghgkhgkg	2020-12-13 12:18:26	987	340000	0	1	2017	2	3	407	56	407	0	0	0	1	4	4	0	19	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
47	Volvo	\N	1	1	2	3	2	6	1	Yes	4	2	decription	\N	2020-12-19 07:16:53	65000000	1500000	0	\N	2016	3	4	402	350	402	0	0	0	0	4	6	0	18	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
48	Volvo	\N	1	1	2	3	2	6	1	Yes	4	2	decription	\N	2020-12-19 07:17:10	65000000	1500000	0	\N	2016	3	4	402	350	402	0	0	0	0	4	6	0	18	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
43	2020 Audi A7 for sale	\N	2	2	2	1	2	4	6	Yes	18	2	<p>Ever since its introduction to the U.S. in 2012, the Audi A7 has been a bit of a curiosity. It&#39;s based on Audi&#39;s A6 midsize sedan but has a sleeker profile and a hatchback design instead of a traditional trunk, essentially gaining more style and practicality in exchange for less rear headroom. Untraditional as it may be, the A7 has found enough of an audience for Audi to keep it going, with the second-generation car debuting just last year.</p>	\N	2020-12-24 13:21:25	200002	25000	0	\N	2015	1	5	412	350	412	0	0	0	2	4	4	1	4	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
51	Volvo	\N	1	1	2	3	2	6	1	Yes	4	2	decription	\N	2020-12-19 07:19:54	65000000	1500000	0	\N	2016	3	4	402	350	402	0	0	0	0	4	6	1	18	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
49	Volvo	\N	1	1	2	3	2	6	1	Yes	4	2	decription	\N	2020-12-19 07:19:26	65000000	1500000	0	\N	2016	3	4	402	350	402	0	0	0	0	4	6	0	18	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
58	Baleno	\N	6	6	3	2	6	8	8	Choose Warranty	26	1	Good Condition.	\N	2020-12-28 07:59:44	2503	7859621	0	\N	2015	2	4	414	350	414	0	0	0	0	4	4	0	12	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
52	BMW	\N	1	1	2	1	8	12	10	Yes	21	2	Good Condition	\N	2020-12-19 07:27:16	742	785965235	0	\N	2015	4	1	414	350	414	0	0	0	0	4	4	0	4	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
35	Audi Q	\N	2	2	2	4	4	5	4	Yes	4	2	<p>Testing car</p>	\N	2020-12-16 11:52:26	52	25000	0	1	2015	1	2	402	350	402	0	0	0	5	4	4	1	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
20	TATA Tiscon	TATA Tiscon	1	1	1	3	1	5	7	No	10	2	<p>Electric Sunroof, Rear AC vents, Cruise Control, Petrol and Diesel Engine, Automatic More. Book The All New Nexon Today With Just A Click Of The Mouse. iRA Connected Tech. Natural Voice Tech. ESP as Standard. Connected Car Safety. 16" Diamond-Cut Alloys.</p>	<p>Electric Sunroof, Rear AC vents, Cruise Control, Petrol and Diesel Engine, Automatic More. Book The All New Nexon Today With Just A Click Of The Mouse. iRA Connected Tech. Natural Voice Tech. ESP as Standard. Connected Car Safety. 16" Diamond-Cut Alloys.</p>	2020-12-17 11:03:02	6000	900000	1	1	2019	2	2	404	15	404	0	0	0	4	4	5	0	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
54	BMW	\N	1	1	1	1	2	12	10	Yes	21	2	Good in condition.	\N	2020-12-19 10:39:30	200	78956230	0	\N	2015	1	1	403	350	403	0	0	0	0	4	4	0	4	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
56	Toyota Avanza	\N	5	5	1	3	2	6	10	No	4	2	<p>World&#39;s largest auto manufacturer, Toyota Motors planning to launch Toyota Avanza in the month of September or October 2011.</p>	\N	2020-12-29 13:45:03	2500	30000	1	1	2020	2	3	412	15	412	1	1	0	3	4	6	1	21		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
44	INFINITI Q50 LUXURY 2.0T	\N	6	6	2	1	2	4	4	Yes	21	2	The Around View Monitor elevates your parking perspective, so you can see more clearly as you maneuver in even the tightest spaces. With Moving Object Detection, you’re instantly alerted if something enters your vehicle’s surrounding area.	\N	2020-12-26 02:27:19	20000	10000	0	\N	2015	2	2	412	350	412	0	0	0	2	4	4	1	4	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
34	Audi Q	\N	2	2	2	1	2	4	7	No	23	2	<p>Sfsfsfsfsfsf fasfsdtgre</p>	\N	2020-12-23 15:34:54	585582	50000	0	\N	2015	4	2	402	350	402	0	0	0	5	4	4	0	4	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
50	Volvo	\N	1	1	2	3	2	6	1	Yes	4	2	decription	\N	2020-12-19 07:19:38	65000000	1500000	0	\N	2016	3	4	402	350	402	0	0	0	0	4	6	1	18	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
40	test car title	\N	2	2	3	5	5	4	2	Choose Warranty	4	1	Sfsfsfsfsfsf adidas adada a Staffa adaiaghiudhiuah diuhaiuh duiiuaidhiahdfia aihfiuahdufihauidf our iuahfiuhauifhaiu aihfiuahfdiu iuuhafiuhaiuf ioahfiahoidhao aohfohaofiiaoaoihfoihaofaofhoaho.	\N	2020-12-11 09:16:21	4545215	4.58252555255556526	0	\N	2015	2	1	402	350	402	0	0	0	0	4	4	1	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
53	SAUDI specs	\N	1	1	1	1	2	12	2	Yes	26	2	good car 2019 model single owner	\N	2020-12-24 12:51:02	50000	120000	0	\N	2015	1	2	412	350	412	0	0	0	2	4	4	1	12	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
19	Maruthi ZEN	Maruthi ZEN	1	1	1	3	11	3	6	Does not apply	4	1	<p>Maruti Zen was available at Rs 3.40 Lakh in New Delhi (ex-showroom). Read Zen Reviews, view Mileage, Images, Specifications, Variants Details & get Zen</p>	<p>Maruti Zen was available at Rs 3.40 Lakh in New Delhi (ex-showroom). Read Zen Reviews, view Mileage, Images, Specifications, Variants Details & get Zen</p>	2020-12-17 11:03:41	60000	70000	1	1	2012	1	5	404	21	404	1	0	0	4	4	5	0	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
18	Huyndai i10	Huyndai i10	2	2	2	3	3	10	7	No	4	2	<p>Grand i10 NIOS with 65% Strong Body, Dual Airbags, ABS, Wireless Charger & Premium Sound. Benefits Upto 25,000*. Stylish Projector & Fog Headlamps, Shark Fin Antenna, Alloy Wheels. Geo-fence Alert. Auto Crash Notification.</p>	<p>جراند i10 NIOS بهيكل قوي بنسبة 65٪ ووسائد هوائية مزدوجة ونظام ABS وشاحن لاسلكي وصوت ممتاز. الفوائد تصل إلى 25000 *. جهاز عرض أنيق ومصابيح أمامية للضباب ، هوائي زعنفة القرش ، عجلات ألمنيوم. تنبيه سياج جغرافي. إخطار الأعطال التلقائي.</p>	2020-12-17 11:04:49	25000	60000	1	1	2008	3	4	404	16	404	1	0	0	3	4	5	0	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
15	ASTON MARTIN VANQUISH	أستون مارتن فانكويش	1	1	1	3	2	6	10	Does not apply	4	2	<p>Honda had a strong Formula 1 presence in the 1980’s, having been the engine provider for McLaren. This gave them the opportunity to utilize the expertise of the legendary Ayrton Senna to develop a new supercar. The result was the Honda NSX.</p>	<p>كان لهوندا حضور قوي في الفورمولا 1 في ثمانينيات القرن الماضي ، بعد أن كانت مزود محركات ماكلارين. وقد منحهم ذلك الفرصة للاستفادة من خبرة الأسطوري أيرتون سينا لتطوير سيارة خارقة جديدة. وكانت النتيجة هوندا NSX.</p>	2020-12-22 07:36:10	15000	19000	1	1	2001	1	3	404	20	401	0	0	0	1	4	5	0	18		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
59	Volvo	\N	1	1	2	3	2	6	1	Yes	4	2	decription	\N	2020-12-28 12:48:53	65000000	1500000	0	\N	2016	3	4	402	350	402	0	0	0	0	4	6	0	18	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
61	Volvo	\N	1	1	2	3	2	6	1	Yes	4	2	decription	\N	2020-12-28 13:13:24	65000000	1500000	0	\N	2016	3	4	412	350	412	0	0	0	0	4	6	1	18	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
21	Audi Q3 for Sale	Maruti Suzuki NEXA Baleno	2	2	1	3	3	10	6	Does not apply	4	2	<p>Striking Bold Exteriors, Premium Interiors, Innovative Features. Book a Test Drive today! India&#39;s first premium hatchback with Progressive Next Generation Smart Hybrid Technology. Aggressive Front Bumper. Smartplay Studio. Two-Tone Premium Interior.</p>	<p>Striking Bold Exteriors, Premium Interiors, Innovative Features. Book a Test Drive today! India&#39;s first premium hatchback with Progressive Next Generation Smart Hybrid Technology. Aggressive Front Bumper. Smartplay Studio. Two-Tone Premium Interior.</p>	2021-01-01 13:01:50	70000	750000	1	1	2010	3	2	404	16	404	1	1	0	1	4	5	0	21		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
68	Car Boom	\N	1	1	2	2	4	8	5	Yes	4	1	<p>testing out my car for the day i was a great night and i is a good morning i will i you have an awesome night with you today love u you u is a great time of my day and my birthday and my family is a good morning</p>	\N	2021-01-01 12:37:25	15000	450000	1	1	2015	2	4	428	350	428	0	0	0	3	4	4	0	21		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
60	Innova	\N	5	3	2	1	1	12	10	Yes	4	1	Jdnfdjhfjhfdjhdjh	\N	2020-12-28 13:02:03	5200	862525	0	\N	2015	1	1	412	350	412	0	0	0	0	4	4	1	18	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
66	My Car	\N	1	1	1	4	6	4	2	No	4	2	<p>test Description</p>	\N	2021-01-01 12:41:35	5000	250000	1	1	2015	2	2	428	350	428	0	0	0	1	4	4	0	21		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
65	new Model	\N	2	2	2	5	14	12	5	Yes	12	2	<p>Carrkjkjkhjugyfgfg</p>	\N	2020-12-29 05:10:35	230301	200000	1	1	2015	1	1	414	350	414	0	0	0	2	4	4	0	26		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
64	Sports Car	\N	1	1	2	5	2	12	2	Yes	4	2	<p>New sports. car perfect inside nad outside</p>	\N	2020-12-29 13:38:28	2000	12302600	1	1	2015	1	1	414	350	414	0	0	0	1	4	4	0	21		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
69	Audi Green for Sale	\N	2	2	3	4	9	8	8	Yes	4	1	<p>yes we are on our side and we are not getting a good day to go and get it to the day yup and we will be home the last day i will you be home next time you are in town i will be fun day</p>	\N	2021-01-01 12:48:30	2500	250000	1	1	2015	4	5	428	350	428	1	0	0	2	4	4	0	21		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
71	BMX X6	\N	1	1	2	1	6	8	5	No	4	3	yes we r was a great day for the one more night i is it a great day i was the day	\N	2020-12-30 06:38:53	8079	2500000	0	\N	2015	2	5	428	350	428	0	0	0	0	4	4	1	18	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
73	BMX X6	\N	1	1	2	1	6	8	5	No	4	3	<p>yes we r was a great day for the one more night i is it a great day i was the day</p>	\N	2020-12-30 08:51:38	8079	2500000	0	1	2015	2	5	428	350	428	0	0	0	1	4	4	1	18		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
72	BMX X6	\N	1	1	2	1	6	8	5	No	4	3	<p>yes we r was a great day for the one more night i is it a great day i was the day</p>	\N	2020-12-30 08:52:10	8079	2500000	0	1	2015	2	5	428	350	428	0	0	0	1	4	4	1	18		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
63	foggy	\N	1	1	1	4	4	6	6	Does not apply	4	1	Fcgggggggfvgbfvhbvhgnjbnj	\N	2020-12-28 13:34:44	55555	452525	0	\N	2015	4	2	422	350	422	0	0	0	0	4	4	0	18	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
62	high	\N	1	1	1	1	2	12	6	Does not apply	12	1	Hjmmnmcvbbbvghfgfgf	\N	2020-12-28 15:14:47	51255	52245	0	\N	2015	4	5	412	350	412	0	0	0	0	4	4	0	26	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
70	Audi for Sale	\N	2	2	3	5	3	8	7	Yes	12	1	<p>yes i&#39;m was my morning i is a good day for xcode you have fun with you guys and we are having some great next</p>	\N	2021-01-01 12:44:32	8000	500000	1	1	2015	3	5	428	350	428	0	0	0	2	4	4	0	26		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
84	Ford Ria	\N	6	6	3	2	5	6	6	Does not apply	12	2	<p>Ok eye ecall eand eand eand ethe eis wueiwieueuee</p>	\N	2021-01-01 11:23:29	2000	10000	1	1	2015	4	2	432	350	432	0	0	0	2	4	4	0	26		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
86	Audi for exchange	\N	2	2	3	2	6	8	6	Does not apply	12	1	<p>Haha uwywuwi and the post office will eue wyw w</p>	\N	2021-01-01 15:34:02	2000	200	1	1	2015	2	2	442	350	442	0	0	0	3	4	4	0	26		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
77	BMW M3 Coupe	\N	1	1	2	4	2	6	4	Yes	2	2	BMW M3 Coupe	\N	2020-12-30 13:30:01	1000	250000	0	\N	2020	1	1	424	20	424	0	0	0	0	\N	\N	0	2	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
76	Volvo	\N	1	1	2	3	2	6	1	Yes	4	2	decription	\N	2020-12-30 13:26:49	65000000	1500000	0	\N	2016	3	4	424	350	424	0	0	0	0	4	6	1	2	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
82	Audi for Sale	\N	2	2	2	2	3	5	4	Does not apply	12	1	<p>Hdhd morning wsir and wueiwiuwuwuwuuwiwuwuiwiwibyheuwbsis</p>	\N	2021-01-01 02:07:27	2000	20000	1	1	2015	2	2	432	350	432	0	0	0	3	4	4	0	26		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
75	Car Global	\N	2	5	2	1	4	4	7	No	4	1	<p>your message will you get the message i will i the last one day i will not fall be my way back from my house in my own place with the app for a while but it&#39;s not like it was just for the price</p>	\N	2020-12-31 11:13:10	5000	850000	0	\N	2015	1	2	428	350	428	0	0	0	4	4	4	0	21	its title	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
79	Test Car	\N	1	1	3	5	3	4	5	Yes	4	1	<p>test</p>	\N	2021-01-01 05:23:27	50	5000	0	\N	2015	1	4	428	350	428	0	0	0	4	4	4	0	19		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
74	BMX X6	\N	1	1	2	1	6	4	5	No	4	3	<p>yes we r was a great day for the one more night i is it a great day i was the day</p>	\N	2021-01-01 05:42:42	8079	2500000	0	\N	2015	2	5	428	350	428	0	0	0	2	4	4	0	18		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
90	Audi A7	\N	2	5	3	1	2	4	10	Yes	4	2	<p>This is a demo car.</p>	\N	2021-01-09 08:43:45	100000	100000	1	1	2021	1	2	1	12	444	1	0	0	1	4	4	0	21		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
85	Dheeraj's Car	\N	2	2	3	5	4	4	4	No	4	1	<p>my car is awesome</p>	\N	2021-01-01 11:37:07	2800	4000000	1	1	2015	2	2	437	350	437	0	0	0	3	4	4	1	18		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
78	Ford for Sale	\N	2	2	3	4	5	4	5	No	4	1	<p>Yes pls eyeyeyueu pls fix pls ping more details pls pls fix pls ping more updates and add me to iOS developer iOS pls ping me when ur click</p>	\N	2021-01-01 12:45:35	20000	2000	1	1	2015	4	5	432	350	432	0	0	0	4	4	4	0	18		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
89	Audi A7	\N	2	5	1	4	2	6	4	Yes	4	2	best of learning and smart ways of learning and smart ways of learning and smart ways of learning and smart ways of learning and smart ways of	\N	2021-01-02 09:25:06	1000	100000	1	\N	2020	1	1	423	20	423	0	0	0	1	\N	\N	0	21	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
95	Auto Car 3	\N	1	1	2	2	4	6	8	Does not apply	4	2	descasda asdasda dadas	\N	2021-01-25 11:14:58	0	2500000	0	2	2018	3	4	446	2.0	446	0	0	0	4	5	8	1	20	\N	1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
93	Auto Car	\N	1	1	2	1	4	8	6	Expired	4	1	desc	\N	2021-01-25 11:05:05	350000	5000000	0	1	2018	3	5	446	2.0	446	0	0	0	3	4	6	1	23	\N	1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
83	Jimny Maruthi Suzuki 2020	\N	1	1	2	3	2	6	1	Expired	4	2	decription	\N	2021-02-02 09:45:44	10000	6000	0	2	2016	3	4	404	350	404	0	0	0	2	4	6	1	18	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
94	Auto Car 2	\N	5	3	1	2	7	8	5	Does not apply	4	1	description	\N	2021-01-25 11:07:36	350000	1500200	0	1	2017	2	5	446	2.0	446	0	0	0	2	2	8	1	24	\N	1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
98	AUDI Q5	\N	2	2	1	1	1	6	10	Does not apply	4	2	<p>This is Test AUDI Q5</p>	\N	2021-01-28 08:20:16	0	104530	1	2	2021	1	1	445	10	445	0	0	0	3	4	4	0	21		1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
109	BRAND NEW INFINITY Q50 2015	\N	6	6	1	5	6	6	10	Expired	4	2	<p>this is about description</p>	\N	2021-02-04 11:49:56	0	1000	1	2	2015	1	2	461	20	461	1	0	0	4	4	6	0	23		1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
101	BMW X7	\N	1	1	1	1	1	6	9	Does not apply	4	2	This is test car BMW X7	\N	2021-01-28 08:07:54	0	150000	1	2	2021	1	1	447	10	447	0	0	0	3	4	4	0	21		1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
105	AUDI Q6	\N	2	8	2	1	1	4	10	Does not apply	4	2	Audi Q6 is expected to be launched in India soon. Check Q6 Specs, see images, colours and more....	\N	2021-02-05 02:20:09	0	120000	0	2	2021	1	1	447	11	447	0	0	0	3	4	4	0	21	\N	1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
104	BMW X7	\N	1	7	1	1	1	4	10	Does not apply	4	2	The X7 by contrast is about luxury. It takes themes from the facelifted 7 Series and the 8er, to make BMW’s three-flagship fleet. They want us to see this top-end trio as a separate high-end luxury series.	\N	2021-01-28 08:14:56	0	100000	1	2	2021	1	1	445	10	445	0	0	0	3	4	4	0	21	\N	1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
100	AUDI Q5	\N	2	2	1	1	2	4	10	Expired	4	2	This is test Audi q5	\N	2021-01-28 08:15:29	100	100000	1	2	2016	1	1	445	10	445	0	0	0	3	4	4	0	21		1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
110	AUDI Q7	\N	2	10	1	1	2	6	10	Does not apply	4	2	This is an Audi Q7	\N	2021-02-06 09:17:14	0	100000	1	2	2021	1	1	448	10	448	0	0	0	3	4	4	0	21	\N	1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
31	Bmw	\N	2	2	2	4	2	6	2	Yes	4	1	<p>test</p>	\N	2020-12-16 11:53:47	12345	123445	0	1	2020	1	1	402	20	402	0	0	0	5	4	4	1	\N	\N	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
106	AUDI Q5	\N	2	2	1	1	1	4	10	Does not apply	4	2	The Audi Q5 is a series of compact luxury crossover SUVs produced by the German luxury car manufacturer Audi from 2008. The original first-generation (Typ 8R) model was the third member of the B8 family to be released after the Audi A5 and fourth-generation A4, all being based on the Audi MLB platform.	\N	2021-01-28 08:12:15	1001	100000	1	2	2021	1	1	448	10	448	0	0	0	3	4	4	0	21		1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
107	BMW X7	\N	1	7	1	1	2	6	10	Does not apply	4	2	THIS IS BLACK BMW X7	\N	2021-02-01 08:57:03	0	100	1	2	2021	1	1	454	10	454	0	0	0	3	4	4	0	21	\N	1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
102	BMW X7	\N	1	1	1	1	1	6	9	Does not apply	4	2	this is a demo car	\N	2021-01-28 08:13:26	0	10300	1	2	2021	1	1	448	10	448	0	0	0	1	4	4	0	21		1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
108	good condition bmw	\N	1	1	1	1	1	6	3	Does not apply	4	2	private car under one driver	\N	2021-02-01 09:51:03	1000	100	1	1	2016	2	2	453	10000	453	0	0	0	2	4	4	0	21	\N	1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
81	Innova Crysta for Sale	\N	5	5	1	3	7	10	10	Expired	4	1	<p>Maruti Suzuki Jimny is a SUV/MUV which is expected to launch in India in Mar 2021 in the expected price range of ₹ 7.00 - 11.00 Lakh. ₹ 7.00 - 11.00 LakhEstimated Price. When to Expect : March 2021 (Tentative)</p>	\N	2021-01-26 11:41:23	25000	2000	1	1	2020	1	2	1	15	420	1	1	0	1	4	10	0	23	Maruthi Jimny	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
111	Bugaatti	\N	1	1	1	1	9	10	9	Expired	4	1	<p>asdasdas dasdasdasd</p>	\N	2021-02-23 07:25:38	10000	9999	1	1	2005	2	3	1	15	447	1	0	0	1	4	6	0	18		0	2	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
112	Rolls Royce	\N	1	1	1	6	5	10	5	Under Warranty	4	2	<p>Test description</p>	\N	2021-05-06 02:59:15	6000	1200	0	1	2021	3	2	1	1500	468	1	1	0	3	3	6	0	25	Rolls Royce	0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
113	Honda CB Shine	\N	7	\N	\N	\N	\N	\N	\N	Does not apply	4	\N	<p>bike description</p>	\N	2021-05-06 03:17:15	1500	123123	0	2	2021	\N	\N	1	\N	468	1	1	0	0	\N	\N	0	19	Honda	0	1	951623487	1	\N	Dubai	3	2	\N	\N	\N	1
114	TATA Truck	\N	9	16	\N	7	\N	10	8	Does not apply	4	\N	<p>Test description</p>	\N	2021-05-06 03:20:02	95621	6000	0	3	2021	3	2	1	\N	468	1	1	0	0	\N	\N	0	18	TATA	0	1	9562310784	4	\N	Dubai	\N	\N	6000	\N	\N	1
115	Boat	\N	11	\N	\N	\N	\N	\N	\N	Does not apply	4	\N	<p>adasdasdasdasd</p>	\N	2021-05-06 03:22:19	\N	6000	0	4	\N	\N	\N	1	\N	468	1	1	0	0	\N	\N	0	23	Boat	0	1	965231470	\N	\N	Dubai	\N	\N	\N	\N	6 Feet	1
117	asdasdasd	\N	5	3	2	2	5	4	5	Does not apply	4	1	<p>dfgdfgdfgdfg</p>	\N	2021-06-28 04:48:55	1500	15000	0	1	2010	2	5	1	15	456	1	0	0	3	4	10	0	23		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
118	asdasdasd	\N	5	3	2	2	5	4	5	Does not apply	4	1	<p>dfgdfgdfgdfg</p>	\N	2021-06-28 04:49:28	1500	15000	0	1	2010	2	5	1	15	456	1	0	0	3	4	10	0	23		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
119	asdasdasd	\N	5	3	2	2	5	4	5	Does not apply	4	1	<p>dfgdfgdfgdfg</p>	\N	2021-06-28 04:50:12	1500	15000	0	1	2010	2	5	1	15	456	1	0	0	3	4	10	0	23		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
99	AUDI Q6	\N	2	2	2	1	1	5	9	Expired	4	2	<p>this is test AUDI Q7</p>	\N	2021-01-28 08:19:40	100	14500	1	2	2018	2	3	445	10	445	0	0	0	3	4	4	0	21		1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
116	test car	\N	5	5	1	8	3	3	1	Does not apply	4	2	<p>sdfsdfsdf</p>	\N	2021-06-28 04:47:21	12000	1600	0	\N	2022	2	4	1	1000	456	1	0	0	2	4	6	0	18		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
103	Alto 123	\N	1	1	2	1	3	6	7	Expired	4	1	description	\N	2021-07-09 05:27:37	350000	5000000	0	1	2016	2	3	452	2.0	452	0	0	0	2	3	11	1	19	\N	1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
122	KTM Duke 2022	\N	13	\N	\N	\N	\N	\N	\N	Under Warranty	4	\N	test KTM Description	\N	2021-07-09 12:35:50	1000	6666	1	\N	2022	\N	\N	452	\N	452	0	0	0	0	\N	\N	0	23	\N	1	1	9659851447	2	1	Test	3	2	\N	\N	\N	2
124	OCEAN SEA BOAT 2022	\N	11	\N	\N	\N	\N	\N	\N	Does not apply	4	\N	<p>Test Description about ocean boats</p>	\N	2021-07-09 12:49:46	\N	6666	1	\N	\N	\N	\N	452	\N	452	1	0	0	0	\N	\N	0	23		1	1	9659851447	\N	\N	Dubai	\N	3	\N	6 Years 6 Months	6 Meters 4 Meter Width	4
123	TATA 407 2020	\N	9	16	\N	7	\N	6	6	Does not apply	4	\N	<p>sdfsdfsdfsdfsdf</p>	\N	2021-07-09 12:41:02	1000	6666	1	\N	2022	8	1	452	\N	452	1	0	0	0	\N	\N	0	23		1	1	9865471230	4	\N	test location	\N	\N	6 Ton	\N	\N	3
120	TATA TRUCKS	\N	9	16	\N	7	\N	8	4	Does not apply	4	\N	<p>The vehicles are fitted with a new three-axis adjustable steering column. This enables drivers to adopt the driving position that suits them best, tailored to their morphology, mission requirements or personal preferences. The column is adjusted using a single foot control to set both the position and the tilt of the steering wheel. Adjustment with both hands on the wheel and instant locking ensures both precision and safety. In addition, the Neman on the column has been replaced by a start button.</p>	\N	2021-07-09 11:57:31	677	20000	1	\N	2021	7	1	452	\N	452	0	0	0	0	\N	\N	0	21		1	1	5858585	6	\N	Locate your vehicle (optional )	\N	\N	ttttyuu	\N	\N	3
125	Ford 2022 Brand New Model	\N	4	24	2	3	1	6	6	Under Warranty	4	1	<p>test description</p>	\N	2021-07-10 05:15:21	0	4444	1	2	2022	3	4	1	20	452	1	0	0	2	4	6	0	23		0	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
127	Truck Mini 2022 New Brand Model	\N	9	17	\N	7	\N	6	7	Under Warranty	4	\N	<p>sdsdfsdfsdfsdfsdf</p>	\N	2021-07-10 05:19:15	125	4444	1	0	2022	7	1	1	\N	452	1	0	0	0	\N	\N	0	21		0	1	9876543210	4	\N	sdfsdfsdf	\N	\N	12312	\N	\N	3
128	Ocean Boats New Model	\N	11	\N	\N	\N	\N	\N	\N	Under Warranty	4	\N	<p>sdfsfdsdfsdfsdf</p>	\N	2021-07-10 05:27:27	\N	5555	1	2	\N	\N	\N	1	\N	452	1	0	0	0	\N	\N	0	19		0	1	9514876230	\N	\N	sfsdfs sf df	\N	1	\N	1 Month	22 feet	4
126	Ducati Bike 2022 Brand New	\N	8	14	\N	\N	\N	\N	\N	Under Warranty	4	\N	<p>test description</p>	\N	2021-07-10 05:06:18	0	4444	1	0	2022	\N	\N	1	\N	452	1	0	0	0	\N	\N	0	23		0	1	9514876230	2	2	Abudabi	3	2	\N	\N	\N	2
96	Auto Car 4	\N	5	3	2	2	4	6	3	Does not apply	4	1	fdasda asdas d	\N	2021-01-25 11:19:09	350000	2500000	1	1	2018	3	5	446	2.0	446	0	0	0	5	3	6	0	21	\N	1	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1
\.


--
-- Name: cars_car_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('cars_car_id_seq', 128, true);


--
-- Data for Name: cart; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY cart (cart_id, user_id, product_id, product_attribute_id, order_placed, quantity, cart_created_date, anonimous_id, delivery_type, checkout_status, buy_now, seller_id, tailor_request, measurement_id, comment, cart_key) FROM stdin;
\.


--
-- Name: cart_cart_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('cart_cart_id_seq', 9647, true);


--
-- Data for Name: cart_user_attribute_value; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY cart_user_attribute_value (cart_user_attribute_value_id, cart_id, attribute_id, attribute_value_id, attribute_value, extra_price) FROM stdin;
\.


--
-- Name: cart_user_attribute_value_cart_user_attribute_value_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('cart_user_attribute_value_cart_user_attribute_value_id_seq', 11238, true);


--
-- Data for Name: cash_point_transaction; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY cash_point_transaction (cp_transaction_id, from_user_id, to_user_id, amount, otp, transfer_started_at) FROM stdin;
\.


--
-- Name: cash_point_transaction_cp_transaction_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('cash_point_transaction_cp_transaction_id_seq', 19, true);


--
-- Data for Name: cash_points; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY cash_points (cash_points_id, cp_user_id, cp_status, cp_date, used_earned_points, order_block_id, transfer_id, cp_description, coupon_id, invitee_user_id) FROM stdin;
\.


--
-- Name: cash_points_cash_points_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('cash_points_cash_points_id_seq', 249, true);


--
-- Data for Name: cash_points_transfer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY cash_points_transfer (cp_transfer_id, from_user_id, to_user_id, transfer_date, points_transfered, single_point_value) FROM stdin;
\.


--
-- Name: cash_points_transfer_cp_transfer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('cash_points_transfer_cp_transfer_id_seq', 7, true);


--
-- Data for Name: category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY category (category_id, category_name, category_language_code, category_status, category_created_date, category_updated_date, category_parent_id, category_icon, category_commission, category_app_icon, category_hot, category_banner_image, sort_order, meta_title, meta_keyword, meta_description, allow_product_listing, category_uid, category_app_action, measurement_required, category_gender, allow_attributes) FROM stdin;
1	Charcoal	1	1	2020-08-25 03:46:15	\N	0	316119.jpg	0	\N	0	444561.jpg	1			                                                    	1	CHARCOAL	1	0	\N	0
1	Charcoal	2	1	2020-08-25 03:46:15	\N	0	316119.jpg	0	\N	0	444561.jpg	1			                                                    	1	CHARCOAL	1	0	\N	0
2	firewood	1	1	2020-08-25 03:47:34	\N	0	810085.jpg	0	\N	0	586870.jpg	\N			                                                    	1	FIREWOOD	1	0	\N	0
2	firewood	2	1	2020-08-25 03:47:34	\N	0	810085.jpg	0	\N	0	586870.jpg	\N			                                                    	1	FIREWOOD	1	0	\N	0
3	Shisha Accesssories	1	1	2020-08-25 03:49:24	\N	0	847780.jpg	0	\N	0	981800.jpg	\N			                                                    	1	SHISHA_ACCESSSORIES	1	0	\N	0
3	Shisha Accesssories	2	1	2020-08-25 03:49:24	\N	0	847780.jpg	0	\N	0	981800.jpg	\N			                                                    	1	SHISHA_ACCESSSORIES	1	0	\N	0
\.


--
-- Data for Name: chat; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY chat (chat_id, reciever_id, sender_id, chat_message, chat_status, chat_started_time) FROM stdin;
\.


--
-- Name: chat_chat_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('chat_chat_id_seq', 1, false);


--
-- Data for Name: chat_messages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY chat_messages (id, sender_id, receiver_id, message, view, receiver_delete, sender_delete, report, type, lat, lon, date_added) FROM stdin;
\.


--
-- Name: chat_messages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('chat_messages_id_seq', 1, false);


--
-- Data for Name: city; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY city (city_name, city_language_code, city_status, city_created_date, city_id, city_country_id) FROM stdin;
Abu Dhabi	1	1	2020-08-14 06:11:24	18	4
Abu Dhabi	2	1	2020-08-14 06:11:24	18	4
Ajman	1	1	2020-08-14 06:11:41	19	4
Ajman	2	1	2020-08-14 06:11:41	19	4
Al Ain	1	1	2020-08-14 06:11:55	20	4
Al Ain	2	1	2020-08-14 06:11:55	20	4
Dubai	1	1	2020-08-14 06:12:07	21	4
Dubai	2	1	2020-08-14 06:12:07	21	4
Fujairah	1	1	2020-08-14 06:12:56	22	4
Fujairah	2	1	2020-08-14 06:12:56	22	4
Ras Al Khaimah	1	1	2020-08-14 06:13:24	23	4
Ras Al Khaimah	2	1	2020-08-14 06:13:24	23	4
Sharjah	1	1	2020-08-14 06:13:45	24	4
Sharjah	2	1	2020-08-14 06:13:45	24	4
Umm Al Quwain	1	1	2020-08-14 06:14:21	25	4
Umm Al Quwain	2	1	2020-08-14 06:14:21	25	4
Damam	1	1	2020-12-19 08:57:47	26	12
Damam	2	1	2020-12-19 08:57:47	26	12
riyadh	1	1	2021-06-12 10:01:13	27	12
riyadh	2	1	2021-06-12 10:01:13	27	12
jarman	1	1	2021-06-14 11:05:03	28	12
jarman	2	1	2021-06-14 11:05:03	28	12
\.


--
-- Data for Name: color; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY color (color_id, color_name, color_language_code, color_status, created_at) FROM stdin;
1	White	1	1	2020-09-05 06:04:21
1	White	2	1	2020-09-05 06:04:21
2	Black	1	1	2020-09-05 08:18:33
2	أسود	2	1	2020-09-05 08:18:33
3	Blue	1	1	2020-09-05 08:19:08
3	أزرق	2	1	2020-09-05 08:19:08
4	Brown	1	1	2020-09-05 08:20:07
4	بنى	2	1	2020-09-05 08:20:07
5	Burgundy	1	1	2020-09-05 08:21:45
5	بورجوندي	2	1	2020-09-05 08:21:45
6	Gold	1	1	2020-09-05 08:22:18
6	ذهب	2	1	2020-09-05 08:22:18
7	Grey	1	1	2020-09-05 08:22:58
7	اللون الرمادي	2	1	2020-09-05 08:22:58
8	Orange	1	1	2020-09-05 08:23:24
8	البرتقالي	2	1	2020-09-05 08:23:24
9	Green	1	1	2020-09-05 08:32:53
9	Green	2	1	2020-09-05 08:32:53
10	Purple	1	1	2020-09-05 08:33:39
10	Purple	2	1	2020-09-05 08:33:39
11	Silver	1	1	2020-09-05 08:34:17
11	Silver	2	1	2020-09-05 08:34:17
12	Tan	1	1	2020-09-05 08:35:26
12	Tan	2	1	2020-09-05 08:35:26
13	Teal	1	1	2020-09-05 08:35:54
13	Teal	2	1	2020-09-05 08:35:54
14	Yellow	1	1	2020-09-05 08:36:28
14	Yellow	2	1	2020-09-05 08:36:28
15	Red	1	1	2021-01-17 11:01:16
15	أحمر	2	1	2021-01-17 11:01:16
\.


--
-- Data for Name: config; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY config (config_key, config_value, config_status, created_date, updated_date) FROM stdin;
cash_point_earning_perc	15	0	2020-05-13 12:24:28	2020-05-13 12:24:50
default_shipping_charge	20	0	2020-05-13 12:24:28	2020-05-13 12:24:50
default_measurement_charge	20	0	2020-05-13 12:24:28	2020-05-13 12:24:50
cash_point_earning_perc	10	0	2020-05-13 12:24:50	2020-05-13 12:33:44
default_shipping_charge	20	0	2020-05-13 12:24:50	2020-05-13 12:33:44
default_measurement_charge	20	0	2020-05-13 12:24:50	2020-05-13 12:33:44
cash_point_earning_perc	10	0	2020-05-13 12:33:44	2020-05-13 12:58:42
default_shipping_charge	20	0	2020-05-13 12:33:44	2020-05-13 12:58:42
default_measurement_charge	20	0	2020-05-13 12:33:44	2020-05-13 12:58:42
user_invitation_earn_cash_points	1	0	2020-05-13 12:33:44	2020-05-13 12:58:42
cash_point_earning_perc	10	0	2020-05-13 12:58:42	2020-05-13 13:00:53
default_shipping_charge	20	0	2020-05-13 12:58:42	2020-05-13 13:00:53
default_measurement_charge	15	0	2020-05-13 12:58:42	2020-05-13 13:00:53
user_invitation_earn_cash_points	1	0	2020-05-13 12:58:42	2020-05-13 13:00:53
cash_point_earning_perc	10	0	2020-05-13 13:00:53	2020-05-13 13:10:02
default_shipping_charge	20	0	2020-05-13 13:00:53	2020-05-13 13:10:02
default_measurement_charge	20	0	2020-05-13 13:00:53	2020-05-13 13:10:02
user_invitation_earn_cash_points	1	0	2020-05-13 13:00:53	2020-05-13 13:10:02
cash_point_earning_perc	10	0	2020-05-13 13:10:02	2020-05-14 06:35:38
default_shipping_charge	10	0	2020-05-13 13:10:02	2020-05-14 06:35:38
default_measurement_charge	20	0	2020-05-13 13:10:02	2020-05-14 06:35:38
user_invitation_earn_cash_points	1	0	2020-05-13 13:10:02	2020-05-14 06:35:38
cash_point_earning_perc	10	0	2020-05-14 06:35:38	2020-05-14 06:35:57
default_shipping_charge	20	0	2020-05-14 06:35:38	2020-05-14 06:35:57
default_measurement_charge	10	0	2020-05-14 06:35:38	2020-05-14 06:35:57
user_invitation_earn_cash_points	1	0	2020-05-14 06:35:38	2020-05-14 06:35:57
cash_point_earning_perc	10	0	2020-05-14 06:35:57	2020-05-14 07:53:24
default_shipping_charge	20	0	2020-05-14 06:35:57	2020-05-14 07:53:24
default_measurement_charge	20	0	2020-05-14 06:35:57	2020-05-14 07:53:24
user_invitation_earn_cash_points	1	0	2020-05-14 06:35:57	2020-05-14 07:53:24
cash_point_earning_perc	1	0	2020-05-14 07:53:24	2020-05-14 07:58:47
default_shipping_charge	20	0	2020-05-14 07:53:24	2020-05-14 07:58:47
default_measurement_charge	20	0	2020-05-14 07:53:24	2020-05-14 07:58:47
user_invitation_earn_cash_points	1	0	2020-05-14 07:53:24	2020-05-14 07:58:47
cash_point_earning_perc	0.1	0	2020-05-14 07:58:47	2020-05-14 07:59:09
default_shipping_charge	20	0	2020-05-14 07:58:47	2020-05-14 07:59:09
default_measurement_charge	20	0	2020-05-14 07:58:47	2020-05-14 07:59:09
user_invitation_earn_cash_points	1	0	2020-05-14 07:58:47	2020-05-14 07:59:09
cash_point_earning_perc	0.5	0	2020-05-14 07:59:09	2020-05-14 07:59:27
default_shipping_charge	20	0	2020-05-14 07:59:09	2020-05-14 07:59:27
default_measurement_charge	20	0	2020-05-14 07:59:09	2020-05-14 07:59:27
user_invitation_earn_cash_points	1	0	2020-05-14 07:59:09	2020-05-14 07:59:27
cash_point_earning_perc	0.2	0	2020-05-14 07:59:27	2020-05-14 07:59:51
default_shipping_charge	20	0	2020-05-14 07:59:27	2020-05-14 07:59:51
default_measurement_charge	20	0	2020-05-14 07:59:27	2020-05-14 07:59:51
user_invitation_earn_cash_points	1	0	2020-05-14 07:59:27	2020-05-14 07:59:51
cash_point_earning_perc	0.15	0	2020-05-14 07:59:51	2020-05-14 08:00:02
default_shipping_charge	20	0	2020-05-14 07:59:51	2020-05-14 08:00:02
default_measurement_charge	20	0	2020-05-14 07:59:51	2020-05-14 08:00:02
user_invitation_earn_cash_points	1	0	2020-05-14 07:59:51	2020-05-14 08:00:02
cash_point_earning_perc	0.2	0	2020-05-14 08:00:02	2020-05-15 06:39:08
default_shipping_charge	20	0	2020-05-14 08:00:02	2020-05-15 06:39:08
default_measurement_charge	20	0	2020-05-14 08:00:02	2020-05-15 06:39:08
user_invitation_earn_cash_points	1	0	2020-05-14 08:00:02	2020-05-15 06:39:08
cash_point_earning_perc	15	0	2020-05-13 12:24:28	2020-05-13 12:24:50
default_shipping_charge	20	0	2020-05-13 12:24:28	2020-05-13 12:24:50
default_measurement_charge	20	0	2020-05-13 12:24:28	2020-05-13 12:24:50
cash_point_earning_perc	10	0	2020-05-13 12:24:50	2020-05-13 12:33:44
default_shipping_charge	20	0	2020-05-13 12:24:50	2020-05-13 12:33:44
default_measurement_charge	20	0	2020-05-13 12:24:50	2020-05-13 12:33:44
cash_point_earning_perc	10	0	2020-05-13 12:33:44	2020-05-13 12:58:42
default_shipping_charge	20	0	2020-05-13 12:33:44	2020-05-13 12:58:42
default_measurement_charge	20	0	2020-05-13 12:33:44	2020-05-13 12:58:42
user_invitation_earn_cash_points	1	0	2020-05-13 12:33:44	2020-05-13 12:58:42
cash_point_earning_perc	10	0	2020-05-13 12:58:42	2020-05-13 13:00:53
default_shipping_charge	20	0	2020-05-13 12:58:42	2020-05-13 13:00:53
default_measurement_charge	15	0	2020-05-13 12:58:42	2020-05-13 13:00:53
user_invitation_earn_cash_points	1	0	2020-05-13 12:58:42	2020-05-13 13:00:53
cash_point_earning_perc	10	0	2020-05-13 13:00:53	2020-05-13 13:10:02
default_shipping_charge	20	0	2020-05-13 13:00:53	2020-05-13 13:10:02
default_measurement_charge	20	0	2020-05-13 13:00:53	2020-05-13 13:10:02
user_invitation_earn_cash_points	1	0	2020-05-13 13:00:53	2020-05-13 13:10:02
cash_point_earning_perc	10	0	2020-05-13 13:10:02	2020-05-14 06:35:38
default_shipping_charge	10	0	2020-05-13 13:10:02	2020-05-14 06:35:38
default_measurement_charge	20	0	2020-05-13 13:10:02	2020-05-14 06:35:38
user_invitation_earn_cash_points	1	0	2020-05-13 13:10:02	2020-05-14 06:35:38
cash_point_earning_perc	10	0	2020-05-14 06:35:38	2020-05-14 06:35:57
default_shipping_charge	20	0	2020-05-14 06:35:38	2020-05-14 06:35:57
default_measurement_charge	10	0	2020-05-14 06:35:38	2020-05-14 06:35:57
user_invitation_earn_cash_points	1	0	2020-05-14 06:35:38	2020-05-14 06:35:57
cash_point_earning_perc	10	0	2020-05-14 06:35:57	2020-05-14 07:53:24
default_shipping_charge	20	0	2020-05-14 06:35:57	2020-05-14 07:53:24
default_measurement_charge	20	0	2020-05-14 06:35:57	2020-05-14 07:53:24
user_invitation_earn_cash_points	1	0	2020-05-14 06:35:57	2020-05-14 07:53:24
cash_point_earning_perc	1	0	2020-05-14 07:53:24	2020-05-14 07:58:47
default_shipping_charge	20	0	2020-05-14 07:53:24	2020-05-14 07:58:47
default_measurement_charge	20	0	2020-05-14 07:53:24	2020-05-14 07:58:47
user_invitation_earn_cash_points	1	0	2020-05-14 07:53:24	2020-05-14 07:58:47
cash_point_earning_perc	0.1	0	2020-05-14 07:58:47	2020-05-14 07:59:09
default_shipping_charge	20	0	2020-05-14 07:58:47	2020-05-14 07:59:09
default_measurement_charge	20	0	2020-05-14 07:58:47	2020-05-14 07:59:09
user_invitation_earn_cash_points	1	0	2020-05-14 07:58:47	2020-05-14 07:59:09
cash_point_earning_perc	0.5	0	2020-05-14 07:59:09	2020-05-14 07:59:27
default_shipping_charge	20	0	2020-05-14 07:59:09	2020-05-14 07:59:27
default_measurement_charge	20	0	2020-05-14 07:59:09	2020-05-14 07:59:27
user_invitation_earn_cash_points	1	0	2020-05-14 07:59:09	2020-05-14 07:59:27
cash_point_earning_perc	0.2	0	2020-05-14 07:59:27	2020-05-14 07:59:51
default_shipping_charge	20	0	2020-05-14 07:59:27	2020-05-14 07:59:51
default_measurement_charge	20	0	2020-05-14 07:59:27	2020-05-14 07:59:51
user_invitation_earn_cash_points	1	0	2020-05-14 07:59:27	2020-05-14 07:59:51
cash_point_earning_perc	0.15	0	2020-05-14 07:59:51	2020-05-14 08:00:02
default_shipping_charge	20	0	2020-05-14 07:59:51	2020-05-14 08:00:02
default_measurement_charge	20	0	2020-05-14 07:59:51	2020-05-14 08:00:02
user_invitation_earn_cash_points	1	0	2020-05-14 07:59:51	2020-05-14 08:00:02
cash_point_earning_perc	0.2	0	2020-05-14 08:00:02	2020-05-15 06:39:08
default_shipping_charge	20	0	2020-05-14 08:00:02	2020-05-15 06:39:08
default_measurement_charge	20	0	2020-05-14 08:00:02	2020-05-15 06:39:08
user_invitation_earn_cash_points	1	0	2020-05-14 08:00:02	2020-05-15 06:39:08
cash_point_earning_perc	1	0	2020-05-15 06:39:08	2021-01-26 15:26:31
default_shipping_charge	20	0	2020-05-15 06:39:08	2021-01-26 15:26:31
default_measurement_charge	20	0	2020-05-15 06:39:08	2021-01-26 15:26:31
user_invitation_earn_cash_points	1	0	2020-05-15 06:39:08	2021-01-26 15:26:31
cash_point_earning_perc	1	0	2020-05-15 06:39:08	2021-01-26 15:26:31
default_shipping_charge	20	0	2020-05-15 06:39:08	2021-01-26 15:26:31
default_measurement_charge	20	0	2020-05-15 06:39:08	2021-01-26 15:26:31
user_invitation_earn_cash_points	1	0	2020-05-15 06:39:08	2021-01-26 15:26:31
cash_point_earning_perc	1	0	2021-01-26 15:26:31	2021-01-27 05:07:27
default_shipping_charge	20	0	2021-01-26 15:26:31	2021-01-27 05:07:27
default_measurement_charge	20	0	2021-01-26 15:26:31	2021-01-27 05:07:27
user_invitation_earn_cash_points	1	0	2021-01-26 15:26:31	2021-01-27 05:07:27
used_car_km	1000	0	2021-01-26 15:26:31	2021-01-27 05:07:27
cash_point_earning_perc	1	1	2021-01-27 05:07:27	2021-01-27 05:07:27
default_shipping_charge	20	1	2021-01-27 05:07:27	2021-01-27 05:07:27
default_measurement_charge	20	1	2021-01-27 05:07:27	2021-01-27 05:07:27
user_invitation_earn_cash_points	1	1	2021-01-27 05:07:27	2021-01-27 05:07:27
used_car_km	1000	1	2021-01-27 05:07:27	2021-01-27 05:07:27
\.


--
-- Data for Name: contact_us; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY contact_us (id, name, email, mobile_number, message, date) FROM stdin;
1	fatima Ahmed	fatima.a2solution@gmail.com	971 568580823	Optional("This is test")	2019-11-11 16:11:12.959677
2	fatima Ahmed	fatima.a2solution@gmail.com	971 568580823	Optional("Test")	2019-11-11 16:11:30.422769
3	Sara	fatima.pramopack@gmail.com	971 5698705	test	2019-11-11 16:52:46.285016
4	SAJEER	sajeermohd@gmail.com	971 503247984	good	2019-11-15 17:11:06.134855
5	sdfsdf	oneplus@uk.com	971 956845684	sdfsdfsdfsdfsdf s	2019-11-16 17:31:12.200089
6	One Plus	oneplus@uk.com	971 956845684	esrewwe rwe rwe r er	2019-11-16 17:43:01.75762
7	asdasd	asdf@zdfsd.com	971 3534534534	sdfsdfsdfsdf sdf sdf sdf	2019-11-16 17:49:25.948323
8	erwer	suhas@gmail.com	971 4335354	sdfsfswerwrw	2019-11-19 16:06:46.551898
9	Fatima	fatima.a2solution@gmail.com	971 568580823	This is test	2019-11-29 11:26:24.534761
10	sff	anilnavis@gmail.com	971 23242342	zxvczxvzvxzxvxvvzvxzxvzxvzv	2019-11-30 04:50:02.858158
11	xcvvb	anilnavis@Gmail.com	971 4556809653	Optional(" Vbbcbcb n")	2019-11-30 05:32:59.455611
12	fghhh	ss@hh.com	971 57546466	Optional("Ffggghh")	2019-12-02 11:31:36.740562
13	sdfs	sinto@gmail.com	971 023432424	sfsfsfsfsf sdfsf s	2019-12-02 11:32:27.3089
14	asd	sinto@gmail.com	971 023432424	asdasdadsasdadad	2019-12-02 11:56:51.146026
15	Binoy	Binoy.a2solution@gmail.com	971 9539300866	Optional("Snajsisksnnssns")	2019-12-02 12:58:53.106878
16	sdhfb	sdsdf@gmail.com	91 987456989	sdfsdf	2020-01-16 05:44:48.1319
17	test namw	namet@gmail.com	91 987456989	mmmm nnnn  ooo	2020-01-16 05:45:50.212484
18	Nikhil Mohan	nikhil.a2solution@gmail.com	91 9809069391	Khiat contact_us api is working fine!!	2020-02-17 07:13:51.008537
19	Nikhil Mohan	nikhil.a2solution@gmail.com	91 9809069391	Khiat contact_us api is working fine!!	2020-02-17 07:15:21.344125
20	Nikhil Mohan	nikhil.a2solution@gmail.com	91 9809069391	Khiat contact_us api is working fine!!	2020-02-17 07:16:36.436382
21	Nikhil Mohan	nikhil.a2solution@gmail.com	91 9809069391	Khiat contact_us api is working fine!!	2020-02-18 05:47:03.065198
22	testtt	unniraja.a2solution@gmail.com	91 7012391453	testing content of this email	2020-02-18 06:58:52.466641
23	Dheeraj	dheeraj@khiat.com	91 8089332181	Testind contact us	2020-03-07 04:52:49.687483
24	Dheeraj	dheeraj@khiat.com	971 8089332181	contact us api working in iOS	2020-03-07 04:53:53.171373
25	Reo	reo@gmail.ckm	91 8089653218	fbcjfkgfnf	2020-03-07 06:37:27.493969
26	thddh	hdd@hdjd.hdj	971 64656464	hdhdhd	2020-03-07 11:46:59.532097
27	Fatima	fatima.a2solution@gmail.com	971 568580823	This is test	2020-03-16 07:56:24.217795
28	Fatima	fatima.a2solution@gmail.com	971 568580823	This is test	2020-03-17 06:49:24.486508
29	Ajeesh	ajeesh.a2solution@gmail.com	91 8086562359	Khiat contact_us api is working fine!!	2020-03-17 10:11:48.928433
30	Aju	vaisakhcv@a2solutions.com	200 343546	Behind Puranmal Factory	2020-03-17 10:26:21.11172
31	Arun 	aju@dispostable.com	200 432534654	testing from website	2020-03-17 10:33:46.298957
32	Ragav	ajeesh.a2solution@gmail.com	200 234233465	Behind Puranmal Factory	2020-03-17 11:16:10.559164
33	Ragav	ajeesh.a2solution@gmail.com	200 234233465	Behind Puranmal Factory	2020-03-17 11:17:13.119017
34	Ragav	ajeesh.a2solution@gmail.com	200 234233465	Behind Puranmal Factory	2020-03-17 11:20:58.319392
35	Ragav	ajeesh.a2solution@gmail.com	200 234233465	Behind Puranmal Factory	2020-03-17 11:21:42.336883
36	rtery	admin3214@whereto.com	200 55465677	tyryty ghfgh jhtyij	2020-03-17 11:28:05.695425
37	sfsdf	admin3214@whereto.com	200 4364565	cgvcfg fhfghgj yhtr	2020-03-17 11:30:03.796321
38	Riju	admin@admin.com	200 4235346	sfrgtry reyrtyt ytuytu yu	2020-03-17 11:49:47.304193
39	Sara	sara@gmail.com	971 56988889	test	2020-03-17 12:21:34.797702
40	Aji	aji@yopmail.com	971 335412350	This extra step shows that itÃ¢â‚¬â„¢s really you trying to sign in.Google LLC is an American multinational technology company that specializes in Internet-related services and products, Google LLC is an American multinational technology company that specializes in Internet-related services and products, which include online advertising technologies, search engine, cloud computing, software, and hardware. WikipediaGoogle LLC is an American multinational technology company that specializes in Internet-related services and products, which include online advertising technologies, search engine, cloud computing, software, and hardware. Wikipedia\n\nwhich include online advertising technologies, search engine, cloud computing, software, and hardware. Wikipedia\n\n	2020-03-18 05:33:25.164499
41	Aji	aji@yopmail.com	971 335412350	This extra step shows that itÃ¢â‚¬â„¢s really you trying to sign in.Google LLC is an American multinational technology company that specializes in Internet-related services and products, Google LLC is an American multinational technology company that specializes in Internet-related services and products, which include online advertising technologies, search engine, cloud computing, software, and hardware. WikipediaGoogle LLC is an American multinational technology company that specializes in Internet-related services and products, which include online advertising technologies, search engine, cloud computing, software, and hardware. Wikipedia\n\nwhich include online advertising technologies, search engine, cloud computing, software, and hardware. Wikipedia\n\n	2020-03-18 05:33:30.015438
42	\N	\N	 		2020-03-18 10:41:54.505087
43	\N	\N	 		2020-03-18 11:23:40.999736
44	\N	\N	 		2020-03-18 11:25:09.911743
45	\N	\N	 		2020-03-18 15:55:02.765124
46	aDaasdad	w@w.cpm	200 214124	sfsfasfaadadasdasd	2020-03-19 10:08:32.385612
47	dgsdgs	admin@admin.com	91 43473473	dhdxhdfhdhd	2020-03-19 11:55:02.232381
48	aji	aji@yopmail.com	971 9876543210	test message	2020-03-21 06:58:47.279208
49	\N	\N	 		2020-03-21 09:30:31.919069
50	\N	\N	 		2020-03-21 09:33:55.777579
51	Sara	fatima.a2solution@gmail.com	971 568580823	This is test	2020-03-21 12:13:53.274871
52	Sara	fatima.a2solution@gmail.com	971 568580823	This is test	2020-03-21 12:13:57.966057
53	Sara	fatyma.ahmed033@gmail.com	971 5685808233	This is test	2020-03-21 12:14:24.224025
54	arun	arun@gmail.com	200 898090998989	Testing Team	2020-03-21 12:51:17.816197
55	Fara	appstest.atwo@gmail.com	971 559414125	this is test	2020-03-21 12:55:10.117453
56	Fara	fatyma.ahmed033@gmail.com	971 58666541	This is test	2020-03-21 12:56:33.833176
57	Issa Elbloshi	issaelbloshii@gmail.com	971 508496767	Shdjdjdidjdj 	2020-03-31 09:17:49.113624
58	\N	\N	 		2020-04-20 19:28:30.952263
59	Nikhil Mohan	nikhil.a2solution@gmail.com	91 9809069391	Khiat contact_us api is working fine!!	2020-07-06 14:13:58.257737
60	aswin ks	aswin.a2solution@gmail.com	971 8073136045	Thus it is a function of hahah I would like to change the week	2020-07-06 14:35:58.987945
61	\N	\N	 		2020-07-14 11:25:31.960461
62	Alex	alex@yopmail.com	971 64664646	I have a meeting in the app was a great night out tomorrow morning for you a friend and it was so 	2020-07-16 15:41:17.283417
1	fatima Ahmed	fatima.a2solution@gmail.com	971 568580823	Optional("This is test")	2019-11-11 16:11:12.959677
68	\N	\N	 		2020-12-14 15:35:00.635681
2	fatima Ahmed	fatima.a2solution@gmail.com	971 568580823	Optional("Test")	2019-11-11 16:11:30.422769
3	Sara	fatima.pramopack@gmail.com	971 5698705	test	2019-11-11 16:52:46.285016
4	SAJEER	sajeermohd@gmail.com	971 503247984	good	2019-11-15 17:11:06.134855
5	sdfsdf	oneplus@uk.com	971 956845684	sdfsdfsdfsdfsdf s	2019-11-16 17:31:12.200089
6	One Plus	oneplus@uk.com	971 956845684	esrewwe rwe rwe r er	2019-11-16 17:43:01.75762
7	asdasd	asdf@zdfsd.com	971 3534534534	sdfsdfsdfsdf sdf sdf sdf	2019-11-16 17:49:25.948323
8	erwer	suhas@gmail.com	971 4335354	sdfsfswerwrw	2019-11-19 16:06:46.551898
9	Fatima	fatima.a2solution@gmail.com	971 568580823	This is test	2019-11-29 11:26:24.534761
10	sff	anilnavis@gmail.com	971 23242342	zxvczxvzvxzxvxvvzvxzxvzxvzv	2019-11-30 04:50:02.858158
11	xcvvb	anilnavis@Gmail.com	971 4556809653	Optional(" Vbbcbcb n")	2019-11-30 05:32:59.455611
12	fghhh	ss@hh.com	971 57546466	Optional("Ffggghh")	2019-12-02 11:31:36.740562
13	sdfs	sinto@gmail.com	971 023432424	sfsfsfsfsf sdfsf s	2019-12-02 11:32:27.3089
14	asd	sinto@gmail.com	971 023432424	asdasdadsasdadad	2019-12-02 11:56:51.146026
15	Binoy	Binoy.a2solution@gmail.com	971 9539300866	Optional("Snajsisksnnssns")	2019-12-02 12:58:53.106878
16	sdhfb	sdsdf@gmail.com	91 987456989	sdfsdf	2020-01-16 05:44:48.1319
17	test namw	namet@gmail.com	91 987456989	mmmm nnnn  ooo	2020-01-16 05:45:50.212484
18	Nikhil Mohan	nikhil.a2solution@gmail.com	91 9809069391	Khiat contact_us api is working fine!!	2020-02-17 07:13:51.008537
19	Nikhil Mohan	nikhil.a2solution@gmail.com	91 9809069391	Khiat contact_us api is working fine!!	2020-02-17 07:15:21.344125
20	Nikhil Mohan	nikhil.a2solution@gmail.com	91 9809069391	Khiat contact_us api is working fine!!	2020-02-17 07:16:36.436382
21	Nikhil Mohan	nikhil.a2solution@gmail.com	91 9809069391	Khiat contact_us api is working fine!!	2020-02-18 05:47:03.065198
22	testtt	unniraja.a2solution@gmail.com	91 7012391453	testing content of this email	2020-02-18 06:58:52.466641
23	Dheeraj	dheeraj@khiat.com	91 8089332181	Testind contact us	2020-03-07 04:52:49.687483
24	Dheeraj	dheeraj@khiat.com	971 8089332181	contact us api working in iOS	2020-03-07 04:53:53.171373
25	Reo	reo@gmail.ckm	91 8089653218	fbcjfkgfnf	2020-03-07 06:37:27.493969
26	thddh	hdd@hdjd.hdj	971 64656464	hdhdhd	2020-03-07 11:46:59.532097
27	Fatima	fatima.a2solution@gmail.com	971 568580823	This is test	2020-03-16 07:56:24.217795
28	Fatima	fatima.a2solution@gmail.com	971 568580823	This is test	2020-03-17 06:49:24.486508
29	Ajeesh	ajeesh.a2solution@gmail.com	91 8086562359	Khiat contact_us api is working fine!!	2020-03-17 10:11:48.928433
30	Aju	vaisakhcv@a2solutions.com	200 343546	Behind Puranmal Factory	2020-03-17 10:26:21.11172
31	Arun 	aju@dispostable.com	200 432534654	testing from website	2020-03-17 10:33:46.298957
32	Ragav	ajeesh.a2solution@gmail.com	200 234233465	Behind Puranmal Factory	2020-03-17 11:16:10.559164
33	Ragav	ajeesh.a2solution@gmail.com	200 234233465	Behind Puranmal Factory	2020-03-17 11:17:13.119017
34	Ragav	ajeesh.a2solution@gmail.com	200 234233465	Behind Puranmal Factory	2020-03-17 11:20:58.319392
35	Ragav	ajeesh.a2solution@gmail.com	200 234233465	Behind Puranmal Factory	2020-03-17 11:21:42.336883
36	rtery	admin3214@whereto.com	200 55465677	tyryty ghfgh jhtyij	2020-03-17 11:28:05.695425
37	sfsdf	admin3214@whereto.com	200 4364565	cgvcfg fhfghgj yhtr	2020-03-17 11:30:03.796321
38	Riju	admin@admin.com	200 4235346	sfrgtry reyrtyt ytuytu yu	2020-03-17 11:49:47.304193
39	Sara	sara@gmail.com	971 56988889	test	2020-03-17 12:21:34.797702
40	Aji	aji@yopmail.com	971 335412350	This extra step shows that itÃ¢â‚¬â„¢s really you trying to sign in.Google LLC is an American multinational technology company that specializes in Internet-related services and products, Google LLC is an American multinational technology company that specializes in Internet-related services and products, which include online advertising technologies, search engine, cloud computing, software, and hardware. WikipediaGoogle LLC is an American multinational technology company that specializes in Internet-related services and products, which include online advertising technologies, search engine, cloud computing, software, and hardware. Wikipedia\n\nwhich include online advertising technologies, search engine, cloud computing, software, and hardware. Wikipedia\n\n	2020-03-18 05:33:25.164499
41	Aji	aji@yopmail.com	971 335412350	This extra step shows that itÃ¢â‚¬â„¢s really you trying to sign in.Google LLC is an American multinational technology company that specializes in Internet-related services and products, Google LLC is an American multinational technology company that specializes in Internet-related services and products, which include online advertising technologies, search engine, cloud computing, software, and hardware. WikipediaGoogle LLC is an American multinational technology company that specializes in Internet-related services and products, which include online advertising technologies, search engine, cloud computing, software, and hardware. Wikipedia\n\nwhich include online advertising technologies, search engine, cloud computing, software, and hardware. Wikipedia\n\n	2020-03-18 05:33:30.015438
42	\N	\N	 		2020-03-18 10:41:54.505087
43	\N	\N	 		2020-03-18 11:23:40.999736
44	\N	\N	 		2020-03-18 11:25:09.911743
45	\N	\N	 		2020-03-18 15:55:02.765124
46	aDaasdad	w@w.cpm	200 214124	sfsfasfaadadasdasd	2020-03-19 10:08:32.385612
47	dgsdgs	admin@admin.com	91 43473473	dhdxhdfhdhd	2020-03-19 11:55:02.232381
48	aji	aji@yopmail.com	971 9876543210	test message	2020-03-21 06:58:47.279208
49	\N	\N	 		2020-03-21 09:30:31.919069
50	\N	\N	 		2020-03-21 09:33:55.777579
51	Sara	fatima.a2solution@gmail.com	971 568580823	This is test	2020-03-21 12:13:53.274871
52	Sara	fatima.a2solution@gmail.com	971 568580823	This is test	2020-03-21 12:13:57.966057
53	Sara	fatyma.ahmed033@gmail.com	971 5685808233	This is test	2020-03-21 12:14:24.224025
54	arun	arun@gmail.com	200 898090998989	Testing Team	2020-03-21 12:51:17.816197
55	Fara	appstest.atwo@gmail.com	971 559414125	this is test	2020-03-21 12:55:10.117453
56	Fara	fatyma.ahmed033@gmail.com	971 58666541	This is test	2020-03-21 12:56:33.833176
57	Issa Elbloshi	issaelbloshii@gmail.com	971 508496767	Shdjdjdidjdj 	2020-03-31 09:17:49.113624
58	\N	\N	 		2020-04-20 19:28:30.952263
59	Nikhil Mohan	nikhil.a2solution@gmail.com	91 9809069391	Khiat contact_us api is working fine!!	2020-07-06 14:13:58.257737
60	aswin ks	aswin.a2solution@gmail.com	971 8073136045	Thus it is a function of hahah I would like to change the week	2020-07-06 14:35:58.987945
61	\N	\N	 		2020-07-14 11:25:31.960461
62	Alex	alex@yopmail.com	971 64664646	I have a meeting in the app was a great night out tomorrow morning for you a friend and it was so 	2020-07-16 15:41:17.283417
63	aswin	aswin.krishn@gmail.com	91 9747675764	hi, this is a test message	2020-08-18 12:22:53.240061
64	\N	\N	 		2020-08-21 10:14:02.043317
65	\N	\N	 		2020-12-11 07:09:21.561017
66	\N	\N	 		2020-12-14 15:20:46.617478
67	\N	\N	 		2020-12-14 15:34:15.165553
69	\N	\N	 		2020-12-15 04:19:09.584016
70	Nikhil Mohan	nikhil.a2solution@gmail.com	91 9809069391	Khiat contact_us api is working fine!!	2020-12-18 07:41:39.156124
\.


--
-- Name: contact_us_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('contact_us_id_seq', 70, true);


--
-- Data for Name: contractor_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY contractor_type (contractor_type_id, contractor_type_name, contractor_type_name_arb, contractor_type_status, added_date) FROM stdin;
2	Sub Contractor	Sub Contractor Arabic	1	2020-07-07 11:43:48
1	Main Contractor	Main Contractor Arabic	1	2020-07-07 11:43:35
\.


--
-- Name: contractor_type_contractor_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('contractor_type_contractor_type_id_seq', 2, true);


--
-- Data for Name: country; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY country (country_name, country_language_code, country_status, country_dial_code, country_created_date, country_id, country_logo, currency_name, iso_name) FROM stdin;
Qatar	1	1	974	2020-12-04 07:53:11	11	142633.png	QAR	QA
قطر	2	1	974	2020-12-04 07:53:11	11	142633.png	QAR	QA
Oman	1	1	968	2020-12-04 07:52:25	10	467070.png	OMR	OM
عمان	2	1	968	2020-12-04 07:52:25	10	467070.png	OMR	OM
Kuwait	1	1	965	2020-12-04 07:51:17	9	648152.png	KWD	KW
الكويت	2	1	965	2020-12-04 07:51:17	9	648152.png	KWD	KW
Jordan	1	1	962	2020-12-04 07:50:22	8	934775.png	JOD	JO
الأردن	2	1	962	2020-12-04 07:50:22	8	934775.png	JOD	JO
Israel	1	1	972	2020-12-04 07:49:24	7	399641.png	ILS	IL
إسرائيل	2	1	972	2020-12-04 07:49:24	7	399641.png	ILS	IL
Iraq	1	1	964	2020-12-04 07:48:04	6	413786.png	IQD	IQ
العراق	2	1	964	2020-12-04 07:48:04	6	413786.png	IQD	IQ
Bahrain	1	1	973	2020-12-04 07:46:53	5	243174.png	BHD	BH
البحرين	2	1	973	2020-12-04 07:46:53	5	243174.png	BHD	BH
Saudi Arabia	1	1	966	2020-12-04 07:54:10	12	587266.png	SAR	SA
السعودية	2	1	966	2020-12-04 07:54:10	12	587266.png	SAR	SA
USA	1	1	1	2020-12-04 07:55:15	13	183351.jpg	USD	US
الولايات المتحدة	2	1	1	2020-12-04 07:55:15	13	183351.jpg	USD	US
UAE	1	1	971	2020-08-14 06:10:47	4	020069.jpg	AED	AE
الإمارات العربية المتحدة	2	1	971	2020-08-14 06:10:47	4	020069.jpg	AED	AE
\.


--
-- Data for Name: coupon; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY coupon (coupon_id, coupon_title, coupon_description, coupon_end_date, coupon_amount, coupon_minimum_spend, coupon_maximum_spend, coupon_usage_percoupon, coupon_usage_perx, coupon_usage_peruser, coupon_created_date, coupon_vender_id, coupon_code, coupon_status, individual_use) FROM stdin;
4	Test	Test	2020-09-30	12	50	150	0	0	0	2020-05-30 13:37:12	0	FLAT12	1	0
5	50 % off	50 % off description	2020-07-25	50	100	500	0	0	1	2020-07-18 10:18:05	0	off50	1	0
3	Flat 20	Flat 20	2020-07-31	20	100	200	0	0	0	2020-07-23 04:07:10	0	FLAT20	1	0
6	Festival 50	Flat 50% off in festival season	2020-08-31	50	100	300	0	0	5	2020-08-17 09:28:51	0	FLAT50	1	0
\.


--
-- Data for Name: coupon_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY coupon_category (coupon_category_id, coupon_category_coupon_id, coupon_category_category_id) FROM stdin;
\.


--
-- Name: coupon_coupon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('coupon_coupon_id_seq', 6, true);


--
-- Data for Name: coupon_products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY coupon_products (coupon_products_id, coupon_products_coupon_id, coupon_products_product_id) FROM stdin;
\.


--
-- Name: coupon_products_coupon_products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('coupon_products_coupon_products_id_seq', 122, true);


--
-- Data for Name: coupon_usage; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY coupon_usage (coupon_usage_id, coupon_id, coupon_used_by, used_date) FROM stdin;
2	40	7	2019-09-16 08:11:30
3	41	3	2019-09-18 03:27:07
4	41	3	2019-09-18 03:31:27
5	41	3	2019-09-18 03:31:29
6	41	3	2019-09-18 03:31:31
7	41	3	2019-09-18 03:31:48
8	41	3	2019-09-18 03:31:53
9	41	3	2019-09-18 03:31:57
10	41	3	2019-09-18 03:35:24
11	41	5	2019-09-18 03:42:23
12	41	5	2019-09-18 03:43:27
13	42	3	2019-09-21 06:21:19
14	43	3	2019-09-21 06:39:04
15	43	3	2019-09-21 06:39:06
16	43	3	2019-09-21 06:39:11
17	43	3	2019-09-21 06:39:34
18	43	3	2019-09-21 06:39:35
19	43	3	2019-09-21 06:39:36
20	44	3	2019-09-21 07:26:55
21	44	3	2019-09-21 07:27:00
22	45	18	2019-09-23 12:56:37
23	45	18	2019-09-23 12:57:46
24	45	18	2019-09-23 12:58:21
25	46	18	2019-09-24 06:35:15
26	46	18	2019-09-24 06:35:23
27	46	18	2019-09-24 06:35:26
28	42	31	2019-09-26 03:28:23
29	42	31	2019-09-26 03:28:27
30	48	31	2019-09-26 03:29:38
31	48	31	2019-09-26 03:30:11
32	48	31	2019-09-26 03:30:15
33	44	30	2019-09-26 05:10:36
34	41	31	2019-09-26 06:48:42
35	49	31	2019-09-26 06:50:07
36	49	31	2019-09-26 06:50:09
37	49	31	2019-09-26 06:50:11
38	50	19	2019-09-26 07:02:57
39	51	30	2019-09-26 07:19:07
40	51	31	2019-09-26 07:20:07
41	51	18	2019-09-26 07:20:52
42	52	30	2019-09-29 01:30:51
43	52	50	2019-09-29 01:32:15
44	53	54	2019-09-29 06:02:34
45	1	7	2019-11-08 11:58:36
46	1	61	2019-11-11 06:52:24
47	1	125	2020-05-13 07:28:09
48	2	125	2020-05-13 08:13:32
49	2	125	2020-05-14 08:19:30
50	2	125	2020-05-15 07:29:10
51	2	125	2020-05-15 07:37:15
52	1	125	2020-05-15 12:53:24
53	2	125	2020-05-15 13:01:51
54	2	125	2020-05-15 13:04:17
55	2	125	2020-05-15 13:07:38
56	3	125	2020-05-16 13:32:35
57	2	125	2020-05-27 14:07:59
58	3	315	2020-06-26 13:25:24
59	3	358	2020-07-23 08:04:00
60	3	358	2020-07-23 08:08:20
61	6	380	2020-08-17 09:30:02
62	6	379	2020-08-20 10:16:41
\.


--
-- Name: coupon_usage_coupon_usage_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('coupon_usage_coupon_usage_id_seq', 62, true);


--
-- Data for Name: currencies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY currencies (currency_id, currency_name, currency_symbol, currency_code, status) FROM stdin;
1	Afghan Afghani	Ã˜â€¹	AFN	1
2	Albanian Lek	L	ALL	1
3	Algerian Dinar	Ã˜Â¯Ã˜Â¬	DZD	1
5	Angolan Kwanza	Kz	AOA	1
6	East Caribbean Dollar	$	XCD	1
7	Argentine Peso	$	ARS	1
8	Armenian Dram		AMD	1
9	Aruban Florin	Ã†â€™Ã¢â‚¬â„¢	AWG	1
10	Australian Dollar	$	AUD	1
11	Azerbaijani Manat		AZN	1
12	Bahraini Dinar	.Ã˜Â¯.Ã˜Â¨	BHD	1
13	Bangladeshi Taka	Ã Â§Â³	BDT	1
14	Barbadian Dollar	$	BBD	1
15	Belarusian Ruble	Br	BYR	1
16	Belize Dollar	$	BZD	1
17	West African CFA Franc	Fr	XOF	1
18	Bermudian Dollar	$	BMD	1
19	Bhutanese Ngultrum	Nu.	BTN	1
20	Bolivian Boliviano	Bs.	BOB	1
21	Bosnia and Herzegovina convertible mark	KM	BAM	1
22	Botswana pula	P	BWP	1
23	Brazilian Real	R$	BRL	1
24	United States dollar	$	USD	1
25	Brunei Dollar	$	BND	1
27	Burundian Franc	Fr	BIF	1
28	Cambodian Riel	Ã¡Å¸â€º	KHR	1
29	Central African CFA 	Fr	XAF	1
30	Canadian Dollar	$	CAD	1
31	Cape Verdean Escudo	Esc	CVE	1
32	Cayman Islands Dollar	$	KYD	1
33	Chilean Peso	$	CLP	1
34	Chinese Yuan	Ã‚Â¥	CNY	1
35	Colombian Peso	$	COP	1
36	Comorian Franc	Fr	KMF	1
37	New Zealand Dollar	$	NZD	1
38	Costa Rican ColÃƒÂ³n	Ã¢â€šÂ¡	CRC	1
39	Cuban Convertible Pe	$	CUC	1
41	Danish Krone	kr	DKK	1
42	Djiboutian Franc	Fr	DJF	1
43	Dominican Peso	$	DOP	1
44	Egyptian Pound	EÃ‚Â£	EGP	1
45	Eritrean Nakfa	Nfk	ERN	1
46	Ethiopian Birr	Br	ETB	1
47	Falkland Islands Pou	Ãƒâ€šÃ‚Â£	FKP	1
48	CFP Franc	Fr	XPF	1
49	Georgian Lari	Ã¡Æ’Å¡	GEL	1
50	Ghana Cedi	GHÃ¢â€šÂµ	GHS	1
51	Gibraltar Pound	Ã‚Â£	GIP	1
52	Guatemalan Quetzal	Q	GTQ	1
53	Guinean Franc	Fr	GNF	1
54	Guyanese Dollar	$	GYD	1
55	Haitian Dourde	G	HTG	1
56	Honduran Lempira	L	HNL	1
57	Hungarian Forint	Ft	HUF	1
58	Icelandic krÃƒÂ³na	kr	ISK	1
59	Indian Rupee	Ã¢â€šÂ¹	INR	1
60	Indonesian Rupiah	Rp	IDR	1
61	Iranian Rial	Ã¯Â·Â¼	IRR	1
62	Iraqi Dinar	Ã˜Â¹.Ã˜Â¯Ã‚Â¯	IQD	1
63	Israeli New Shekel	Ã¢â€šÂª	ILS	1
64	Jamaican Dollar	$	JMD	1
65	Japanese Yen	Ã‚Â¥	JPY	1
66	British Pound	Ã‚Â£	GBP	1
67	Jordanian Dinar	Ã˜Â¯.Ã˜Â§	JOD	1
68	Kazakhstani Tenge		KZT	1
69	Kenyan Shilling	Sh	KES	1
70	Kuwaiti Dinar	Ã˜Â¯.Ã™Æ’	KWD	1
72	Lao Kip	Ã¢â€šÂ­	LAK	1
73	Lebanese Pound	Ã™â€ž.Ã™â€ž	LBP	1
74	Lesotho Loti	L	LSL	1
75	Liberian Dollar	$	LRD	1
76	Libyan Dinar	Ã™â€ž.Ã˜Â¯	LYD	1
77	Swiss Franc	Fr	CHF	1
78	Malagasy Ariary	Ar	MGA	1
79	Malawian Kwacha	MK	MWK	1
80	Malaysian Ringgit	RM	MYR	1
81	Maldivian Rufiyaa	.ÃƒÅ¾Ã†â€™	MVR	1
82	Mauritanian Ouguiya	UM	MRO	1
83	Mauritian Rupee	Ã¢â€šÂ¨	MUR	1
84	Mexican Peso	$	MXN	1
85	Micronesian Dollar	$		1
86	Moldovan Leu	L	MDL	1
87	Mongolian TÃƒÂ¶grÃƒÂ¶g	Ã¢â€šÂ®	MNT	1
88	Moroccan Dirham	MAD	MAD	1
89	Mozambican Metical	MT	MZN	1
90	Burmese Kyat	Ks	MMK	1
91	Namibian Dollar	$	NAD	1
92	Nepalese Rupee	ÃƒÂ¢Ã¢â‚¬Å¡Ã‚Â¨	NPR	1
93	Nicaraguan CÃƒÂ³rdoba	C$	NIO	1
94	Nigerian Naira	Ã¢â€šÂ¦	NGN	1
95	Norwegian Krone	kr	NOK	1
96	Omani Rial	Ã˜Â±.Ã˜Â¹	OMR	1
97	Pakistani Rupee	Ã¢â€šÂ¨	PKR	1
98	Palauan Dollar	$		1
99	Panamanian Balboa	B/.	PAB	1
100	Papua New Guinean ki	K	PGK	1
101	Paraguayan GuaranÃƒÂ­Ã‚Â­	Ã¢â€šÂ²	PYG	1
102	Peruvian Nuevo Sol	S/	PEN	1
103	Philippine Peso	Ã¢â€šÂ±	PHP	1
104	Polish ZÃ…â€šoty	zÃ…â€š	PLN	1
105	Qatari Riyal	Ã˜Â±.Ã™â€š	QAR	1
106	Romanian Leu	lei	RON	1
107	Russian Ruble		RUB	1
108	Rwandan Franc	Fr	RWF	1
109	Saint Helena Pound	Ã‚Â£	SHP	1
111	SÃƒÂ£o TomÃƒÂ© and PrÃƒÂ­ncipe Dobra	Db	STD	1
112	Saudi Riyal	Ã˜Â±.Ã˜Â³	SAR	1
113	Serbian Dinar	din.	RSD	1
114	Seychellois Rupee	SRe	SCR	1
115	Sierra Leonean Leone	Le	SLL	1
116	Solomon Islands Doll	$	SBD	1
117	Somali Shilling	Sh	SOS	1
118	South African Rand	R	ZAR	1
119	South Sudanese Pound	Ã‚Â£	SSP	1
121	Sudanese Pound	Ã˜Â¬.Ã˜Â³	SDG	1
122	Surinamese Dollar	$	SRD	1
123	Swazi Lilangeni	L	SZL	1
124	Swedish Krona	kr	SEK	1
125	Syrian Pound	Ã‚Â£S	SYP	1
126	New Taiwan dollar	$	TWD	1
128	Tanzanian Shilling	Sh	TZS	1
129	Thai Baht	Ã Â¸Â¿	THB	1
130	Tongan Paanga	T$	TOP	1
131	Trinidad and Tobago 	$	TTD	1
132	Tunisian Dinar	Ã˜Â¯.Ã˜Âª	TND	1
133	Turkish Lira		TRY	1
134	Turkmenistan Manat	m	TMT	1
135	Ugandan Shilling	Sh	UGX	1
136	Ukrainian Hryvnia	Ã¢â€šÂ´	UAH	1
138	Uruguayan Peso	$	UYU	1
139	Uzbekistani Som		UZS	1
140	Vanuatu Vatu	Vt	VUV	1
141	Venezuelan BolÃƒÆ’Ã‚Â­var	Bs F	VEF	1
142	Vietnamese Dong	Ã¢â€šÂ«	VND	1
143	Yemeni Rial	Ã¯Â·Â¼	YER	1
144	Zambian Kwacha	ZK	ZMW	0
4	Euro	Ã¢â€šÂ¬	EUR	1
137	United Arab Emirates dirham	Ã˜Â¯.Ã˜Â¥	AED	1
\.


--
-- Name: currencies_currency_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('currencies_currency_id_seq', 1, false);


--
-- Data for Name: currency_rates; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY currency_rates (currency_rate_id, from_currency_code, to_currency_code, api_rate, last_updated_at) FROM stdin;
289	AED	AFN	21.8614899999999999	\N
290	AED	ALL	29.698830000000001	\N
291	AED	DZD	32.6056499999999971	\N
292	AED	AOA	95.1691500000000019	\N
293	AED	ARS	11.9430499999999995	\N
294	AED	AMD	129.438019999999995	\N
295	AED	AWG	0.490310000000000024	\N
296	AED	AUD	0.395029999999999992	\N
297	AED	AZN	0.463490000000000013	\N
298	AED	BHD	0.102629999999999999	\N
299	AED	BDT	22.9767200000000003	\N
300	AED	BBD	0.54449000000000003	\N
301	AED	BYR	0	\N
302	AED	BZD	0.548189999999999955	\N
303	AED	BMD	0.272239999999999982	\N
304	AED	BTN	18.7263100000000016	\N
305	AED	BOB	1.88037999999999994	\N
306	AED	BAM	0.477169999999999983	\N
307	AED	BWP	2.91204000000000018	\N
308	AED	BRL	1.03204999999999991	\N
309	AED	GBP	0.224009999999999987	\N
310	AED	BND	0.367669999999999997	\N
311	AED	BGN	0.477580000000000005	\N
312	AED	MMK	410.257690000000025	\N
313	AED	BIF	501.07177999999999	\N
314	AED	KHR	1109.55242999999996	\N
315	AED	CAD	0.357760000000000022	\N
316	AED	CVE	27.0201799999999999	\N
317	AED	KYD	0.226640000000000008	\N
318	AED	XAF	160.100920000000002	\N
319	AED	XPF	29.1255699999999997	\N
320	AED	CLP	190.460260000000005	\N
321	AED	CNY	1.87359999999999993	\N
322	AED	COP	893.70604000000003	\N
323	AED	KMF	120.161479999999997	\N
324	AED	CRC	155.56635	\N
325	AED	CUC	0.272239999999999982	\N
326	AED	CZK	6.26456999999999997	\N
327	AED	DKK	1.82272999999999996	\N
328	AED	DJF	48.4661699999999982	\N
329	AED	DOP	13.8785000000000007	\N
330	AED	XCD	0.735750000000000015	\N
331	AED	EGP	4.50875999999999966	\N
332	AED	ERN	4.0835600000000003	\N
333	AED	ETB	7.84769000000000005	\N
334	AED	EUR	0.244070000000000009	\N
335	AED	FKP	0.224009999999999987	\N
336	AED	GEL	0.804479999999999973	\N
337	AED	GHS	1.4684299999999999	\N
338	AED	GIP	0.224009999999999987	\N
339	AED	GTQ	2.0924999999999998	\N
340	AED	GNF	2498.54280999999992	\N
341	AED	GYD	56.6980300000000028	\N
342	AED	HTG	25.6881699999999995	\N
343	AED	HNL	6.65814000000000039	\N
344	AED	HUF	79.9307199999999938	\N
345	AED	ISK	32.8788600000000031	\N
346	AED	INR	18.7551799999999993	\N
347	AED	IDR	3817.10546999999997	\N
348	AED	IRR	11462.8165599999993	\N
349	AED	IQD	324.512110000000007	\N
350	AED	ILS	0.951359999999999983	\N
351	AED	JMD	37.0560899999999975	\N
352	AED	JPY	29.5577599999999983	\N
353	AED	JOD	0.193019999999999997	\N
354	AED	KZT	104.673760000000001	\N
355	AED	KES	28.3677799999999998	\N
356	AED	KWD	0.0829099999999999976	\N
357	AED	KGS	18.9536499999999997	\N
358	AED	LAK	2362.84731999999985	\N
359	AED	LBP	411.261619999999994	\N
360	AED	LSL	3.87148000000000003	\N
361	AED	LRD	55.1022200000000026	\N
362	AED	LYD	0.381850000000000023	\N
363	AED	MGA	998.792519999999968	\N
364	AED	MWK	204.863470000000007	\N
365	AED	MYR	1.12372000000000005	\N
366	AED	MVR	4.20479999999999965	\N
367	AED	MRO	97.190960000000004	\N
368	AED	MUR	9.8700600000000005	\N
369	AED	MXN	5.18754999999999988	\N
371	AED	MDL	4.83150999999999975	\N
372	AED	MNT	725.186249999999973	\N
370	AED		0	\N
384	AED		0	\N
373	AED	MAD	2.61174999999999979	\N
374	AED	MZN	16.7751899999999985	\N
375	AED	NAD	3.87148000000000003	\N
376	AED	NPR	29.9671400000000006	\N
377	AED	TWD	8.46106999999999942	\N
378	AED	NZD	0.412710000000000021	\N
379	AED	NIO	8.97208000000000006	\N
380	AED	NGN	98.5194800000000015	\N
381	AED	NOK	2.38424000000000014	\N
382	AED	OMR	0.10481	\N
383	AED	PKR	43.7587800000000016	\N
385	AED	PAB	0.272239999999999982	\N
386	AED	PGK	0.924100000000000033	\N
387	AED	PYG	1636.14802000000009	\N
388	AED	PEN	0.895680000000000032	\N
389	AED	PHP	13.8387899999999995	\N
390	AED	PLN	1.04915000000000003	\N
391	AED	QAR	0.99124000000000001	\N
392	AED	RON	1.15480000000000005	\N
393	AED	RUB	17.2908399999999993	\N
394	AED	RWF	249.381460000000004	\N
395	AED	SHP	0.224009999999999987	\N
396	AED	WST	0.714389999999999969	\N
397	AED	STD	5869.78697999999986	\N
398	AED	SAR	1.02102000000000004	\N
399	AED	RSD	28.7325799999999987	\N
400	AED	SCR	3.71877000000000013	\N
401	AED	SLL	1936.84350999999992	\N
402	AED	SBD	2.22582000000000013	\N
403	AED	SOS	157.341080000000005	\N
404	AED	ZAR	3.86208000000000018	\N
405	AED	SSP	35.4624499999999969	\N
406	AED	LKR	47.9409700000000001	\N
407	AED	SDG	12.2692599999999992	\N
408	AED	SRD	2.03039000000000014	\N
409	AED	SZL	3.87102000000000013	\N
410	AED	SEK	2.6036999999999999	\N
411	AED	CHF	0.269799999999999984	\N
412	AED	SYP	140.202709999999996	\N
413	AED	TJS	2.56422000000000017	\N
414	AED	TZS	625.890340000000037	\N
415	AED	THB	8.37965999999999944	\N
416	AED	TOP	0.622650000000000037	\N
417	AED	TTD	1.84370999999999996	\N
418	AED	TND	0.784059999999999979	\N
419	AED	TRY	1.51418999999999992	\N
420	AED	TMT	0.95557000000000003	\N
421	AED	UGX	1007.51031	\N
422	AED	UAH	6.80862999999999996	\N
423	AED	AED	1	\N
424	AED	USD	0.272239999999999982	\N
425	AED	UYU	9.29704000000000086	\N
426	AED	UZS	2356.07454999999982	\N
427	AED	VUV	31.4785800000000009	\N
428	AED	VEF	67649.1689999999944	\N
429	AED	VND	6312.43073000000004	\N
430	AED	XOF	160.100920000000002	\N
431	AED	YER	68.1473699999999951	\N
432	AED	ZMW	3.5083899999999999	\N
\.


--
-- Name: currency_rates_currency_rate_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('currency_rates_currency_rate_id_seq', 432, true);


--
-- Data for Name: default_cms_content; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY default_cms_content (si_id, id, language_code, title, meta_title, meta_keyword, meta_desc, date, cms_page_id) FROM stdin;
23	12	En	Why Choose Us	Why Choose Us	Why Choose Us	If you are looking to sell your cars without wasting your time MeBuyCar is the answer. We can help you in selling any type of car in just 20 minutes. With best estimated quote for your cars after a free inspection.	2018-10-15 07:43:15.930105	14
24	12	Ar	Why Choose Us	Why Choose Us	Why Choose Us	If you are looking to sell your cars without wasting your time MeBuyCar is the answer. We can help you in selling any type of car in just 20 minutes. With best estimated quote for your cars after a free inspection.	2018-10-15 07:43:15.960999	14
11	1	En	Sell My Car | Cash Your Car | We Buy Any Car in Dubai | Me Buy Car	Sell My Car	Sell My Car	MeBuyCar is an established online business that provides easy methods to Sell your car in UAE. We Buy Any Car in Dubai and offer effective solutions for reselling any car with full inspection and minimal amounts of paperwork.	2018-10-09 19:48:53.602146	1
12	1	Ar	Sell My Car | Cash Your Car | We Buy Any Car in Dubai | Me Buy Car	Sell My Car	Sell My Car	MeBuyCar is an established online business that provides easy methods to Sell your car in UAE. We Buy Any Car in Dubai and offer effective solutions for reselling any car with full inspection and minimal amounts of paperwork.	2018-10-09 19:48:53.617785	1
1	3	En	how it works	how it works	how it works	ItÃ¢â‚¬â„¢s as easy as ABC. Just fill an online form at the site book an appointment and bring your car at the office. Get an estimated price and get the whole payment once the inspection is over.	2018-10-10 02:40:29.514772	2
2	3	Ar	how it works	how it works	how it works	ItÃ¢â‚¬â„¢s as easy as ABC. Just fill an online form at the site book an appointment and bring your car at the office. Get an estimated price and get the whole payment once the inspection is over.	2018-10-10 02:40:29.622486	2
13	2	En	About Us	About Us	About Us	Me Buy Car is an online-based car selling and buying business platform in the UAE. Our services are easy, profitable and stress-free process with instant payment within 30 minutes of the sale.	2018-10-09 19:51:01.907716	3
14	2	Ar	About Us	About Us	About Us	Me Buy Car is an online-based car selling and buying business platform in the UAE. Our services are easy, profitable and stress-free process with instant payment within 30 minutes of the sale.	2018-10-09 19:51:01.923341	3
3	4	En	Contact Us	Contact Us	Contact Us	You can easily contact MeBuyCar through the telephone or email us directly. Our customer service team will assist you as soon as possible.	2018-10-15 02:46:53.058241	8
4	4	Ar	Contact Us	Contact Us	Contact Us	You can easily contact MeBuyCar through the telephone or email us directly. Our customer service team will assist you as soon as possible.	2018-10-15 02:46:53.242708	8
5	5	En	Used Cars for Sale in UAE	Used Cars for Sale in UAE	Used Cars for Sale in UAE	Used Cars for Sale in UAE	2018-10-15 02:49:00.218183	4
6	5	Ar	Used Cars for Sale in UAE	Used Cars for Sale in UAE	Used Cars for Sale in UAE	Used Cars for Sale in UAE	2018-10-15 02:49:00.249017	4
7	6	En	MeBuyCar Car Evaluation	MeBuyCar Car Evaluation	MeBuyCar Car Evaluation	MeBuyCar offers free online car valuation in Dubai and we help you to sell your used car. The process is made easy with minimal paperwork and a thorough inspection is done. You will be able to sell your vehicle quickly and profitably.	2018-10-15 02:51:24.769035	5
8	6	Ar	MeBuyCar Car Evaluation	MeBuyCar Car Evaluation	MeBuyCar Car Evaluation	MeBuyCar offers free online car valuation in Dubai and we help you to sell your used car. The process is made easy with minimal paperwork and a thorough inspection is done. You will be able to sell your vehicle quickly and profitably.	2018-10-15 02:51:24.790591	5
9	7	En	Dealer Register	Dealer Register	Dealer Register	Dealer Register	2018-10-15 03:09:21.804094	9
10	7	Ar	Dealer Register	Dealer Register	Dealer Register	Dealer Register	2018-10-15 03:09:21.910736	9
15	8	En	Dealer Login	Dealer Login	Dealer Login	Dealer Login	2018-10-15 03:24:13.281818	10
16	8	Ar	Dealer Login	Dealer Login	Dealer Login	Dealer Login	2018-10-15 03:24:13.318294	10
17	9	En	Frequently Asked Questions	Frequently Asked Questions	Frequently Asked Questions	Having some questions regarding our services in your mind? No need to worry just visit our FAQS section and have all your questions answered at the official site of MeBuyCar.	2018-10-15 05:10:10.570298	11
18	9	Ar	Frequently Asked Questions	Frequently Asked Questions	Frequently Asked Questions	Having some questions regarding our services in your mind? No need to worry just visit our FAQS section and have all your questions answered at the official site of MeBuyCar.	2018-10-15 05:10:10.604545	11
19	10	En	Locations	Locations	Locations	Mebuycar is basically providing its services in Dubai, Al Jaddaf, Wasel Vehicle Testing Center. You can also find the key map on the official site.	2018-10-15 07:32:48.630862	12
20	10	Ar	Locations	Locations	Locations	Mebuycar is basically providing its services in Dubai, Al Jaddaf, Wasel Vehicle Testing Center. You can also find the key map on the official site.	2018-10-15 07:32:48.655993	12
21	11	En	Testimonials	Testimonials	Testimonials	Check out our reviews of our satisfied clients based on our quality car selling service and customer service.	2018-10-15 07:38:30.734963	13
22	11	Ar	Testimonials	Testimonials	Testimonials	Check out our reviews of our satisfied clients based on our quality car selling service and customer service.	2018-10-15 07:38:30.8338	13
\.


--
-- Name: default_cms_content_si_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('default_cms_content_si_id_seq', 24, true);


--
-- Data for Name: design_upload_doc; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY design_upload_doc (design_id, request_id, design_upload_doc, status, action_time) FROM stdin;
1	3	doc_407702.pdf	1	2020-07-07 14:41:09
2	3	doc_378577.pdf	1	2020-07-07 14:41:37
3	24	doc_153686.pdf	1	2020-07-09 11:44:30
4	24	doc_737372.pdf	1	2020-07-09 11:56:45
5	24	doc_967512.pdf	1	2020-07-10 05:50:20
6	26	doc_332348.pdf	1	2020-07-10 09:57:02
7	26	doc_261569.pdf	1	2020-07-10 12:13:24
8	34	doc_265303.pdf	1	2020-07-13 13:23:53
9	44	doc_460171.pdf	1	2020-07-14 08:09:56
10	44	doc_237522.pdf	1	2020-07-14 08:09:56
11	44	doc_189383.docx	1	2020-07-14 08:09:56
12	45	doc_306844.pdf	1	2020-07-14 08:43:29
13	45	doc_237898.pdf	1	2020-07-14 08:43:29
14	46	doc_693258.pdf	1	2020-07-14 08:48:47
15	46	doc_463509.pdf	1	2020-07-14 08:48:47
16	41	doc_039533.pdf	1	2020-07-14 09:03:57
17	41	doc_149154.pdf	1	2020-07-14 09:03:57
19	47	doc_516732.pdf	1	2020-07-14 12:24:23
20	49	doc_788030.pdf	1	2020-07-14 17:07:39
21	50	doc_350220.pdf	1	2020-07-14 17:49:22
22	52	doc_402222.pdf	1	2020-07-15 07:51:14
23	52	doc_733631.pdf	1	2020-07-15 07:51:14
24	53	doc_379471.pdf	1	2020-07-15 08:02:21
25	55	doc_581034.pdf	1	2020-07-15 09:13:14
26	54	doc_268573.pdf	0	2020-07-15 11:46:28
27	51	doc_886623.pdf	0	2020-07-15 11:50:59
28	51	doc_733726.pdf	0	2020-07-15 11:50:59
29	51	doc_501599.pdf	1	2020-07-15 11:53:01
30	51	doc_412209.pdf	1	2020-07-15 11:53:01
31	54	doc_020407.pdf	1	2020-07-15 11:55:47
32	54	doc_177770.pdf	1	2020-07-15 11:56:11
33	54	doc_693650.pdf	1	2020-07-15 11:58:46
34	59	doc_797754.pdf	0	2020-07-15 12:10:39
35	59	doc_699089.pdf	1	2020-07-15 12:11:17
36	59	doc_312518.pdf	1	2020-07-15 12:12:48
37	54	doc_460766.pdf	1	2020-07-15 12:20:51
38	61	doc_079584.pdf	1	2020-07-15 14:06:16
39	62	doc_668026.pdf	1	2020-07-15 16:05:25
40	66	doc_451764.pdf	1	2020-07-16 17:49:30
41	67	doc_130249.pdf	1	2020-07-17 16:02:36
42	72	doc_100283.pdf	1	2020-07-23 05:16:51
43	73	doc_726052.pdf	0	2020-07-23 06:59:26
44	73	doc_623757.pdf	1	2020-07-23 07:00:56
45	73	doc_621264.pdf	1	2020-07-23 07:03:16
46	76	doc_841336.pdf	0	2020-07-23 07:33:37
47	76	doc_646079.pdf	0	2020-07-23 07:34:24
48	76	doc_857583.pdf	1	2020-07-23 07:35:56
49	76	doc_835963.pdf	1	2020-07-23 07:37:29
50	76	doc_003311.pdf	1	2020-07-23 07:43:42
51	78	doc_435223.pdf	1	2020-07-23 09:02:32
52	79	doc_166237.pdf	1	2020-07-23 10:09:53
53	80	doc_210278.pdf	1	2020-07-23 10:24:57
54	81	doc_613647.pdf	1	2020-07-23 12:26:23
55	82	doc_091689.pdf	1	2020-07-23 12:50:51
56	83	doc_202532.pdf	1	2020-07-23 15:51:13
57	84	doc_414415.pdf	1	2020-07-23 17:45:45
58	74	doc_111360.pdf	1	2020-07-23 17:49:07
\.


--
-- Name: design_upload_doc_design_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('design_upload_doc_design_id_seq', 58, true);


--
-- Data for Name: design_uploads; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY design_uploads (design_id, request_id, design_upload, status, action_time) FROM stdin;
1	3	desg_235446.jpg	1	2020-07-07 14:41:09
2	3	desg_468875.jpg	1	2020-07-07 14:41:37
3	24	desg_359786.jpg	1	2020-07-09 11:44:30
4	24	desg_371460.jpg	1	2020-07-09 11:56:45
5	24	desg_883919.jpg	1	2020-07-10 05:50:20
6	26	desg_957347.jpg	1	2020-07-10 09:57:02
8	31	desg_199529.jpg	1	2020-07-13 09:36:42
9	34	desg_111414.jpg	1	2020-07-13 13:23:53
10	44	desg_147112.png	1	2020-07-14 08:09:56
11	44	desg_002850.jpeg	1	2020-07-14 08:09:56
12	44	desg_995312.jpeg	1	2020-07-14 08:09:56
13	44	desg_226911.png	1	2020-07-14 08:09:56
14	44	desg_305081.jpeg	1	2020-07-14 08:09:56
15	44	desg_104450.jpeg	1	2020-07-14 08:09:56
16	45	desg_108300.jpg	1	2020-07-14 08:43:29
17	45	desg_566974.png	1	2020-07-14 08:43:29
18	46	desg_355198.jpeg	1	2020-07-14 08:48:47
19	46	desg_829314.jpeg	1	2020-07-14 08:48:47
20	41	desg_924648.jpg	1	2020-07-14 09:03:57
21	41	desg_776125.jpg	1	2020-07-14 09:03:57
24	47	desg_343374.jpg	1	2020-07-14 12:24:23
25	47	desg_806746.jpg	1	2020-07-14 12:24:23
26	49	desg_632509.jpg	1	2020-07-14 17:07:39
27	50	desg_323052.jpg	1	2020-07-14 17:49:22
28	52	desg_116620.jpg	1	2020-07-15 07:51:14
29	52	desg_410532.png	1	2020-07-15 07:51:14
30	53	desg_286533.png	1	2020-07-15 08:02:21
31	53	desg_948240.jpeg	1	2020-07-15 08:02:21
32	55	desg_711763.jpg	1	2020-07-15 09:13:14
33	54	desg_973910.jpg	0	2020-07-15 11:46:28
34	51	desg_587438.jpeg	0	2020-07-15 11:50:59
35	51	desg_661325.jpeg	0	2020-07-15 11:50:59
36	51	desg_069514.jpeg	1	2020-07-15 11:53:01
37	51	desg_044041.jpeg	1	2020-07-15 11:53:01
38	54	desg_614580.jpg	1	2020-07-15 11:55:47
39	54	desg_812144.jpg	1	2020-07-15 11:56:11
40	54	desg_457966.jpg	1	2020-07-15 11:58:46
41	59	desg_135714.png	0	2020-07-15 12:10:39
42	59	desg_302888.jpg	0	2020-07-15 12:10:39
43	59	desg_574459.jpeg	1	2020-07-15 12:11:17
44	59	desg_239029.jpeg	1	2020-07-15 12:12:48
45	54	desg_942734.jpg	1	2020-07-15 12:20:51
46	61	desg_281238.jpg	1	2020-07-15 14:06:16
47	62	desg_470237.png	1	2020-07-15 16:05:25
48	66	desg_739744.jpg	1	2020-07-16 17:49:30
49	67	desg_180794.jpg	1	2020-07-17 16:02:36
50	72	desg_556564.jpg	1	2020-07-23 05:16:51
51	73	desg_863855.jpg	0	2020-07-23 06:59:26
52	73	desg_283675.jpg	1	2020-07-23 07:00:56
53	73	desg_272289.jpg	1	2020-07-23 07:03:16
54	76	desg_770893.jpg	0	2020-07-23 07:33:37
55	76	desg_216000.jpg	0	2020-07-23 07:34:24
56	76	desg_567789.jpg	1	2020-07-23 07:35:56
57	76	desg_103285.jpg	1	2020-07-23 07:37:29
58	76	desg_902356.jpg	1	2020-07-23 07:43:42
59	78	desg_580150.jpg	1	2020-07-23 09:02:32
60	79	desg_944647.jpg	1	2020-07-23 10:09:53
61	80	desg_635883.jpg	1	2020-07-23 10:24:57
62	81	desg_260131.jpg	1	2020-07-23 12:26:23
63	82	desg_742637.png	1	2020-07-23 12:50:51
64	83	desg_853151.jpeg	1	2020-07-23 15:51:13
65	83	desg_689634.jpeg	1	2020-07-23 15:51:13
66	84	desg_003331.jpeg	1	2020-07-23 17:45:45
67	74	desg_797024.jpeg	1	2020-07-23 17:49:07
\.


--
-- Name: design_uploads_design_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('design_uploads_design_id_seq', 67, true);


--
-- Data for Name: designation_master; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY designation_master (designation_master_id, designation, designation_status) FROM stdin;
2	Admin	1
1	Super Admin	0
\.


--
-- Name: designation_master_designation_master_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('designation_master_designation_master_id_seq', 2, true);


--
-- Data for Name: draw_slip; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY draw_slip (draw_slip_id, draw_slip_number, user_id, order_block_id, draw_slip_status, campaign_id) FROM stdin;
6	AVF35D3223FDDV	683	1	0	1
3	XCF35D3223FDDV	682	1	0	1
7	AVF35D3223FDDL	665	1	0	1
4	ADA35D3223FDDV	679	1	0	1
13	SAD545SAD550XXX	679	1	0	6
5	AVD35D3223FDDV	669	1	0	1
12	SAD545SAD550SAD	683	1	0	6
2	XMV35D3223FDDV	683	4	0	2
9	SAD545SAD546	682	1	0	2
10	SAD545SAD547	669	1	0	2
11	SAD545SAD550	665	1	0	2
8	SAD545SAD545	683	1	1	2
\.


--
-- Name: draw_slip_draw_slip_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('draw_slip_draw_slip_id_seq', 13, true);


--
-- Data for Name: drive_system; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY drive_system (drive_system_id, drive_system_name, drive_system_status, created_at, drive_system_language_code) FROM stdin;
1	Belt	1	2021-05-06 00:00:00	1
1	Belt	1	2021-05-06 00:00:00	2
2	Chain	1	2021-05-06 00:00:00	1
2	Chain	1	2021-05-06 00:00:00	2
3	Shaft	1	2021-05-06 00:00:00	1
3	Shaft	1	2021-05-06 00:00:00	2
4	Does not apply	1	2021-05-06 00:00:00	1
4	Does not apply	1	2021-05-06 00:00:00	2
\.


--
-- Name: drive_system_drive_system_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('drive_system_drive_system_id_seq', 1, false);


--
-- Data for Name: driver_details; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY driver_details (driver_details_id, user_id, vehicle_no, document_type_id, document_number, street_name, building_no, mobile_no, land_phone, location, longitude, latitude, doument_name, city, country_id, vehicle_reg_no, mulkiya, vehicle_type_id, license_exp_date, mulkiya_exp_date, emirates_id_number, emirates_id_file, driver_earning_percentage, driver_bank_id, bank_account_number, bank_ifsc_code, bank_swift_code, verified_count) FROM stdin;
\.


--
-- Data for Name: driver_earning; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY driver_earning (earning_id, user_id, order_id, created_date, earning, is_paid, paid_date, active_on, request_to_withdraw, order_seller_id) FROM stdin;
\.


--
-- Name: driver_earning_earning_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('driver_earning_earning_id_seq', 65, true);


--
-- Data for Name: driver_fcm_notification_group; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY driver_fcm_notification_group (notification_id) FROM stdin;
\.


--
-- Data for Name: driver_response; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY driver_response (dr_id, dr_notify_id, dr_driver_id, dr_amount, dr_status, dr_response_date) FROM stdin;
\.


--
-- Name: driver_response_dr_id_seq; Type: SEQUENCE SET; Schema: public; Owner: jarsite
--

SELECT pg_catalog.setval('driver_response_dr_id_seq', 980, true);


--
-- Data for Name: enquiry; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY enquiry (enquiry_id, user_id, car_id, car_vender_id, name, email, dial_code, phone_number, message, status, created_at, read_status) FROM stdin;
3	407	41	407	i7titiytit	navisanil202@gmail.com	971	656858875	ukfkuyfkyfffj	1	2020-12-13 00:00:00	0
12	412	44	412	anil enquiry	a@a.com	972	657556858	khgkgkgkkjh hlh ljijo;j; k;lklk l;k;lk lkk k';k	1	2020-12-16 15:57:30	0
13	412	44	412	vinayakamoorthi	vinayakdevi@gmail.com	973	9652387410	sdfsdfsdfsdf	1	2020-12-16 16:03:32	0
15	404	44	412	vinayakamoorthi	vinayakdevi@gmail.com	973	9659851445	I need a test drive on next week end.	1	2020-12-16 20:00:49	0
16	414	44	412	new	paru@gmail.com	964	1785962325	ghghgjj	1	2020-12-18 05:15:05	0
17	402	44	412	sooraj	sooraj.a2solution@gmail.com	973	9847823799	asdasdas	1	2020-12-18 07:48:21	0
18	402	19	407	sooraj sabu	soorajsabu117@gmail.com	\N	9847823799	Hi test	1	2020-12-18 08:18:29	0
19	402	19	407	sooraj sabu	soorajsabu117@gmail.com	\N	9847823799	Hi test	1	2020-12-18 08:20:19	0
20	402	19	407	sooraj sabu	soorajsabu117@gmail.com	\N	9847823799	Hi test	1	2020-12-18 08:21:15	0
21	402	19	407	sooraj sabu	soorajsabu117@gmail.com	\N	9847823799	Hi test	1	2020-12-18 08:23:22	0
22	402	19	407	sooraj sabu	soorajsabu117@gmail.com	\N	9847823799	Hi test	1	2020-12-18 08:24:48	0
23	402	19	407	sooraj sabu	soorajsabu117@gmail.com	\N	9847823799	Hi test	1	2020-12-18 08:25:16	0
24	402	19	407	sooraj sabu	soorajsabu117@gmail.com	\N	9847823799	Hi test	1	2020-12-18 08:25:45	0
25	402	19	407	sooraj sabu	soorajsabu117@gmail.com	\N	9847823799	Hi test	1	2020-12-18 08:26:10	0
26	402	19	407	sooraj sabu	soorajsabu117@gmail.com	\N	9847823799	Hi test	1	2020-12-18 08:26:35	0
27	404	44	412	vinayakamoorthi	vinayakdevi@gmail.com	973	9659852314	test enquiry	1	2020-12-18 08:28:27	0
28	402	45	412	sooraj sabu	soorajsabu117@gmail.com	\N	9847823799	Hi test	1	2020-12-18 08:29:09	0
29	402	45	412	sooraj sabu	soorajsabu117@gmail.com	\N	9847823799	Hi test	1	2020-12-18 08:31:15	0
30	404	44	412	vinayakam	vinay@gmail.com	973	9659851447	test enqueiry	1	2020-12-18 08:45:16	0
31	404	44	412	vinayakamoorthi	vinayakdevi@gmail.com	973	9658471230	test enquiry	1	2020-12-18 09:13:02	0
34	404	44	412	vinayakamoorthi	ananthivinay@gmail.com	973	1234567890	test new enquiry	1	2020-12-18 09:45:34	0
35	402	45	412	sooraj sabu	soorajsabu117@gmail.com	\N	9847823799	Hi test	1	2020-12-18 11:18:46	0
36	402	45	412	sooraj sabu	soorajsabu117@gmail.com	\N	9847823799	Hi test	1	2020-12-18 11:19:11	0
38	404	44	412	vinayakamoorthi	ananthivinay@gmail.com	973	9876543210	Test enquiry remarks	1	2020-12-18 13:37:10	0
39	412	44	412	ahmed	aaabbasi1@gmail.com	971	502076024	hi	1	2020-12-19 08:43:04	0
40	419	44	412	sbsnjdkd	bdbd@hdj.com	971	971554646	vbfbhjrjrjtj	1	2020-12-23 07:41:18	0
44	428	65	414	Dheeraj	dmv@yopmail.com	971	9718959696936	testing was a great app was the best gift i is a good morning and a good morning for me haha was a great app is it a	1	2020-12-30 05:50:39	0
46	432	75	428	dnnffk	riananil2009@gmail.com	971	545464634	dsfdfgdfgdfg	1	2021-01-01 01:52:42	0
47	432	81	433	vvbhhhhhh	riananil2009@gmail.com	971	545464634	Vhhhhhhh	1	2021-01-01 02:10:00	0
49	444	86	442	Nirupam Singh	dx.nirupam@gmail.com	971	586161786	Demo message	1	2021-01-09 08:31:46	0
50	444	86	442	Nirupam Singh	dx.nirupam@gmail.com	971	586161786	Demo Message.	1	2021-01-09 08:33:31	0
53	453	108	453	Ahmed Ali	aaabbasi1@gmail.com	971	502076024	i am interested in your add	1	2021-02-01 10:02:02	0
54	444	101	447	Nirupam User	info@nirupamsingh.com	973	586161786	This is demo text.	1	2021-02-04 13:50:39	1
55	444	101	447	Nirupam	info@nirupamsingh.com	973	586161786	This is demo text.	1	2021-02-04 13:54:12	1
52	444	91	445	DX Nirupam	dx.nirupam@gmail.com	971	586161786	Demo Message	1	2021-01-09 09:19:38	1
51	445	90	444	Nirupam Singh	info@nirupamsingh.com	971	568580823	Demo test message.	1	2021-01-09 08:57:27	1
37	414	40	402	paru	paru@gmail.om	971	9719874562310	please contact meee	1	2020-12-18 13:10:56	1
2	404	21	404	vinayakamoorthi	vinayakamoorthi.a2solution@gmail.com	1	9659851448	test enquiry	1	2020-12-12 00:00:00	1
4	404	21	404	dsfsdfsdfsdf	sdfsdf@sdfsdf.dsf	1	7502424123	sdfsdfsdfsdf	1	2020-12-15 00:00:00	1
5	407	19	404	sfsfaf	navisanil202@gmail.com	962	353535352352	asafasfafasf	1	2020-12-15 00:00:00	1
6	407	19	404	sfsfaf	navisanil202@gmail.com	962	353535	asafasfafasf	1	2020-12-15 00:00:00	1
7	407	19	404	sfsfaf	navisanil202@gmail.com	962	353535	asafasfafasf	1	2020-12-15 00:00:00	1
8	407	19	404	sfsfaf	navisanil202@gmail.com	962	353535	asafasfafasf	1	2020-12-15 00:00:00	1
10	404	21	404	vinayakamoorthi	vinayakdevi@gmail.com	1	9659851447	sdfsdfsdf sdfsdfsdf	1	2020-12-15 00:00:00	1
32	412	21	404	anil	anil@gmail.com	973	9659851447	test	1	2020-12-18 09:33:55	1
11	404	21	404	vinayakam	ananthivinay@gmail.com	971	9516230487	asdasdas asdasdas asdasd	1	2020-12-15 08:07:14	1
14	412	21	404	Santhosh	santhosh@gmail.com	973	9876543210	I need a test drive on Monday	1	2020-12-16 19:55:19	1
33	412	21	404	zdsasdasd	zdfsdf@sfdg.fg	973	9659852314	sdfsdfsdf	1	2020-12-18 09:42:45	1
41	404	21	404	sooraj sabu	ananthiexport@gmail.com	\N	9659851447	Hi test	1	2020-12-23 09:05:09	1
42	404	21	404	sooraj sabus	ananthiexport@gmail.com	\N	9659851447	Hi test	1	2020-12-23 09:06:33	1
43	404	21	404	sooraj sabus	ananthiexport@gmail.com	\N	9659851447	Hi test	1	2020-12-23 09:11:48	1
45	412	21	404	Anil	anilnavis@gmail.com	971	57547673	shshjsjshsbs	1	2020-12-30 13:14:57	1
48	419	21	404	hdhdj	gigaanil@gmail.com	971	54554546	Hdhdj udid	1	2021-01-01 07:49:52	1
57	448	104	445	Test Notification	info@nirupamsingh.com	971	586161786	This is a test for notification.	1	2021-02-06 08:14:19	1
56	445	102	448	Nirupam Singh	info@nirupamsingh.com	971	586161786	This is a test for Notification.	1	2021-02-06 08:11:47	1
58	465	110	448	Ahmed Ali	aaabbasi603@gmail.com	971	502076024	hello I am interested in your audi q7 is it still available...	1	2021-02-06 09:43:10	1
\.


--
-- Name: enquiry_enquiry_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('enquiry_enquiry_id_seq', 58, true);


--
-- Data for Name: exchange_rates; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY exchange_rates (exchange_rate_id, currency_id, api_rate, pay_in_rate, pay_out_rate, pay_in_min, pay_in_max, pay_out_min, pay_out_max) FROM stdin;
\.


--
-- Name: exchange_rates_exchange_rate_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('exchange_rates_exchange_rate_id_seq', 1, false);


--
-- Data for Name: external_rating; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY external_rating (rating_id, rating_good, rating_bad, recomend, user_id, date_time, review, product_attribute_id, product_id) FROM stdin;
\.


--
-- Name: external_rating_rating_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('external_rating_rating_id_seq', 1, false);


--
-- Data for Name: extras; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY extras (extras_id, extras_name, extras_language_code, extras_status, created_at) FROM stdin;
1	Climate Control	1	1	2020-09-05 08:58:44
1	Climate Control	2	1	2020-09-05 08:58:44
2	Cooled Seats	1	1	2020-09-05 08:58:57
2	Cooled Seats	2	1	2020-09-05 08:58:57
3	DVD Player	1	1	2020-09-05 09:01:21
3	DVD Player	2	1	2020-09-05 09:01:21
4	Automatic high beams	1	1	2021-02-02 07:50:37
4	Automatic high beams	2	1	2021-02-02 07:50:37
\.


--
-- Data for Name: failed_product_order_details; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY failed_product_order_details (product_order_id, order_block_id, shipping_charge, discount_price, vat_price, total_price, payment_status, delivery_status, shipping_address_id, transaction_id_no, order_placed_date, payment_date, payment_type, user_id, coupon_code, driver_order_id, actual_amount_paid, redeemed_amount, shipping_type, buy_mode) FROM stdin;
\.


--
-- Data for Name: failed_product_order_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY failed_product_order_history (history_id, order_block_id, product_id, product_attribute_id, purchase_qty, unit_price, teyar_commission, category_commission, product_sub_price, unit_shipping_charge, shipping_type, user_id, driver_order_id, deliver_status, celebrity_id) FROM stdin;
\.


--
-- Data for Name: faq; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY faq (faq_id, faq_title, faq_description, faq_title_arabic, faq_description_arabic, updated_at, status, meta_title, meta_keyword, meta_description) FROM stdin;
5	Can I leave a tip for driver that brings my order?	<p>We do not accept tips for Pickup or Delivery, but you can show your appreciation with a positive review on your customer survey after you receive your order.</p>	Can I leave a tip for driver that brings my order?	<p>We do not accept tips for Pickup or Delivery, but you can show your appreciation with a positive review on your customer survey after you receive your order.</p>	2019-09-26 13:28:25	1	m title	mkey	mdesc
4	What products are available?	<p>All clothing and accessoriesÃ‚Â are available.</p>	What products are available?	<p>All clothing and accessoriesÃ‚Â are available.</p>	2020-03-21 12:52:15	1	m title	mkey	mdesc
3	What is the mode of payment?	<p>Customer can buy products using cash/credit/debit card.Ã‚Â </p>	What is the mode of payment?	<p>Customer can buy products using cash/credit/debit card.Ã‚Â .Ã‚Â </p>	2020-03-21 12:52:34	1	m title	mkey	mdesc
2	What is  Automark ?	<p>Khiat is an online clothing and accessories ecommerce store</p>	What is  Automark ?	<p>Khiat is an online clothing and accessories ecommerce store</p>	2020-12-11 12:38:46	1	m title	mkey	mdesc
6	Can I pay with Automark?	<p>Yes, you can pay with Automark</p>	Can I pay with Khiat Wallet?	<p>Yes, you can pay with Automark.</p>	2021-02-01 11:26:45	1	m title	mkey	mdesc
\.


--
-- Name: faq_faq_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('faq_faq_id_seq', 6, true);


--
-- Data for Name: favourate; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY favourate (id, user_id, car_id, favourate_added_time) FROM stdin;
114	403	40	2020-12-14 13:41:26
118	403	19	2020-12-15 09:23:13
193	422	54	2020-12-23 14:58:17
125	403	39	2020-12-16 09:13:01
126	403	38	2020-12-16 10:19:14
127	403	42	2020-12-16 10:19:48
194	422	53	2020-12-23 14:58:19
195	422	56	2020-12-23 15:13:52
198	418	20	2020-12-28 07:17:11
199	412	57	2020-12-28 09:35:01
202	412	70	2020-12-30 13:17:07
203	412	66	2020-12-30 13:17:26
138	403	52	2020-12-19 10:48:03
140	403	44	2020-12-19 11:04:26
205	412	75	2020-12-31 06:45:11
206	432	82	2021-01-01 02:29:45
208	402	26	2021-01-06 08:46:49
211	466	21	2021-04-19 07:49:45
150	414	55	2020-12-19 12:26:10
162	412	55	2020-12-23 07:13:56
163	412	56	2020-12-23 07:14:02
165	412	34	2020-12-23 07:14:39
177	402	56	2020-12-23 14:06:52
181	402	51	2020-12-23 14:07:32
182	402	52	2020-12-23 14:07:37
\.


--
-- Name: favourate_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('favourate_id_seq', 211, true);


--
-- Data for Name: favourate_sellers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY favourate_sellers (fav_seller_id, user_id, seller_id, fav_created_at) FROM stdin;
\.


--
-- Name: favourate_sellers_fav_seller_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('favourate_sellers_fav_seller_id_seq', 234, true);


--
-- Data for Name: followers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY followers (id, follower_id, followed_by_id) FROM stdin;
\.


--
-- Name: followers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('followers_id_seq', 1, false);


--
-- Data for Name: freelance_project_enquiry; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY freelance_project_enquiry (enquiry_id, project_id, user_id, comment, created_at, freelancer_user_id) FROM stdin;
24	0	309	hi	2020-07-16 06:48:54	364
25	0	0	hi	2020-07-16 12:06:30	364
26	0	0	hi	2020-07-16 12:10:09	364
27	0	309	hi	2020-07-16 12:10:22	364
28	0	0	hi	2020-07-16 12:21:13	364
29	0	0	this is a function of the year again when we all pledge to change the end of the year again when we all pledge to change the end	2020-07-16 12:34:37	364
30	0	318	Happy birthday and a great friend nte was very very happy to see this place in a very very good spot 	2020-07-16 13:04:12	364
31	0	318	I will submit the email with you tomorrow 	2020-07-16 13:05:54	364
32	0	0	sjsjsjsjs	2020-07-16 15:49:38	364
33	0	339	 Bb	2020-07-17 08:41:59	342
34	0	339	Hhhjj	2020-07-17 12:58:15	342
35	0	0	this is a function of the year again	2020-07-23 13:17:09	365
36	0	0	test	2020-07-23 17:25:39	365
24	0	309	hi	2020-07-16 06:48:54	364
25	0	0	hi	2020-07-16 12:06:30	364
26	0	0	hi	2020-07-16 12:10:09	364
27	0	309	hi	2020-07-16 12:10:22	364
28	0	0	hi	2020-07-16 12:21:13	364
29	0	0	this is a function of the year again when we all pledge to change the end of the year again when we all pledge to change the end	2020-07-16 12:34:37	364
30	0	318	Happy birthday and a great friend nte was very very happy to see this place in a very very good spot 	2020-07-16 13:04:12	364
31	0	318	I will submit the email with you tomorrow 	2020-07-16 13:05:54	364
32	0	0	sjsjsjsjs	2020-07-16 15:49:38	364
33	0	339	 Bb	2020-07-17 08:41:59	342
34	0	339	Hhhjj	2020-07-17 12:58:15	342
35	0	0	this is a function of the year again	2020-07-23 13:17:09	365
36	0	0	test	2020-07-23 17:25:39	365
\.


--
-- Name: freelance_project_enquiry_enquiry_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('freelance_project_enquiry_enquiry_id_seq', 36, true);


--
-- Data for Name: freelance_projects; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY freelance_projects (freelance_project_id, user_id, project_title, project_description, project_image, project_status, created_at, updated_at, project_location, project_date) FROM stdin;
4	364	Second freelance project	project description	895973fc7c9e8328d9868575ec26e255.jpg	0	2020-07-10 06:37:40	2020-07-10 06:37:40	\N	\N
5	364	Mark qwert	\N	feff05c45a34e3dc5e5a543cb00b53b9.jpg	0	2020-07-16 14:11:23	2020-07-16 14:11:23	\N	\N
6	364	Mark qwert	\N	cafca22077194224b0a114527c8e5681.jpg	0	2020-07-16 14:11:40	2020-07-16 14:11:40	\N	\N
7	364	Mark qwert	\N	6df650106b7dd38cc8aae4479077c513.jpg	0	2020-07-16 14:12:52	2020-07-16 14:12:52	\N	\N
8	364	Mark qwert	\N	fe024144cbcec8fad978ddcf5dd2a723.jpg	0	2020-07-16 14:13:54	2020-07-16 14:13:54	\N	\N
9	364	Mark qwert	\N	9c53ec2588f0d31cb212d554a60306a4.jpg	0	2020-07-16 14:14:16	2020-07-16 14:14:16	\N	\N
10	364	Mark qwert	\N	d65063176c918a37f5de2cc2fc70f185.jpg	0	2020-07-16 14:14:24	2020-07-16 14:14:24	\N	\N
11	364	Mark qwert	\N	14e7fe62b55b10fa1ff751ff1189ee80.jpg	0	2020-07-16 14:14:38	2020-07-16 14:14:38	\N	\N
12	309	Second freelance project	project description	fed61762a8dee71a2e482cc56fae9358.jpg	0	2020-07-16 14:15:03	2020-07-16 14:15:03	thodupuzha	2020-04-12
14	364	Mark 3	\N	c86a88498999a6968c97ac1e3be74fda.jpg	0	2020-07-16 14:20:34	2020-07-16 14:20:34	Vadakara, Eramala	2020-07-16
15	0	Second freelance project test	project description	dfeb21894a09637fca5360acb7903618.jpg	0	2020-07-17 08:41:05	2020-07-17 08:41:05	kozikode,USA	2022-02-02
16	0	Second freelance project test	project description	2bb6a1ef5a4354efd77e9d93f9853c77.jpg	0	2020-07-17 08:45:13	2020-07-17 08:45:13	kozikode,USA	2022-02-02
17	0	Second freelance project test	\N	edd856432f1db37a827933cab0c8d01f.jpg	0	2020-07-17 15:16:41	2020-07-17 15:16:41	kozikode,USA	2022-02-02
18	365	test	\N	2839e4723a17ececb493215c016bafbf.jpeg	0	2020-07-17 15:41:18	2020-07-17 15:41:18	Vatakara	2020-07-17
19	365	this is a function of the year again when	\N	c21edf4b376b1b1f224a58d6889b78cc.jpeg	0	2020-07-23 13:05:11	2020-07-23 13:05:11	Triveni Complex, Vatakara - Thiruvallur - Perambra Rd, Edodi, Vatakara, Kerala 673101, India, 	2020-07-24
20	365	Test project	\N	b1c672139037fe77fc23a87cbda10ced.jpeg	0	2020-07-23 18:13:06	2020-07-23 18:13:06	Vatakara	2020-07-24
4	364	Second freelance project	project description	895973fc7c9e8328d9868575ec26e255.jpg	0	2020-07-10 06:37:40	2020-07-10 06:37:40	\N	\N
5	364	Mark qwert	\N	feff05c45a34e3dc5e5a543cb00b53b9.jpg	0	2020-07-16 14:11:23	2020-07-16 14:11:23	\N	\N
6	364	Mark qwert	\N	cafca22077194224b0a114527c8e5681.jpg	0	2020-07-16 14:11:40	2020-07-16 14:11:40	\N	\N
7	364	Mark qwert	\N	6df650106b7dd38cc8aae4479077c513.jpg	0	2020-07-16 14:12:52	2020-07-16 14:12:52	\N	\N
8	364	Mark qwert	\N	fe024144cbcec8fad978ddcf5dd2a723.jpg	0	2020-07-16 14:13:54	2020-07-16 14:13:54	\N	\N
9	364	Mark qwert	\N	9c53ec2588f0d31cb212d554a60306a4.jpg	0	2020-07-16 14:14:16	2020-07-16 14:14:16	\N	\N
10	364	Mark qwert	\N	d65063176c918a37f5de2cc2fc70f185.jpg	0	2020-07-16 14:14:24	2020-07-16 14:14:24	\N	\N
11	364	Mark qwert	\N	14e7fe62b55b10fa1ff751ff1189ee80.jpg	0	2020-07-16 14:14:38	2020-07-16 14:14:38	\N	\N
12	309	Second freelance project	project description	fed61762a8dee71a2e482cc56fae9358.jpg	0	2020-07-16 14:15:03	2020-07-16 14:15:03	thodupuzha	2020-04-12
14	364	Mark 3	\N	c86a88498999a6968c97ac1e3be74fda.jpg	0	2020-07-16 14:20:34	2020-07-16 14:20:34	Vadakara, Eramala	2020-07-16
15	0	Second freelance project test	project description	dfeb21894a09637fca5360acb7903618.jpg	0	2020-07-17 08:41:05	2020-07-17 08:41:05	kozikode,USA	2022-02-02
16	0	Second freelance project test	project description	2bb6a1ef5a4354efd77e9d93f9853c77.jpg	0	2020-07-17 08:45:13	2020-07-17 08:45:13	kozikode,USA	2022-02-02
17	0	Second freelance project test	\N	edd856432f1db37a827933cab0c8d01f.jpg	0	2020-07-17 15:16:41	2020-07-17 15:16:41	kozikode,USA	2022-02-02
18	365	test	\N	2839e4723a17ececb493215c016bafbf.jpeg	0	2020-07-17 15:41:18	2020-07-17 15:41:18	Vatakara	2020-07-17
19	365	this is a function of the year again when	\N	c21edf4b376b1b1f224a58d6889b78cc.jpeg	0	2020-07-23 13:05:11	2020-07-23 13:05:11	Triveni Complex, Vatakara - Thiruvallur - Perambra Rd, Edodi, Vatakara, Kerala 673101, India, 	2020-07-24
20	365	Test project	\N	b1c672139037fe77fc23a87cbda10ced.jpeg	0	2020-07-23 18:13:06	2020-07-23 18:13:06	Vatakara	2020-07-24
\.


--
-- Name: freelance_projects_freelance_project_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('freelance_projects_freelance_project_id_seq', 20, true);


--
-- Data for Name: fuel_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY fuel_type (fuel_type_id, fuel_name, fuel_status, fuel_language_code, fuel_icon, created_at, vehicle_type) FROM stdin;
5	Electric	1	1	\N	2021-05-05 02:19:15	1
5	كهربائي	1	2	\N	2021-05-05 02:19:15	1
4	Hybrid	1	1	\N	2021-05-05 02:19:22	1
4	هايبرد	1	2	\N	2021-05-05 02:19:22	1
3	Diesel	1	1	\N	2021-05-05 02:19:31	1
3	ديزل	1	2	\N	2021-05-05 02:19:31	1
2	Gasoline	1	1	\N	2021-05-05 02:19:39	1
2	الغازولين	1	2	\N	2021-05-05 02:19:39	1
1	Petrol	1	1	180919.png	2021-05-05 02:19:48	1
1	Petrol	1	2	180919.png	2021-05-05 02:19:48	1
6	Petrol	1	1	\N	2021-05-05 02:20:12	2
6	Petrol	1	2	\N	2021-05-05 02:20:12	2
7	Diesel	1	1	\N	2021-05-05 02:20:28	3
7	Diesel	1	2	\N	2021-05-05 02:20:28	3
8	Petrol	1	1	\N	2021-05-05 02:20:45	4
8	Petrol	1	2	\N	2021-05-05 02:20:45	4
9	Diesel	1	1	\N	2021-07-08 07:42:34	2
9	Diesel	1	2	\N	2021-07-08 07:42:34	2
\.


--
-- Data for Name: get_a_quote; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY get_a_quote (qutote_id, user_id, product_id, product_variant_id, quote_status, created_at, quantity, message) FROM stdin;
1	315	349	420	1	\N	12	asdasd
2	315	349	420	1	\N	12	asdasd
3	315	349	420	1	\N	12	asdasd
4	315	349	420	1	\N	12	asdasd
5	332	353	424	1	\N	10	test
6	309	350	421	1	\N	1	test api
7	309	350	421	1	\N	1	test api
8	309	350	421	1	\N	1	test api 2
9	323	409	484	1	\N	1	web
10	309	350	421	1	\N	1	test api 2
11	309	350	421	1	\N	1	test api 2
12	318	351	422	1	\N	8	Hgg was a great night for the
13	0	12	1	1	\N	10	Wow! sasas as
14	0	358	429	1	\N	10	This is a function of the year again when we all
15	0	358	429	1	\N	5	Test project manager at a
16	339	352	423	1	\N	1	Vhhhh
17	339	356	427	1	\N	1	Uuui
18	356	352	423	1	\N	2	test
19	0	351	422	1	\N	159	Gghhhhg
20	0	353	424	1	\N	12	this is a function of the year again
1	315	349	420	1	\N	12	asdasd
2	315	349	420	1	\N	12	asdasd
3	315	349	420	1	\N	12	asdasd
4	315	349	420	1	\N	12	asdasd
5	332	353	424	1	\N	10	test
6	309	350	421	1	\N	1	test api
7	309	350	421	1	\N	1	test api
8	309	350	421	1	\N	1	test api 2
9	323	409	484	1	\N	1	web
10	309	350	421	1	\N	1	test api 2
11	309	350	421	1	\N	1	test api 2
12	318	351	422	1	\N	8	Hgg was a great night for the
13	0	12	1	1	\N	10	Wow! sasas as
14	0	358	429	1	\N	10	This is a function of the year again when we all
15	0	358	429	1	\N	5	Test project manager at a
16	339	352	423	1	\N	1	Vhhhh
17	339	356	427	1	\N	1	Uuui
18	356	352	423	1	\N	2	test
19	0	351	422	1	\N	159	Gghhhhg
20	0	353	424	1	\N	12	this is a function of the year again
\.


--
-- Name: get_a_quote_qutote_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('get_a_quote_qutote_id_seq', 20, true);


--
-- Data for Name: home_banners; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY home_banners (home_banner_id, banner_image_1, banner_image_2, url1, url2) FROM stdin;
1	5c16f9b56521a7fe95c519d63a328e33.jpg	08251fc918400a934f0cbb42552b833e.jpg	https://loyaltyhubapp.com/ishelf/products/mobiles/cEZKNEgrN20yVzJDck1ENXdlbGc2QT09	https://loyaltyhubapp.com/ishelf/realme-x3-superzoom/pt/UE4rWllTNytmbzdrZmlwdUk3eVFvUT09/
1	5c16f9b56521a7fe95c519d63a328e33.jpg	08251fc918400a934f0cbb42552b833e.jpg	https://loyaltyhubapp.com/ishelf/products/mobiles/cEZKNEgrN20yVzJDck1ENXdlbGc2QT09	https://loyaltyhubapp.com/ishelf/realme-x3-superzoom/pt/UE4rWllTNytmbzdrZmlwdUk3eVFvUT09/
\.


--
-- Data for Name: home_banners_bottom; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY home_banners_bottom (home_banner_bottom_id, banner_image_1, banner_image_2, banner_image_3, banner_image_4, banner_image_5, url_1, url_2, url_3, url_4, url_5, banner_image_6, url_6) FROM stdin;
1	a9a8460fd6204c180ea6d933288b3553.jpg	204434d21ccbc769ca2786b5a406b5fb.jpg	d1dab182c96d9324c999de59a223e2ca.jpg	7961bcf7be54f38c59c942219f6491e3.jpg	8eace1f2630f9046dd99ff46636875be.jpg	https://loyaltyhubapp.com/ishelf/canon-m50-mirrorless-camera/pt/TnR1QktOUXJPRGtTeStMWWJRbGhwUT09/	https://loyaltyhubapp.com/ishelf/products/speakers/UnpucXA0U2phVk4za1NkdUJ5ZWdndz09	https://loyaltyhubapp.com/ishelf/canon-m50-mirrorless-camera/pt/TnR1QktOUXJPRGtTeStMWWJRbGhwUT09/	https://loyaltyhubapp.com/ishelf/products/desktop-pcs/dktwM0xDcThMRm9hRWc5MHhLSnFFdz09	https://loyaltyhubapp.com/ishelf/products/speakers/UnpucXA0U2phVk4za1NkdUJ5ZWdndz09	55f95bc91e229c5d6bbabbf7669f1536.jpg	https://loyaltyhubapp.com/ishelf/products/speakers/UnpucXA0U2phVk4za1NkdUJ5ZWdndz09
\.


--
-- Name: home_banners_home_banner_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('home_banners_home_banner_id_seq', 1, true);


--
-- Data for Name: home_offers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY home_offers (home_offer_id, offer_title, offer_subtitle, url) FROM stdin;
1	omg! just look at the great deals!	save up to 30% to 40% off	https://loyaltyhubapp.com/ishelf/products/tvs-and-appliances/MmRPL21KWHhxdENkSWpYOHoxSzVPQT09
\.


--
-- Name: home_offers_home_offer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('home_offers_home_offer_id_seq', 1, true);


--
-- Data for Name: hoursepower; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY hoursepower (hourse_power_id, hourse_power_range) FROM stdin;
1	Less than 150 HP
2	150 - 200 HP
3	200 - 300 HP
4	300 - 400 HP
5	400 - 500 HP
6	500 - 600 HP
7	600 - 700 HP
8	700 - 800 HP
9	800 - 900 HP
10	900+ HP
\.


--
-- Name: hoursepower_hourse_power_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('hoursepower_hourse_power_id_seq', 11, true);


--
-- Data for Name: how_it_work; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY how_it_work (work_id, title, title_arabic, work_desc, work_desc_arbic, work_status, created_date, updated_date, icon) FROM stdin;
\.


--
-- Name: how_it_work_work_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('how_it_work_work_id_seq', 5, true);


--
-- Data for Name: journey; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY journey (journey_id, journey_location, journey_lattitude, journey_longitude, journey_status, journey_driver_id, journey_order_id, journey_start_time, journey_heading) FROM stdin;
\.


--
-- Name: journey_journey_driver_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('journey_journey_driver_id_seq', 1, false);


--
-- Name: journey_journey_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('journey_journey_id_seq', 1, false);


--
-- Name: journey_journey_lattitude_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('journey_journey_lattitude_seq', 1, false);


--
-- Name: journey_journey_location_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('journey_journey_location_seq', 1, false);


--
-- Name: journey_journey_longitude_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('journey_journey_longitude_seq', 1, false);


--
-- Name: journey_journey_status_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('journey_journey_status_seq', 1, false);


--
-- Data for Name: mall; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY mall (mall_id, mall_name, mall_language_code, mall_status) FROM stdin;
1	Outside	1	1
1	Outside	2	1
2	Dragon mall	1	1
2	Dragon mall	2	1
\.


--
-- Data for Name: measurement_point; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY measurement_point (point_id, point_name, point_name_arabic, point_status, point_uid, point_is_required, category_id, point_created_date) FROM stdin;
\.


--
-- Name: measurement_point_point_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('measurement_point_point_id_seq', 31, true);


--
-- Data for Name: measurement_point_values; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY measurement_point_values (point_val_id, point_val_value, point_val_status, measurement_point_id) FROM stdin;
1	50	1	1
2	60	1	1
4	10	1	2
5	20	1	2
6	30	1	2
7	12	1	3
8	13	1	3
9	14	1	3
11	30	1	4
12	31	1	4
13	32	1	4
14	30	1	5
15	32	1	5
16	34	1	5
17	36	1	5
18	36	1	6
19	38	1	6
20	10	1	7
21	20	1	7
22	30	1	7
23	20	1	8
24	21	1	8
25	22	1	8
26	23	1	8
27	30	1	9
28	31	1	9
29	32	1	9
30	40	1	10
31	41	1	10
32	42	1	10
33	43	1	10
34	12	1	11
35	13	1	11
36	14	1	11
37	5	1	12
38	10	1	12
39	15	1	12
40	6	1	13
41	9	1	13
42	12	1	13
43	80	1	14
44	85	1	14
45	90	1	14
46	10	1	15
47	12	1	15
48	14	1	15
49	16	1	15
50	28	1	16
51	30	1	16
52	1	1	17
53	2	1	17
54	3	1	17
55	60	1	18
56	62	1	18
57	63	1	18
58	7	1	19
59	8	1	19
60	9	1	19
61	28	1	20
62	30	1	20
63	32	1	20
64	34	1	20
65	36	1	20
67	20	1	22
68	25	1	22
69	30	1	22
70	35	1	22
71	40	1	22
3	70	1	1
73	10	1	23
74	11	1	23
75	12	1	23
76	12	1	24
77	14	1	24
78	16	1	24
79	20	1	25
80	21	1	25
81	22	1	25
82	23	1	25
83	25	1	26
84	26	1	26
85	80	1	27
86	85	1	27
87	90	1	27
88	1	1	28
89	2	1	28
90	3	1	28
91	28	1	29
92	30	1	29
93	32	1	29
94	34	1	29
95	50	1	30
96	55	1	30
97	60	1	30
98	5	1	31
99	10	1	31
100	15	1	31
\.


--
-- Name: measurement_point_values_point_val_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('measurement_point_values_point_val_id_seq', 100, true);


--
-- Data for Name: mechanical_condition; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY mechanical_condition (mechanical_condition_id, mechanical_condition, mc_language_code, mc_status, created_at, vehicle_type) FROM stdin;
5	Ngoing minor & major faults	1	1	2021-05-05 11:30:16	1
5	ngoing minor & major faults	2	1	2021-05-05 11:30:16	1
4	Major faults fixed, small remain	1	1	2021-05-05 11:32:21	1
4	Major faults fixed, small remain	2	1	2021-05-05 11:32:21	1
3	Major faults, all fixed	1	1	2021-05-05 11:32:31	2
3	Major faults, all fixed	2	1	2021-05-05 11:32:31	2
2	Minor faults, all fixed	1	1	2021-05-05 11:32:43	2
2	Minor faults, all fixed	2	1	2021-05-05 11:32:43	2
1	Perfect inside and out	1	1	2021-05-05 11:33:03	3
1	Perfect inside and out	2	1	2021-05-05 11:33:03	3
6	Perfect inside and out	1	1	2021-05-05 11:37:24	4
6	Perfect inside and out	2	1	2021-05-05 11:37:24	4
\.


--
-- Data for Name: menu_permission; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY menu_permission (menu_perm_id, menu_id, admin_user_id, perm_view, perm_add, perm_delete, perm_edit, perm_date) FROM stdin;
1	1	8	1	1	1	1	2019-01-11 05:49:03
2	2	8	1	1	1	1	2019-01-11 05:49:03
3	3	8	1	1	1	1	2019-01-11 05:49:03
4	4	8	1	1	1	1	2019-01-11 05:49:03
5	5	8	1	1	1	1	2019-01-11 05:49:03
6	6	8	1	1	1	1	2019-01-11 05:49:03
7	7	8	1	1	1	1	2019-01-11 05:49:03
8	8	8	1	1	1	1	2019-01-11 05:49:03
393	1	11	1	1	1	1	2019-01-17 12:44:30
394	2	11	1	1	1	1	2019-01-17 12:44:30
395	3	11	1	0	0	0	2019-01-17 12:44:30
396	4	11	1	0	0	0	2019-01-17 12:44:30
397	5	11	1	0	0	0	2019-01-17 12:44:30
398	6	11	1	0	0	0	2019-01-17 12:44:30
399	7	11	1	0	0	0	2019-01-17 12:44:30
400	8	11	1	0	0	0	2019-01-17 12:44:30
353	1	1	1	1	1	1	2019-01-15 12:03:56
354	2	1	1	1	1	1	2019-01-15 12:03:56
355	3	1	1	1	1	1	2019-01-15 12:03:56
356	4	1	1	1	1	1	2019-01-15 12:03:56
357	5	1	1	1	1	1	2019-01-15 12:03:56
358	6	1	1	1	1	1	2019-01-15 12:03:56
359	7	1	1	1	1	1	2019-01-15 12:03:56
360	8	1	1	1	1	1	2019-01-15 12:03:56
377	1	9	1	0	0	0	2019-01-16 11:51:26
378	2	9	1	0	0	0	2019-01-16 11:51:26
379	3	9	1	1	1	1	2019-01-16 11:51:26
380	4	9	1	0	0	0	2019-01-16 11:51:26
381	5	9	1	0	0	0	2019-01-16 11:51:26
382	6	9	1	0	0	0	2019-01-16 11:51:26
383	7	9	1	0	0	0	2019-01-16 11:51:26
384	8	9	1	0	0	0	2019-01-16 11:51:26
401	1	12	0	0	0	0	2019-11-25 13:14:03
402	2	12	0	0	0	0	2019-11-25 13:14:03
403	3	12	0	0	0	0	2019-11-25 13:14:03
404	4	12	1	1	1	1	2019-11-25 13:14:03
405	5	12	1	1	1	1	2019-11-25 13:14:03
406	6	12	0	0	0	0	2019-11-25 13:14:03
407	7	12	0	0	0	0	2019-11-25 13:14:03
408	8	12	0	0	0	0	2019-11-25 13:14:03
417	1	13	1	1	1	1	2019-11-26 10:07:10
418	2	13	1	1	1	1	2019-11-26 10:07:10
419	3	13	1	1	1	1	2019-11-26 10:07:10
420	4	13	1	1	1	1	2019-11-26 10:07:10
421	5	13	1	1	1	1	2019-11-26 10:07:10
422	6	13	1	1	1	1	2019-11-26 10:07:10
423	7	13	1	1	1	1	2019-11-26 10:07:10
424	8	13	1	1	1	1	2019-11-26 10:07:10
601	1	19	1	0	0	0	2019-11-30 14:42:56
602	2	19	1	0	0	0	2019-11-30 14:42:56
603	3	19	1	0	0	0	2019-11-30 14:42:56
604	4	19	1	0	0	0	2019-11-30 14:42:56
605	5	19	1	0	0	0	2019-11-30 14:42:56
606	6	19	1	0	0	0	2019-11-30 14:42:56
607	7	19	1	0	0	0	2019-11-30 14:42:56
608	8	19	1	0	0	0	2019-11-30 14:42:56
457	1	14	0	0	0	0	2019-11-28 08:44:52
458	2	14	0	0	0	0	2019-11-28 08:44:52
459	3	14	1	0	0	0	2019-11-28 08:44:52
460	4	14	1	0	0	0	2019-11-28 08:44:52
461	5	14	0	0	0	0	2019-11-28 08:44:52
462	6	14	0	0	0	0	2019-11-28 08:44:52
463	7	14	0	0	0	0	2019-11-28 08:44:52
464	8	14	0	0	0	0	2019-11-28 08:44:52
481	1	15	0	0	0	0	2019-11-29 08:36:22
482	2	15	0	0	0	0	2019-11-29 08:36:22
483	3	15	0	0	0	0	2019-11-29 08:36:22
484	4	15	1	0	0	0	2019-11-29 08:36:22
485	5	15	0	0	0	0	2019-11-29 08:36:22
486	6	15	0	0	0	0	2019-11-29 08:36:22
487	7	15	0	0	0	0	2019-11-29 08:36:22
488	8	15	0	0	0	0	2019-11-29 08:36:22
649	1	18	1	0	0	0	2019-11-30 17:25:54
650	2	18	0	0	0	0	2019-11-30 17:25:54
651	3	18	0	0	0	0	2019-11-30 17:25:54
652	4	18	0	0	0	0	2019-11-30 17:25:54
653	5	18	1	0	0	0	2019-11-30 17:25:54
654	6	18	0	0	0	0	2019-11-30 17:25:54
655	7	18	0	0	0	0	2019-11-30 17:25:54
656	8	18	0	0	0	0	2019-11-30 17:25:54
497	1	16	0	0	0	0	2019-11-30 07:37:17
498	2	16	0	0	0	0	2019-11-30 07:37:17
499	3	16	0	0	0	0	2019-11-30 07:37:17
500	4	16	1	1	0	0	2019-11-30 07:37:17
501	5	16	0	0	0	0	2019-11-30 07:37:17
502	6	16	0	0	0	0	2019-11-30 07:37:17
503	7	16	0	0	0	0	2019-11-30 07:37:17
504	8	16	0	0	0	0	2019-11-30 07:37:17
666	1	17	1	1	1	1	2020-01-18 06:42:12
667	2	17	1	1	1	1	2020-01-18 06:42:12
668	3	17	1	1	1	1	2020-01-18 06:42:12
669	4	17	1	1	1	1	2020-01-18 06:42:12
670	5	17	1	1	1	1	2020-01-18 06:42:12
671	6	17	1	1	1	1	2020-01-18 06:42:12
672	7	17	1	1	1	1	2020-01-18 06:42:12
673	8	17	1	1	1	1	2020-01-18 06:42:12
674	9	17	1	1	1	1	2020-01-18 06:42:12
675	11	1	1	1	1	1	2020-06-24 00:00:00
\.


--
-- Name: menu_permission_menu_perm_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('menu_permission_menu_perm_id_seq', 675, true);


--
-- Data for Name: meta_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY meta_tags (meta_tags_id, meta_title, meta_keyword, meta_description, meta_type) FROM stdin;
1	Test	Test	Test	1
1	Test	Test	Test	1
\.


--
-- Name: meta_tags_meta_tags_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('meta_tags_meta_tags_id_seq', 1, true);


--
-- Data for Name: module_master; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY module_master (module_id, module_name, module_status) FROM stdin;
1	customer	1
2	vendor	1
3	celebrity	1
4	driver	1
6	country	1
7	city	1
8	category	1
9	attribute	1
10	attribute value	1
11	brand	1
12	web banner	1
13	web slider	1
14	web dragon slider	1
15	dragon slider app	1
16	app banner	1
17	app slider	1
19	app dragon offer banner	1
20	app home banner	1
21	dragon profile image	1
22	web basic details	1
23	admin user	1
24	permission	1
25	teyaar commission	1
26	category attribute	1
27	category attribute value	1
28	measurement point	1
29	measurement point value	1
30	car models	1
31	body type	1
32	fuel type	1
33	color	1
34	transmission	1
5	Car	1
\.


--
-- Name: module_master_module_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('module_master_module_id_seq', 29, true);


--
-- Data for Name: newsletter; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY newsletter (newsletter_id, newsletter_email, newsletter_date) FROM stdin;
1	sdfsdf@sdds.com	2020-01-14 12:51:00.159735
2	tester305@gmail.com	2020-03-29 14:07:05.330849
3	dijo@yopmail.com	2020-03-30 09:02:43.751533
4	anilnavis@gmail.com	2020-03-30 09:27:35.056982
5	testuser123@dispostable.com	2020-04-01 07:45:21.074036
6	jo@yopmail.com	2020-04-01 13:08:36.655064
7	aswin.krishn@gmail.com	2020-08-20 05:21:22.117809
8	sfsfs@we.com	2020-08-20 09:20:32.758292
9	gsggs@hh.com	2020-08-20 11:40:38.847434
10	ananthivinay@gmail.com	2020-12-10 12:37:28.186468
\.


--
-- Name: newsletter_newsletter_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('newsletter_newsletter_id_seq', 10, true);


--
-- Data for Name: notification; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY notification (id, title, message, type, booking_id, to_id, from_id, notification_date, bulk_notification_id, status) FROM stdin;
\.


--
-- Data for Name: notification_groups; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY notification_groups (notification_group_id, group_name, topic_id, user_type) FROM stdin;
\.


--
-- Name: notification_groups_notification_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('notification_groups_notification_group_id_seq', 1, false);


--
-- Name: notification_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('notification_id_seq', 1, false);


--
-- Name: notification_message_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('notification_message_seq', 1, false);


--
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY notifications (id, notification_message, user_id, date, notification_type) FROM stdin;
\.


--
-- Name: notifications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('notifications_id_seq', 1, false);


--
-- Data for Name: notify_dragon_drivers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY notify_dragon_drivers (nsd_id, nsd_product_id, nsd_product_attribute_id, nsd_user_id, nsd_address_id, nsd_status, nsd_created_date, auto_id, nsd_selected_driver_id, nsd_driver_accept_status, purchase_group_id, nsd_cancel_status, nsd_purchase_status, nsd_start_status) FROM stdin;
\.


--
-- Name: notify_dragon_drivers_auto_id_seq; Type: SEQUENCE SET; Schema: public; Owner: jarsite
--

SELECT pg_catalog.setval('notify_dragon_drivers_auto_id_seq', 1651, true);


--
-- Data for Name: offer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY offer (offer_id, offer_image, offer_product_id) FROM stdin;
1	912116.jpg	151
2	599690.jpg	310
3	102626.jpg	324
1	912116.jpg	151
2	599690.jpg	310
3	102626.jpg	324
\.


--
-- Data for Name: offer_bank_master; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY offer_bank_master (bank_id, bank_name, bank_name_arabic, bank_image) FROM stdin;
12	ADIB	ADIB	752459.jpg
13	ADCB	ADCB	239072.jpg
12	ADIB	ADIB	752459.jpg
13	ADCB	ADCB	239072.jpg
\.


--
-- Data for Name: offer_banners_app; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY offer_banners_app (si_id, si_name, si_target, si_url, si_language_code, si_status, si_created_date, si_image, si_type, si_type_id) FROM stdin;
1	Test 2	2		1	1	2020-08-11 10:34:46	952782.jpg	0	33
1	Test 1	2		2	1	2020-08-22 08:26:14	952782.jpg	0	33
2	Slider 3	2		1	1	2020-08-11 10:35:50	049455.jpg	0	32
2	Slider 3	2		2	1	2020-08-22 13:49:54	049455.jpg	0	32
\.


--
-- Name: offer_offer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('offer_offer_id_seq', 3, true);


--
-- Data for Name: order_reported_issue; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY order_reported_issue (order_id, created_date, report_issue_id, issue_text) FROM stdin;
\.


--
-- Name: order_reported_issue_report_issue_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('order_reported_issue_report_issue_id_seq', 118, true);


--
-- Data for Name: own_shipping; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY own_shipping (temp_id, vendor_id, shipping_price, order_block_id, created_date, user_id) FROM stdin;
\.


--
-- Data for Name: own_shipping_temp; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY own_shipping_temp (temp_id, vendor_id, shipping_price, order_block_id, created_date, user_id) FROM stdin;
\.


--
-- Name: own_shipping_temp_temp_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('own_shipping_temp_temp_id_seq', 1, false);


--
-- Data for Name: package; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY package (package_id, package_name, package_status, created_at, package_type, package_price, package_description, validity, package_for, is_default) FROM stdin;
6	Free	1	2021-01-21 05:50:49	o	0	\N	30	V	1
9	Gold	1	2021-02-09 06:15:14	o	100	\N	30	D	0
10	Premium	1	2021-02-09 06:15:39	o	500	\N	30	D	0
11	Gold	1	2021-02-09 06:16:08	o	500	\N	30	S	0
12	Premium	1	2021-02-09 06:16:28	o	1000	\N	30	S	0
7	Premium	1	2021-01-21 09:29:58	o	100	\N	60	V	0
8	Gold	1	2021-01-21 10:08:45	o	250	\N	30	V	0
\.


--
-- Data for Name: package_active_features; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY package_active_features (active_feature_id, package_id, feature_id, feature_value) FROM stdin;
\.


--
-- Name: package_active_features_active_feature_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('package_active_features_active_feature_id_seq', 1, false);


--
-- Data for Name: package_features; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY package_features (package_id, "limit", has_sub, sub_limit, package_option_status, option_uuid, has_limt_check, feature_id) FROM stdin;
6	3	1	0	1	ad_upload	1	73
9	4	1	0	1	ad_upload	1	75
10	10	1	0	1	ad_upload	1	76
11	20	1	0	1	ad_upload	1	77
12	50	1	0	1	ad_upload	1	78
7	4	1	0	1	ad_upload	1	79
8	20	1	0	1	ad_upload	1	80
\.


--
-- Name: package_features_feature_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('package_features_feature_id_seq', 80, true);


--
-- Name: package_package_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('package_package_id_seq', 12, true);


--
-- Data for Name: partner; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY partner (partner_id, name, image, status, created_date) FROM stdin;
\.


--
-- Name: partner_partner_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('partner_partner_id_seq', 1, false);


--
-- Data for Name: password_reset; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY password_reset (reset_id, user_id, reset_request_date, reset_code) FROM stdin;
2	96	2019-11-28 07:37:13	3717
4	107	2019-11-29 13:04:54	4518
6	128	2020-01-09 18:08:05	1193
74	262	2020-04-22 20:22:26	3489
12	193	2020-03-06 17:55:52	1327
13	202	2020-03-07 21:28:11	5779
25	237	2020-03-17 13:46:57	9903
35	245	2020-03-18 16:33:54	1256
37	211	2020-03-18 16:54:26	9934
44	240	2020-03-18 21:24:05	9775
53	192	2020-03-19 13:53:47	3600
55	250	2020-03-21 15:02:59	1988
67	207	2020-03-25 16:29:12	1876
68	252	2020-03-25 19:21:45	8246
69	125	2020-04-20 16:14:24	3688
72	115	2020-04-21 00:57:55	6567
75	313	2020-06-18 20:54:22	8593
76	344	2020-07-14 16:13:01	2052
78	323	2020-07-14 17:25:24	7197
80	339	2020-07-17 14:01:31	5889
85	315	2020-07-17 14:17:29	5550
2	96	2019-11-28 07:37:13	3717
4	107	2019-11-29 13:04:54	4518
6	128	2020-01-09 18:08:05	1193
74	262	2020-04-22 20:22:26	3489
12	193	2020-03-06 17:55:52	1327
13	202	2020-03-07 21:28:11	5779
25	237	2020-03-17 13:46:57	9903
35	245	2020-03-18 16:33:54	1256
37	211	2020-03-18 16:54:26	9934
44	240	2020-03-18 21:24:05	9775
53	192	2020-03-19 13:53:47	3600
55	250	2020-03-21 15:02:59	1988
67	207	2020-03-25 16:29:12	1876
68	252	2020-03-25 19:21:45	8246
69	125	2020-04-20 16:14:24	3688
72	115	2020-04-21 00:57:55	6567
75	313	2020-06-18 20:54:22	8593
76	344	2020-07-14 16:13:01	2052
78	323	2020-07-14 17:25:24	7197
80	339	2020-07-17 14:01:31	5889
85	315	2020-07-17 14:17:29	5550
86	318	2020-08-17 09:48:27	8800
87	334	2020-08-18 03:01:04	5722
89	387	2020-08-20 09:46:27	8358
92	381	2020-08-21 09:54:02	1261
93	389	2020-08-21 10:12:12	1494
94	403	2020-12-07 12:35:44	5836
100	404	2020-12-15 03:47:37	1568
101	407	2020-12-15 17:05:42	8897
102	412	2020-12-23 07:25:49	1923
104	422	2020-12-28 15:02:49	2228
105	453	2021-02-06 09:24:54	6682
106	460	2021-02-06 09:33:48	2257
107	464	2021-03-04 10:03:27	5792
\.


--
-- Name: password_reset_reset_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('password_reset_reset_id_seq', 107, true);


--
-- Data for Name: payment_refund; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY payment_refund (payment_refund_id, order_block_id, product_attribute_id, refunded_amount, refunded_by, refunded_date, refund_note) FROM stdin;
\.


--
-- Name: payment_refund_payment_refund_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('payment_refund_payment_refund_id_seq', 1, false);


--
-- Data for Name: payment_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY payment_type (payment_type_id, payment_type) FROM stdin;
1	Cash on delivery
2	Debit or Credit card
1	Cash on delivery
2	Debit or Credit card
\.


--
-- Name: payment_type_payment_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('payment_type_payment_type_id_seq', 2, true);


--
-- Data for Name: post_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY post_images (post_id, post_title, post_description, youtube_link, twitter_link, facebook_link, instagram_link, post_language_code, post_status, post_created_date, post_image, created_by, popular_post) FROM stdin;
1	DINAN BMW S2 M4 DRIVE: NOT FOR EVERYONE	Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Vestibulum tortor quam, feugiat vitae, ultricies eget, tempor sit amet, ante. Donec eu libero sit amet quam egestas semper. Aenean ultricies mi vitae est. Mauris placerat eleifend leo. Quisque sit amet est et sapien ullamcorper pharetra. Vestibulum erat wisi, condimentum sed, commodo vitae, ornare sit amet, wisi. Aenean fermentum, elit eget tincidunt condimentum, eros ipsum rutrum orci, sagittis tempus lacus enim ac dui. Donec non enim in turpis pulvinar facilisis. Ut felis. Praesent dapibus, neque id cursus faucibus, tortor neque egestas augue, eu vulputate magna eros eu erat. Aliquam erat volutpat. Nam dui mi, tincidunt quis, accumsan porttitor, facilisis luctus, metus	\N	\N	\N	\N	1	1	2020-12-04 14:18:56	725126.jpg	1	1
1	DINAN BMW S2 M4 DRIVE: NOT FOR EVERYONE	Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Vestibulum tortor quam, feugiat vitae, ultricies eget, tempor sit amet, ante. Donec eu libero sit amet quam egestas semper. Aenean ultricies mi vitae est. Mauris placerat eleifend leo. Quisque sit amet est et sapien ullamcorper pharetra. Vestibulum erat wisi, condimentum sed, commodo vitae, ornare sit amet, wisi. Aenean fermentum, elit eget tincidunt condimentum, eros ipsum rutrum orci, sagittis tempus lacus enim ac dui. Donec non enim in turpis pulvinar facilisis. Ut felis. Praesent dapibus, neque id cursus faucibus, tortor neque egestas augue, eu vulputate magna eros eu erat. Aliquam erat volutpat. Nam dui mi, tincidunt quis, accumsan porttitor, facilisis luctus, metus	\N	\N	\N	\N	2	1	2020-12-11 03:25:11	725126.jpg	1	1
3	DINAN BMW S2 M4 DRIVE: 3	Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Vestibulum tortor quam, feugiat vitae, ultricies eget, tempor sit amet, ante. Donec eu libero sit amet quam egestas semper. Aenean ultricies mi vitae est. Mauris placerat eleifend leo. Quisque sit amet est et sapien ullamcorper pharetra. Vestibulum erat wisi, condimentum sed, commodo vitae, ornare sit amet, wisi. Aenean fermentum, elit eget tincidunt condimentum, eros ipsum rutrum orci, sagittis tempus lacus enim ac dui. Donec non enim in turpis pulvinar facilisis. Ut felis. Praesent dapibus, neque id cursus faucibus, tortor neque egestas augue, eu vulputate magna eros eu erat. Aliquam erat volutpat. Nam dui mi, tincidunt quis, accumsan porttitor, facilisis luctus, metus	\N	\N	\N	\N	1	1	2020-12-04 14:23:28	179713.jpg	1	1
3	DINAN BMW S2 M4 DRIVE: 3	Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Vestibulum tortor quam, feugiat vitae, ultricies eget, tempor sit amet, ante. Donec eu libero sit amet quam egestas semper. Aenean ultricies mi vitae est. Mauris placerat eleifend leo. Quisque sit amet est et sapien ullamcorper pharetra. Vestibulum erat wisi, condimentum sed, commodo vitae, ornare sit amet, wisi. Aenean fermentum, elit eget tincidunt condimentum, eros ipsum rutrum orci, sagittis tempus lacus enim ac dui. Donec non enim in turpis pulvinar facilisis. Ut felis. Praesent dapibus, neque id cursus faucibus, tortor neque egestas augue, eu vulputate magna eros eu erat. Aliquam erat volutpat. Nam dui mi, tincidunt quis, accumsan porttitor, facilisis luctus, metus	\N	\N	\N	\N	2	1	2020-12-11 03:25:20	179713.jpg	1	1
4	DINAN BMW S2 M4	Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Vestibulum tortor quam, feugiat vitae, ultricies eget, tempor sit amet, ante. Donec eu libero sit amet quam egestas semper. Aenean ultricies mi vitae est. Mauris placerat eleifend leo. Quisque sit amet est et sapien ullamcorper pharetra. Vestibulum erat wisi, condimentum sed, commodo vitae, ornare sit amet, wisi. Aenean fermentum, elit eget tincidunt condimentum, eros ipsum rutrum orci, sagittis tempus lacus enim ac dui. Donec non enim in turpis pulvinar facilisis. Ut felis. Praesent dapibus, neque id cursus faucibus, tortor neque egestas augue, eu vulputate magna eros eu erat. Aliquam erat volutpat. Nam dui mi, tincidunt quis, accumsan porttitor, facilisis luctus, metus	\N	\N	\N	\N	1	1	2020-12-04 14:24:28	524099.jpg	1	1
4	DINAN BMW S2 M4	Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Vestibulum tortor quam, feugiat vitae, ultricies eget, tempor sit amet, ante. Donec eu libero sit amet quam egestas semper. Aenean ultricies mi vitae est. Mauris placerat eleifend leo. Quisque sit amet est et sapien ullamcorper pharetra. Vestibulum erat wisi, condimentum sed, commodo vitae, ornare sit amet, wisi. Aenean fermentum, elit eget tincidunt condimentum, eros ipsum rutrum orci, sagittis tempus lacus enim ac dui. Donec non enim in turpis pulvinar facilisis. Ut felis. Praesent dapibus, neque id cursus faucibus, tortor neque egestas augue, eu vulputate magna eros eu erat. Aliquam erat volutpat. Nam dui mi, tincidunt quis, accumsan porttitor, facilisis luctus, metus	\N	\N	\N	\N	2	1	2020-12-11 03:25:28	524099.jpg	1	1
5	All-new Nissan Magnite – All you need to know!	Nissan recently revealed the prices, features and variants of its compact SUV Magnite. It boasts of a variety of engine options and an extensive features list. The most appealing aspect of it however is its aggressive pricing. In fact, it is the most affordable compact SUV in India with an introductory price of Rs 4.99 lakhs ex-showroom Delhi. The top-end 1.0L Turbo Petrol CVT XV Premium variant costs a whopping Rs 9.35 lakhs. These introductory prices are only valid if you book your Magnite till 31st December 2020. So, let’s dive deep into a variant-wise description of the Nissan Magnite.	\N	\N	\N	\N	1	1	2020-12-04 14:26:19	200282.jpg	1	1
2	DINAN BMW S2 M4 DRIVE: NOT FOR EVERYONE 2	Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Vestibulum tortor quam, feugiat vitae, ultricies eget, tempor sit amet, ante. Donec eu libero sit amet quam egestas semper. Aenean ultricies mi vitae est. Mauris placerat eleifend leo. Quisque sit amet est et sapien ullamcorper pharetra. Vestibulum erat wisi, condimentum sed, commodo vitae, ornare sit amet, wisi. Aenean fermentum, elit eget tincidunt condimentum, eros ipsum rutrum orci, sagittis tempus lacus enim ac dui. Donec non enim in turpis pulvinar facilisis. Ut felis. Praesent dapibus, neque id cursus faucibus, tortor neque egestas augue, eu vulputate magna eros eu erat. Aliquam erat volutpat. Nam dui mi, tincidunt quis, accumsan porttitor, facilisis luctus, metus	\N	\N	\N	\N	1	1	2020-12-04 14:22:33	678837.jpg	1	1
2	DINAN BMW S2 M4 DRIVE: NOT FOR EVERYONE 2	Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Vestibulum tortor quam, feugiat vitae, ultricies eget, tempor sit amet, ante. Donec eu libero sit amet quam egestas semper. Aenean ultricies mi vitae est. Mauris placerat eleifend leo. Quisque sit amet est et sapien ullamcorper pharetra. Vestibulum erat wisi, condimentum sed, commodo vitae, ornare sit amet, wisi. Aenean fermentum, elit eget tincidunt condimentum, eros ipsum rutrum orci, sagittis tempus lacus enim ac dui. Donec non enim in turpis pulvinar facilisis. Ut felis. Praesent dapibus, neque id cursus faucibus, tortor neque egestas augue, eu vulputate magna eros eu erat. Aliquam erat volutpat. Nam dui mi, tincidunt quis, accumsan porttitor, facilisis luctus, metus	\N	\N	\N	\N	2	1	2020-12-11 03:25:01	678837.jpg	1	1
5	All-new Nissan Magnite – All you need to know!	Nissan recently revealed the prices, features and variants of its compact SUV Magnite. It boasts of a variety of engine options and an extensive features list. The most appealing aspect of it however is its aggressive pricing. In fact, it is the most affordable compact SUV in India with an introductory price of Rs 4.99 lakhs ex-showroom Delhi. The top-end 1.0L Turbo Petrol CVT XV Premium variant costs a whopping Rs 9.35 lakhs. These introductory prices are only valid if you book your Magnite till 31st December 2020. So, let’s dive deep into a variant-wise description of the Nissan Magnite.	\N	\N	\N	\N	2	1	2020-12-11 03:25:35	200282.jpg	1	1
\.


--
-- Data for Name: privacy_policy; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY privacy_policy (privacy_policy_id, pp_title, pp_description, pp_title_arabic, pp_description_arabic, updated_at, status, meta_title, meta_keyword, meta_description) FROM stdin;
5	TO WHOM WE MAY DISCLOSE YOUR INFORMATION	<p>Information about our customers is an important part of our business. We share your Information only as described below and with businesses that follow practices at least as protective as those described in this Privacy Policy:<br>\n\n<strong>Other Businesses.</strong>Ã‚Â To offer you our Services, we may engage with businesses who are affiliates of us and/or non-affiliated service providers (e.g. logistics businesses used to deliver products to you, marketing companies, payments processers to process online transactions, etc.). We may involve other businesses in your transactions, who may store your Information in a digital wallet to make your use of our Services more efficient.<br>\n\nYou understand that it is important that such businesses have access to the relevant Information to perform their functions. We will ensure that these businesses do not use your Information for other purposes. We may also receive Information from these business (e.g. updated delivery and address information), which we may use (e.g. to correct our records and deliver your next purchase). By using our Platform, you hereby freely and specifically consent to the transfer, storage, use, and disclosure of your Information among businesses who are affiliates of us and/or non-affiliated service providers, wherever located. These businesses shall be contractually bound to respect the confidentiality of your Information.</p>\n\n<p><strong>Marketing and Promotional Offers.</strong>Ã‚Â We may also use your Information to provide you with information about goods and services which may be of interest to you and enhance your Platform experience, service messages, new features, enhancements, special offers and events of interest. We may contact you via various channels, including without limitation emails, push notifications, web notifications, post, telephone, in-app messages and news feed cards.<br>\n\nWe may permit third parties to use your Information. For example, we may provide advertisers Information to help them reach the kind of audience they want to target and to enable us to comply with our commitments to our advertisers (e.g. by displaying their advertisements to a target audience).<br>\n\nAdditionally, you may be asked to provide additional Information to participate in some of our market research activities, including competitions and promotions. For example, if you win a competition, you may be asked to provide further personal data to establish your eligibility and provide you with the prize. This Information may be collected by us or our co-sponsors or vendors for the promotion. Note that you should review such third partiesÃ¢â‚¬â„¢ privacy policies to see how they may use any information that they collect.</p>\n\n<p><strong>Business Transfer</strong>s.Ã‚Â In the event that we or substantially all of our assets are acquired, customer information will be one of the transferred assets.<br>\n\nof Our Platform and Others.Ã‚Â We release account and other Information when we believe such a release is appropriate to comply with the law and law enforcement investigations and to protect the rights, property or safety of our users or others. This includes exchanging information with other companies and organizations for various reasons, such as fraud protection and credit risk reduction.<br>\n\nNote that our Platform may, from time to time, contain links to and from the websites of our partner networks, advertisers and affiliates. If you follow a link to any of these websites, please note that these websites have their own privacy policies and that we do not accept any responsibility or liability for these policies. Please check these policies before you submit any personal data or other information to these websites.<br>\n\nÃ‚Â </p>	TO WHOM WE MAY DISCLOSE YOUR INFORMATION	<p>Information about our customers is an important part of our business. We share your Information only as described below and with businesses that follow practices at least as protective as those described in this Privacy Policy:</p>\n\n<p><strong>Other Businesses.</strong>Ã‚Â To offer you our Services, we may engage with businesses who are affiliates of us and/or non-affiliated service providers (e.g. logistics businesses used to deliver products to you, marketing companies, payments processers to process online transactions, etc.). We may involve other businesses in your transactions, who may store your Information in a digital wallet to make your use of our Services more efficient.</p>\n\n<p>You understand that it is important that such businesses have access to the relevant Information to perform their functions. We will ensure that these businesses do not use your Information for other purposes. We may also receive Information from these business (e.g. updated delivery and address information), which we may use (e.g. to correct our records and deliver your next purchase). By using our Platform, you hereby freely and specifically consent to the transfer, storage, use, and disclosure of your Information among businesses who are affiliates of us and/or non-affiliated service providers, wherever located. These businesses shall be contractually bound to respect the confidentiality of your Information.</p>\n\n<p><strong>Marketing and Promotional Offers.</strong>Ã‚Â We may also use your Information to provide you with information about goods and services which may be of interest to you and enhance your Platform experience, service messages, new features, enhancements, special offers and events of interest. We may contact you via various channels, including without limitation emails, push notifications, web notifications, post, telephone, in-app messages and news feed cards.</p>\n\n<p>We may permit third parties to use your Information. For example, we may provide advertisers Information to help them reach the kind of audience they want to target and to enable us to comply with our commitments to our advertisers (e.g. by displaying their advertisements to a target audience).</p>\n\n<p>Additionally, you may be asked to provide additional Information to participate in some of our market research activities, including competitions and promotions. For example, if you win a competition, you may be asked to provide further personal data to establish your eligibility and provide you with the prize. This Information may be collected by us or our co-sponsors or vendors for the promotion. Note that you should review such third partiesÃ¢â‚¬â„¢ privacy policies to see how they may use any information that they collect.</p>\n\n<p><strong>Business Transfers.</strong>Ã‚Â In the event that we or substantially all of our assets are acquired, customer information will be one of the transferred assets.</p>\n\n<p><strong>of Our Platform and Others.</strong>Ã‚Â We release account and other Information when we believe such a release is appropriate to comply with the law and law enforcement investigations and to protect the rights, property or safety of our users or others. This includes exchanging information with other companies and organizations for various reasons, such as fraud protection and credit risk reduction.</p>\n\n<p>Note that our Platform may, from time to time, contain links to and from the websites of our partner networks, advertisers and affiliates. If you follow a link to any of these websites, please note that these websites have their own privacy policies and that we do not accept any responsibility or liability for these policies. Please check these policies before you submit any personal data or other information to these websites.</p>	2019-11-26 14:19:05	1	Meta Title	Meta Keyword	Meta Description
10	HOW YOU CAN CONTACT US	<p>If you have any concerns about your Information on the Platform, please contact us at info@pramopack.com with a thorough description, and we will try to resolve it.</p>	HOW YOU CAN CONTACT US	<p>If you have any concerns about your Information on the Platform, please contact us atÃ‚Â info@pramopack.com with a thorough description, and we will try to resolve it.</p>	2019-11-26 14:21:55	1	Meta Title	Meta Keyword	Meta Description
3	WHAT INFORMATION WE MAY COLLECT FROM YOU	<p>We may collect and process the following Information about you:<br>\n\nInformation that you provide by filling in forms on our Platform, including information provided at the time of registering to use our Platform and other co- registrations (e.g. social media logins), subscribing to our Services, posting material or requesting further services;<br>\n\na.Ã‚Â Ã‚Â  Ã‚Â the Information you provide when you enter a competition or promotion via our Platform, provide reviews, testimonials or feedback on our Platform;<br>\n\nb.Ã‚Â Ã‚Â  Ã‚Â Information you provide us, or that we may collect from you, when you report a problem with our Platform;<br>\n\nc.Ã‚Â Ã‚Â  Ã‚Â a record of correspondence if you contact us;<br>\n\nd.Ã‚Â Ã‚Â  Ã‚Â general, aggregated, demographic and non-personal Information;<br>\n\ne.Ã‚Â Ã‚Â  Ã‚Â if you download or use our mobile application, we may have access to details about your location and your mobile device, including a unique identifier for your device;<br>\n\nf.Ã‚Â Ã‚Â  Ã‚Â details of transactions you carry out through our Platform and of the fulfilment of your orders;<br>\n\ng.Ã‚Â Ã‚Â  Ã‚Â details about your computer, including but not limited to your IP address, operating system and browser type, as well as information about your general internet usage (e.g. by using technology that stores information on or gains access to your device, such as cookies, tracking pixels, web beacons, etc., (together, "Cookies"));<br>\n\nh.Ã‚Â Ã‚Â  Ã‚Â your email address from a third party if you indicate that you have consented to that third party sharing your Information with us; and<br>\n\ni.Ã‚Â Ã‚Â  Ã‚Â any other Information we consider necessary to enhance your experience on the Platform.</p>	WHAT INFORMATION WE MAY COLLECT FROM YOU	<p>We may collect and process the following Information about you:</p>\n\n<p>Information that you provide by filling in forms on our Platform, including information provided at the time of registering to use our Platform and other co- registrations (e.g. social media logins), subscribing to our Services, posting material or requesting further services;</p>\n\n<ol>\n\n <li>the Information you provide when you enter a competition or promotion via our Platform, provide reviews, testimonials or feedback on our Platform;</li>\n\n <li>Information you provide us, or that we may collect from you, when you report a problem with our Platform;</li>\n\n <li>a record of correspondence if you contact us;</li>\n\n <li>general, aggregated, demographic and non-personal Information;</li>\n\n <li>if you download or use our mobile application, we may have access to details about your location and your mobile device, including a unique identifier for your device;</li>\n\n <li>details of transactions you carry out through our Platform and of the fulfilment of your orders;</li>\n\n <li>details about your computer, including but not limited to your IP address, operating system and browser type, as well as information about your general internet usage (e.g. by using technology that stores information on or gains access to your device, such as cookies, tracking pixels, web beacons, etc., (together, "Cookies"));</li>\n\n <li>your email address from a third party if you indicate that you have consented to that third party sharing your Information with us; and</li>\n\n <li>any other Information we consider necessary to enhance your experience on the Platform.</li>\n\n</ol>	2019-11-26 14:15:18	1	Meta Title	Meta Keyword	Meta Description
6	HOW WE STORE YOUR INFORMATION	<p>The Information that we collect from you may be transferred to, and stored at, a destination outside of the UAE. It may also be processed by staff operating outside the UAE who work for us or for one of our suppliers. Such staff may be engaged in, among other things, the fulfilment of your order, the processing of your payment details and the provision of support services. We will store your Information for as long as necessary to fulfil the purposes indicated in this Privacy Policy or as otherwise permitted or required by law. Your Information may be transferred, stored, processed and used by our affiliated companies and/or non-affiliated service providers in one or more countries outside your originating country. Your payment details may be transferred to and stored with our affiliated companies in order to, among other things, process your payment details and provide support services to you.</p>	HOW WE STORE YOUR INFORMATION	<p>The Information that we collect from you may be transferred to, and stored at, a destination outside of the UAE. It may also be processed by staff operating outside the UAE who work for us or for one of our suppliers. Such staff may be engaged in, among other things, the fulfilment of your order, the processing of your payment details and the provision of support services. We will store your Information for as long as necessary to fulfil the purposes indicated in this Privacy Policy or as otherwise permitted or required by law. Your Information may be transferred, stored, processed and used by our affiliated companies and/or non-affiliated service providers in one or more countries outside your originating country. Your payment details may be transferred to and stored with our affiliated companies in order to, among other things, process your payment details and provide support services to you.</p>	2019-11-26 14:19:38	1	Meta Title	Meta Keyword	Meta Description
7	WHAT SECURITY MEASURES WE APPLY	<p>We maintain commercially reasonable technical, administrative, and physical safeguards to ensure your Information is treated securely and in accordance with this Privacy Policy, and to protect against unauthorized access or alteration to, disclosure, or destruction of your Information. We may, for example, use encryption technology to secure your Information during transmission to our Platform as well as external firewall and on-host firewall technology to prevent network level attacks. Only those authorized employees, contractors, and agents who need to know your Information in connection with the performance of their services are allowed to access this Information.<br>\n\nIt is important for you to protect yourself against unauthorised access to your password and to your devices used to access our Services. You are responsible for keeping your password confidential. For example, ensure that you sign off when you have finished using a shared device.<br>\n\nUnfortunately, the transmission of information via the internet is not completely secure. Although we will do our best to protect your Information, we cannot guarantee the security of your Information transmitted to our Platform and any transmission is at your own risk.</p>	WHAT SECURITY MEASURES WE APPLY	<p>We maintain commercially reasonable technical, administrative, and physical safeguards to ensure your Information is treated securely and in accordance with this Privacy Policy, and to protect against unauthorized access or alteration to, disclosure, or destruction of your Information. We may, for example, use encryption technology to secure your Information during transmission to our Platform as well as external firewall and on-host firewall technology to prevent network level attacks. Only those authorized employees, contractors, and agents who need to know your Information in connection with the performance of their services are allowed to access this Information.</p>\n\n<p>It is important for you to protect yourself against unauthorised access to your password and to your devices used to access our Services. You are responsible for keeping your password confidential. For example, ensure that you sign off when you have finished using a shared device.</p>\n\n<p>Unfortunately, the transmission of information via the internet is not completely secure. Although we will do our best to protect your Information, we cannot guarantee the security of your Information transmitted to our Platform and any transmission is at your own risk</p>	2019-11-26 14:20:16	1	Meta Title	Meta Keyword	Meta Description
4	HOW WE WILL USE YOUR INFORMATION	<p>We may use Information held about you in the following ways:<br>\n\na.Ã‚Â Ã‚Â  Ã‚Â to provide you with information, products or services that you request from us or which we feel may interest you, where you have consented to be contacted for such purposes;<br>\n\nb.Ã‚Â Ã‚Â  Ã‚Â to provide you with location-based services, such as advertising, search results and other personalised content;<br>\n\nc.Ã‚Â Ã‚Â  Ã‚Â to carry out our obligations arising from any contracts entered into between you and another entity using our Platform or between you and us;<br>\n\nd.Ã‚Â Ã‚Â  Ã‚Â to improve our Services and to deliver a better and more personalised service to you;<br>\n\ne.Ã‚Â Ã‚Â  Ã‚Â to ensure that content from our Platform is presented in the most effective manner for you and the device you use to access our Platform;<br>\n\nf.Ã‚Â Ã‚Â  Ã‚Â to notify you about changes to our Services;<br>\n\ng.Ã‚Â Ã‚Â  Ã‚Â for any other reason which we deem necessary to enhance your experience of the Platform;<br>\n\nh.Ã‚Â Ã‚Â  Ã‚Â to administer and manage our incentives programs and fulfil your requests for incentives,and/or to allow you to participate in sweepstakes and to notify you if you are a sweepstakes winner.</p>	HOW WE WILL USE YOUR INFORMATION	<p>We may use Information held about you in the following ways:</p>\n\n<ol>\n\n <li>to provide you with information, products or services that you request from us or which we feel may interest you, where you have consented to be contacted for such purposes;</li>\n\n <li>to provide you with location-based services, such as advertising, search results and other personalised content;</li>\n\n <li>to carry out our obligations arising from any contracts entered into between you and another entity using our Platform or between you and us;</li>\n\n <li>to improve our Services and to deliver a better and more personalised service to you;</li>\n\n <li>to ensure that content from our Platform is presented in the most effective manner for you and the device you use to access our Platform;</li>\n\n <li>to notify you about changes to our Services;</li>\n\n <li>for any other reason which we deem necessary to enhance your experience of the Platform;</li>\n\n <li>to administer and manage our incentives programs and fulfil your requests for incentives,and/or to allow you to participate in sweepstakes and to notify you if you are a sweepstakes winner.</li>\n\n</ol>	2019-11-26 14:16:29	1	Meta Title	Meta Keyword	Meta Description
8	HOW CAN YOU ACCESS AND AMEND YOUR INFORMATION?	<p>You are able to access a broad range of information about your account and your interactions with the Platform for the purpose of viewing and, in certain cases, updating your Information.<br>\n\nExamples of information you can access easily at the Platform include:<br>\n\na.Ã‚Â Ã‚Â  Ã‚Â up-to-date information regarding recent orders;<br>\n\nb.Ã‚Â Ã‚Â  Ã‚Â personally identifiable information (including name, e-mail, password, communications and personalised advertising preferences);<br>\n\nc.Ã‚Â Ã‚Â  Ã‚Â payment settings (including credit card information); and<br>\n\nd.Ã‚Â Ã‚Â  Ã‚Â e-mail notification settings.<br>\n\nYou can opt-out of receiving future marketing communications from us at any time by adjusting your customer communication preferences, through the unsubscribe link within the email communication. For marketing via your mobile application, you will need to adjust your notifications settings in the general section of your mobile.<br>\n\nAlso, our system will place cookies when you log on to our Platform and this is to ensure you have an enjoyable user experience and are able to utilise all aspects of the Platform. You may disable Cookies by changing the settings on your browser. If you disable Cookies, it will affect how our Platform works and you may not be able to access or use certain areas of our Platform or full functionality. For example, performance cookies collect information about how you use the Site, for instance, which pages you visit most often, which allows us to provide you with targeted and relevant choices that enhance your Site experience.<br>\n\nWe may retain a copy of your Information for compliance reasons. When you update Information, we may retain a copy of the prior version for our records.</p>	HOW CAN YOU ACCESS AND AMEND YOUR INFORMATION?	<p>You are able to access a broad range of information about your account and your interactions with the Platform for the purpose of viewing and, in certain cases, updating your Information.</p>\n\n<p>Examples of information you can access easily at the Platform include:</p>\n\n<ol>\n\n <li>up-to-date information regarding recent orders;</li>\n\n <li>personally identifiable information (including name, e-mail, password, communications and personalised advertising preferences);</li>\n\n <li>payment settings (including credit card information); and</li>\n\n <li>e-mail notification settings.</li>\n\n</ol>\n\n<p>You can opt-out of receiving future marketing communications from us at any time by adjusting your customer communication preferences, through the unsubscribe link within the email communication. For marketing via your mobile application, you will need to adjust your notifications settings in the general section of your mobile.</p>\n\n<p>Also, our system will place cookies when you log on to our Platform and this is to ensure you have an enjoyable user experience and are able to utilise all aspects of the Platform. You may disable Cookies by changing the settings on your browser. If you disable Cookies, it will affect how our Platform works and you may not be able to access or use certain areas of our Platform or full functionality. For example, performance cookies collect information about how you use the Site, for instance, which pages you visit most often, which allows us to provide you with targeted and relevant choices that enhance your Site experience.</p>\n\n<p>We may retain a copy of your Information for compliance reasons. When you update Information, we may retain a copy of the prior version for our records.</p>	2019-11-26 14:20:51	1	Meta Title	Meta Keyword	Meta Description
9	WHAT IF WE CHANGE OUR PRIVACY POLICY?	<p>Our business changes constantly, and our Privacy Policy may therefore also need to change. We will post the current version of this Privacy Policy on the Platform and each such change will be effective upon posting on the Platform or upon the date designated by us as the "effective date".<br>\n\nWe may e-mail periodic reminders of our notices and conditions, but you should check our Platform frequently to see recent changes.<br>\n\nIt is your obligation to regularly check the Privacy Policy. Your continued use of the Platform following any such change constitutes your agreement to this Privacy Policy as so modified.</p>	WHAT IF WE CHANGE OUR PRIVACY POLICY?	<p>Our business changes constantly, and our Privacy Policy may therefore also need to change. We will post the current version of this Privacy Policy on the Platform and each such change will be effective upon posting on the Platform or upon the date designated by us as the "effective date".</p>\n\n<p>We may e-mail periodic reminders of our notices and conditions, but you should check our Platform frequently to see recent changes.</p>\n\n<p>It is your obligation to regularly check the Privacy Policy. Your continued use of the Platform following any such change constitutes your agreement to this Privacy Policy as so modified.</p>	2019-11-26 14:21:22	1	Meta Title	Meta Keyword	Meta Description
2	Welcome to Khiat	<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Maecenas tempor ut nisi eu iaculis. Proin aliquam ultricies augue, id aliquam sem lacinia id. Morbi ac quam at sem volutpat lacinia at id magna. Aliquam nibh orci, aliquam vitae sagittis eu, dignissim in enim. Suspendisse ex massa, faucibus vel erat sit amet, tincidunt egestas nulla. Donec pharetra velit ut rutrum eleifend. Pellentesque vulputate felis ante, sed vehicula metus accumsan eget. Vivamus ipsum libero, tempus ac lectus vitae, blandit mollis diam. Vivamus pharetra vel diam et laoreet. Quisque dictum at odio sed ornare. Nulla suscipit faucibus aliquam.</p>	Welcome to Khiat	<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Maecenas tempor ut nisi eu iaculis. Proin aliquam ultricies augue, id aliquam sem lacinia id. Morbi ac quam at sem volutpat lacinia at id magna. Aliquam nibh orci, aliquam vitae sagittis eu, dignissim in enim. Suspendisse ex massa, faucibus vel erat sit amet, tincidunt egestas nulla. Donec pharetra velit ut rutrum eleifend. Pellentesque vulputate felis ante, sed vehicula metus accumsan eget. Vivamus ipsum libero, tempus ac lectus vitae, blandit mollis diam. Vivamus pharetra vel diam et laoreet. Quisque dictum at odio sed ornare. Nulla suscipit faucibus aliquam.</p>	2020-02-17 06:29:22	1	Meta Title	Meta Keyword	Meta Description
\.


--
-- Name: privacy_policy_privacy_policy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('privacy_policy_privacy_policy_id_seq', 10, true);


--
-- Data for Name: product; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product (product_id, product_type, product_desc_full, product_desc_short, product_sale_from, product_sale_to, product_featured_image, product_tag, product_created_by, product_created_date, product_updated_by, product_updated_date, product_status, product_deleted, product_name, product_variation_type, product_taxable, product_vender_id, product_image, product_unique_iden, product_brand_id, product_name_arabic, product_desc_full_arabic, product_desc_short_arabic, cash_points, offer_enabled, deal_enabled, is_today_offer, today_offer_date, thanku_perc, custom_status, meta_title, meta_keyword, meta_description, product_vendor_status, product_gender, is_kandora) FROM stdin;
\.


--
-- Data for Name: product_attribute; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_attribute (product_attribute_id, product_id, manage_stock, stock_quantity, allow_back_order, stock_status, sold_individually, weight, length, height, shipping_class, sale_price, regular_price, taxable, image, width, shipping_note, title, rating, rated_users) FROM stdin;
\.


--
-- Data for Name: product_attribute_change_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_attribute_change_history (change_id, product_attribute_id, product_id, manage_stock, stock_quantity, allow_back_order, stock_status, sold_individually, weight, length, height, shipping_class, sale_price, regular_price, taxable, image, width, shipping_note, title, product_for, rating, rated_users, cloth_type_id, dress_type_id, stitching_days) FROM stdin;
\.


--
-- Name: product_attribute_product_attribute_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_attribute_product_attribute_id_seq', 577, true);


--
-- Data for Name: product_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_category (product_category_id, product_id, category_id) FROM stdin;
\.


--
-- Data for Name: product_category_change_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_category_change_history (change_id, product_id, category_id) FROM stdin;
\.


--
-- Name: product_category_product_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_category_product_category_id_seq', 1344, true);


--
-- Data for Name: product_celebrity_perc; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_celebrity_perc (perc_id, vendor_id, product_id, perc_added_date, perc, perc_from_date, perc_to_date, celebrity_id, perc_status) FROM stdin;
\.


--
-- Name: product_celebrity_perc_perc_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_celebrity_perc_perc_id_seq', 1, false);


--
-- Data for Name: product_change_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_change_history (change_id, product_id, product_type, product_desc_full, product_desc_short, product_sale_from, product_sale_to, product_featured_image, product_tag, product_created_by, product_created_date, product_updated_by, product_updated_date, product_status, product_deleted, product_name, product_variation_type, product_taxable, product_vender_id, product_image, product_unique_iden, product_brand_id, product_name_arabic, product_desc_full_arabic, product_desc_short_arabic, cash_points, offer_enabled, deal_enabled, is_today_offer, today_offer_date, changed_by, changed_time, thanku_perc, custom_status, meta_title, meta_keyword, meta_description, product_gender) FROM stdin;
\.


--
-- Name: product_change_history_chanage_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_change_history_chanage_id_seq', 523, true);


--
-- Data for Name: product_checkout; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_checkout (checkout_id, product_id, product_attribute_id, checkout_qty, unit_price, checkout_date, payment_status, discount_price, user_id, purchase_group_id, coupon_code, cart_id, celebrity_id) FROM stdin;
\.


--
-- Name: product_checkout_checkout_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_checkout_checkout_id_seq', 1, false);


--
-- Data for Name: product_order_details; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_order_details (product_order_id, order_block_id, shipping_charge, discount_price, vat_price, total_price, payment_status, delivery_status, shipping_address_id, transaction_id_no, order_placed_date, payment_date, payment_type, user_id, coupon_code, driver_order_id, actual_amount_paid, redeemed_amount, shipping_type, buy_mode, order_placed, sub_total, actual_amount_paid_uc, redeemed_amount_uc, vat_price_uc, sub_total_uc, shipping_charge_uc, discount_price_uc, total_price_uc, currency_code, used_cash_points, earned_cash_points, order_no, pay_with_points, store_id, vat_perc, measurement_charge, measurement_charge_uc, coupon_code_id, billing_address_id) FROM stdin;
\.


--
-- Name: product_order_details_product_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_order_details_product_order_id_seq', 1000, true);


--
-- Data for Name: product_order_driver_view_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_order_driver_view_log (product_order_driver_view_log_id, order_block_id, driver_id, seller_id, viewed) FROM stdin;
\.


--
-- Name: product_order_driver_view_log_product_order_driver_view_log_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_order_driver_view_log_product_order_driver_view_log_seq', 1381, true);


--
-- Data for Name: product_order_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_order_history (history_id, order_block_id, product_id, product_attribute_id, purchase_qty, unit_price, teyar_commission, category_commission, product_sub_price, unit_shipping_charge, shipping_type, user_id, driver_order_id, deliver_status, delivery_type, product_total_shipping_charge, product_total_tax, product_total, unit_price_uc, unit_shipping_charge_uc, product_sub_price_uc, product_total_tax_uc, product_total_shipping_charge_uc, product_total_uc, product_cash_point, total_cash_points, store_id, tailor_request, measurement_id, vendor_commission, khiat_commission, driver_status, driver_id, unit_measurement_charge, unit_measurement_charge_uc, store_viewed, comment, driver_earnings, vendor_commission_paid, vendor_commission_paid_date, vendor_commission_request_withdrawal, vendor_commission_request_withdrawal_date, delivered_date) FROM stdin;
\.


--
-- Name: product_order_history_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_order_history_history_id_seq', 1781, true);


--
-- Data for Name: product_order_report_issue; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_order_report_issue (order_issue_id, issue_type, issue_comment, issue_date, order_block_id, store_id, issue_reply, issue_reply_date) FROM stdin;
\.


--
-- Name: product_order_report_issue_order_issue_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_order_report_issue_order_issue_id_seq', 16, true);


--
-- Data for Name: product_order_status_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_order_status_history (order_status_id, order_status, order_block_id, product_attribute_id, changed_by, changed_date, changed_user_type, driver_status, driver_comment, vendor_comment, note_to_admin, history_id) FROM stdin;
\.


--
-- Name: product_order_status_history_order_status_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_order_status_history_order_status_id_seq', 720, true);


--
-- Data for Name: product_order_user_attribute; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_order_user_attribute (product_order_user_attribute_id, history_id, attribute_id, attribute_value_id, attribute_value, extra_price) FROM stdin;
\.


--
-- Name: product_order_user_attribute_product_order_user_attribute_i_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_order_user_attribute_product_order_user_attribute_i_seq', 1342, true);


--
-- Name: product_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_product_id_seq', 494, true);


--
-- Data for Name: product_selected_attributes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_selected_attributes (product_selected_attributes_id, attribute_id, attribute_values_id, product_id) FROM stdin;
\.


--
-- Name: product_selected_attributes_product_selected_attributes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_selected_attributes_product_selected_attributes_id_seq', 279, true);


--
-- Data for Name: product_specifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_specifications (prod_spec_id, product_id, spec_title, spec_descp, lang, spec_title_arabic, spec_descp_arabic) FROM stdin;
\.


--
-- Name: product_specifications_prod_spec_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_specifications_prod_spec_id_seq', 571, true);


--
-- Data for Name: product_stores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_stores (product_store_id, product_id, vendor_store_id) FROM stdin;
\.


--
-- Name: product_stores_product_store_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_stores_product_store_id_seq', 59, true);


--
-- Data for Name: product_tracking_status; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_tracking_status (product_tracking_status_id, status_id, status_date, status_note, order_block_id, product_attribute_id, changed_by, delivery_date) FROM stdin;
\.


--
-- Name: product_tracking_status_product_tracking_status_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_tracking_status_product_tracking_status_id_seq', 127, true);


--
-- Data for Name: product_variations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY product_variations (product_variations_id, attribute_id, attribute_values_id, product_attribute_id, product_id) FROM stdin;
\.


--
-- Name: product_variations_product_variations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('product_variations_product_variations_id_seq', 289, true);


--
-- Data for Name: project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY project (project_id, property_type_id, user_id, project_title, description, uploads, post_date, closing_date, status, request_status, action_time, location, latitude, longitude, city, skip_architect_status, contractor_type_id) FROM stdin;
6	1	319	Churuli	Aaa is not working on the 	\N	2020-07-02 16:13:39	2020-07-02 16:13:39	1	0	2020-07-02 16:13:39	Vadakara, Vadakara, Eramala, India, 673501	11.651896469999997	75.5919494599999666	9	1	\N
8	1	319	White House	The residence was designed by Irish-born architect James Hoban[3] in the neoclassical style. Hoban modelled the building on Leinster House in Dublin, a building which today houses the Oireachtas, the Irish legislature. Construction took place between 1792 and 1800 using Aquia Creek sandstone painted white. When Thomas Jefferson moved into the house in 1801, he (with architect Benjamin Henry Latrobe) added low colonnades on each wing that concealed stables and storage.[4] In 1814, during the War of 1812, the mansion was set ablaze by the British Army in the Burning of Washington, destroying the interior and charring much of the exterior. Reconstruction began almost immediately, and President James Monroe moved into the partially reconstructed Executive Residence in October 1817. Exterior construction continued with the addition of the semi-circular South portico in 1824 and the North portico in 1829.\n\nBecause of crowding within the executive mansion itself, President Theodore Roosevelt had all work offices relocated to the newly constructed West Wing in 1901. Eight years later in 1909, President William Howard Taft expanded the West Wing and created the first Oval Office, which was eventually moved as the section was expanded. In the main mansion, the third-floor attic was converted to living quarters in 1927 by augmenting the existing hip roof with long shed dormers. A newly constructed East Wing was used as a reception area for social events; Jefferson's colonnades connected the new wings. East Wing alterations were completed in 1946, creating additional office space. By 1948, the residence's load-bearing exterior walls and internal wood beams were found to be close to failure. Under Harry S. Truman, the interior rooms were completely dismantled and a new internal load-bearing steel frame constructed inside the walls. Once this work was completed, the interior rooms were rebuilt	\N	2020-07-02 17:03:09	2020-07-02 17:03:09	1	1	2020-07-02 17:03:09	96 Buckingham Rd, Gold Coast, Buckingham Rd, Tenafly, United States, 07670	40.906365696430214	-73.9509306102991104	8	1	\N
5	1	319	Project 1	Project 1 description	\N	2020-07-02 07:29:48	2020-07-02 07:29:48	1	1	2020-07-02 07:29:48	Dubai Mall	25.198519000000001	55.2796170000000018	6	1	\N
7	1	319	Churuli	Aaa is not working on the 	\N	2020-07-02 16:14:01	2020-07-02 16:14:01	1	1	2020-07-02 16:14:01	Vadakara, Vadakara, Eramala, India, 673501	11.651896469999997	75.5919494599999666	9	1	\N
10	1	309	Project 1	Project 1 description	\N	2020-07-06 11:54:41	2020-07-06 11:54:41	1	0	2020-07-06 11:54:41	Dubai Mall	25.198519000000001	55.2796170000000018	6	1	\N
14	1	341	2 BHK studio apartment	my great project so much to me so long and I have been working with a wonderful time and I have been a while ago a friend who is a good day please see attached for your help and I will email the email and any files transmitted are confidential and may be able to make sure that you are interested and I'll get it to you and I will send you the	\N	2020-07-10 06:24:03	2020-07-10 06:24:03	1	1	2020-07-10 06:24:03	Port Saeed - Dubai - United Arab Emirates, 	25.2519659801114784	55.3328025341033936	7	0	\N
1	1	319	Project 1	Project 1 description	\N	2020-07-02 07:23:21	2020-07-02 07:23:21	1	1	2020-07-02 07:23:21	Dubai Mall	25.198519000000001	55.2796170000000018	6	1	\N
9	2	332	Football Turf	Foot ball Turf for 7s	\N	2020-07-06 11:51:27	2020-07-06 11:51:27	1	1	2020-07-06 11:51:27	Dubai	25.2048492999999993	55.2707827999999992	6	0	\N
16	1	341	2 BHK studio apartment	my great project so much to me so long and I have been working with a wonderful time and I have been a while ago a friend who is a good day please see attached for your help and I will email the email and any files transmitted are confidential and may be able to make sure that you are interested and I'll get it to you and I will send you the	\N	2020-07-10 06:25:29	2020-07-10 06:25:29	1	0	2020-07-10 06:25:29	Port Saeed - Dubai - United Arab Emirates, 	25.2519659801114784	55.3328025341033936	7	0	\N
13	1	318	Eiffal	Hi I just wanted u was the day I had 	\N	2020-07-10 05:52:35	2020-07-10 05:52:35	1	1	2020-07-10 05:52:35	Vadakara, Vadakara, Eramala, India, 673501	11.652028188822154	75.5920328315951053	6	0	\N
15	1	341	2 BHK studio apartment	my great project so much to me so long and I have been working with a wonderful time and I have been a while ago a friend who is a good day please see attached for your help and I will email the email and any files transmitted are confidential and may be able to make sure that you are interested and I'll get it to you and I will send you the	\N	2020-07-10 06:25:04	2020-07-10 06:25:04	1	1	2020-07-10 06:25:04	Port Saeed - Dubai - United Arab Emirates, 	25.2519659801114784	55.3328025341033936	7	0	\N
17	1	341	2bhk studio apartment	sjsjsjsjsjsjs a interest to work on this email has changed u the best way for us and the next week or two and three you have received the message to you soon with some friends of ours and I'll send it out to the next week or two and half year and a half day city and state you are interested then I would be happy with your family a merry christmas tree in a few things that you have received the	\N	2020-07-10 06:28:13	2020-07-10 06:28:13	1	1	2020-07-10 06:28:13	Illikal Junction, Kumbalangi Rd, Kumbalangi, Kochi, Kerala 682007, India, 	9.88312700948051592	76.2866739928722382	11	0	\N
19	1	309	Project 1	Project 1 description	\N	2020-07-13 07:02:17	2020-07-13 07:02:17	1	0	2020-07-13 07:02:17	Dubai Mall	25.198519000000001	55.2796170000000018	6	1	\N
11	3	318	Disney Park	Disney parking is around here right around here but you will be home the day you get home I love u this is a good day to be happy with you the best 	\N	2020-07-09 11:16:47	2020-07-09 11:16:47	1	0	2020-07-09 11:16:47	Thalassery, Thalassery, Panoor, India, 670672	11.7430329506573994	75.5946808308363103	6	1	\N
20	1	309	Project 1	Project 1 description	\N	2020-07-13 07:03:49	2020-07-13 07:03:49	1	0	2020-07-13 07:03:49	Dubai Mall	25.198519000000001	55.2796170000000018	6	1	\N
3	1	319	Project 1	Project 1 description updated	\N	2020-07-18 10:56:31	2020-07-02 07:27:47	1	1	2020-07-18 10:56:31	Dubai Mall	25.198519000000001	55.2796170000000018	6	1	\N
12	5	318	Tajmahal	taj ijj was the way I can see the movie on my own 	\N	2020-07-09 11:19:03	2020-07-09 11:19:03	1	1	2020-07-09 11:19:03	Thalassery, Thalassery, Peringathur, India, 670672	11.726862772698297	75.5924750491976738	6	0	\N
4	1	319	Villa 66	Hi there are we working today I have a lot going to come in tomorrow morning 	\N	2020-07-02 07:29:36	2020-07-02 07:29:36	1	1	2020-07-02 07:29:36	Vadakara, Vadakara, Eramala, India, 673501	11.6518973252260327	75.5919512587815632	6	1	\N
21	2	348	2 bhk studio apartment	Hdhd has a good night and tomorrow I will work for a night out tomorrow night for tomorrow night and tomorrow night for tomorrow night and tomorrow night for tomorrow night and tomorrow night for tomorrow night and tomorrow night at work tomorrow night 	\N	2020-07-13 07:22:42	2020-07-13 07:22:42	1	1	2020-07-13 07:22:42	Persian Gulf, United Arab Emirates	25.3963897668647327	54.734942838549614	6	0	\N
22	1	348	contractor project	Ncncjd jsjsjs jajjsjsjsjs	\N	2020-07-13 10:20:43	2020-07-13 10:20:43	1	0	2020-07-13 10:20:43	Eroor, Eroor, Thrippunithura, India, 682306	9.9543611509922254	76.3343529403209686	6	1	\N
23	1	309	Project 1	Project 1 description	\N	2020-07-13 10:50:07	2020-07-13 10:50:07	1	0	2020-07-13 10:50:07	Dubai Mall	25.198519000000001	55.2796170000000018	6	1	\N
24	1	309	Project 1	Project 1 description	\N	2020-07-13 11:04:45	2020-07-13 11:04:45	1	0	2020-07-13 11:04:45	Dubai Mall	25.198519000000001	55.2796170000000018	6	1	\N
25	1	309	Project 1	Project 1 description	\N	2020-07-13 11:04:55	2020-07-13 11:04:55	1	0	2020-07-13 11:04:55	Dubai Mall	25.198519000000001	55.2796170000000018	6	1	\N
60	4	332	Test project	this is a function of the year again when we all pledge to change the end of the year again	\N	2020-07-18 15:23:07	2025-07-18 20:53:07	1	1	2020-07-18 15:23:07	Vatakara	11.6015580000000007	75.5919758000000002	6	0	2
26	1	348	green villa project	Hi can you please get your address tomorrow I am not sure if you have any other questions for your work and your house and your apartment address is the plumber will work for your house and I can come and work on tomorrow and work tomorrow I will be done at your apartment and I can check the house tomorrow morning to work and I’ll be sure you you tomorrow night for tomorrow night and i whdhwoww is the time I work tomorrow night and tomorrow night for tomorrow night and tomorrow night night tomorrow and I will get you you tomorrow and tomorrow night for tomorrow night and 	\N	2020-07-13 11:51:51	2020-07-13 11:51:51	1	1	2020-07-13 11:51:51	Kunnathunad, Kunnathunad, Ernakulam, India, 682302	9.95155023135078842	76.3716379925608777	16	0	\N
27	1	332	3 BHK House	This is a function of the year again when we all pledge to change the end of the year again when we all pledge to change the end of the year again when we all pledge to change the	\N	2020-07-13 13:05:57	2020-07-13 13:05:57	1	1	2020-07-13 13:05:57	KVG-69, Panampilly Nagar, Kochi, Kerala 682036, India, 	9.96439664990709595	76.2975426390767097	6	0	1
18	1	341	2bhk studio apartment	sjsjsjsjsjsjs a interest to work on this email has changed u the best way for us and the next week or two and three you have received the message to you soon with some friends of ours and I'll send it out to the next week or two and half year and a half day city and state you are interested then I would be happy with your family a merry christmas tree in a few things that you have received the	\N	2020-07-10 06:28:31	2020-07-10 06:28:31	1	1	2020-07-10 06:28:31	Illikal Junction, Kumbalangi Rd, Kumbalangi, Kochi, Kerala 682007, India, 	9.88312700948051592	76.2866739928722382	11	0	\N
28	1	332	Appartment	This is a function of the year again when we all pledge to change the end of the year again when we all pledge to change the end	\N	2020-07-14 04:40:50	2020-07-14 04:40:50	1	0	2020-07-14 04:40:50	Dubai Mall-Lower Ground Floor - وسط مدينة دبي - دبي - United Arab Emirates, 	25.1987650006606003	55.2796052768826485	6	1	2
29	1	318	Skyline 12B	I am working fine but the first one I have uploaded 	\N	2020-07-14 06:37:36	2020-07-14 06:37:36	1	0	2020-07-14 06:37:36	Balusseri Kurachundu Road, Quilandy, Balusseri Kurachundu Road, Kozhikode, India, 673618	11.5176304347835057	75.8241438120603561	6	1	\N
32	1	348	villa project	MSN’s has to work on my night work for a test project for the test project for me haha night and tomorrow night for tomorrow night and tomorrow night for tomorrow night and tomorrow night for tomorrow night and tomorrow night for tomorrow night and tomorrow night for tomorrow night and tomorrow night for tomorrow night and tomorrow night for tomorrow night and tomorrow night for tomorrow night and hdhdhd hdhd	\N	2020-07-14 12:11:48	2020-07-14 12:11:48	1	1	2020-07-14 12:11:48	Al Batinah, Oman	23.8867543142773293	56.5781605616211891	5	0	\N
30	3	348	automobile company	Hi am I am home and I’ll come home tomorrow and get your test test done for your the first test project I am done and 	\N	2020-07-14 06:51:41	2020-07-14 06:51:41	1	1	2020-07-14 06:51:41	Riyadh, Saudi Arabia	25.6167846101840126	46.7705700919032026	9	0	\N
31	5	332	Football stadium	this is a function of the year again when we all pledge to change the end of the year again when we all pledge to change the end of	\N	2020-07-14 08:40:33	2020-07-14 08:40:33	1	1	2020-07-14 08:40:33	Kozhikode	11.2587530999999998	75.7804100000000034	8	0	1
33	1	318	Sky line 13 C	I will send u this app morning is not the day 	\N	2020-07-14 17:46:51	2020-07-14 17:46:51	1	0	2020-07-14 17:46:51	Vadakara, Vadakara, Eramala, India, 673501	11.6540864153554917	75.5964329838752747	6	1	\N
37	1	318	Dreamworks	I will submit a 	\N	2020-07-15 08:02:09	2020-07-15 08:02:09	1	1	2020-07-15 08:02:09	NH 66, Nut Street, NH 66, Vadakara, India, 673104	11.6015579279133441	75.5919758230447627	6	0	2
36	1	318	Pixar	I am working out tomorrow night for you 	\N	2020-07-15 07:52:24	2020-07-15 07:52:24	1	1	2020-07-15 07:52:24	NH 66, Nut Street, NH 66, Vadakara, India, 673104	11.6015579279133441	75.5919758230447627	6	0	2
34	2	332	Football Turf 7s	This is a function of the year again when we all pledge to change the end of the year again when we all pledge to change the end of the year again when	\N	2020-07-15 07:40:59	2020-07-15 07:40:59	1	1	2020-07-15 07:40:59	Vatakara	11.6015580000000007	75.5919758000000002	6	0	1
40	1	332	Project 1	Project 1 description	\N	2020-07-15 15:03:44	2020-07-15 15:03:44	1	0	2020-07-15 15:03:44	Dubai Mall	25.198519000000001	55.2796170000000018	6	0	\N
39	1	332	4BhK House	this is a function of the year again when we all pledge to change the end of	\N	2020-07-15 12:28:13	2020-07-15 12:28:13	1	1	2020-07-15 12:28:13	40, Panampilly Nagar Ave, Panampilly Nagar, Ernakulam, Kerala 682036, India, 	9.95970321856561824	76.2954287230968333	5	0	1
35	1	318	A2 S	I have a meeting in Washington I want u 	\N	2020-07-15 07:47:10	2020-07-15 07:47:10	1	1	2020-07-15 07:47:10	Canal Road, Thottakkattukara, Canal Road, Aluva, India, 683108	10.1127626532785015	76.346220038831234	6	0	2
38	1	318	Polar	I am not 	\N	2020-07-15 12:04:26	2020-07-15 12:04:26	1	1	2020-07-15 12:04:26	NH 66, Nut Street, NH 66, Vadakara, India, 673104	11.6015579279133441	75.5919758230447627	6	0	2
41	1	318	Test	I will send you a 	\N	2020-07-16 04:48:57	2020-07-16 04:48:57	1	1	2020-07-16 04:48:57	Vadakara, Vadakara, Eramala, India, 673501	11.6527594916097943	75.5967521667480469	6	0	2
44	8	318	Kochi Metro Services	I have a lot going to do so very well that will you be working tomorrow I am not working today and tomorrow night and then it is a good morning I just got a little while I just want u was your time and you guys had fun at night you were just so u I like the one I want you I have a very very happy baby girl you are the most precious man ever and it was very good and it would not work and it would not even let you go I don’t even care that you’re the best thing you I will send it over again tomorrow night for a few hours tomorrow 	\N	2020-07-16 12:04:36	2020-07-16 07:49:33	1	1	2020-07-16 12:04:36	Thammanam, Kochi	9.98163591868973832	76.299884207546711	9	0	1
45	1	318	Test 3	I am going 	\N	2020-07-16 17:36:44	2020-07-16 17:36:44	1	1	2020-07-16 17:36:44	Vadakara, Vadakara, Eramala, India, 673501	11.6543054343299453	75.5962053313851357	6	0	2
46	3	339	Ajesh	Hi	\N	2020-07-17 12:56:22	2020-07-17 12:56:22	1	0	2020-07-17 12:56:22	Financial Center Street, Burj Khalifa, Financial Center Street, Dubai, United Arab Emirates	25.2048000935995589	55.270770750939846	6	1	1
47	1	318	Test 5	Hi there is this your u I am 	\N	2020-07-17 15:29:10	2020-07-17 15:29:10	1	1	2020-07-17 15:29:10	Kayin, Myanmar (Burma)	16.1751921510447652	98.2901203259825706	6	0	2
58	1	318	Test 8	Hi there are 	\N	2020-07-18 14:10:58	2025-07-18 19:40:58	1	0	2020-07-18 14:10:58	Vadakara, Vadakara, Eramala, India, 673501	11.6519336699999894	75.5918884199999468	7	0	1
54	1	318	Aswin Test	Hi I just want u is 	\N	2020-07-18 13:05:00	2025-07-18 14:13:23	1	0	2020-07-18 13:05:00	Vadakara, Vadakara, Eramala, India, 673501	11.65193367	75.5918884200000036	6	0	1
56	4	357	ABC	this is test	\N	2020-07-18 13:37:01	2025-07-18 19:07:01	1	0	2020-07-18 13:37:01	MissionCritical FZE - Service Dispatch	25.3284349999999989	55.5122569999999982	7	1	2
57	1	357	Villa 22	this is residential construction 	\N	2020-07-18 13:43:37	2025-07-18 19:13:37	1	0	2020-07-18 13:43:37	Address Downtown	25.1936327999999996	55.2790709999999876	6	0	1
52	4	332	Football stadium	this is a function of the year again when we all pledge to change the end of the	\N	2020-07-18 16:12:17	2025-07-18 13:15:00	1	1	2020-07-18 16:12:17	Dubai	25.2048492999999993	55.2707827999999992	6	0	1
62	1	318	Aswin 3	Hi I am not sure I would like it 	\N	2020-07-23 05:15:20	2025-07-23 05:15:20	1	0	2020-07-23 05:15:20	Vadakara, Vadakara, Eramala, India, 673501	11.6516876229724851	75.5917511004483771	6	1	2
69	1	318	Rome	Hi am working out 	\N	2020-07-23 10:24:06	2025-07-23 10:24:06	1	0	2020-07-23 10:24:06	Vadakara, Vadakara, Eramala, India, 673501	11.6540668345477414	75.5963014962917015	6	1	2
63	1	318	Aswin 45	Tyy was a great day to be working out today 	\N	2020-07-23 06:01:00	2025-07-23 05:27:31	1	0	2020-07-23 06:01:00	Vadakara, Vadakara, Eramala, India, 673501	11.6516876220703001	75.5917510986327983	6	0	2
64	1	332	Test project 6	this is a function of the year again when we all pledge to change the end of the year again when we all pledge to change the	\N	2020-07-23 06:36:20	2025-07-23 06:32:44	1	1	2020-07-23 06:36:20	Vatakara	11.6015580000000007	75.5919758000000002	6	0	2
65	2	358	test	gshshshhshg	\N	2020-07-23 07:25:53	2025-07-23 07:25:53	1	1	2020-07-23 07:25:53	New, Mofussil Bus Stand Building, 61/1803, Mavoor Rd, New Bus Stand, EMS Stadium, Arayidathupalam, Kozhikode, Kerala 673004, India, 	11.2581972462744151	75.7864587754011154	11	0	1
66	5	318	Carnival	If you’re trying to lose weight this summer, chances are theme park and boardwalk foods are not on your list of healthy foods. But having meals on the boardwalk or at a carnival are probably inevitable for most of us.\n\nWhat should you pick while strolling the boards? And what foods should you steer clear of all together? Here’s a list of “dos” and “don’ts” sure to fit any vacation.\n\nDo eat before you hit the boardwalk\n\nIf you can, try to have a healthy dinner before you stroll the boardwalk at sunset. Not only will you avoid greasy and fatty fried foods for dinner, you’ll get some exercise after dark.\n\nDon’t be too hard on yourself\n\nIf you’ve spent the entire year dreaming about having a funnel cake at your favorite local carnival, go for it! But do it wisely. Share it with a couple of other people. You’ll still get the taste, but without all the calories. Also, remember that one funnel cake has almost 800 calories and 44 grams of fat.	\N	2020-07-23 07:28:11	2025-07-23 07:28:11	1	1	2020-07-23 07:28:11	16/1063, NH 66, Valummel, NH 66, Kochi, India, 682005	9.9312327584120208	76.2673040851950645	9	0	2
67	1	318	Circ	Hi I just 	\N	2020-07-23 09:01:36	2025-07-23 09:01:06	1	0	2020-07-23 09:01:36	Vadakara, Vadakara, Eramala, India, 673501	11.6518065354495999	75.591995541478596	6	1	2
68	7	318	Swiss B	Hi there are we working today or are not going on a date night 	\N	2020-07-23 10:08:59	2025-07-23 10:08:59	1	0	2020-07-23 10:08:59	Vadakara, Vadakara, Eramala, India, 673501	11.6542200174191724	75.5968464001178546	9	1	2
71	1	332	Apartment	this is a function of the year again when we all pledge to change	\N	2020-07-23 12:20:15	2025-07-23 12:12:01	1	1	2020-07-23 12:20:15	Vatakara	11.6015580000000007	75.5919758000000002	6	0	1
72	1	318	Rev56	Hi there are you working on the app today or are not 	\N	2020-07-23 12:48:18	2025-07-23 12:48:18	1	1	2020-07-23 12:48:18	Vadakara, Vadakara, Eramala, India, 673501	11.6516000000000002	75.591700000000003	8	0	2
74	2	332	12 Floor Flat 	Fully furnished 12 Floor flat with basement parking facilities 	\N	2020-07-23 15:47:39	2025-07-23 15:46:33	1	1	2020-07-23 15:47:39	Kozhikode	11.2587530999999998	75.7804100000000034	8	0	1
76	2	332	Football Stadium	this is a function 	\N	2020-07-23 17:40:36	2025-07-23 17:40:02	1	1	2020-07-23 17:40:36	Vatakara	11.6015580000000007	75.5919758000000002	6	0	1
\.


--
-- Data for Name: project_documents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY project_documents (doc_id, "Project_id", uploads, status) FROM stdin;
1	1	319_939682.jpg	1
3	3	319_391045.jpg	1
4	4	319_867266.jpg	1
5	5	319_269810.jpg	1
6	6	319_037032.jpg	1
8	7	319_183870.jpg	1
9	7	319_735247.jpg	1
10	8	319_930908.jpg	1
11	8	319_968045.jpg	1
12	8	319_748176.jpg	1
13	9	332_686134.jpeg	1
14	9	332_112197.jpeg	1
15	9	332_785806.jpeg	1
16	10	309_500066.jpg	1
17	11	318_161341.jpg	1
18	11	318_211547.jpg	1
19	11	318_240033.jpg	1
20	11	318_947344.jpg	1
21	11	318_108536.jpg	1
22	12	318_725984.jpg	1
23	12	318_311413.jpg	1
24	13	318_334545.jpg	1
25	14	341_308237.jpg	1
26	14	341_143561.jpg	1
27	15	341_097679.jpg	1
28	15	341_174174.jpg	1
29	16	341_590954.jpg	1
30	16	341_491480.jpg	1
31	17	341_045645.jpg	1
32	18	341_684852.jpg	1
33	19	309_355620.jpg	1
34	20	309_189532.jpg	1
35	21	348_135684.jpg	1
36	21	348_844215.jpg	1
37	21	348_387077.jpg	1
38	22	348_775307.jpg	1
39	23	309_690297.jpg	1
40	24	309_813263.jpg	1
41	25	309_645203.jpg	1
42	26	348_314081.jpg	1
43	26	348_416137.jpg	1
44	27	332_805618.jpeg	1
45	27	332_790893.jpeg	1
46	27	332_288632.jpeg	1
47	28	332_599103.png	1
48	28	332_959511.jpeg	1
49	29	318_804456.jpg	1
50	30	348_652037.jpg	1
51	30	348_755076.jpg	1
52	31	332_673170.jpeg	1
53	31	332_317687.jpeg	1
54	31	332_599185.jpeg	1
55	32	348_750006.jpg	1
56	32	348_925466.jpg	1
57	33	318_158896.jpg	1
58	34	332_671728.jpeg	1
59	34	332_832159.jpeg	1
60	34	332_415647.jpeg	1
61	35	318_120568.jpg	1
62	36	318_018721.jpg	1
63	37	318_729434.jpg	1
64	38	318_945152.jpg	1
65	39	332_729090.png	1
66	39	332_219727.jpg	1
67	39	332_824299.jpg	1
68	40	332_677842.jpg	1
69	41	318_608317.jpg	1
72	44	318_620863.jpg	1
74	44	318_413990.jpg	1
75	45	318_651015.jpg	1
76	46	339_503805.jpg	1
77	47	318_863392.jpg	1
92	54	318_792891.jpg	1
96	56	357_735239.jpg	1
97	56	357_363559.jpeg	1
98	57	357_249320.jpg	1
99	58	318_738736.jpg	1
101	60	332_904452.jpeg	1
102	60	332_627918.jpeg	1
103	60	332_817565.jpeg	1
105	52	332_967442.jpeg	1
109	52	332_460353.jpeg	1
110	52	332_629464.jpeg	1
114	62	318_662122.jpg	1
116	63	318_832900.jpg	1
117	64	332_954573.jpeg	1
119	64	332_102264.jpeg	1
120	64	332_052161.jpg	1
121	65	358_887895.jpg	1
122	66	318_540506.jpg	1
123	66	318_350616.jpg	1
124	67	318_205139.jpg	1
125	68	318_395107.jpg	1
126	69	318_327840.jpg	1
129	71	332_657245.jpg	1
130	71	332_742773.png	1
131	72	318_103292.jpg	1
133	74	332_167970.jpeg	1
135	74	332_494278.jpeg	1
138	76	332_742275.jpeg	1
139	76	332_315641.jpeg	1
140	76	332_663329.jpeg	1
\.


--
-- Data for Name: project_documents_doc; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY project_documents_doc (doc_id, "Project_id", documents, status) FROM stdin;
2	3	319_766765.pdf	1
3	4	319_875491.pdf	1
4	8	319_227892.pdf	1
5	8	319_124256.pdf	1
6	9	332_432874.pdf	1
7	9	332_231340.pdf	1
8	10	309_740593.jpg	1
9	11	318_260196.pdf	1
10	12	318_163315.pdf	1
11	14	341_839059.docx	1
12	14	341_109849.pdf	1
13	15	341_500139.docx	1
14	15	341_790566.pdf	1
15	16	341_423977.docx	1
16	16	341_296230.pdf	1
17	17	341_403827.docx	1
18	18	341_963151.docx	1
19	19	309_140634.jpg	1
20	20	309_329592.jpg	1
21	22	348_249939.pdf	1
22	23	309_437297.jpg	1
23	25	309_608523.jpg	1
24	26	348_112706.pdf	1
25	27	332_463523.pdf	1
26	28	332_263517.pdf	1
27	29	318_170777.pdf	1
28	30	348_305265.pdf	1
29	30	348_297989.pdf	1
30	31	332_297554.pdf	1
31	31	332_911174.pdf	1
32	32	348_730670.pdf	1
33	33	318_927333.pdf	1
34	34	332_837968.pdf	1
35	34	332_889090.pdf	1
36	35	318_837624.pdf	1
37	36	318_104366.pdf	1
38	37	318_210703.pdf	1
39	38	318_030602.pdf	1
40	39	332_692971.pdf	1
41	39	332_372953.pdf	1
42	40	332_034154.png	1
43	41	318_146650.pdf	1
46	44	318_574733.pdf	1
47	44	318_415635.pdf	1
48	45	318_758683.pdf	1
49	46	339_231201.pdf	1
50	47	318_158964.pdf	1
62	54	318_080286.pdf	1
65	56	357_094351.ppt	1
66	57	357_945032.docx	1
68	60	332_900541.pdf	1
69	60	332_090182.pdf	1
70	60	332_719195.pdf	1
71	52	332_886548.pdf	1
73	52	332_150520.pdf	1
74	52	332_077549.pdf	1
77	62	318_184200.pdf	1
78	63	318_231143.pdf	1
80	64	332_776741.pdf	1
82	64	332_861091.pdf	1
83	66	318_276368.pdf	1
84	67	318_191307.pdf	1
85	68	318_212266.pdf	1
86	69	318_076353.pdf	1
88	71	332_533039.pdf	1
89	71	332_377700.pdf	1
90	72	318_782109.pdf	1
94	74	332_611361.pdf	1
95	74	332_253807.pdf	1
114	76	332_032255.pdf	1
115	76	332_460527.pdf	1
\.


--
-- Name: project_documents_doc_doc_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('project_documents_doc_doc_id_seq', 115, true);


--
-- Name: project_documents_doc_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('project_documents_doc_id_seq', 140, true);


--
-- Name: project_project_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('project_project_id_seq', 76, true);


--
-- Data for Name: promo_details; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY promo_details (promo_details_id, promo_details_cart_id, promo_details_promo_code, promo_details_date) FROM stdin;
\.


--
-- Name: promo_details_promo_details_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('promo_details_promo_details_id_seq', 1, false);


--
-- Data for Name: property; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY property (property_id, property_type, property_name, property_bedroom, property_bathroom, property_sqft, property_desc, property_amenities, property_location, property_language_code, property_status, property_created_date, latitude, longitude, category_type, bedroom_maids, is_premium, is_sale, service_charges, completion_level, featured, rent_type, property_price) FROM stdin;
3	1	One Palm	5	2	900	<p>Oak Street specialises in residential freehold communities throughout Dubai with a strong emphasis on operating to the highest professional and ethical standards. With a key focus on client satisfaction and transactional transparency, Oak Street prides itself on a vast network of repeat clients.</p>\n\n	1,3	Palm Jumeirah - Dubai - United Arab Emirates	1	1	2021-11-02 06:52:03			3	0	0	0		Ready	0	\N	0
6	1	7264 Green Glelcer Street, Barghimbar USA, ERIO098	4	2	750	<p>Oak Street specialises in residential freehold communities throughout Dubai with a strong emphasis on operating to the highest professional and ethical standards. With a key focus on client satisfaction and transactional transparency, Oak Street prides itself on a vast network of repeat clients.</p>\n\n	18,1,19,24,5,6,17,13,7,10,16,9,11,14,20,22,25,8,3,4,12,21,23,15,2	673C+V9W Dubai - United Arab Emirates	1	1	2021-11-06 10:22:00	25.2047375	55.27095310000001	3	0	0	0		Ready	1		95000
8	3	Manara Tower	4	4	4500	<p>7264 Green Glelcer Street, Barghimbar USA, ERIO098</p>\n\n	1,3	7HPMRGMQ+8V	1	1	2021-11-06 10:16:00	24.833357304729784	53.539668765029056	2	1	0	0		Ready	1	Weekly	5000
4	2	8512 Red Reveals Market, Montreal Canada, SHQT45O	4	2	920	<p>Oak Street specialises in residential freehold communities throughout Dubai with a strong emphasis on operating to the highest professional and ethical standards. With a key focus on client satisfaction and transactional transparency, Oak Street prides itself on a vast network of repeat clients.</p>\n\n	1,3	673C+V9W - Dubai - United Arab Emirates	1	1	2021-11-06 10:23:00	25.204819	55.270931	3	0	0	0		Ready	1		450000
2	2	Alef	4	2	740	<p>Oak Street specialises in residential freehold communities throughout Dubai with a strong emphasis on operating to the highest professional and ethical standards. With a key focus on client satisfaction and transactional transparency, Oak Street prides itself on a vast network of repeat clients.</p>\n\n	1,3	HM Interiors L.L.C Eta Star Al Manara Tower - Marasi Drive - Dubai - United Arab Emirates	1	1	2021-11-06 13:14:00	25.1847915	55.2598346	2	0	0	0		Ready	1	Yearly	65000
7	4	Citadel Tower	11	11	11000	<p>aaa</p>\n\n	1,3	673C+V9W - Dubai - United Arab Emirates	1	1	2021-11-06 10:21:00	25.2048493	55.2707828	3	0	0	0		Ready	1		90000
12	4	Custom Built | 6 Bedrooms | Marina Skyline View	5	3	13,600	<p>The e-commerce industry is turning to mobile commerce or M-commerce<br>\n\nWith us make apps on One-click orderingThe e-commerce industry is turning to mobile commerce or M-commerce<br>\n\nWith us make apps on One-click orderingThe e-commerce industry is turning to mobile commerce or M-commerce<br>\n\nWith us make apps on One-click ordering</p>\n\n<p> </p>\n\n<p>The e-commerce industry is turning to mobile commerce or M-commerce<br>\n\nWith us make apps on One-click orderingThe e-commerce industry is turning to mobile commerce or M-commerce<br>\n\nWith us make apps on One-click ordering</p>\n\n	18,1,19	manara tower	1	1	2021-11-06 13:37:00			2	0	1	1		Ready	1	Monthly	36600
1	3	Royal Atlantis	3	1	8500	<p>Oak Street specialises in residential freehold communities throughout Dubai with a strong emphasis on operating to the highest professional and ethical standards. With a key focus on client satisfaction and transactional transparency, Oak Street prides itself on a vast network of repeat clients.</p>\n\n	1,3	673C+V9W - Dubai - United Arab Emirates	1	1	2021-11-06 13:37:00			2	1	1	1	5000	Ready	1	Weekly	8000
5	3	7298 Rani Market Near Saaket, Henever Canada, QWUI98	4	3	850	<p>Oak Street specialises in residential freehold communities throughout Dubai with a strong emphasis on operating to the highest professional and ethical standards. With a key focus on client satisfaction and transactional transparency, Oak Street prides itself on a vast network of repeat clients.</p>\n\n	1,3	673C+V9W - Dubai - United Arab Emirates	1	1	2021-11-06 13:44:00	25.204819	55.270931	2	0	0	0		Ready	1	Yearly	40000
16	1	5 Bedroom Signature | Atlantis View | Must View	5	5	 7,000	<p>This spectacular five bedroom Signature villa is available for sale located on the iconic Palm Jumeirah.<br>\n\n<br>\n\n- Five Bedrooms<br>\n\n- BUA 7,000 sq.ft<br>\n\n- Plot 13,398 sq.ft<br>\n\n- Direct Beach Access<br>\n\n- 5 minutes from Nakheel Mall<br>\n\n- Private Garage and spacious driveway<br>\n\n- Immaculate Condition<br>\n\n- Agent: Michael McSorley, RERA BRN No.: 43084<br>\n\n<br>\n\nThis incredible five bedroom Signature villa boasts 4 en suite bathrooms and remarkable views of the Atlantis. Additional features also include guest WC and various balconies with sea views. Residents can also enjoy direct beach access.<br>\n\n<br>\n\nFor further details or to arrange a viewing appointment please contact Michael <br>\n\nOak Street Real Estate Broker LLC is a licensed real estate agency operating in Dubai, UAE.</p>\n\n	18,1,19,28,2	673C+V9W - Dubai - United Arab Emirates	1	1	2021-11-06 10:21:00	25.204819	55.270931	2	1	1	0		Ready	1	Monthly	30000
10	4	APARTMENT FOR SALE IN INJAZZAT RESIDENCE, MEYDAN AVENUE	10	7	500	<p>Properties is pleased to offer this three-bedroom apartment for sale in Injazzat Residence.<br>\n\n<br>\n\n- Exclusive with Fam properties<br>\n\n- 3 bedroom apartment<br>\n\n- 1865 sq. ft.<br>\n\n- Neighborhood view<br>\n\n- Brand New<br>\n\n- Vacant and ready to move in now<br>\n\n- High end quality<br>\n\n- Fully equipped with built in appliances<br>\n\n<br>\n\n- Multiple layouts and views available<br>\n\n<br>\n\nBuilding facilities:<br>\n\nRooftop infinity pool overlooking Dubai Skyline<br>\n\nGym<br>\n\n24 hour security and CCTV cameras</p>\n\n	18,1	34GJ+PFX - Dubai Marina - Dubai - United Arab Emirates	1	1	2021-11-06 10:17:00	25.0779132	55.1317205	2	1	1	1		Ready	1	Weekly	60000
17	6	Luxury Living | World Class Amenities | Brand New	4	3	4816	<p><br>\n\n- Four Bedrooms<br>\n\n- 4,816 Sq.Ft.<br>\n\n- Iconic Marina Skyline View<br>\n\n- 3 Undercover Parking Spots<br>\n\n- 25-metres Indoor Lap Pool<br>\n\n- 24 Hour Security<br>\n\n- Outdoor dining and barbecue area<br>\n\n- State of the art indoor cinema with a capacity for 12 people for residents<br>\n\n- Exclusive vitality pool to accentuate your spa experience<br>\n\n- Fully-equipped gym<br>\n\n- Agent: Michael McSorley, RERA BRN No.: 43084<br>\n\n<br>\n\nOne at Palm Jumeirah is an incredible building on the trunk of Palm Jumeirah. Residents’ facilities include exclusive beachfront clubhouses, a lap pool, gymnasium, steam room, private beach and children’s pool.</p>\n\n	18,1,14,20,22,4,28	63 Far Gosford St, Coventry CV1 5DZ, UK	1	1	2021-11-06 10:17:00	52.4079839	-1.4949235	2	1	1	0		Ready to Move	0	Weekly	75000
18	2	Sky City Tower | 3 Bedroom 	3	3	1350 sqft	<p>Oak Street specialises in residential freehold communities throughout Dubai with a strong emphasis on operating to the highest professional and ethical standards. With a key focus on client satisfaction and transactional transparency, Oak Street prides itself on a vast network of repeat clients.</p>\n\n	18,1,19,27,24,5,6,17,13	Skycourts Towers - دبي - Dubai - United Arab Emirates	1	1	2021-11-06 10:18:00	25.091803	55.38555299999999	2	1	0	0	2000	Ready	1	Monthly	250000
15	7	Royal Bay | 2 Bedrooms | Full Sea View	10	8	1,493	<p>Available For Sale Is This Two Bedroom Apartment, Located In Royal Bay, Palm Jumeirah.<br>\n\n<br>\n\n- Two Bedrooms<br>\n\n- 1,493.71 Sq.Ft.<br>\n\n- Full Sea View<br>\n\n- Direct Beach Access<br>\n\n- 5 minutes from Nakheel Mall<br>\n\n- Undercover Parking<br>\n\n- Immaculate Condition<br>\n\n- Agent: Michael McSorley, RERA BRN No.: 43084<br>\n\n<br>\n\nThis well-presented two bedroom apartment boasts an en suite bathroom and modern kitchen. Additional features also include guest WC and balcony with full sea views. Residents can also enjoy direct beach access.<br>\n\n<br>\n\nRoyal Bay is a luxury 9 storey apartment project constructed by Azizi Developments located on the East Crescent of the iconic Palm Jumeirah. The premier residences are cleverly angled at 45-degrees with spectacular views of the city&#39;s skyline, the Atlantis hotel and the Arabian Sea.<br>\n\n<br>\n\nFor further details or to arrange a viewing appointment please contact Michael on </p>\n\n<p><a href="https://www.propertyfinder.ae/en/buy/apartment-for-sale-dubai-palm-jumeirah-royal-bay-8225050.html#">Display phone number</a></p>\n\n<p>.<br>\n\n<br>\n\nOak Street Real Estate Broker LLC is a licensed real estate agency operating in Dubai, UAE.</p>\n\n	18,1,19,15,28	APARTMENT FOR SALE IN ROYAL BAY, PALM JUMEIRAH	1	1	2021-11-06 10:19:00	25.204819	55.270931	2	1	1	0			1	Yearly	20000
11	4	Custom Built | 6 Bedrooms | Marina Skyline View	6	6	13,600	<p>The e-commerce industry is turning to mobile commerce or M-commerce<br>\n\nWith us make apps on One-click orderingThe e-commerce industry is turning to mobile commerce or M-commerce<br>\n\nWith us make apps on One-click orderingThe e-commerce industry is turning to mobile commerce or M-commerce<br>\n\nWith us make apps on One-click orderingThe e-commerce industry is turning to mobile commerce or M-commerce<br>\n\nWith us make apps on One-click ordering</p>\n\n<p> </p>\n\n<p> </p>\n\n<p>The e-commerce industry is turning to mobile commerce or M-commerce<br>\n\nWith us make apps on One-click orderingThe e-commerce industry is turning to mobile commerce or M-commerce<br>\n\nWith us make apps on One-click ordering</p>\n\n	18,1,19,27	673C+V9W - Dubai - United Arab Emirates	1	1	2021-11-06 10:24:00	25.204819	55.270931	3	0	0	0	6000	ready	0		50000
13	4	Burj View | 3BR Plus Maid's | Ready to move-in	6	6	13,600	<p><br>\n\n- Exclusive with Fam properties<br>\n\n- 3 bedroom apartment<br>\n\n- 1865 sq. ft.<br>\n\n- Neighborhood view<br>\n\n- Brand New<br>\n\n- Vacant and ready to move in now<br>\n\n- High end quality<br>\n\n- Fully equipped with built in appliances<br>\n\n<br>\n\n- Multiple layouts and views available<br>\n\n<br>\n\nBuilding facilities:<br>\n\nRooftop infinity pool overlooking Dubai Skyline<br>\n\nGym<br>\n\n24 hour security and CCTV cameras<br>\n\n<br>\n\nNeighborhood facilities:<br>\n\nLarge supermarket within walking distance<br>\n\nMeydan Hotel and horse racecourse next door<br>\n\nCycling and running tracks<br>\n\n7 Min drive to Downtown Dubai<br>\n\n15 Min drive to Dubai Airport</p>\n\n	18,1,19,27,24	Heli Pad - Unnamed Road - ام سقيم ٣ - دبي - United Arab Emirates	1	1	2021-11-06 13:38:00	25.1411914	55.18524679999999	2	1	1	0		Ready	0	Yearly	4750000
20	2	Customise Resort  | 6 Bedrooms | Marina Skyline View	6	6	13,600	<p>Customise Resort  | 6 Bedrooms | Marina Skyline ViewCustomise Resort  | 6 Bedrooms | Marina Skyline ViewCustomise Resort  | 6 Bedrooms | Marina Skyline ViewCustomise Resort  | 6 Bedrooms | Marina Skyline ViewCustomise Resort  | 6 Bedrooms | Marina Skyline ViewCustomise Resort  | 6 Bedrooms | Marina Skyline ViewCustomise Resort  | 6 Bedrooms | Marina Skyline ViewCustomise Resort  | 6 Bedrooms | Marina Skyline ViewCustomise Resort  | 6 Bedrooms | Marina Skyline ViewCustomise Resort  | 6 Bedrooms | Marina Skyline ViewCustomise Resort  | 6 Bedrooms | Marina Skyline ViewCustomise Resort  | 6 Bedrooms | Marina Skyline ViewCustomise Resort  | 6 Bedrooms | Marina Skyline ViewCustomise Resort  | 6 Bedrooms | Marina Skyline View</p>\n\n	19,27	673C+V9W - Dubai - United Arab Emirates	1	1	2021-11-08 12:12:00	25.204819	55.270931	2	1	0	0		Ready	0	Monthly	57000000
23	2	Royal Bay | 2 Bedrooms | Full Sea View	2	3	1,493	<p>Available For Sale Is This Two Bedroom Apartment, Located In Royal Bay, Palm Jumeirah.<br>\n\n<br>\n\n- Two Bedrooms<br>\n\n- 1,493.71 Sq.Ft.<br>\n\n- Full Sea View<br>\n\n- Direct Beach Access<br>\n\n- 5 minutes from Nakheel Mall<br>\n\n- Undercover Parking<br>\n\n- Immaculate Condition<br>\n\n- Agent: Michael McSorley, RERA BRN No.: 43084<br>\n\n<br>\n\nThis well-presented two bedroom apartment boasts an en suite bathroom and modern kitchen. Additional features also include guest WC and balcony with full sea views. Residents can also enjoy direct beach access.<br>\n\n<br>\n\nRoyal Bay is a luxury 9 storey apartment project constructed by Azizi Developments located on the East Crescent of the iconic Palm Jumeirah. The premier residences are cleverly angled at 45-degrees with spectacular views of the city&#39;s skyline, the Atlantis hotel and the Arabian Sea.<br>\n\n<br>\n\nFor further details or to arrange a viewing appointment please contact Michael on </p>\n\n<p><a href="https://www.propertyfinder.ae/en/buy/apartment-for-sale-dubai-palm-jumeirah-royal-bay-8225050.html#">Display phone number</a></p>\n\n<p>.<br>\n\n<br>\n\nOak Street Real Estate Broker LLC is a licensed real estate agency operating in Dubai, UAE.</p>\n\n	18,1,19,27,24,5	Royal Bay by Azizi - The Palm Jumeirah - Dubai - United Arab Emirates	1	1	2021-11-11 15:45:00	25.1254767	55.1530662	3	1	0	0	20.01	Ready	1		2650000
19	1	Custom Villa | N Frond | 5 Bedrooms | Skyline View	5	6	6,789 sqft	<p> Five Bedrooms<br>\n\n- BUA 6,789 sq.ft<br>\n\n- Plot 6,789 sq.ft<br>\n\n- Direct Beach Access<br>\n\n- 5 minutes from Nakheel Mall<br>\n\n- Private Garage and spacious driveway<br>\n\n- Immaculate Condition<br>\n\n- Agent: Michael McSorley, RERA BRN No.: 43084<br>\n\n<br>\n\nThis incredible five bedroom Signature villa boasts 4 en suite bathrooms and remarkable views of the Atlantis. Additional features also include guest WC and various balconies with sea views. Residents can also enjoy direct beach access.<br>\n\n<br>\n\nFor further details or to arrange a viewing appointment please contact Michael <br>\n\nOak Street Real Estate Broker LLC is a licensed real estate agency operating in Dubai, UAE</p>\n\n	18,1,19,27,24,5	78J9+Q9 Dubai - United Arab Emirates	1	1	2021-12-05 14:09:00	25.2819897	55.3184964	3	1	1	0	8000	Ready	1		27500000
24	7	ssss	3	3	33	<p>egetewtetwetwtewt</p>	1	City Walk - Al Safa Street - Dubai - United Arab Emirates	1	\N	2022-01-06 14:19:08	25.2074895	55.26252529999999	2	1	1	0	566	s	1	Monthly	\N
\.


--
-- Data for Name: property_amenities; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY property_amenities (property_amenities_id, property_id, amenities_id) FROM stdin;
1	2	1
2	2	3
3	5	1
4	5	3
5	6	1
6	6	3
7	4	3
8	7	1
9	7	3
\.


--
-- Name: property_amenities_property_amenities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('property_amenities_property_amenities_id_seq', 1, false);


--
-- Data for Name: property_bkp; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY property_bkp (property_id, property_name, property_size, property_price, property_bedroom, property_bathroom, property_language_code, property_status, property_created_date, property_logo, vehicle_type_id, vehicle_category_id, property_desc) FROM stdin;
3	Oiuoi	\N	\N	\N	\N	1	1	2021-10-07 05:28:32	832307.jpg	8	\N	\N
3	uioo	\N	\N	\N	\N	2	1	2021-10-07 05:28:32	832307.jpg	8	\N	\N
2	Ertyuio	45	54	54	5	1	1	2021-10-07 05:14:12	147236.jpg	1	2	5
2	ertyuio	45	54	54	5	2	1	2021-10-07 05:14:12	147236.jpg	1	2	5
5	Villa rent for 1000	1000	10000	3	2	1	1	2021-10-07 09:45:46	530717.png	2	11	desccc Villa rent for 1000
5	Villa rent for 1000	1000	10000	3	2	2	1	2021-10-07 09:45:46	530717.png	2	11	desccc Villa rent for 1000
6	Villa for sell	2500	7500000	5	4	1	1	2021-10-07 10:53:08	426252.jpg	1	11	desc\n\nsed\n\ndesc\n\n
6	Villa for sell	2500	7500000	5	4	2	1	2021-10-07 10:53:08	426252.jpg	1	11	desc\n\nsed\n\ndesc\n\n
4	Villa type rpo	2500	2587850	3	2	1	1	2021-10-07 09:33:13	026155.jpg	1	11	desc
4	Villa type rpo	2500	2587850	3	2	2	1	2021-10-07 09:33:13	026155.jpg	1	11	desc
7	Sgsg	46646	57474	2	3	1	0	2021-10-09 08:43:43	\N	1	10	awrwqrqw  wer wewerwe sdef  
7	sdgssdg	46646	57474	2	3	2	0	2021-10-09 08:43:43	\N	1	10	awrwqrqw  wer wewerwe sdef  
\.


--
-- Data for Name: property_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY property_images (property_images_id, property_id, property_images_name, sort_order) FROM stdin;
13	3	p-32.png	\N
14	3	p-42.png	\N
15	3	p-53.png	\N
16	8	p-23.png	\N
17	8	p-33.png	\N
18	8	p-43.png	\N
19	8	p-54.png	\N
20	7	p-24.png	\N
22	7	p-44.png	\N
23	7	p-55.png	\N
28	4	p-26.png	\N
29	4	p-36.png	\N
30	4	p-46.png	\N
31	4	p-57.png	\N
32	5	p-27.png	\N
33	5	p-37.png	\N
34	5	p-47.png	\N
74	13	row-of-traditional-suburban-homes-with-lush-green-2021-09-01-15-06-22-utc.jpg	2
75	13	architectural-house-exterior-2021-08-27-19-14-48-utc_(1).jpg	3
76	13	empty-living-room-with-exquisite-furniture-items-2021-09-15-21-54-53-utc.jpg	4
83	15	comfortable-wicker-garden-furniture-with-grey-pill-2021-08-31-17-00-26-utc.jpg	1
43	12	typical-american-residential-house-building-with-a-2021-08-29-23-27-47-utc.jpg	2
44	11	th_(25)1.jpg	1
45	11	typical-american-residential-house-building-with-a-2021-08-29-23-27-47-utc1.jpg	2
82	15	artisanal-decor-for-farmers-event-eco-market-2021-10-05-19-54-59-utc5.jpg	2
11	1	p-52.png	1
47	1	event-decoration-2021-08-26-12-08-13-utc.JPG	2
49	1	modern-houses-in-new-building-project-2021-08-26-16-38-00-utc.jpg	3
81	15	architectural-house-exterior-2021-08-27-19-14-48-utc_(1)2.jpg	3
46	1	public-housing-building-2021-08-29-08-33-44-utc.jpg	4
52	1	artisanal-decor-for-farmers-event-eco-market-2021-10-05-19-54-59-utc.jpg	5
53	1	modern-houses-in-new-building-project-2021-08-26-16-38-00-utc1.jpg	6
55	12	p-39.png	1
56	12	p-49.png	1
57	12	p-511.png	1
58	12	p-210.png	4
59	1	modern-houses-in-new-building-project-2021-08-26-16-38-00-utc2.jpg	5
60	1	event-decoration-2021-08-26-12-08-13-utc_-_Copy2.JPG	5
61	1	artisanal-decor-for-farmers-event-eco-market-2021-10-05-19-54-59-utc1.jpg	5
62	1	event-decoration-2021-08-26-12-08-13-utc_(1)1.JPG	5
63	1	modern-houses-in-new-building-project-2021-08-26-16-38-00-utc3.jpg	5
64	1	event-decoration-2021-08-26-12-08-13-utc_-_Copy3.JPG	5
65	1	artisanal-decor-for-farmers-event-eco-market-2021-10-05-19-54-59-utc2.jpg	5
66	1	event-decoration-2021-08-26-12-08-13-utc_(1)2.JPG	5
67	1	modern-houses-in-new-building-project-2021-08-26-16-38-00-utc4.jpg	1
68	1	event-decoration-2021-08-26-12-08-13-utc_-_Copy4.JPG	1
69	1	artisanal-decor-for-farmers-event-eco-market-2021-10-05-19-54-59-utc3.jpg	1
70	1	modern-houses-in-new-building-project-2021-08-26-16-38-00-utc5.jpg	1
71	1	event-decoration-2021-08-26-12-08-13-utc_-_Copy5.JPG	1
72	1	artisanal-decor-for-farmers-event-eco-market-2021-10-05-19-54-59-utc4.jpg	1
84	15	cozy-sofa-in-living-room-in-modern-apartment-2021-10-21-02-44-15-utc.jpg	4
85	15	event-decoration-2021-08-26-12-08-13-utc_-_Copy6.JPG	5
86	15	empty-living-room-with-exquisite-furniture-items-2021-09-15-21-54-53-utc2.jpg	6
87	15	facade-2021-08-28-22-29-36-utc2.jpg	7
88	15	home-building-industry-2021-08-27-09-44-13-utc.jpg	8
89	15	hong-kong-home-building-2021-08-29-09-00-50-utc.jpg	9
90	16	facade-2021-08-28-22-29-36-utc3.jpg	1
95	17	hong-kong-home-building-2021-08-29-09-00-50-utc1.jpg	1
96	17	hong-kong-home-building-2021-08-29-09-12-41-utc.jpg	2
97	17	housing-development-area-with-new-apartment-house-2021-08-26-18-12-04-utc.jpg	3
98	17	public-housing-building-2021-08-29-08-33-44-utc1.jpg	4
103	18	architectural-house-exterior-2021-08-27-19-14-48-utc_(1)3.jpg	1
104	18	comfortable-wicker-garden-furniture-with-grey-pill-2021-08-31-17-00-26-utc1.jpg	2
105	18	cozy-sofa-in-living-room-in-modern-apartment-2021-10-21-02-44-15-utc1.jpg	3
106	18	empty-living-room-with-exquisite-furniture-items-2021-09-15-21-54-53-utc3.jpg	4
107	18	facade-2021-08-28-22-29-36-utc4.jpg	5
108	18	home-building-industry-2021-08-27-09-44-13-utc1.jpg	6
24	2	p-25.png	3
25	2	p-35.png	2
73	13	facade-2021-08-28-22-29-36-utc.jpg	1
115	2	hong-kong-home-building-2021-08-29-09-00-50-utc3.jpg	5
116	2	hong-kong-home-building-2021-08-29-09-12-41-utc1.jpg	4
117	13	modern-houses-in-new-building-project-2021-08-26-16-38-00-utc6.jpg	5
118	13	public-housing-building-2021-08-29-08-33-44-utc2.jpg	6
119	6	comfortable-wicker-garden-furniture-with-grey-pill-2021-08-31-17-00-26-utc3.jpg	1
120	6	cozy-sofa-in-living-room-in-modern-apartment-2021-10-21-02-44-15-utc3.jpg	2
121	6	empty-living-room-with-exquisite-furniture-items-2021-09-15-21-54-53-utc5.jpg	3
122	6	facade-2021-08-28-22-29-36-utc6.jpg	4
133	23	CC02-101.png	1
134	23	N89_-_Watermarked_2.png	2
135	23	N89_-_Watermarked_3.png	4
136	23	N89_-_Watermarked.png	3
137	19	Screen_Shot_2021-11-28_at_10_11_01_AM.png	1
138	19	Screen_Shot_2021-11-28_at_10_04_57_AM.png	2
139	19	Screen_Shot_2021-11-28_at_10_10_35_AM.png	3
140	19	Screen_Shot_2021-11-28_at_10_09_58_AM.png	4
141	19	Screen_Shot_2021-11-28_at_10_09_23_AM.png	5
142	19	Screen_Shot_2021-11-28_at_10_08_42_AM.png	6
93	16	row-of-traditional-suburban-homes-with-lush-green-2021-09-01-15-06-22-utc2.jpg	3
91	16	red-brickwall-serial-houses-2021-08-26-18-12-13-utc.jpg	4
143	19	Screen_Shot_2021-11-28_at_10_08_06_AM.png	7
144	19	Screen_Shot_2021-11-28_at_10_07_43_AM.png	8
145	19	Screen_Shot_2021-11-28_at_10_07_53_AM.png	9
147	19	Screen_Shot_2021-11-28_at_10_06_01_AM.png	10
148	13	CC02.png	1
149	13	CC02-1.png	1
150	13	CC02-2.png	1
151	13	CC02-3.png	1
152	13	CC02-4.png	1
153	23	CC021.png	5
154	10	CC022.png	1
155	10	CC02-21.png	2
157	16	1641528153.jpg	1
\.


--
-- Name: property_images_property_images_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('property_images_property_images_id_seq', 157, true);


--
-- Name: property_property_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('property_property_id_seq', 24, true);


--
-- Data for Name: property_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY property_types (pk_id, id, language_code, property_types, arr_property_types, status, added_date) FROM stdin;
14	1	1	Residential	سكني	1	2019-04-29 06:58:21
15	2	1	Commercial	تجاري	1	2019-04-29 06:58:48
16	3	1	Industrial	صناعي	1	2019-04-29 06:59:42
17	4	1	Agricultural	زراعي	1	2019-04-29 07:00:01
18	5	1	Parks and Landscape	حدائق وتنسيق المناظر	1	2019-04-29 07:00:27
19	6	1	Roads and Walk Path	طرق ومماشي	1	2019-04-29 07:01:05
20	7	1	Facility	مرافق	1	2019-04-29 07:01:45
21	8	1	Infrastructure Utilities	خدمات البنية التحتية	1	2019-04-29 07:02:08
22	9	1	Stores and Warehouses	مخازن ومستودعات	1	2019-04-29 07:02:50
23	10	1	Labor Camp	سكن عمال	1	2019-04-29 07:03:42
\.


--
-- Name: property_types_pk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('property_types_pk_id_seq', 1, false);


--
-- Data for Name: search_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY search_history (search_history_id, keyword, search_date, search_user_id, language) FROM stdin;
\.


--
-- Name: search_history_search_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('search_history_search_history_id_seq', 172, true);


--
-- Data for Name: seller_details; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY seller_details (seller_details_id, user_id, store_name, document_type_id, document_number, street_name, building_no, mobile_no, land_phone, store_status, store_created_by, store_created_date, store_updated_by, store_updated_date, location, longitude, latitude, account_type, doument_name, city, mall_id, about_seller_desc, seller_privacy_policy, about_seller_desc_arb, shiping_policy, shiping_policy_arb, refund_policy, refund_policy_arb, exchange_policy, exchange_policy_arb, verified_status, shipping_class_id, vat_certificate_number, vat_certificate_name, rating, rated_users, seller_logo, seller_default_image, featured, featured_date, store_name_arabic, delivery_time, is_kandora_seller, seller_commission, delivery_time_min, delivery_time_max, seller_bank_id, bank_account_number, bank_ifsc_code, bank_swift_code, verified_count, expiry_date) FROM stdin;
75	404	India Motors	\N	\N	\N	\N	9659851447	\N	0	1	2020-12-04 12:58:36	1	2020-12-05 14:53:05	Sheikh Zayed Rd - Dubai - United Arab Emirates	55.270931	25.204819	0	\N	18	1	Trusted second hand car dealers Chennai has mostly have websites wherein they upload the details of the second hand cars they currently have in stock.	\N	لدى تجار السيارات المستعملة الموثوق بهم في تشيناي مواقع ويب حيث يقومون بتحميل تفاصيل السيارات المستعملة الموجودة لديهم حاليًا.	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	932349.png	\N	1	2020-12-04 12:58:53	الهند موتورز	\N	0	100	4	5	\N	\N	\N	\N	1	\N
97	432	Riana Garage	\N	\N	\N	\N	971545464634	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4	1	Gah wI to we ware to wthe weww win in wyetywywywy the post in wue Wyeth wuuwueuwuuehuuhh. Hdhdjsjwiqhwosbdbdbd	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0			0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
84	413	gdfg	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	18	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
90	422	kjhhh	\N	\N	\N	\N	9669633440360	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	8430a63fc8dc4c72758a0d5bfae5bb60.jpg	8430a63fc8dc4c72758a0d5bfae5bb60.jpg	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
92	425	\N	\N	\N	\N	\N	9719658321047	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	18	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
86	415	\N	\N	\N	\N	\N	9717896462130	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
72	401	Calvin C Billiot	\N	\N	\N	\N	9876543210	\N	0	1	2020-12-01 03:43:32	1	2020-12-05 14:51:46	7 50 St - Garhoud - Dubai - United Arab Emirates	55.35729561570857	25.24226207804826	0	\N	18	1	Lorem ipsum dolor sit amet consectetur adipisicing elit. Excepturi ratione, vitae at quasi ab nisi maxime nemo enim accusantium recusandae totam tempore in perferendis reprehenderit illum aliquid commodi odit. Dicta?	\N	Lorem ipsum dolor sit amet consectetur adipisicing elit. باستثناء من حيث الاختصاص ، والسيرة الذاتية في أقرب وقت ممكن ، إلا أنه قد تم تسجيله في حالة الاسترداد النقدي للسلع السائلة. ديكتا؟	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	\N	\N	1	2020-12-01 03:43:40	كالفين سي بيليوت	\N	0	100	4	5	\N	\N	\N	\N	1	\N
83	412	hdjjdjdj	\N	\N	\N	\N	97135235235	\N	0	1	2020-12-15 17:31:25	\N	\N		55.270931	25.204819	\N	\N	20	1	Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0			0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
88	420	\N	\N	\N	\N	\N	9719635824710	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	18	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
93	426	\N	\N	\N	\N	\N	9719658321047	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	18	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
76	405	BNQ Auto Motors	\N	\N	\N	\N	9586471230	\N	0	1	2020-12-05 07:00:59	1	2020-12-05 14:53:50	Sheikh Zayed Rd - Dubai - United Arab Emirates	55.270931	25.204819	0	\N	24	1	Seller description goes here	\N	Seller description goes here	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	2020-12-05 09:27:58	BNQ Auto Motors	\N	0	100	4	5	\N	\N	\N	\N	0	\N
77	406		\N	\N	\N	\N	9659851447	\N	0	1	2020-12-05 14:55:03	\N	\N	Sheikh Zayed Rd - Dubai - United Arab Emirates	55.270931	25.204819	0	\N	18	1	test description english	\N		\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N		\N	0	100	4	5	\N	\N	\N	\N	0	\N
89	421	\N	\N	\N	\N	\N	9719635847210	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	18	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
87	416	\N	\N	\N	\N	\N	97178954260	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
94	427	\N	\N	\N	\N	\N	97198562302	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
74	403	CO MO	\N	\N	\N	\N	9719632587410	\N	0	1	2020-12-04 12:49:07	1	2020-12-05 14:52:36		55.270931	25.204819	0	\N	18	1	descarsrsa\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t	\N	asfdsdfs dfsdfsdf	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	675036.jpeg	\N	1	2020-12-04 12:49:17	atwo	\N	0	100	4	5	\N	\N	\N	\N	1	\N
85	414	CO MO	\N	\N	\N	\N	9667894561230	\N	\N	\N	\N	\N	\N	Sheikh Zayed Rd - Dubai - United Arab Emirates	55.270931	25.204819	\N	\N	4	1	\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	e246c48972ed5c1d3ef5b580a0501896.jpg	e246c48972ed5c1d3ef5b580a0501896.jpg	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
99	417	CO MO	\N	\N	\N	\N	971234248958	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	sooraj	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0			0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
100	437		\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	iam coooool	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0			0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
96	430	\N	\N	\N	\N	\N	9718089332181	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
91	423	\N	\N	\N	\N	\N	9718089584944	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	21	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
101	438		\N	\N	\N	\N	9715454545	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4	1	Hdhd hdjjdjd	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0			0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
102	439	\N	\N	\N	\N	\N	971850569699	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
98	433	anuvinay	\N	\N	\N	\N	9719658321234	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	18	1	about myself adasdasd	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	98f72dab40f4284c288cba3fa47b2fc5.jpg	98f72dab40f4284c288cba3fa47b2fc5.jpg	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
95	428	CO Car	\N	\N	\N	\N	8089332182	\N	\N	\N	\N	\N	\N	Sheikh Zayed Rd - Dubai - United Arab Emirates	55.270931	25.204819	\N	\N	4	1	iam cool	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0			0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
103	440	\N	\N	\N	\N	\N	97189077755858	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	18	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
104	441	\N	\N	\N	\N	\N	9718089656565	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	21	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
105	442		\N	\N	\N	\N	971545454	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	21	1	Ghzhshz hs sto the app S dish’s and S S	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0			0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
106	443	\N	\N	\N	\N	\N	9719567230247	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	18	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
73	402	CO MO	\N	\N	\N	\N	979856874560	\N	0	1	2020-12-04 03:56:26	1	2020-12-05 14:52:10	Sheikh Zayed Rd - Dubai - United Arab Emirates	55.270931	25.204819	0	\N	19	1	\N	\N	description arabic	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0			0	\N	sooraj	\N	0	100	4	5	\N	\N	\N	\N	1	\N
107	444	Nirupam Singh	\N	\N	\N	\N	586161786	\N	0	1	2021-01-09 08:09:25	\N	\N	\N	\N	\N	\N	\N	21	1	This is a demo user.	\N	\N	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0			1	2021-01-09 08:10:57	\N	\N	0	80	4	5	\N	\N	\N	\N	1	\N
110	447	Nirupam Dealer	\N	\N	\N	\N	500000001	\N	0	1	2021-01-26 07:58:23	\N	\N	Sheikh Zayed Rd - Dubai - United Arab Emirates	55.270931	25.204819	\N	\N	21	1	This is a Nirupam Singh as a Dealer from UAE.\t\t\t\t\t\t\t\t\t\t\t	\N	\N	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	534093.jpg	\N	1	2021-01-26 07:59:29	\N	\N	0	80	4	5	\N	\N	\N	\N	1	\N
108	445	\N	\N	\N	\N	\N	586161786	\N	0	1	2021-01-09 08:46:20	\N	\N	Sheikh Zayed Rd - Dubai - United Arab Emirates	55.270931	25.204819	\N	\N	21	1	\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\tThis is a Nirupam Singh as a user from UAE.	\N	\N	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	\N	\N	1	2021-01-09 08:47:32	\N	\N	0	80	4	5	\N	\N	\N	\N	1	\N
109	446	\N	\N	\N	\N	\N	9747675764	\N	0	1	2021-01-20 08:21:50	\N	\N	Sheikh Zayed Rd - Dubai - United Arab Emirates	55.270931	25.204819	\N	\N	26	1		\N	\N	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	\N	\N	1	2021-01-20 08:22:47	\N	\N	0	80	4	5	\N	\N	\N	\N	1	\N
120	460	\N	\N	\N	\N	\N	500000004	\N	0	1	2021-02-04 07:43:02	\N	\N	\N	\N	\N	\N	\N	21	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
112	449	Maruthi Nexa Showroom	\N	\N	\N	\N	9516234870	\N	0	1	2021-01-26 12:17:49	\N	\N	Sheikh Zayed Rd - Dubai - United Arab Emirates	55.39590048242186	25.238363000962764	0	\N	18	1	Built with Innovations that Stand Out Book a Test Drive Today! Enter a Whole New World of Enhanced Driving Experience. Zeta. Alpha. Sigma. Delta. Models: S-cross, Ciaz, Baleno, Ignis,	\N		\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	\N	\N	1	2021-01-26 12:22:05	\N	\N	0	100	4	5	\N	\N	\N	\N	1	\N
121	461	\N	\N	\N	\N	\N	9659851440	\N	0	1	2021-02-04 09:53:22	\N	\N	\N	\N	\N	\N	\N	26	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
122	462	\N	\N	\N	\N	\N	0500000004	\N	0	1	2021-02-04 13:38:03	\N	\N	\N	\N	\N	\N	\N	21	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
123	463	\N	\N	\N	\N	\N	5000000005	\N	0	1	2021-02-04 13:40:46	\N	\N	\N	\N	\N	\N	\N	21	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
125	465	\N	\N	\N	\N	\N	502076024	\N	0	1	2021-02-06 09:35:52	\N	\N	\N	\N	\N	\N	\N	21	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
111	448	Nirupam Showroom	\N	\N	\N	\N	500000002	\N	0	1	2021-01-26 11:17:47	\N	\N	Sheikh Zayed Rd - Dubai - United Arab Emirates	55.270931	25.204819	\N	\N	21	1	This is my Showroom by the name of Nirupam in UAE \t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t	\N	\N	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	603238.jpg	\N	1	2021-01-26 11:19:35	\N	\N	0	80	4	5	\N	\N	\N	\N	1	\N
126	466	\N	\N	\N	\N	\N	500000005	\N	0	1	2021-02-09 06:13:05	\N	\N	\N	\N	\N	\N	\N	21	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	\N	\N	1	2021-02-09 06:13:48	\N	\N	0	80	4	5	\N	\N	\N	\N	1	\N
127	467	Dealer One	\N	\N	\N	\N	500000006	\N	0	1	2021-02-09 06:19:55	\N	\N	\N	\N	\N	\N	480868.jpg	21	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	\N	\N	1	2021-02-09 06:20:16	\N	\N	0	80	4	5	\N	\N	\N	\N	1	2021-02-09
115	454	NIRUPAMS SHOWROOM	\N	\N	\N	\N	5898965405	\N	0	1	2021-02-01 08:25:24	\N	\N	Sheikh Zayed Rd - Dubai - United Arab Emirates	55.270931	25.204819	\N	090815.jpg	21	1	This is the Nirupams Showroom\t\t\t\t\t\t\t\t\t\t\t	\N	\N	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	376709.png	\N	1	2021-02-01 08:30:19	\N	\N	0	80	4	5	\N	\N	\N	\N	1	2022-01-31
114	453	\N	\N	\N	\N	\N	0502076024	\N	0	1	2021-01-31 08:48:25	\N	\N	Sheikh Zayed Rd - Dubai - United Arab Emirates	55.270931	25.204819	\N	\N	21	1	I am a private seller\t\t\t\t\t\t\t\t	\N	\N	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	\N	\N	1	2021-02-01 09:07:02	\N	\N	0	80	4	5	\N	\N	\N	\N	2	\N
116	455	\N	\N	\N	\N	\N	1111111111	\N	0	1	2021-02-03 04:41:30	\N	\N	\N	\N	\N	\N	\N	23	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
128	468	Showroom One	\N	\N	\N	\N	500000007	\N	0	1	2021-02-09 06:23:27	\N	\N	\N	\N	\N	\N	313904.jpg	21	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	\N	\N	1	2021-02-09 06:24:00	\N	\N	0	80	4	5	\N	\N	\N	\N	1	2021-02-09
117	456	Maruthi Nexa	\N	\N	\N	\N	1111111111	\N	0	1	2021-02-03 04:58:10	\N	\N	\N	\N	\N	\N	\N	21	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	4	\N
118	458	\N	\N	\N	\N	\N	9999999999	\N	0	1	2021-02-03 14:04:38	\N	\N	\N	\N	\N	\N	\N	21	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
119	459	\N	\N	\N	\N	\N	500000003	\N	0	1	2021-02-04 07:32:44	\N	\N	\N	\N	\N	\N	\N	21	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	\N
129	469	automark	\N	\N	\N	\N	505222507	\N	0	1	2021-02-18 09:30:31	\N	\N	alain	55.270931	25.204819	\N	\N	20	1		\N	\N	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	\N	\N	1	2021-04-17 10:52:38	\N	\N	0	80	4	5	\N	\N	\N	\N	2	\N
130	470	ak	\N	\N	\N	\N	9747675766	\N	0	1	2021-04-23 04:01:54	\N	\N	\N	\N	\N	\N	579799.png	22	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	1	\N	\N	0	0	\N	\N	0	\N	\N	\N	0	80	4	5	\N	\N	\N	\N	0	2021-05-29
113	452	sooraj Dealer	\N	\N	\N	\N	45856875	\N	0	1	2021-01-27 06:06:41	\N	\N	Sheikh Zayed Rd - Dubai - United Arab Emirates	55.270931	25.204819	\N	820800.jpg	18	1	\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t	\N	\N	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	520643.jpg	\N	1	2021-07-04 11:50:33	\N	\N	0	80	4	5	\N	\N	\N	\N	1	2021-01-31
124	464	\N	\N	\N	\N	\N	9568741203	\N	0	1	2021-02-04 14:57:26	\N	\N	\N	\N	\N	\N	\N	18	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	1	\N	\N	0	0	\N	\N	1	2021-07-10 10:21:46	\N	\N	0	80	4	5	\N	\N	\N	\N	1	\N
\.


--
-- Name: seller_details_seller_details_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('seller_details_seller_details_id_seq', 130, true);


--
-- Data for Name: seller_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY seller_images (seller_image_id, seller_id, image, default_image) FROM stdin;
\.


--
-- Name: seller_images_seller_image_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('seller_images_seller_image_id_seq', 1, false);


--
-- Data for Name: sent_rating_email; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY sent_rating_email (id, user_id, product_attribute_id, response_date) FROM stdin;
\.


--
-- Name: sent_rating_email_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('sent_rating_email_id_seq', 1, false);


--
-- Data for Name: shipping_charge; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY shipping_charge (ship_charge_id, vendor_id, ship_method_name, min_weight, max_weight, ship_cost, ship_created_date, ship_updated_date) FROM stdin;
\.


--
-- Data for Name: shipping_class; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY shipping_class (shipping_class_id, shipping_class_name, status) FROM stdin;
3	Free shipping	1
1	shipping class 1	1
2	shipping class 2	1
3	Free shipping	1
1	shipping class 1	1
2	shipping class 2	1
\.


--
-- Name: shipping_class_shipping_class_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('shipping_class_shipping_class_id_seq', 3, true);


--
-- Data for Name: shipping_type_desc; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY shipping_type_desc (shipping_desc_id, shipping_desc, shipping_desc_arabic) FROM stdin;
1	Own shipping	Ã˜Â§Ã™â€žÃ˜Â´Ã˜Â­Ã™â€  Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜ÂµÃ˜Â©
2	Wing shipping	Ã˜Â´Ã˜Â­Ã™â€  Ã˜Â§Ã™â€žÃ˜Â¬Ã™â€ Ã˜Â§Ã˜Â­
3	Driver Shipping	Ã˜Â³Ã˜Â§Ã˜Â¦Ã™â€š Ã˜Â§Ã™â€žÃ˜Â´Ã˜Â­Ã™â€ 
4	Own shipping,Wing shipping	Ã˜Â§Ã™â€žÃ˜Â´Ã˜Â­Ã™â€  Ã˜Â§Ã™â€žÃ˜Â®Ã˜Â§Ã˜ÂµÃ˜Â© Ã˜Å’ Ã˜Â§Ã™â€žÃ˜Â´Ã˜Â­Ã™â€  Ã˜Â§Ã™â€žÃ˜Â¬Ã™â€ Ã˜Â§Ã˜Â­
\.


--
-- Data for Name: shipping_type_master; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY shipping_type_master (shipping_type_master_id, shipping_type_master_name, shipping_type_master_status) FROM stdin;
1	free shipping	1
2	Wings Shipping	1
1	free shipping	1
2	Wings Shipping	1
\.


--
-- Name: shipping_type_master_shipping_type_master_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('shipping_type_master_shipping_type_master_id_seq', 2, true);


--
-- Data for Name: slider_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY slider_images (si_id, si_name, si_target, si_url, si_language_code, si_status, si_created_date, si_image) FROM stdin;
1	Ss	0		1	1	2020-08-15 07:36:33	184096.jpg
1	Arabic	0		2	1	2020-08-15 07:36:33	184096.jpg
2	Ss	0		1	1	2020-08-15 07:40:12	904860.jpg
2	Arabic	0		2	1	2020-08-15 07:40:12	904860.jpg
\.


--
-- Data for Name: slider_images_app; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY slider_images_app (si_id, si_name, si_target, si_url, si_language_code, si_status, si_created_date, si_image, si_type, si_type_id) FROM stdin;
4	Jj	2		1	1	2020-12-10 06:33:17	233646.jpg	0	75
4	jj	2		2	1	2020-12-10 06:55:19	233646.jpg	0	75
3	Third	2		1	0	2020-08-21 09:25:38	542961.jpg	0	75
3	first	2		2	0	2020-12-10 06:55:51	542961.jpg	0	75
5	Test App Slider	2		1	1	2020-12-31 13:57:02	341939.jpg	0	78
5	Test App Slider	2		2	1	2021-01-01 12:53:26	341939.jpg	0	78
\.


--
-- Data for Name: status_master; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY status_master (id, status_english, status_arabic) FROM stdin;
0	Pending	Pending
1	Dispatched	Dispatched
2	Delivered	Delivered
3	Cancelled	Cancelled
\.


--
-- Name: status_master_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('status_master_id_seq', 1, false);


--
-- Data for Name: subscribe_email; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY subscribe_email (subscribe_id, subscribe_email, created_date) FROM stdin;
1	test@gmail.com	2021-11-03 12:14:38
2	test1@gmail.com	2021-11-03 12:20:44
3	viwypefod@mailinator.com	2021-11-03 12:29:56
4	norijarej@mailinator.com	2021-11-03 12:36:27
5	jagymapi@mailinator.com	2021-11-03 12:41:47
6	aqsa3260@gmail.com	2021-11-04 04:50:58
7	testgold@gmail.com	2021-11-05 04:46:49
8	testgold@gmail.com	2021-11-05 04:46:55
9	testgold1@gmail.com	2021-11-05 09:31:00
10	aqsa3260@gmail.com	2021-11-06 09:40:00
11	aqsa3260@gmail.com	2021-11-06 09:40:00
12	aqsa3260@gmail.com	2021-11-06 09:40:00
13	test123@gmail.com	2021-11-09 13:46:00
14	gold@gmail.com	2021-11-09 13:46:00
15	aqsa3260@gmail.com	2021-11-09 15:34:00
16	\N	2021-12-06 20:32:00
17	\N	2021-12-07 10:15:00
\.


--
-- Name: subscribe_email_subscribe_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('subscribe_email_subscribe_id_seq', 17, true);


--
-- Data for Name: suggections; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY suggections (sugg_id, user_id, user_message, date) FROM stdin;
1	46	hai	2018-09-11 05:44:55.692987
2	46	hai	2018-09-11 05:46:57.317441
3	578	Hi this is test	2018-12-03 09:09:23.653696
4	583	Delivered on Monday night the food was great but we had our own drinks until they started talking behind it because once people get their pizza 	2018-12-04 09:23:48.644339
5	583	The 	2018-12-04 09:24:09.345695
6	583	The best app ever 	2018-12-04 09:24:35.66406
7	583	The only reason why not make 	2018-12-04 09:25:09.615124
1	46	hai	2018-09-11 05:44:55.692987
2	46	hai	2018-09-11 05:46:57.317441
3	578	Hi this is test	2018-12-03 09:09:23.653696
4	583	Delivered on Monday night the food was great but we had our own drinks until they started talking behind it because once people get their pizza 	2018-12-04 09:23:48.644339
5	583	The 	2018-12-04 09:24:09.345695
6	583	The best app ever 	2018-12-04 09:24:35.66406
7	583	The only reason why not make 	2018-12-04 09:25:09.615124
\.


--
-- Name: suggections_sugg_id_seq; Type: SEQUENCE SET; Schema: public; Owner: jarsite
--

SELECT pg_catalog.setval('suggections_sugg_id_seq', 7, true);


--
-- Data for Name: temp_car_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY temp_car_images (id, image, is_default, user_id, status) FROM stdin;
52	708405.jpg	1	433	1
68	594374.png	1	448	1
69	203949.png	0	448	1
29	384720.jpg	0	412	1
30	759863.jpg	1	412	1
\.


--
-- Name: temp_car_images_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('temp_car_images_id_seq', 81, true);


--
-- Data for Name: temp_product_order_details; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY temp_product_order_details (product_order_id, order_block_id, shipping_charge, discount_price, vat_price, total_price, payment_status, delivery_status, shipping_address_id, transaction_id_no, order_placed_date, payment_date, payment_type, user_id, coupon_code, driver_order_id, actual_amount_paid, redeemed_amount, shipping_type, buy_mode, sub_total, actual_amount_paid_uc, redeemed_amount_uc, vat_price_uc, sub_total_uc, shipping_charge_uc, discount_price_uc, total_price_uc, currency_code, used_cash_points, earned_cash_points, order_no, pay_with_points, "store_id ", measurement_charge, measurement_charge_uc, vat_perc, coupon_code_id, billing_address_id) FROM stdin;
\.


--
-- Name: temp_product_order_details_product_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('temp_product_order_details_product_order_id_seq', 1029, true);


--
-- Data for Name: temp_product_order_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY temp_product_order_history (history_id, order_block_id, product_id, product_attribute_id, purchase_qty, unit_price, teyar_commission, category_commission, product_sub_price, unit_shipping_charge, shipping_type, user_id, driver_order_id, delivery_type, product_total_shipping_charge, product_total_tax, product_total, created_at, unit_price_uc, unit_shipping_charge_uc, product_sub_price_uc, product_total_tax_uc, product_total_shipping_charge_uc, product_total_uc, product_cash_point, total_cash_points, store_id, tailor_request, measurement_id, vendor_commission, khiat_commission, unit_measurement_charge, unit_measurement_charge_uc, comment, driver_earnings) FROM stdin;
\.


--
-- Name: temp_product_order_history_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('temp_product_order_history_history_id_seq', 1635, true);


--
-- Name: temp_product_order_user_attri_temp_product_order_user_attri_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('temp_product_order_user_attri_temp_product_order_user_attri_seq', 1343, true);


--
-- Data for Name: temp_product_order_user_attribute; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY temp_product_order_user_attribute (temp_product_order_user_attribute_id, history_id, attribute_id, attribute_value_id, attribute_value, extra_price) FROM stdin;
\.


--
-- Data for Name: temp_reviews; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY temp_reviews (type, rating, review, created_date) FROM stdin;
1	5	Outstanding	2019-12-24 15:11:05
1	5	Outstanding	2019-12-24 15:11:05
1	5	Outstanding	2019-12-24 15:11:05
1	5	Outstanding	2019-12-24 15:11:05
1	5	Outstanding	2019-12-24 15:11:05
1	2	Satisfied	2019-12-24 15:11:05
1	2	Satisfied	2019-12-24 15:11:05
1	5	Outstanding	2019-12-24 15:11:05
1	3	Good	2019-12-24 15:11:05
1	5	Outstanding	2019-12-24 15:11:05
2	5	Outstanding	2019-12-24 15:11:11
2	1	Poor	2019-12-24 15:11:11
2	4	Excellent	2019-12-24 15:11:11
2	2	Satisfied	2019-12-24 15:11:11
2	4	Excellent	2019-12-24 15:11:11
2	2	Satisfied	2019-12-24 15:11:11
2	3	Good	2019-12-24 15:11:11
2	1	Poor	2019-12-24 15:11:11
2	4	Excellent	2019-12-24 15:11:11
2	4	Excellent	2019-12-24 15:11:11
2	2	Satisfied	2019-12-24 15:11:52
2	4	Excellent	2019-12-24 15:11:52
2	1	Poor	2019-12-24 15:11:52
2	4	Excellent	2019-12-24 15:11:52
2	3	Good	2019-12-24 15:11:52
2	3	Good	2019-12-24 15:11:52
2	1	Poor	2019-12-24 15:11:52
2	4	Excellent	2019-12-24 15:11:52
2	4	Excellent	2019-12-24 15:11:52
2	4	Excellent	2019-12-24 15:11:52
2	2	Satisfied	2019-12-24 15:11:53
2	1	Poor	2019-12-24 15:11:53
2	5	Outstanding	2019-12-24 15:11:53
2	4	Excellent	2019-12-24 15:11:53
2	5	Outstanding	2019-12-24 15:11:53
2	3	Good	2019-12-24 15:11:53
2	3	Good	2019-12-24 15:11:53
2	1	Poor	2019-12-24 15:11:53
2	3	Good	2019-12-24 15:11:53
2	2	Satisfied	2019-12-24 15:11:53
1	4	Excellent	2019-12-24 15:12:00
1	1	Poor	2019-12-24 15:12:00
1	3	Good	2019-12-24 15:12:00
1	3	Good	2019-12-24 15:12:00
1	5	Outstanding	2019-12-24 15:12:00
1	3	Good	2019-12-24 15:12:00
1	1	Poor	2019-12-24 15:12:00
1	2	Satisfied	2019-12-24 15:12:00
1	1	Poor	2019-12-24 15:12:00
1	4	Excellent	2019-12-24 15:12:00
1	4	Excellent	2019-12-24 15:12:00
1	2	Satisfied	2019-12-24 15:12:00
1	5	Outstanding	2019-12-24 15:12:00
1	1	Poor	2019-12-24 15:12:00
1	5	Outstanding	2019-12-24 15:12:00
1	4	Excellent	2019-12-24 15:12:00
1	4	Excellent	2019-12-24 15:12:00
1	2	Satisfied	2019-12-24 15:12:00
1	5	Outstanding	2019-12-24 15:12:00
1	5	Outstanding	2019-12-24 15:12:00
1	5	Outstanding	2019-12-24 15:11:05
1	5	Outstanding	2019-12-24 15:11:05
1	5	Outstanding	2019-12-24 15:11:05
1	5	Outstanding	2019-12-24 15:11:05
1	5	Outstanding	2019-12-24 15:11:05
1	2	Satisfied	2019-12-24 15:11:05
1	2	Satisfied	2019-12-24 15:11:05
1	5	Outstanding	2019-12-24 15:11:05
1	3	Good	2019-12-24 15:11:05
1	5	Outstanding	2019-12-24 15:11:05
2	5	Outstanding	2019-12-24 15:11:11
2	1	Poor	2019-12-24 15:11:11
2	4	Excellent	2019-12-24 15:11:11
2	2	Satisfied	2019-12-24 15:11:11
2	4	Excellent	2019-12-24 15:11:11
2	2	Satisfied	2019-12-24 15:11:11
2	3	Good	2019-12-24 15:11:11
2	1	Poor	2019-12-24 15:11:11
2	4	Excellent	2019-12-24 15:11:11
2	4	Excellent	2019-12-24 15:11:11
2	2	Satisfied	2019-12-24 15:11:52
2	4	Excellent	2019-12-24 15:11:52
2	1	Poor	2019-12-24 15:11:52
2	4	Excellent	2019-12-24 15:11:52
2	3	Good	2019-12-24 15:11:52
2	3	Good	2019-12-24 15:11:52
2	1	Poor	2019-12-24 15:11:52
2	4	Excellent	2019-12-24 15:11:52
2	4	Excellent	2019-12-24 15:11:52
2	4	Excellent	2019-12-24 15:11:52
2	2	Satisfied	2019-12-24 15:11:53
2	1	Poor	2019-12-24 15:11:53
2	5	Outstanding	2019-12-24 15:11:53
2	4	Excellent	2019-12-24 15:11:53
2	5	Outstanding	2019-12-24 15:11:53
2	3	Good	2019-12-24 15:11:53
2	3	Good	2019-12-24 15:11:53
2	1	Poor	2019-12-24 15:11:53
2	3	Good	2019-12-24 15:11:53
2	2	Satisfied	2019-12-24 15:11:53
1	4	Excellent	2019-12-24 15:12:00
1	1	Poor	2019-12-24 15:12:00
1	3	Good	2019-12-24 15:12:00
1	3	Good	2019-12-24 15:12:00
1	5	Outstanding	2019-12-24 15:12:00
1	3	Good	2019-12-24 15:12:00
1	1	Poor	2019-12-24 15:12:00
1	2	Satisfied	2019-12-24 15:12:00
1	1	Poor	2019-12-24 15:12:00
1	4	Excellent	2019-12-24 15:12:00
1	4	Excellent	2019-12-24 15:12:00
1	2	Satisfied	2019-12-24 15:12:00
1	5	Outstanding	2019-12-24 15:12:00
1	1	Poor	2019-12-24 15:12:00
1	5	Outstanding	2019-12-24 15:12:00
1	4	Excellent	2019-12-24 15:12:00
1	4	Excellent	2019-12-24 15:12:00
1	2	Satisfied	2019-12-24 15:12:00
1	5	Outstanding	2019-12-24 15:12:00
1	5	Outstanding	2019-12-24 15:12:00
\.


--
-- Data for Name: tender_uploads; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY tender_uploads (upload_id, tender_id, tender_file, status, action_time) FROM stdin;
\.


--
-- Name: tender_uploads_upload_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('tender_uploads_upload_id_seq', 1, false);


--
-- Data for Name: tenders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY tenders (tender_id, tender_no, request_id, opening_date, closing_date, description, "tenderBudget", status, expire_notify_status, action_time) FROM stdin;
1	-7827	9	2020-07-08 14:10:16	2020-06-29 20:00:00	Test description 1	2000	1	0	2020-07-08 14:10:16
2	WHITE -8030	3	2020-07-08 15:41:03	2020-07-08 16:40:00	Hi there are you working today or are not  tender description 	\N	1	0	2020-07-08 15:41:03
3	TAJMAH-6899	24	2020-07-09 11:58:19	2020-07-09 16:00:00	Aaa is not working on the app app 	\N	1	0	2020-07-09 11:58:19
4	EIFFAL-7109	26	2020-07-10 12:35:16	2020-07-10 15:30:00	I will submit the email with you and send them the app I was in order and they are going through a very long message I will submit.	\N	1	0	2020-07-10 12:35:16
5	2 BHK -5392	31	2020-07-13 09:38:21	2020-07-13 12:38:00	 Yxhcicic has come to 	\N	1	0	2020-07-13 09:38:21
6	-5206	9	2020-07-13 13:11:18	2020-06-29 20:00:00	Test description 1	2000	1	0	2020-07-13 13:11:18
7	-5316	9	2020-07-13 13:42:15	2020-06-29 20:00:00	Test description 1	2000	1	0	2020-07-13 13:42:15
8	-7078	9	2020-07-13 13:42:20	2020-06-29 20:00:00	Test description 1	2000	1	0	2020-07-13 13:42:20
9	-9152	9	2020-07-13 13:42:28	2020-06-29 20:00:00	Test description 1	\N	1	0	2020-07-13 13:42:28
10	-8829	9	2020-07-13 13:49:27	2020-07-13 13:49:27	Test description 1	2000	1	0	2020-07-13 13:49:27
11	-7448	9	2020-07-13 13:49:33	2020-06-29 20:00:00	Test description 1	2000	1	0	2020-07-13 13:49:33
12	-6984	9	2020-07-13 13:51:26	2020-06-29 20:00:00	Test description 1	\N	1	0	2020-07-13 13:51:26
13	3 BHK -4904	34	2020-07-13 13:53:42	2020-07-15 14:10:00	Test	\N	1	0	2020-07-13 13:53:42
14	VILLA -3790	42	2020-07-14 07:26:35	2020-06-29 20:00:00	Test description	1000	1	0	2020-07-14 07:26:35
15	VILLA -4805	43	2020-07-14 07:30:44	2020-06-29 20:00:00	Test description	\N	1	0	2020-07-14 07:30:44
16	PROJEC-7231	44	2020-07-14 08:09:56	2020-07-20 08:09:00	this is a function of the year again when we all pledge to change the end of the year again when	\N	1	0	2020-07-14 08:09:56
17	PROJEC-7993	45	2020-07-14 08:43:29	2020-07-18 15:00:00	this is a function of the year again when we all pledge to	\N	1	0	2020-07-14 08:43:29
18	FOOTBA-3075	46	2020-07-14 09:09:49	2020-07-16 13:15:00	this is a function of the year again when we all pledge to change	\N	1	0	2020-07-14 09:09:49
19	AUTOMO-2845	41	2020-07-14 09:21:13	2020-07-14 09:45:00	Hdhd shshshsh shsjsj is your the time for tomorrow night night tomorrow tomorrow night night at work tomorrow 	\N	1	0	2020-07-14 09:21:13
20	VILLA -3726	47	2020-07-14 12:30:46	2020-07-14 12:45:00	Ncnccncjjdjdndndndndndndndndnfnnd	\N	1	0	2020-07-14 12:30:46
21	SKYLIN-7172	49	2020-07-14 17:07:39	2020-07-15 17:06:00	\N	\N	1	0	2020-07-14 17:07:39
22	SKY LI-4646	50	2020-07-14 17:49:22	2020-07-16 17:48:00	\N	\N	1	0	2020-07-14 17:49:22
23	A2 S-6982	52	2020-07-15 07:54:16	2020-07-15 08:54:00	Hi am not going home was your 	\N	1	0	2020-07-15 07:54:16
24	PIXAR-8202	53	2020-07-15 08:03:19	2020-07-15 08:05:00	Hi am not sure 	\N	1	0	2020-07-15 08:03:19
25	DREAMW-5579	55	2020-07-15 09:14:00	2020-07-15 10:13:00	I will send it over again today I 	\N	1	0	2020-07-15 09:14:00
26	FOOTBA-5359	54	2020-07-15 11:59:24	2020-07-15 11:59:00	this is a function of the year again when we all pledge to change the end of the year again when we all pledge to change	\N	1	0	2020-07-15 11:59:24
27	POLAR-3326	59	2020-07-15 12:13:16	2020-07-15 12:16:00	I have a meeting in Washington I 	\N	1	0	2020-07-15 12:13:16
28	FOOTBA-4767	54	2020-07-15 12:21:51	2020-07-15 12:23:00	this is a function of the year again when we all pledge to change the end	\N	1	0	2020-07-15 12:21:51
29	4BHK H-7402	61	2020-07-15 14:07:21	2020-07-15 14:10:00	thus the end of the year again when we all pledge to change the end of the year again when we all pledge to change	\N	1	0	2020-07-15 14:07:21
30	4BHK H-5981	62	2020-07-15 16:06:24	2020-07-15 16:15:00	thy name is a function of the year again when we all pledge to change the end of	\N	1	0	2020-07-15 16:06:24
31	TEST 3-9223	66	2020-07-16 17:58:13	2020-07-16 18:11:00	Hi there are you working on your 	\N	1	0	2020-07-16 17:58:13
32	TEST 5-2494	67	2020-07-17 16:04:11	2020-07-17 16:10:00	Hi there I have a very good time I am working out 	\N	1	0	2020-07-17 16:04:11
33	ASWIN -6728	72	2020-07-23 05:16:51	2020-07-23 05:30:00	\N	\N	1	0	2020-07-23 05:16:51
34	TEST P-5312	73	2020-07-23 07:04:22	2020-07-24 13:04:00	this is a function of the year again when we all	\N	1	0	2020-07-23 07:04:22
35	TEST P-9118	73	2020-07-23 07:04:38	2020-07-24 13:04:00	this is a function of the year again when we all	\N	1	0	2020-07-23 07:04:38
36	CARNIV-6576	76	2020-07-23 07:58:26	2020-07-23 08:30:00	This is the tender description someone has to do for the rest the app is not working on the app screen is the screen and screen is not working on the app is the screen and screen screen is not working on the app is the screen screen is not working on the app is the screen and it is not working on the app is the screen and it is not working on the app 	\N	1	0	2020-07-23 07:58:26
37	CIRC-5764	78	2020-07-23 09:02:32	2020-07-23 10:00:00	\N	\N	1	0	2020-07-23 09:02:32
38	SWISS -3780	79	2020-07-23 10:09:53	2020-07-23 10:20:00	\N	\N	1	0	2020-07-23 10:09:53
39	ROME-7857	80	2020-07-23 10:24:57	2020-07-23 10:35:00	\N	\N	1	0	2020-07-23 10:24:57
40	APARTM-6904	81	2020-07-23 12:33:10	2020-07-23 12:45:00	this is a function of the year again when we all pledge 	\N	1	0	2020-07-23 12:33:10
41	REV56-9994	82	2020-07-23 12:55:10	2020-07-23 13:00:00	Tender description and then I have added the 	\N	1	0	2020-07-23 12:55:10
42	12 FLO-6343	83	2020-07-23 15:53:35	2020-07-23 16:02:00	this is a function of the year again when we all pledge to change the end of the year again when we all pledge to change the end of the year again when we all pledge to change	\N	1	0	2020-07-23 15:53:35
43	FOOTBA-5131	84	2020-07-23 17:47:48	2020-07-23 18:00:00	thisis a function of the year again when we all pledge to change the end of the year again when we	\N	1	0	2020-07-23 17:47:48
44	TEST P-9174	74	2020-07-23 17:50:06	2020-07-24 12:49:00	TT copy of the year again	\N	1	0	2020-07-23 17:50:06
\.


--
-- Name: tenders_tender_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('tenders_tender_id_seq', 44, true);


--
-- Data for Name: terms_and_conditions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY terms_and_conditions (tc_id, tc_title, tc_description, tc_title_arabic, tc_description_arabic, updated_at, status) FROM stdin;
2	Terms and Conditions	<p>test Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quisque ac lobortis sapien. Quisque sed bibendum felis. Proin libero mi, consectetur id molestie sed, facilisis congue dolor. Phasellus interdum lacus in lectus consequat, a hendrerit mauris interdum. Nam posuere erat ex. Cras viverra velit non varius pulvinar. Ut condimentum congue tristique. Pellentesque quis arcu libero. Ut arcu lorem, vestibulum in magna ut, euismod tempor lacus. Nunc hendrerit dolor non metus tempus, id elementum tellus efficitur.</p>\n\n<p>In euismod nisl ut sollicitudin commodo. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam in enim nec velit porttitor sagittis et et libero. Phasellus sollicitudin porta lacinia. Morbi auctor gravida rutrum. Vivamus odio ligula, aliquet et tellus quis, vehicula egestas nisl. Phasellus vel hendrerit ex. Donec in augue at nulla lobortis posuere. Integer tempus, elit non congue venenatis, leo felis dignissim urna, ut euismod sapien tortor vel felis. Nam efficitur eu orci a lacinia.</p>\n\n<p>Ã‚Â </p>\n\n<p>Ã‚Â </p>\n\n<p><br>\n\nÃ‚Â </p>	Terms and Conditions	<ol>\n\n <li>\n\n <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quisque ac lobortis sapien. Quisque sed bibendum felis. Proin libero mi, consectetur id molestie sed, facilisis congue dolor. Phasellus interdum lacus in lectus consequat, a hendrerit mauris interdum. Nam posuere erat ex. Cras viverra velit non varius pulvinar. Ut condimentum congue tristique. Pellentesque quis arcu libero. Ut arcu lorem, vestibulum in magna ut, euismod tempor lacus. Nunc hendrerit dolor non metus tempus, id elementum tellus efficitur.</p>\n\n <p>In euismod nisl ut sollicitudin commodo. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam in enim nec velit porttitor sagittis et et libero. Phasellus sollicitudin porta lacinia. Morbi auctor gravida rutrum. Vivamus odio ligula, aliquet et tellus quis, vehicula egestas nisl. Phasellus vel hendrerit ex. Donec in augue at nulla lobortis posuere. Integer tempus, elit non congue venenatis, leo felis dignissim urna, ut euismod sapien tortor vel felis. Nam efficitur eu orci a lacinia.</p>\n\n </li>\n\n</ol>	2020-03-28 09:26:34	1
\.


--
-- Name: terms_and_conditions_tc_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('terms_and_conditions_tc_id_seq', 2, true);


--
-- Data for Name: testimonial; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY testimonial (testimonial_id, first_name, last_name, user_type, testimonial_status, testimonial, testimonial_arabic, profile_image, testimonial_created_by, testimonial_created_time, testimonial_updated_by, testimonial_updated_time) FROM stdin;
\.


--
-- Name: testimonial_testimonial_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('testimonial_testimonial_id_seq', 4, true);


--
-- Name: tracking_driver_autoid; Type: SEQUENCE SET; Schema: public; Owner: jarsite
--

SELECT pg_catalog.setval('tracking_driver_autoid', 125, true);


--
-- Data for Name: tracking_order_driver; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY tracking_order_driver (id, order_id, remark, driver_id, entry_date, status) FROM stdin;
\.


--
-- Data for Name: transmission_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY transmission_type (transmission_id, transmission_name, transmission_language_code, transmission_status, transmission_created_date, transmission_icon) FROM stdin;
1	Manual	1	1	2020-09-02 08:33:24	477982.png
1	Manual	2	1	2020-09-02 08:33:24	477982.png
2	Automatic	1	1	2020-09-02 08:35:04	083312.png
2	Automatic	2	1	2020-09-02 08:35:04	083312.png
\.


--
-- Data for Name: user_docs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY user_docs (doc_id, user_id, image_path, created_at) FROM stdin;
3	322	9e6b8bc8bef71b6c41246f063517cddf.jpg	2020-07-08 16:42:03
5	322	1c407f0e23f9c0f07cfcf0e037a6ba19.jpg	2020-07-08 16:47:08
6	322	2a4226f1109964f72a9fbecb16520c6a.jpg	2020-07-08 16:50:44
7	322	4c4a303f2756c0e9423df6058e413770.jpg	2020-07-08 17:01:22
8	318	05c55739a58ab59ab8f952197ef1a7ee.pdf	2020-07-14 00:57:53
9	332	2024f80dd46ed3ee561d1080e2df1903.jpg	2020-07-15 14:22:08
10	332	226a86d612457168813170ec9166c278.jpg	2020-07-15 14:42:36
11	309	4f9853c352ffea2e738c2ea0582e5153.jpg	2020-07-15 19:52:50
12	309	1f457c512f15a2f2004a169f9719586b.jpg	2020-07-15 19:53:10
13	332	f8973dbfaa60cefc7772bf8d2bdb2e54.jpg	2020-07-15 19:58:15
14	332	c05e665487cfbdd3c83848b163e64bce.jpg	2020-07-15 20:00:20
15	332	d2f177120eed0b0de86e0748e97ca917.jpg	2020-07-15 20:42:47
16	318	5001d8a045bc83276033c86528f8332c.jpg	2020-07-15 20:48:03
17	332	46483414fe3f392aaff47e85c2cf22e8.png	2020-07-15 21:01:41
18	332	6a5f77d074d18830ae0d3b57c9000cb0.jpg	2020-07-15 21:07:02
19	332	39125866b58828100deb020016278ca2.jpg	2020-07-15 21:07:45
20	332	aa98da6999cbae7f87ce6f6d36cbbf19.jpg	2020-07-15 21:33:11
21	328	e433e8deec87e3b8e5f2d1476d1d405b.jpg	2020-07-15 21:40:59
22	340	1aa6b38ae2720bd8fc6aa4b445bbdc0d.jpg	2020-07-15 21:43:42
23	364	85d1aaf15ae13c5967d85a7172fa5a7f.jpg	2020-07-15 22:31:03
24	333	75f6f3608ebab2e52e77192d56a11bfc.png	2020-07-23 06:22:14
25	332	b43e4a2b550c3ebba66a5e2fd9c0451b.png	2020-07-23 06:29:48
26	335	c6f14fc755c5d3b348806896aaabbeff.png	2020-07-23 09:22:59
27	356	5854ec9c9f98f936d2b80c760fdd664e.jpeg	2020-07-23 10:31:40
28	332	f6d96438a3b441be2799e9999e947ca5.jpg	2020-07-23 11:03:00
29	335	5eda80e32e2253c10b26ec11c329f7d4.jpg	2020-07-23 11:09:13
30	365	6051db9b5aba8151035d1735cf198040.png	2020-07-23 11:10:03
31	365	5f86400ff962713a937e99b8fdcab378.jpg	2020-07-23 13:06:05
32	374	320afdcfef3fda037de60364b706134a.png	2020-07-23 14:22:20
33	332	6328c456f6f1380fc071e2c9d98bf829.png	2020-07-23 17:23:13
3	322	9e6b8bc8bef71b6c41246f063517cddf.jpg	2020-07-08 16:42:03
5	322	1c407f0e23f9c0f07cfcf0e037a6ba19.jpg	2020-07-08 16:47:08
6	322	2a4226f1109964f72a9fbecb16520c6a.jpg	2020-07-08 16:50:44
7	322	4c4a303f2756c0e9423df6058e413770.jpg	2020-07-08 17:01:22
8	318	05c55739a58ab59ab8f952197ef1a7ee.pdf	2020-07-14 00:57:53
9	332	2024f80dd46ed3ee561d1080e2df1903.jpg	2020-07-15 14:22:08
10	332	226a86d612457168813170ec9166c278.jpg	2020-07-15 14:42:36
11	309	4f9853c352ffea2e738c2ea0582e5153.jpg	2020-07-15 19:52:50
12	309	1f457c512f15a2f2004a169f9719586b.jpg	2020-07-15 19:53:10
13	332	f8973dbfaa60cefc7772bf8d2bdb2e54.jpg	2020-07-15 19:58:15
14	332	c05e665487cfbdd3c83848b163e64bce.jpg	2020-07-15 20:00:20
15	332	d2f177120eed0b0de86e0748e97ca917.jpg	2020-07-15 20:42:47
16	318	5001d8a045bc83276033c86528f8332c.jpg	2020-07-15 20:48:03
17	332	46483414fe3f392aaff47e85c2cf22e8.png	2020-07-15 21:01:41
18	332	6a5f77d074d18830ae0d3b57c9000cb0.jpg	2020-07-15 21:07:02
19	332	39125866b58828100deb020016278ca2.jpg	2020-07-15 21:07:45
20	332	aa98da6999cbae7f87ce6f6d36cbbf19.jpg	2020-07-15 21:33:11
21	328	e433e8deec87e3b8e5f2d1476d1d405b.jpg	2020-07-15 21:40:59
22	340	1aa6b38ae2720bd8fc6aa4b445bbdc0d.jpg	2020-07-15 21:43:42
23	364	85d1aaf15ae13c5967d85a7172fa5a7f.jpg	2020-07-15 22:31:03
24	333	75f6f3608ebab2e52e77192d56a11bfc.png	2020-07-23 06:22:14
25	332	b43e4a2b550c3ebba66a5e2fd9c0451b.png	2020-07-23 06:29:48
26	335	c6f14fc755c5d3b348806896aaabbeff.png	2020-07-23 09:22:59
27	356	5854ec9c9f98f936d2b80c760fdd664e.jpeg	2020-07-23 10:31:40
28	332	f6d96438a3b441be2799e9999e947ca5.jpg	2020-07-23 11:03:00
29	335	5eda80e32e2253c10b26ec11c329f7d4.jpg	2020-07-23 11:09:13
30	365	6051db9b5aba8151035d1735cf198040.png	2020-07-23 11:10:03
31	365	5f86400ff962713a937e99b8fdcab378.jpg	2020-07-23 13:06:05
32	374	320afdcfef3fda037de60364b706134a.png	2020-07-23 14:22:20
33	332	6328c456f6f1380fc071e2c9d98bf829.png	2020-07-23 17:23:13
\.


--
-- Name: user_docs_doc_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('user_docs_doc_id_seq', 33, true);


--
-- Data for Name: user_otp; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY user_otp (id, otp_user_id, otp, otp_time) FROM stdin;
\.


--
-- Name: user_otp_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('user_otp_id_seq', 1, false);


--
-- Data for Name: user_packages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY user_packages (user_package_id, user_id, package_id, from_date, to_date, user_package_status, created_date) FROM stdin;
6	446	7	2021-01-21	2021-01-24	0	2021-01-21 14:58:09
7	446	7	2021-01-25	2021-03-26	1	2021-01-25 11:23:46
8	445	7	2021-01-26	2021-03-27	1	2021-01-26 05:26:34
9	447	6	2021-01-26	2021-05-26	1	2021-01-26 07:58:23
10	448	6	2021-01-26	2021-05-26	1	2021-01-26 11:17:47
13	452	6	2021-01-27	2021-05-27	1	2021-01-27 06:06:41
15	454	6	2021-02-01	2021-06-01	1	2021-02-01 08:25:24
14	453	6	2021-01-31	2021-05-31	0	2021-01-31 08:48:25
16	453	8	2021-02-01	2021-03-03	1	2021-02-01 09:25:17
17	455	6	2021-02-03	2021-03-05	1	2021-02-03 04:41:30
18	456	6	2021-02-03	2021-03-05	1	2021-02-03 04:58:10
19	458	6	2021-02-03	2021-03-05	1	2021-02-03 14:04:38
20	459	6	2021-02-04	2021-03-06	1	2021-02-04 07:32:44
21	460	6	2021-02-04	2021-03-06	0	2021-02-04 07:43:02
22	460	7	2021-02-04	2021-04-05	1	2021-02-04 08:01:22
23	461	6	2021-02-04	2021-03-06	0	2021-02-04 09:53:22
24	461	8	2021-02-04	2021-03-06	0	2021-02-04 10:27:49
25	461	7	2021-02-04	2021-04-05	1	2021-02-04 10:28:00
26	462	6	2021-02-04	2021-03-06	1	2021-02-04 13:38:03
27	463	6	2021-02-04	2021-03-06	1	2021-02-04 13:40:46
28	464	6	2021-02-04	2021-03-06	1	2021-02-04 14:57:26
29	464	6	2021-03-07	2021-04-05	2	2021-02-04 15:00:17
30	465	6	2021-02-06	2021-03-08	0	2021-02-06 09:35:52
31	465	6	2021-03-09	2021-04-07	0	2021-02-06 09:38:42
32	465	8	2021-02-06	2021-03-08	0	2021-02-06 09:40:12
33	465	8	2021-02-06	2021-03-08	1	2021-02-06 09:40:35
34	466	6	2021-02-09	2021-03-11	0	2021-02-09 06:13:05
35	466	7	2021-02-09	2021-04-10	0	2021-02-09 06:14:24
36	466	8	2021-02-09	2021-03-11	1	2021-02-09 06:17:56
37	467	6	2021-02-09	2021-03-11	0	2021-02-09 06:19:55
38	467	9	2021-02-09	2021-03-11	0	2021-02-09 06:20:42
39	467	10	2021-02-09	2021-03-11	1	2021-02-09 06:21:32
40	468	6	2021-02-09	2021-03-11	0	2021-02-09 06:23:27
41	468	11	2021-02-09	2021-03-11	0	2021-02-09 06:24:12
42	468	12	2021-02-09	2021-03-11	1	2021-02-09 06:24:22
43	469	6	2021-02-18	2021-03-20	1	2021-02-18 09:30:31
44	470	6	2021-04-23	2021-05-23	1	2021-04-23 04:01:54
\.


--
-- Name: user_packages_user_package_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('user_packages_user_package_id_seq', 44, true);


--
-- Data for Name: user_rating_for_seller; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY user_rating_for_seller (id, user_id, seller_id, user_rating, feedback, date, title) FROM stdin;
\.


--
-- Name: user_rating_for_seller_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('user_rating_for_seller_id_seq', 22, true);


--
-- Data for Name: user_ratings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY user_ratings (id, user_id, product_id, product_attribute_id, user_rating, feedback, date, title) FROM stdin;
\.


--
-- Name: user_ratings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('user_ratings_id_seq', 28, true);


--
-- Data for Name: user_shiping_details; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY user_shiping_details (user_shiping_details_phone, user_shiping_details_loc, user_shiping_details_street, user_shiping_details_building, user_shiping_details_landmark, user_shiping_details_status, user_shiping_details_floorno, user_shiping_details_flatno, user_shiping_details_note, user_shiping_details_city, user_shiping_details_area, user_shiping_details_user_id, user_shiping_details_id, user_shiping_details_loc_type, user_shiping_details_latitude, user_shiping_details_longitude, user_shiping_country_id, first_name, last_name, user_shiping_zipcode, default_address_status, user_shipping_email, remind_address, user_shiping_details_dial_code) FROM stdin;
435345	14 Al Mutanabi St - Umm Al Quawain	14 Al Mutanabi St	building name		1		854k	\N	10	\N	402	964	1	25.542632065832766	55.551037238065874	2	Billing	Address2		0	\N	0	971
\.


--
-- Name: user_shiping_details_user_shiping_details_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('user_shiping_details_user_shiping_details_id_seq', 964, true);


--
-- Data for Name: user_table; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY user_table (user_id, user_first_name, user_last_name, user_country_id, user_email_id, user_password, user_gender, user_status, user_device_token, user_device_type, user_created_by, user_created_date, user_deleted, user_type, image, facebook_link, twitter_link, instagram_link, snapchat_link, telegram_link, login_type, background_image, fcm_token, fcm_followers_group, about_me, social_key, user_custom_id, specialization, acces_token, user_last_login, user_access_token, dial_code, phone_number, referal_code, firebase_user_key, user_phone_otp, phone_verified, temp_dial_code, temp_phone_number, user_points, used_points, registration_type, company_name, trn_no, invitation_code, user_city_id, user_location, user_latitude, user_longitude, trade_license_no, youtube_link, website_link, terms_and_conditions, slug, is_suspended) FROM stdin;
400	sfda	sdfsf	4	admin@admin.com	$2y$12$4OY9oob0FqkQiUbbVztB.e8hLQo3R42stnokZZcPYBJ/D9xiVGgTm	1	0	\N	\N	A	2020-09-08 04:52:44	0	O	113399.jpg	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	DtArB	\N	\N	\N	\N	971	343636	\N	\N	\N	1	\N	\N	0	0	U	sfda sdfsf	\N	\N	20	Sheikh Zayed Rd - Dubai - United Arab Emirates	25.204819	55.270931		\N	\N	0	\N	0
413	Tojo	PAUL	4	tojo1@yopmail.com	$2y$12$3N0/vCFrfqb4mdm2CW/Mk.acyRnyQPi2QiU19r0spTMoFDvN7lWOC	1	1	sdfsdfsdf	ios	 	2020-12-16 08:43:48	0	V	\N	https://www.facebook.com/2	https://www.twitter.com/2	https://www.instagram.com/2	\N	\N	N	\N	\N	\N	\N	\N	qacDA	\N	\N	2020-12-16 08:43:49	d18fd5fe48d4556b6307ecc7e9e2dc5f	971	8907777026	\N	-MOei369kgZmj0PyZqoV		1	971	8907777026	0	0	U	CO MO	\N	\N	18	Angamaly	5.202	3.254	\N	https://www.youtube.com/2		0	\N	0
403	lakshmi	laksh	4	laskhmi.a2solution@gmail.com	$2y$12$QK9SB.vVpfME7VobYgmkv.7u2o4KxtlyaBkA5JtHNGl.lsZbg6qsa	1	1	test_token	ios	A	2020-12-04 12:49:07	0	V	641d03a30fe4332ab742a1837a589db6.jpg	https://www.facebook.com/2	https://www.twitter.com/2	https://www.instagram.com/2	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	2020-12-23 13:32:20	40fc2ea2e269fd054635b5c932db6586	971	9632587410	\N	-MNhq6cSTEkkspjJ9X2P	6747	1			0	0	U	CO MO	\N	\N	18	Angamaly	5.202	3.254	\N	https://www.youtube.com/2		0	\N	0
401	Calvin	C Billiot	4	calvin@gmail.com	$2y$12$yYYLsF..VSKc752I2pGTxuI8ShGijLAqQB8g04LSq5mAZKx8GGIS.	1	0	\N	\N	A	2020-12-01 03:43:32	0	V	\N	www.facebook.com	www.twitter.com	www.instagram.com	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	\N	\N	\N	\N	\N	www.youtube.com		0	\N	0
406	Kevin	Peterson	4	kevin@gmail.com	$2y$12$yZ3rkqsb3RDH8l2qvusO5uGknXkM0D8CDrxDRgiNBo9Del.yt4xsO	1	1	\N	\N	A	2020-12-05 14:55:03	0	V	\N				\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	971	9659851447	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	\N	\N	\N	\N	\N			0	\N	0
405	Sanjay	J	4	bnqautomotors@gmail.com	$2y$12$S1O7MvU0Wr7CseHASTjSYuDNH.LWUmTD1oSfArqksnZ7OJogJVUPC	1	1	\N	\N	A	2020-12-05 07:00:59	0	V	\N	https://www.facebook.com	https://www.twitter.com	https://www.youtube.com	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	\N	\N	\N	\N	\N	https://www.youtube.com	https://www.google.co.in	0	\N	0
423	Aswin	ks	4	aswin.a2solution@gmail.com	$2y$12$50vKyNXbRIAjK/6G9Qu4yOWRI2frGCOKyTj5nynluR5thoAignk5u	1	1		Android	 	2020-12-23 14:15:13	\N	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	oq14I	\N	\N	2021-01-07 04:37:43	b5e865127610fc94091d883bb34f82d8	971	8089584945	\N	-MPEx2BtxNWU4U_ERGjV	5680	1	971	8089584945	0	0	U	\N	\N	\N	21	\N	\N	\N	\N	\N	\N	0	\N	0
417	Dheeraj	Dheru	4	dheeraj.a2solutions@gmail.com	857b836413b208caf2271fd9576701bd	1	1	asdf	ios	\N	2020-12-17 06:43:00.27069	\N	U	d1bfef21e13c75de15284c088911742a.png	https://www.facebook.com/2	https://www.twitter.com/2	https://www.instagram.com/2	\N	\N	S	\N	\N	\N	sooraj	\N	QYi7K	\N	\N	2021-01-01 07:56:55	7cbd9a34d4ac57452fd1e144b6ac74ed	971	234248958	\N	-MOjR0SCChUSVjNu-wwT	5658	1			0	0	U	CO MO	\N	\N	18	Angamaly	5.202	3.254	\N	https://www.youtube.com/2		0	\N	0
415	ddd	dddd	4	m@m.com	$2y$12$l4pbKipEDpBZ1rxK4vfMhOjc9/UsNhru8vXg2E5cyvUHTxBqlvuHm	1	1	test_token	ios	 	2020-12-16 16:54:44	\N	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	VrHna	\N	\N	2020-12-16 16:54:45	35153fcd9f3e44fee2f4a93905fc925c	971	7896462130	\N	-MOgTQ_8M0K301iAKqYM		1	971	7896462130	0	0	U	\N	\N	\N	4	\N	\N	\N	\N	\N	\N	0	\N	0
416	Edvg	ddd	4	z@z.com	$2y$12$mlH9/cAEN4Mfb7T4BAeE2eV3VVbgqUvKjCRtBHUyZJvg6xI1kRs5G	1	1	test_token	ios	 	2020-12-16 17:08:55	\N	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	Qvzbl	\N	\N	2020-12-16 17:08:56	677ea31df82a4cea4f9a3ada1b16646b	971	78954260	\N	-MOgWfR_y9Br60X1h2--		1	971	78954260	0	0	U	\N	\N	\N	4	\N	\N	\N	\N	\N	\N	0	\N	0
419	Giga Peter	gah	4	gigaanil@gmail.com	45a8771a50c5f9f45c5ce00a870a0aff	1	1		ios	\N	2020-12-23 07:27:43.080942	\N	U	\N		\N		\N	\N	S	\N	\N	\N	Chugh.  H	\N	FSTh7	\N	\N	2021-01-01 07:48:52	808abb4b83615bf53425bb6bd5aace98	971	545556660	\N	-MPDUmwgDQR28rtqlYIw	2748	1	971	545556660	0	0	U	gdealer	\N	\N	19	angg	5.202	3.254	\N		\N	0	\N	0
426	anu	vinay	4	ananthiexports@gmail.com	$2y$12$gmGTs/D4QArzecvROD/n2OgrkKIZk0g5B/0yhDeGubzeZBaEee9ke	1	1	sdfsdfsdf	ios	 	2020-12-28 15:33:05	\N	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	wH7iu	\N	\N	2020-12-28 15:33:06	69d467c746ba787351240abe647a06ff	971	9658321047	\N	-MPdyoTia6NpnqAazCOg		1	971	9658321047	0	0	U	\N	\N	\N	18	\N	\N	\N	\N	\N	\N	0	\N	0
430	Test	User	4	test@yopmail.com	$2y$12$0WU17HqLd0UntNiub857a.dYNqKBXmIP9A43864RtvWg5FviLjh5m	1	1	ezJo1049RkMZtmDheGhtFs:APA91bF-x5TsBWOSLPsSGKjZYTemqFKQbX0o0erWhZgTUYJHzzqoEzTQiVQLtWNJwVg7Dnz0TAms-k2M2xr7fTcoj9em4_lhPnwSOEkLMlLS8UhdHMU1Rn77J5-qJHNTlJBsgHflSiUi	ios	 	2020-12-31 07:40:51	\N	V	50f62acc48f02ce383800961069de9d2.jpg		\N		\N	\N	N	\N	\N	\N	\N	\N	u372o	\N	\N	2020-12-31 08:11:42	4ac02e29c6725e422543b4c606d6c4ba	971	8089332181	\N	-MPrjVKNBx3v0YVH1ulS		1	971	8089332181	0	0	U	Car	\N	\N	21	angg	5.202	3.254	\N		\N	0	\N	0
424	unniraja p		\N	unniraja.a2solution@gmail.com	be0c3ecdfa89f3cca1dc30dcd50f5394	1	1			\N	2020-12-24 14:15:04.24531	\N	U	\N	\N	\N	\N	\N	\N	S	\N	\N	\N	\N	\N	toIvK	\N	\N	2020-12-24 14:15:08		\N	\N	\N	-MPK5brFcRdnCG7_KmXU	\N	0	\N	\N	0	0	U	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	0
427	Nirvedh	Sarath	4	nirvedh@gmail.com	$2y$12$owI8ez2Jfd8Dr7YraH.JveFY5458Ij5AWQ8/DsinrWVS51M2/g9ou	1	1	test_token	ios	 	2020-12-29 12:13:08	\N	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	eCyKv	\N	\N	2020-12-29 12:13:10	9d3e2319f42e825cabc12227e774517e	971	98562302	\N	-MPiPdTylKZUigA2a4IY		1	971	98562302	0	0	U	\N	\N	\N	4	\N	\N	\N	\N	\N	\N	0	\N	0
420	anu	vinay	4	asdasdasdasd@gmail.com	$2y$12$ymSmMmiFziF8AddGBZbrQug7JgNF80Up1aH9GO.mRZEHhShqp2O3y	1	1	sdfsdfsdf		 	2020-12-23 08:39:40	\N	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	cByW3	\N	\N	2021-01-26 11:36:39	2cb25c505a0ca8c1fb74af33be52e9f3	971	9635824710	\N	-MPDkExI5xqVM-d_ckf-		1	971	9635824710	0	0	U	\N	\N	\N	18	\N	\N	\N	\N	\N	\N	0	\N	0
412	Anil	Navis	4	anilnavis1971@gmail.com	$2y$12$Tga6sihz7dRIwfgh894SJOVwByUM62II76V1D5HQoxXB1tOsTcdO2	1	1		ios	 	2020-12-15 17:31:25	0	V	a430df4b853768fba705ebd02d34d1f5.jpg		\N		\N	\N	S	\N	\N	\N	\N	\N	OAqgu	\N	\N	2020-12-30 13:05:52	2231e21c444640d768caf62a40e511e9	971	854546465	\N	-MOo1mZ1giCtvyCfuvde	7212	1	971	854546465	0	0	U	hdjjdjdj	\N	\N	18	angg	5.202	3.254	\N		\N	0	\N	0
429	Lilliam Brewster		\N	lilliambrewster.99636@gmail.com	7f3650ea3d253dda13a97cf9370682f2	1	1	test	ANDROID	\N	2020-12-30 13:40:34.013633	\N	U	\N	\N	\N	\N	\N	\N	S	\N	\N	\N	\N	\N	5JM2E	\N	\N	2020-12-30 13:40:38	b0867b4f1a4c5904313db6c678a4f24e	\N	\N	\N	-MPnsFpKXZpB80xtshYr	\N	0	\N	\N	0	0	U	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	0
431	Dheeraj Varier		4	dheeraj.varier@gmail.com	6f1b1b9c0abc7d2fd7d8741d41d1574e	1	1	fQL5B-N8PUnGnw6GHBdT5P:APA91bH-q5s5cdmD2SvrmDxGOTAphDAfACpWK8c8JJRQmow69WAx92Rll2rnyCWy4zV8PlpTSvIoswZIt0oCUoInQLJSjTi4OEWrXNCeVxF8pdpvzA2qtFS0CJZM6Mae1oFzyKzp4xBH	ios	\N	2020-12-31 07:45:36.77397	\N	U	\N	\N	\N	\N	\N	\N	S	\N	\N	\N	\N	\N	Z5XSu	\N	\N	2021-01-01 04:32:57	eb2c8aa464bc396ab7e97e6b26026023	971	506090800	\N	-MPrkbGCwyPfU-xbm1C1	6438	1	971	506090800	0	0	U	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	0
402	Tojo	PAUL	4	sooraj.a2solution@gmail.com	$2y$12$KAt7a71q8fwnhS8vMmhXTetwr2rJtFqwAeEkWxYR8UTTmeJoIviO.	1	1	crWj3usMU:APA91bHJ6RtLy9FFLLcax4QFSgE0ALpzB3aHRzTkg1_Yux7DEBJKRdIgzoif_DFbkXJriYT4NxsxgzbGPkS8p3S2fHbW0LFAB_3hjpJeWSUFN75VQj7Cy2iOnh29SMfgYD07Iluqw1g3FLX		A	2020-12-04 03:56:26	0	V	cccfaccfc5b9abd9d0d5252231e1d567.jpg	https://www.facebook.com/2	https://www.twitter.com/2	https://www.instagram.com/2	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	2021-06-28 16:10:09	ffd6935a10562fbe9b6184e77d02557f	97	9856874560	\N	-MNftZ0r1y-yiHwSj99J	5201	1	971	9856874560	0	0	U	CO MO	\N	\N	18	Angamaly	5.202	3.254	\N	https://www.youtube.com/2		0	\N	0
428	Dheeraj	M	4	dmv@yopmail.com	$2y$12$7CssetJZLvJS10p3ODuJm.JHimR9f24zAs5UwF7Sutp9sACuLdqqC	1	1	cW4fQB8bEkZ5p86TwrpjAP:APA91bEr2Rdf0VP-gu7O1_HW3LfecPJo5btj8GvfB4CI6DdASfigEqlw74YQM036U-lNJ12vkQ-okBh3Q79YapmLaqcTmc8o1j9uIHpxZltWTJ3vmwwMkLUYyMq1IwbBltyFJbroZV4C	ios	 	2020-12-29 14:01:26	\N	V	b8b874eea54136ec2f58d4b36b8d6592.jpg	https://www.facebook.com	\N	https://www.instagram.com	\N	\N	N	\N	\N	\N	iam cool	\N	JtmYj	\N	\N	2021-01-01 05:22:44	76bea7ebb8cc221a12682f473913117b	971	8089332182	\N	-MPinQpG4dL0psVcWzc4	1998	1	971	8089332182	0	0	U	CO Car	\N	\N	20	angg	5.202	3.254	\N	https://www.youtube.com	\N	0	\N	0
435	Muraleedharan K		4	muraleedharankvarier@gmail.com	ef276fe285cf8fcbef0b2c0f64837286	1	1		ios	\N	2020-12-31 15:14:02.103917	\N	U	\N	\N	\N	\N	\N	\N	S	\N	\N	\N	\N	\N	yHCYl	\N	\N	2020-12-31 15:14:06	62e1841d533739c8da388ece3302dcae	971	142685369	\N	-MPtMEpYILcrISvG3PUh	9076	1	971	142685369	0	0	U	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	0
440	qwerty	q	4	qwerty@yopmail.com	$2y$12$XzBz/Ev9jnPcvvGOAwi2PO4mBmXO1btTfPCREtIS.8I0wogCLPzG6	1	1	crWj3usMU:APA91bHJ6RtLy9FFLLcax4QFSgE0ALpzB3aHRzTkg1_Yux7DEBJKRdIgzoif_DFbkXJriYT4NxsxgzbGPkS8p3S2fHbW0LFAB_3hjpJeWSUFN75VQj7Cy2iOnh29SMfgYD07Iluqw1g3FLX	andriod	 	2021-01-01 13:58:41	\N	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	ebiKY	\N	\N	2021-01-02 05:19:04	833fdb25b7b188d2e2289a321423404e	971	89077755858	\N	-MPyEZc9SoJCalQbKk1l		1	971	89077755858	0	0	U	\N	\N	\N	18	\N	\N	\N	\N	\N	\N	0	\N	0
436	Dheerja		\N	dheeraj@yopmail.com	bcee85db144fe2fcd16658b382611aec	1	1	asdf	ios	\N	2021-01-01 08:10:56.540905	\N	U	\N	\N	\N	\N	\N	\N	S	\N	\N	\N	\N	\N	ISBgY	\N	\N	2021-01-01 08:12:25	945669e4a81a2abd21e1b0285b1abfe2	\N	\N	\N	-MPwzzwMFvfWCLHhLW5n	\N	0	\N	\N	0	0	U	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	0
439	Test	Test	4	test@test.com	$2y$12$4lF2XnONXPDDYf/XxA8OCumbUiWaMA0tD8sOX.MZ7juz/5QmdoPKS	1	1	crWj3usMU:APA91bHJ6RtLy9FFLLcax4QFSgE0ALpzB3aHRzTkg1_Yux7DEBJKRdIgzoif_DFbkXJriYT4NxsxgzbGPkS8p3S2fHbW0LFAB_3hjpJeWSUFN75VQj7Cy2iOnh29SMfgYD07Iluqw1g3FLX	andriod	 	2021-01-01 13:56:12	\N	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	Dy07G	\N	\N	2021-01-01 13:58:22	fed7e8766db5770ba6b8112a99c161e0	971	850569699	\N	-MPyE-VRvZ8bRJ2X944X		1	971	850569699	0	0	U	\N	\N	\N	4	\N	\N	\N	\N	\N	\N	0	\N	0
434	Dheerja	dd	4	dheeraj.atest@gmail.com	a1ba0e48ae77584ab0e1294f0f50c7df	1	1	asdf	ios	\N	2020-12-31 12:36:46.112368	\N	U	\N	\N	\N	\N	\N	\N	S	\N	\N	\N	\N	\N	cSziB	\N	\N	2020-12-31 12:49:02	ab06b8d8945f8edf4ffb96d6494e8446	971	756565656	\N	-MPsnF4TYFygL6E-cs8c	3424	1	971	756565656	0	0	U	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	0
437	AJESHKUMAR DIVAKARAN	K	4	milkmanuae@gmail.com	f1eed12e429694902cf32b980ef5850a	1	1	dfG1MLK8hUxpt7aqc0pKmO:APA91bG_I71DIdwqGcWw-2GEeP-UmbboapIa0dPXQ0S8nfVfE7FPcTTa4cImOAqYXautF_ttPnBS6NrsmZEfRM46RtDJTgyJDFH05-R7Fs8-Rxoy1AHVRxjyLHYAtsNp5k_ccboDIVNx	ios	\N	2021-01-01 08:15:23.546577	\N	U	\N		\N		\N	\N	S	\N	\N	\N	iam coooool	\N	R2T13	\N	\N	2021-01-01 11:36:39	fe146303a41a888e4d807a09646c489e	971	25252536	\N	-MPx005a7mpVF34pghsd	9385	1	971	25252536	0	0	U		\N	\N	21	angg	5.202	3.254	\N		\N	0	\N	0
438	hdhdj	hdhd	4	a@a.com	$2y$12$aol5KoSpqMSI5lyxSquLU.tkvlt5mfiz7Py6tV0VPKhumynxkHkIq	1	1	crWj3usMU:APA91bHJ6RtLy9FFLLcax4QFSgE0ALpzB3aHRzTkg1_Yux7DEBJKRdIgzoif_DFbkXJriYT4NxsxgzbGPkS8p3S2fHbW0LFAB_3hjpJeWSUFN75VQj7Cy2iOnh29SMfgYD07Iluqw1g3FLX	andriod	 	2021-01-01 13:53:34	\N	V	\N		\N		\N	\N	N	\N	\N	\N	Hdhd hdjjdjd	\N	kMDhQ	\N	\N	2021-01-02 03:42:09	8aa7d7e6151d557bf1a32f10d8ffcea5	971	5454545	\N	-MPyDOrKvH4PgD8LJsRB		1	971	5454545	0	0	U		\N	\N	18	angg	5.202	3.254	\N		\N	0	\N	0
441	Test	account	4	test@account.com	$2y$12$kYlF4xIyBTiTZaTt.XodAuc12DwzHinEs06/wxeZPiXvX4SLEbBhi	1	1	dN31ImDV6EfGlJizBrlXOz:APA91bHFYW9wESZLSQOuakC-CYOdYPtMGfSaez9wwr15Mzvs6qyhofaghnl9T80EEj40Fl2-V35HAJDltvLdl1jW3-oSzFk42CUBlh9tz-7aCfzFsGsxnQ8Ca9O5jAoTiUoONTpMFuoA	ios	 	2021-01-01 14:09:44	\N	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	vwWgN	\N	\N	2021-01-01 14:09:45	dfa601a2c36369519e662ceedb38b6ff	971	8089656565	\N	-MPyH5eorkEn8ET7Vp6h		1	971	8089656565	0	0	U	\N	\N	\N	21	\N	\N	\N	\N	\N	\N	0	\N	0
442	gags	bg	4	b@b.com	$2y$12$/./u8elByC9YQQsig2xiYelL5wJNBHyv4TB9dWHNnQTSyRPQsDK/q	1	1	fo-SBZ0CW0zajXIX4Dr-tb:APA91bEvBTN-3AI8Z4CyCJ1SScpS5rV5lIUWAdMzHcrLuH5iQCw-PlzKlAQ_-3PCvec_s5e-QUN_IaDOs9gi8QcfbfL42eV1uVvT2ok9aWk8Ni1TJhapf1Km1lByD1TXQhgGo4PWIR6f	ios	 	2021-01-01 15:29:57	\N	V	\N		\N		\N	\N	N	\N	\N	\N	Ghzhshz hs sto the app S dish’s and S S	\N	xnvth	\N	\N	2021-01-01 15:29:58	3f2d797b2254cdfcce19163d4043d5a3	971	545454	\N	-MPyZSjwIMnzZxSWZaQ6		1	971	545454	0	0	U		\N	\N	21	angg	5.202	3.254	\N		\N	0	\N	0
443	Unniraja	P	4	unniraja.a2solution123@gmail.com	$2y$12$4pKYJOzopRBLFpKmihuLsOkennDaid3N.cG.wKnKl3kAGz18D7Ecq	1	1	test	ANDROID	 	2021-01-05 13:30:07	\N	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	gFsy0	\N	\N	2021-01-05 13:30:08	b6c800f7a22bc645e88d6532c732ff37	971	9567230247	\N	-MQHjOG2BoskhIFexW5-		1	971	9567230247	0	0	U	\N	\N	\N	18	\N	\N	\N	\N	\N	\N	0	\N	0
414	Paru	paru	4	paru@gmail.com	$2y$12$ZrHKpVqfeJl0fu8EMvcps.nSK.BN2ijUoDH6LBjHaqdHBGD5LaFBi	1	1	fPdu5drbvknisiWVIZR7cx:APA91bG9vkan9jUSOPIMjf2WNNMCwovyw9JXwP7OvBHWYhZWEFeY5tk7vucdVRfji4x2lYLyLb8YB1NEegiWTibd_AU9tQ0c1FjHrJTYaTJ40f4c6kApoqTr5lOxRVKf1DRSHQ55IF55	ios	 	2020-12-16 13:56:28	\N	V	e246c48972ed5c1d3ef5b580a0501896.jpg	https://www.facebook.com/2	https://www.twitter.com/2	https://www.instagram.com/2	\N	\N	N	\N	\N	\N	\N	\N	vj7D3	\N	\N	2021-01-07 05:05:28	7899513618197b4b311a486e536282d7	966	7894561230	\N	-MOfpcAeC3S-BJ0ogDYK	7644	1	971	7894561230	0	0	U	CO MO	\N	\N	18	Angamaly	5.202	3.254	\N	https://www.youtube.com/2		0	\N	0
422	Lakshmi	Sarath	4	lakshmi.a2solution@gmail.com	$2y$12$G30ZiNGIW9xQTAi653Aff.7lVArsvRUv.wzwtZ8XW//1qJmUfMaeC	1	1		ios	 	2020-12-23 13:57:30	\N	V	8430a63fc8dc4c72758a0d5bfae5bb60.jpg	www.facebook.com	\N	www.instagram.com	\N	\N	N	\N	\N	\N	\N	\N	xsd5r	\N	\N	2021-02-03 11:12:37	4a7054c7c13655bb1cae0af32d308c62	971	9633440368	\N	-MPEszebu9w8jzV5UYrH	2196	1	971	9633440368	0	0	U	kjhhh	\N	\N	22	angg	5.202	3.254	\N	www.youtube.com	\N	0	\N	0
460	Nirupam	Singh	4	singhnirupam@gmail.com	$2y$12$D3esCICJ2hoYHWBPcoIH2eCVKii9uEpEFvbILckf8Zrv9x4ija6Yy	1	1	\N		 	2021-02-04 07:43:02	0	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	8g1W4	\N	\N	2021-02-04 11:54:27	\N	971	500000004	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	21	\N	\N	\N	\N	\N	\N	1	\N	0
449	Maruthi	Nexa	4	maruthinexa@gmail.com	$2y$12$esECVNDNKEbLaNRN.XGTzuVNHYN6ETKhaREkRTbZz29.SswqY5R0S	1	1	\N	\N	A	2021-01-26 12:17:49	0	V	\N				\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	971	9516234870	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	\N	\N	\N	\N	\N		https://www.google.com	0	\N	0
446	aswin	krishna	12	aswinkr.a2solution@gmail.com	$2y$12$dL9ZQYdN5o1qe27X9aO.meQ/dQ9QAyqDEqmqSKjoGsgFEIbZ8Ixay	1	1	\N		 	2021-01-20 08:21:50	0	V	\N				\N	\N	N	\N	\N	\N	\N	\N	GCJTg	\N	\N	2021-04-23 04:48:34	\N	973	9747675764	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	26	\N	\N	\N	\N			1	\N	0
445	Nirupam	Singh	4	info@nirupamsingh.com	$2y$12$d4HcGc/bSpEe/m37lRpVDeZJhsk8EsvO7XRykTSlHYHN1I6trY3HK	1	1	\N		 	2021-01-09 08:46:20	0	V	\N				\N	\N	N	\N	\N	\N	\N	\N	f43HJ	\N	\N	2021-03-15 04:57:24	\N	971	586161786	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	21	\N	\N	\N	\N			0	\N	0
456	vinayakamoorthi	v	4	ananthivinayss@gmail.com	$2y$12$qJI/HEx.QGlvWrclkZmXcuEbhoLcM2YIumsoaGI2bIvjB0VbZqKfm	1	1	\N		 	2021-02-03 04:58:10	0	D	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	1Viav	\N	\N	2021-06-22 09:46:54	\N	971	1111111111	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	21	\N	\N	\N	\N	\N	\N	1	\N	0
448	Nirupam	Showroom	4	n.showroom@test.com	$2y$12$BngXq2nyWYeqdQBceWIhqO6CA56IAZ/v3ZjB7eHJ3PKecdGcZexNq	1	1	\N		 	2021-01-26 11:17:46	0	S	603238.jpg				\N	\N	N	\N	\N	\N	\N	\N	86KVy	\N	\N	2021-07-04 11:54:17	\N	971	500000002	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	21	\N	\N	\N	\N			1	nirupam	0
462	Nirupam	Singh	4	nirupam_sgh@yahoo.com	$2y$12$VMHgMnlsICrEGPNS3TMhauAgZ8Tgj9USRmuKRcZJQiwBPQLhrIsLG	1	0	\N	\N	 	2021-02-04 13:38:03	0	V	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ghisI	\N	\N	\N	\N	971	0500000004	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	21	\N	\N	\N	\N	\N	\N	1	\N	0
454	NIRUPAMS	SHOWROOM	4	nirupams@gmail.com	$2y$12$.XcnMDmcq5AkF/88JIc48e5PuI7xw1pZgDkjbsG2GyLYWesLqHBy6	1	1	\N		 	2021-02-01 08:25:24	0	S	376709.png	nirupams-showroom	nirupams-showroom	nirupams-showroom	\N	\N	N	\N	\N	\N	\N	\N	AfjHK	\N	\N	2021-02-06 08:12:22	\N	971	5898965405	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	21	\N	\N	\N	\N	nirupams-showroom	nirupams-showroom	1	nirupams-showroom	0
459	Test	User	4	abc@test.com	$2y$12$Kk5X1KwWfxVDlXcIYoFxYeFqx0MOYAykxObGNXWD95tCK4J2WdSqW	1	0	\N	\N	 	2021-02-04 07:32:44	0	V	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	UwGH8	\N	\N	\N	\N	971	500000003	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	21	\N	\N	\N	\N	\N	\N	1	\N	0
432	Riana	anilhzhz	4	riananil2021@gmail.com	$2y$12$PTpKDw4xZ3abtJERoBxpuuRs0.7Rq8iD7KiDskc/5sAOHCV8nJZGm	1	1	de0swi1kO057q_YW_tU1dn:APA91bEy89G-eL7B0vZWSQ91RIdIvhuLaambkDDwNRAJeooGt5x9ytKsmDmwOugznH1h9GsRQSDsu4YyoifXm4yfmE4T5oODb_4x8tvOJmWp_7ZFw-3hAc_HVDdMeb9WHw0gATeMj07f	ios	 	2020-12-31 10:14:09	\N	V	ec34e592a673f43fd864932fa6dff49d.jpg	w	\N	bzb	\N	\N	N	\N	\N	\N	Gah wI to we ware to wthe weww win in wyetywywywy the post in wue Wyeth wuuwueuwuuehuuhh. Hdhdjsjwiqhwosbdbdbd	\N	I5TiP	\N	\N	2021-01-01 10:33:54	8db7980308dcada5331f2b0112c8628e	971	945464634	\N	-MPsH_zLub8wfK_noq0u		1	971	945464634	0	0	U	Riana Garage	\N	\N	20	angg	5.202	3.254	\N	bzbz	\N	0	\N	0
453	Ahmed	Ali	4	aaabbasi1@gmail.com	$2y$12$o7sKaJLdSQIuEIe8zZyaeeqxox2M/4FHTELCqndrOZV1b2tIZJbDG	1	1	\N		 	2021-01-31 08:48:25	0	V	\N				\N	\N	N	\N	\N	\N	\N	\N	yMUQA	\N	\N	2021-02-01 11:31:46	\N	971	0502076024	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	21	\N	\N	\N	\N			1	\N	0
457	Parvathi G		\N	parvathigvaikom@gmail.com	3ff5f5e51d9abed60e9c5ef13b5ac126	1	1	test_token	ios	\N	2021-02-03 10:57:20.992741	\N	U	\N	\N	\N	\N	\N	\N	S	\N	\N	\N	\N	\N	QM9oC	\N	\N	2021-02-03 11:26:13	7766c9f0063ccfc0385b20397d539cd8	\N	\N	\N	-MSbXYItmklkWgcBn3Hn	9728	0	971	8596525413	0	0	U	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	0
404	vinayakamoorthi	v	4	ananthivinays@gmail.com	$2y$12$BS0l5wQcsga6xQ.Vo2Dviea08ehGfFe/6/0P7uhBPNtWGJUFVfDEq	1	1	crWj3usMU:APA91bHJ6RtLy9FFLLcax4QFSgE0ALpzB3aHRzTkg1_Yux7DEBJKRdIgzoif_DFbkXJriYT4NxsxgzbGPkS8p3S2fHbW0LFAB_3hjpJeWSUFN75VQj7Cy2iOnh29SMfgYD07Iluqw1g3FLX		A	2020-12-04 12:58:36	0	V	\N	www.facebook.com	www.twitter.com	www.instagram.com	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	2021-02-04 14:45:39	9e21561ed65a5d61e29d0327c02be924	1	9659851447	\N	-MPDpyvrPzHQkWGfMX_g	\N	1	\N	\N	0	0	U	\N	\N	\N	\N	\N	\N	\N	\N	www.youtube.com	www.google.com	0	\N	0
458	vinayakamoorthi	v	4	ananthivinayakam@gmail.com	$2y$12$oqvs.5o0759V7o0/oKbqteJIq.3c41rH0AJjhMvwkuw7nrrQhK/gO	1	1	\N		 	2021-02-03 14:04:38	0	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	cMlg1	\N	\N	2021-02-04 09:19:41	\N	973	9999999999	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	21	\N	\N	\N	\N	\N	\N	1	\N	0
463	Nirupam	Singh	4	suzana_trish@yahoo.com	$2y$12$CDvi0gLxCB2IgP.CH0FCkum0JpgBDgA7g38ro4ItoQDAhgzi6lZx.	1	1	\N	\N	 	2021-02-04 13:40:46	0	V	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	dr1G8	\N	\N	\N	\N	971	5000000005	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	21	\N	\N	\N	\N	\N	\N	1	\N	0
461	vinay	anu	12	ananthivinaya@gmail.com	$2y$12$CStrufsPR6XNvLyC9FHRYOcwnkYAzGLHW5d.VBfvwH4mPEeVHW6.i	1	1	\N		 	2021-02-04 09:53:22	0	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	yBqOl	\N	\N	2021-02-04 14:55:10	\N	971	9659851440	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	26	\N	\N	\N	\N	\N	\N	1	\N	0
465	Ahmed	Ali	4	aaabbasi603@gmail.com	$2y$12$cS2frt/VUVV22E9MuH4W7uT5KyUq7w6M3gd.cQsI5Q2QMpgA.Gzti	1	1	\N		 	2021-02-06 09:35:52	0	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	creRX	\N	\N	2021-02-06 09:59:15	\N	971	502076024	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	21	\N	\N	\N	\N	\N	\N	1	\N	0
418	Lakshmi G		\N	lakshmigvaikom@gmail.com	906ddfc66e58784d2008051ec274b3d1	1	1	f_oOK0XsukJzi_Zg36ctGg:APA91bEFJz0N8bQIbzx-5QoQyJDOsfs5YoE1vzP45sfgE7jwzJ9rx59c3nDeW0lHGBRkF01ud8-TqcDEF-HGR0ZkvntYe_YXjy5qeoS6rcEC1zYwzTALK1_QHPH7Nai53BPAFONiSyQ2	ios	\N	2020-12-17 13:28:30.866363	\N	U	\N	\N	\N	\N	\N	\N	S	\N	\N	\N	\N	\N	vI72x	\N	\N	2021-07-06 10:12:21	806f3f5e1fab8712d148e06544ccb4a8	\N	\N	\N	-MOkspaEdaHzxwbYxaAy	5443	0	971	9633440360	0	0	U	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	0
464	ananthi	vinayakam	4	ananthivinay@gmail.com	$2y$12$Cvk2YHK9pDYzdfelPQKq1OHgfgKya8qleStsF9KwCSr4ULQa/aGUO	1	1	\N		 	2021-02-04 14:57:26	0	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	atoWw	\N	\N	2021-07-08 06:50:39	\N	971	9568741203	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	18	\N	\N	\N	\N	\N	\N	1	\N	0
469	saoud	aljaberi	4	mustang-master@hotmail.com	$2y$12$HxdrzjnosCdxDXepjlOwjuZQaqceBci6R7M8EhjtXcZjKL0QVB7X2	1	1	\N		 	2021-02-18 09:30:31	0	S	\N				\N	\N	N	\N	\N	\N	\N	\N	QKaIO	\N	\N	2021-02-18 09:35:36	\N	973	505222507	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	20	\N	\N	\N	\N			1	automark	0
447	Nirupam	Dealer	4	n.dealer@test.com	$2y$12$Gxa3ltFTThmAE8wEoVMgTOu34yHiExCQIDSenjYuvDUKqx5H99emi	1	1	\N		 	2021-01-26 07:58:23	0	D	534093.jpg				\N	\N	N	\N	\N	\N	\N	\N	fAw93	\N	\N	2021-02-23 05:57:39	\N	971	500000001	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	21	\N	\N	\N	\N			1	nirupam-dealer	0
467	Dealer	One	4	dealerone@gmail.com	$2y$12$8kLv8Nej6E5YX1ABajUzjuVeraq5a5gaN2YC.RnB0EQ9DKVJ7i2tu	1	1	\N		 	2021-02-09 06:19:55	0	D	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	YBy4q	\N	\N	2021-06-14 11:24:43	\N	971	500000006	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	21	\N	\N	\N	\N	\N	\N	1	\N	0
444	DX	Nirupam	4	dx.nirupam@gmail.com	$2y$12$4Mp.nEQ1CZbYLnw0wLvl2e0WxsJJZjWmofJeskNLIFbkuYlJzUVKS	1	1	eGn2g2JWx0HLqbVYH-nYX1:APA91bEwSks3FF_-l5Z48UGRZkzoYtB41O9q6aMNBqcO8eWKFjmkn8oBc9cQv7UTpYrEarcbD9OE9UIDxi2MRQ0Q82WSyI33RDsCYkGcOVj_UnVwNd5YYa8SDZxybY3lu-olJCQRinNh		 	2021-01-09 08:09:25	0	V	cb6d48606ca18248b2b1b1887b5e13f4.jpg	#	\N	#	\N	\N	N	\N	\N	\N	This is a demo user.	\N	SMNqf	\N	\N	2021-02-26 17:51:49	af6d7bf7817dcbc441d2376a20771dbf	971	586161786	\N	-MQaEhzlqR9tz4eP6MrC	\N	1	\N	\N	0	0	U	Nirupam Singh	\N	\N	21	angg	5.202	3.254	\N	#	\N	0	\N	0
466	Guest	One	4	guestone@gmail.com	$2y$12$pFz/sVedBuZCj1OcZAqigeY.jmnTa0N7mweMvny7R6NJgusb2LT2i	1	1	fI4ZtbbpNE3XpYDA3AXllr:APA91bG-YOm_Djrrg-J1vxb2upitmQ0gWqbYcl1nOUGKjXAs8dIWIxuumq3L5mWa0Egy8JSNDUKUhSStcBVNHVjifeLjp9HtL0M0g2ZAY-2PwgZvdQaissWVUPHNXw-tGA7Mwo81G829	ios	 	2021-02-09 06:13:05	0	V	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	0pXPE	\N	\N	2021-04-27 09:09:47	c0b43b6187701eaa7649c920fdc1669e	971	500000005	\N	-MYd4V60RME8M2Y7bN7E	\N	1	\N	\N	0	0	U	\N	\N	\N	21	\N	\N	\N	\N	\N	\N	1	\N	0
470	aswin	krishna	4	aswin.krishn@gmail.com	$2y$12$clxFK561TjJPZyMl4QDDvunic20zkNarpEi2H6KQwE8/3Jpx7GJEe	1	1	\N		 	2021-04-23 04:01:54	0	S	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	yTS7N	\N	\N	2021-06-17 04:58:57	\N	973	9747675766	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	22	\N	\N	\N	\N	\N	\N	1	\N	0
452	soorajj	sabu	4	sooraj@yopmail.com	$2y$12$wlpcBkYORaOqg0XK8cXxKu20MmKNsRSQ8.qEqeOQVeYCb6P/irahu	1	1	\N		 	2021-01-27 06:06:41	0	D	520643.jpg				\N	\N	N	\N	\N	\N	\N	\N	SHcVI	\N	\N	2021-08-12 08:04:32	\N	973	45856875	\N	\N	9535	1	\N	\N	0	0	U	\N	\N	\N	18	\N	\N	\N	\N			1	sooraj-the-seller	0
468	Showroom	One	4	showroomone@gmail.com	$2y$12$S2mkPXhJeUY2OqlISGnyCOsGtNfv.c/UakjDkm5znYAgTJOA8DCqy	1	1	\N		 	2021-02-09 06:23:27	0	S	\N	\N	\N	\N	\N	\N	N	\N	\N	\N	\N	\N	FpH0L	\N	\N	2021-02-09 06:24:00	\N	971	500000007	\N	\N	\N	1	\N	\N	0	0	U	\N	\N	\N	21	\N	\N	\N	\N	\N	\N	1	\N	0
\.


--
-- Data for Name: user_table_temp; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY user_table_temp (temp_user_id, user_first_name, user_last_name, user_country_id, user_email_id, user_password, user_gender, user_status, user_device_token, user_device_type, user_created_by, user_created_date, user_deleted, user_type, image, login_type, background_image, fcm_token, fcm_followers_group, about_me, social_key, user_custom_id, user_last_login, user_access_token, dial_code, phone_number, referal_code, firebase_user_key, user_phone_otp, phone_verified, temp_dial_code, temp_phone_number, user_points, used_points, registration_type, company_name, trn_no, location, latitude, longitude, invitation_code, user_city_id) FROM stdin;
216	Varun		2	varun.a2solution@gmail.com	$2y$12$2tTAfnpkj5pZkHtgnnCOvuj8sY7PL7rG4XVtv5YHpUWt5fFjucBGu	1	\N	test_token	ios	 	2020-06-18 14:13:45	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	85448888544	\N	\N	4041	0	971	85448888544	0	0	U	\N	\N					\N
217	Varun Das		2	varun.a2solution@gmail.com	$2y$12$CncTpftCvQYjSFHajz/teOhezYyNPFpSJQHRwqLHWwcnBeh1ptPDu	1	\N	test_token	ios	 	2020-06-18 14:49:13	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	844885447	\N	\N	7071	0	971	844885447	0	0	U	\N	\N					\N
218	Varun Das		2	varun.a2solution@gmail.com	$2y$12$F./DBUcAaCNmce0RJClep.QNSKyEhp3oJaC88F0pttr5y00aD2ATS	1	\N	test_token	ios	 	2020-06-18 14:51:19	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8448544414	\N	\N	2279	0	971	8448544414	0	0	U	\N	\N					\N
219	Varun Das		2	varun2.a2solution@gmail.com	$2y$12$e.rBsU2lo/n0esoOxmiVye4N88U64/nR5qzgoFXhSmidiNLRL6Ueq	1	\N	test_token	ios	 	2020-06-18 14:56:04	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	33835828	\N	\N	4484	0	971	33835828	0	0	U	\N	\N					\N
220	Varun		2	varun2.a2solution@gmail.com	$2y$12$Pj0Lytm8pvAWkgJsB5UnCO0uDE7.XVaVxhD18I3dfrrkUvv9fkEAq	1	\N	test_token	ios	 	2020-06-18 14:58:46	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	5558844	\N	\N	5358	0	971	5558844	0	0	U	\N	\N					\N
221	Varun		2	varun2.a2solution@gmail.com	$2y$12$HwyyTozk0gPZSwOZXmJBf.0LPHMDbFPKpgeYIJDFNO5Ihp9nZAT9C	1	\N	test_token	ios	 	2020-06-18 15:00:02	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	5558844	\N	\N	8422	0	971	5558844	0	0	U	\N	\N					\N
222	varun		2	varun2.a2solution@gmail.com	$2y$12$ZFXKjmuW/A6C/tCws23ucuoeau74tmJa3g0VLEE4vnSml3uJckY8e	1	\N	test_token	ios	 	2020-06-18 15:01:52	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	555555555	\N	\N	8726	0	971	555555555	0	0	U	\N	\N					\N
223	Luis Garcia		2	garcia@yopmail.com	$2y$12$.l.T3aGsxAEgt9l4HU50TeEM82VuXSPqvVKxCe3/X5Ud86o9DAvzu	1	\N	s	android	 	2020-06-30 13:07:21	\N	U	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9809069395	\N	\N	9555	0	971	9809069395	0	0	U	\N	\N	Brother Mavooras Road	9.969772	76.294493		\N
224	test		2	test@yopmail.com	$2y$12$Mcva/BVEVxW60gTR9RQLB.ymxRUePoBgdihp1etUZIygoScmESE5u	1	\N	dummy_token	ANDROID	 	2020-06-30 14:50:45	\N	U	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8995508665	\N	\N	7175	0	971	8995508665	0	0	U	\N	\N	Cochin International Airport (COK), Airport Rd, Kochi, Kerala 683111, India, 	10.15178347785672	76.39295786619186		\N
225	test		2	test@yopmail.com	$2y$12$LcWmVB3Pi7vIE6kFG2Z2buGvEqcneyVwhqSHZYsdjExw9DTJSB446	1	\N	dummy_token	ANDROID	 	2020-06-30 14:52:28	\N	U	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	56988885	\N	\N	2192	0	971	56988885	0	0	U	\N	\N	Cochin International Airport (COK), Airport Rd, Kochi, Kerala 683111, India, 	10.15178347785672	76.39295786619186		\N
226	Varun Das		2	mailforvarundas@gmail.com	$2y$12$dakBX8hA/5gLZz1MxXFLTuU2AKcAG8jqphozMPBGqTxef07dtwVeq	1	\N	test_token	ios	 	2020-06-30 15:31:36	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8714427924	\N	\N	5656	0	971	8714427924	0	0	U	\N	\N					\N
227	Varun Das		2	varun.a2solution@gmail.com	$2y$12$8yBDhSSl.IlBHPawY0pfW.J4fFWKTtH9/CXdSU3iyypYDRdgNmCaK	1	\N	test_token	ios	 	2020-06-30 15:47:12	\N	U	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8714427924	\N	\N	1638	0	971	8714427924	0	0	U	\N	\N					\N
228	Varun Das		2	varun.a2solution@gmail.com	$2y$12$HKB0lwnPl6zPfJytbESXxOW8znJ.LAEnvgXvrW1hXhpWwjPjUcSxS	1	\N	test_token	ios	 	2020-06-30 15:56:40	\N	U	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8714427924	\N	\N	9236	0	971	8714427924	0	0	U	\N	\N					\N
229	Varun Das		2	mailforvarundas@gmail.com	$2y$12$dSTUEd6vWSJRR.0sT7bAF.bhIEcp4qw8.L1YbNMrTMUGEgrHEgrGy	1	\N	test_token	ios	 	2020-06-30 16:01:26	\N	U	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8714427925	\N	\N	3352	0	971	8714427925	0	0	U	\N	\N					\N
230	Luis Garcia		2	garcia@yopmail.com	$2y$12$yadukuuap4FnzUtX7w.hL.Wx7zMLKAK0qzO4FC11..6tB.lW/k.hm	1	\N	s	android	 	2020-07-03 09:36:52	\N	U	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9809069395	\N	\N	2185	0	971	9809069395	0	0	U	Luis Garcia	\N	Brother Mavooras Road	9.969772	76.294493		\N
231	Luis Garcia		2	garcia@yopmail.com	$2y$12$.gp0CsSl7oPDak4tdd9Hpeww8yXD5uWnl3DuFaRQa7FoEpK/641NG	1	\N	s	android	 	2020-07-03 09:36:56	\N	U	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9809069395	\N	\N	6758	0	971	9809069395	0	0	U	Luis Garcia	\N	Brother Mavooras Road	9.969772	76.294493		\N
232	Luis Garcia		2	garcia@yopmail.com	$2y$12$movaald4FY699bVWAC2m5e6zTerkvSLR7A16FCKGYMD78iXbZSou6	1	\N	s	android	 	2020-07-03 09:36:58	\N	U	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9809069395	\N	\N	2789	0	971	9809069395	0	0	U	Luis Garcia	\N	Brother Mavooras Road	9.969772	76.294493		\N
233	Sooraj Sabu		2	garcia@test.com	$2y$12$VtnkJVglvIAkKCQXkar8hOnTKZJ.dtrDp510MdUpuU1G3hKjyCIiy	1	\N	s	android	 	2020-07-03 09:42:24	\N	A	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	4234237567	\N	\N	1851	0	971	4234237567	0	0	U	Sooraj Sabu	\N	Brother Mavooras Road	9.969772	76.294493		\N
234	Luis Garcia		2	garcia@yopmail.com	$2y$12$XNIDAYADyIHOKK1u7mShl.3iP2RVmGmVPBrDZXIYFvpWCXKpMIWzS	1	\N	s	ios	 	2020-07-03 09:42:42	\N	A	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9809069395	\N	\N	2837	0	971	9809069395	0	0	U	Luis Garcia	\N	Brother Mavooras Road	9.969772	76.294493		\N
235	Laurie Baker		2	laurie@yopmail.com	$2y$12$NgeTCXwjacqhUazeSHAl0escNsohDWQ1BJkCsZHbfAqLM8/dFKIL2	1	\N	test_token	ios	 	2020-07-03 09:43:50	\N	A	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	1111111111	\N	\N	8788	0	971	1111111111	0	0	U	Laurie Baker	\N					\N
236	Faisal		2	faisal@yopmail.com	$2y$12$3ucsKAfJNTiyuG.rASfJBe.R0MLQR5C5z/eeWTTFsh5ruCVHC3.uC	1	\N	test_token	ios	 	2020-07-03 09:46:22	\N	A	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	111111112	\N	\N	9839	0	971	111111112	0	0	U	Faisal	\N					\N
237	Luis Garcia		2	garcia@yopmail.com	$2y$12$b0XCh8FkHFDW7gh6yuad6OBkvC6/Ul9LSgF6Bap1UrqPji3ns45Te	1	\N	s	ios	 	2020-07-03 15:36:32	\N	A	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9809069395	\N	\N	8773	0	971	9809069395	0	0	U	Luis Garcia	\N	Brother Mavooras Road	9.969772	76.294493		\N
238	Karl M		2	karl@yopmail.com	$2y$12$t/iB0pkiircTr6ty9bkQJOEhvkqiDg3HW3eMYEKadzVlvlGBsMRsu	1	\N	test_token	ios	 	2020-07-04 06:23:45	\N	A	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	2222222222	\N	\N	6417	0	971	2222222222	0	0	U	Karl M	\N					\N
239	gshs		2	rpe@gmail.com	$2y$12$6U29tTW8aiYwOee82h4OyOjMFdBtlAvYQSfJIAMxEhFPK0vmay96K	1	\N	dummy_token	ANDROID	 	2020-07-06 08:21:41	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	64949465	\N	\N	2957	0	971	64949465	0	0	U	gshs	\N	Brother Mavooras Road, near South Railway Station, Ernakulam South, Kochi, Kerala 682016, India, 	9.969870968617723	76.29453185945749		\N
240	test user		2	testuser@yopmail.com	$2y$12$wwuxmO50u9DgT3HIz2AwqecY0Vl724qOCAzxdDF1LRTfIooHGzZQ6	1	\N	test_token	ios	 	2020-07-06 08:25:06	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	885858855	\N	\N	7566	0	971	885858855	0	0	U	test user	\N	Vadakara, Vadakara, Eramala, India, 673501	11.65421699693341	75.59683036795856		\N
241	Aswin ks		2	aswin.a2solution@gmail.com	$2y$12$sH8aJ99LplQtzhzfIBgmzeWUBUuADng51YBmPzKoXPqkc1BEn3obS	1	\N	dummy_token	ANDROID	 	2020-07-06 08:27:49	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8073136045	\N	\N	5970	0	971	8073136045	0	0	U	Aswin ks	\N	Kochi	9.9312328	76.26730409999999		\N
242	Aswin ks		2	aswin.a2solution@gmail.com	$2y$12$21wpIIaYBlYPtf.K3.l4oeG4HnuirSbNrN5pTCOU.1VB2rl5iezum	1	\N	dummy_token	ANDROID	 	2020-07-06 08:30:29	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8073136045	\N	\N	3070	0	971	8073136045	0	0	U	Aswin ks	\N	Kochi	9.9312328	76.26730409999999		\N
243	Architect		2	architect@gmail.com	$2y$12$SSl3iFxnxcX2BlKc/cRxuOCDiHV.yqEUMk7S8YfsYevxzY6Jv6qUe	1	\N	dummy_token	ANDROID	 	2020-07-06 12:20:01	\N	A	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8073123456	\N	\N	9878	0	971	8073123456	0	0	U	Architect	\N	Dubai	25.2048493	55.2707828		\N
244	Contractor A		2	contractor@gmail.com	$2y$12$nLkJzTjO7KJHx43fi5CfSu0k4VhF7TONBoJpLmJvfT0E4CN.dn94a	1	\N	dummy_token	ANDROID	 	2020-07-06 13:44:22	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8073136258	\N	\N	4499	0	971	8073136258	0	0	U	Contractor A	\N	Abu Dhabi	24.453884	54.3773438		\N
245	anil		2	anilnavis2006@gmail.com	$2y$12$8Zt74QxgOl02UdWrb27MM.wEab8Y3BYnWJVDbzWyewN94Ivm8ZRcO	1	\N	test_token	ios	 	2020-07-08 01:09:41	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	248040494	\N	\N	7114	0	971	248040494	0	0	U	anil	\N	Peringazha Road, Kinfra Hitech Park Industrial Area, Peringazha Road, Kalamassery, India, 683503	10.055242295250357	76.34342785924673		\N
246	Ajesh		2	ajeshcd@gmail.com	$2y$12$4bQ/GlwOZJR5ZhhsqEcyH.qu3R/NRtsEaCpvERUhjVgOHKGKKDdEm	1	\N	test_token	ios	 	2020-07-08 03:51:21	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	505041860	\N	\N	9584	0	971	505041860	0	0	U	Ajesh	\N	Sheikh Khalifa Bin Zayed Street 180–182, Rashideya 1, Sheikh Khalifa Bin Zayed Street, Ajman, United Arab Emirates	25.39062505247527	55.46690479385111		\N
247	fghhh		2	whereto.ae@gmail.com	$2y$12$jzC7qbvFb0O7t7tRz7qnguOeoFQrkphKkUgireC0lu.uQzJ0YZGhO	1	\N	test_token	ios	 	2020-07-08 03:59:41	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	508593519	\N	\N	9498	0	971	508593519	0	0	U	fghhh	\N	Rashideya 1, Rashideya 1, Ajman, United Arab Emirates	25.390846842684628	55.46687991317042		\N
248	Arcade		2	arcade@yopmail.com	$2y$12$xORU4Yo2i4eHv8ehtNAXC.F9EzpuNr8.zfvdJQ4Kd4KLp0..dFvJi	1	\N	test_token	ios	 	2020-07-09 05:41:10	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	858585858	\N	\N	3236	0	971	858585858	0	0	U	Arcade	\N	Muttungal Pakramthalam Road, Vadakara, Muttungal Pakramthalam Road, Vadakara, India, 673106	11.636825404211201	75.58618828654289		\N
249	Arcade		2	arcade@yopmail.com	$2y$12$cvejpe8.e2CDWMTahKGJruwqk0gCa1O09obtOJvF7wQ7CoV8PqfWS	1	\N	test_token	ios	 	2020-07-09 05:57:40	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8585858885	\N	\N	2067	0	971	8585858885	0	0	U	Arcade	\N	Vadakara, Vadakara, Eramala, India, 673501	11.652247680455687	75.59350444658793		\N
250	house owner		2	ho@yopmail.com	$2y$12$JAoEiYDz3JIpEzCA8FanweCihVhadZx0QEh8sc43JSuWzTMMYREf2	1	\N	dummy_token	ANDROID	 	2020-07-09 06:39:24	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9876543210	\N	\N	9676	0	971	9876543210	0	0	U	house owner	\N	Dubai Marina Mall - Dubai Marina - Dubai - United Arab Emirates, 	25.076430105209514	55.14050390571355		\N
251	Luis Garcia		2	frelancer@yopmail.com	$2y$12$DyRlhKoPJJ2UBTWTNbTLqu0WzvtAJFcXRsF.QFSJ0/f.1yYpAUjjy	1	\N	s	android	 	2020-07-09 12:49:32	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	7898569985	\N	\N	3607	0	971	7898569985	0	0	U	Luis Garcia	\N	Brother Mavooras Road	9.969772	76.294493		\N
252	house contracto		2	hc@yopmail.com	$2y$12$uDYftzzj35jeDRYW.4UOL.fw8Hnan3ayqUhmLu/J4UF5ModkmYTQ2	1	\N	dummy_token	ANDROID	 	2020-07-10 05:12:59	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9988776655	\N	\N	1121	0	971	9988776655	0	0	U	house contracto	\N	222 Al Khaleej Rd - Al Baraha - Dubai - United Arab Emirates, 	25.285373889721832	55.321634486317635		\N
253	architect		2	a@yopmail.com	$2y$12$KSlKEvdViIL5FbNnYrpS6eeFTinZJk7VwGffL2LzqElFkd99pto6u	1	\N	dummy_token	ANDROID	 	2020-07-10 05:58:10	\N	A	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	6655443322	\N	\N	3532	0	971	6655443322	0	0	U	architect	\N	Dubai Festival City - Dubai - United Arab Emirates, 	25.221951483855687	55.352794378995895		\N
254	Architect two		2	A2@yopmail.com	$2y$12$fu0O9odqZtWfCZmk94CyJ.Erk/Q6KuXJ6RALA4W6WpI8B/YDV5iga	1	\N	dummy_token	ANDROID	 	2020-07-10 06:19:03	\N	A	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	1447788000	\N	\N	2949	0	971	1447788000	0	0	U	Architect two	\N	Unnamed Road - Dubai - United Arab Emirates, 	25.115625418237897	55.268207900226116		\N
255	freelancer		2	free@yopmail.com	$2y$12$pEImqSJEKnvpkyhkUFVZWu9cIWMV56qZRsRLazTZF6AIii6FK/Ake	1	\N	dummy_token	ANDROID	 	2020-07-10 09:36:32	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	5588008800	\N	\N	3001	0	971	5588008800	0	0	U	freelancer	\N	Joras (Market) Rd, North Kumbalangi, Kumbalangi, Kochi, Kerala 682007, India, 	9.88424210241736	76.29262179136276		\N
256	ullas		2	ullaskoloth@gmail.com	$2y$12$V9Jl5XADqxm/FsrSr3KnEOQTNLkVR8JaxANb7o.J7sInCAWs1X.Ea	1	\N	test_token	ios	 	2020-07-10 20:35:13	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9496624845	\N	\N	7409	0	971	9496624845	0	0	U	ullas	\N	Akala Puzha, Kozhikode, Kakkodi, India	11.341867439999996	75.76415251999997		\N
257	iOS owner		2	io@yopmail.com	$2y$12$MFtBplxb7ADfG/8NcbHHyO0YiCiwqt.BiYHYNBQW0XPYDhU/4y.5G	1	\N	test_token	ios	 	2020-07-13 06:08:45	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8800550088	\N	\N	4196	0	971	8800550088	0	0	U	iOS owner	\N		9.882650385368553	76.29712823778391		\N
258	iOS architect		2	ia@yopmail.com	$2y$12$w5tzkeSzNzxPrND.e0bgEeyCNDP0kGOUcfYCYelZNJCcwMV/ZaL1C	1	\N	test_token	ios	 	2020-07-13 07:25:20	\N	A	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	4546646	\N	\N	7054	0	971	4546646	0	0	U	iOS architect	\N	Cherthala, Cherthala, Aroor, India, 688534	9.882635325202608	76.2972179242189		\N
259	iOS contractor		2	ic@yopmail.com	$2y$12$/AoaZnTZAf.IBQQr9C/8P.zz5Iu7NUsG.xiJSmgKg2OZtB4OyKK92	1	\N	test_token	ios	 	2020-07-13 09:22:45	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	33665566	\N	\N	6401	0	971	33665566	0	0	U	iOS contractor	\N	Willingdon Island, Willingdon Island, Kochi, India, 682013	9.929814322276822	76.28642722964287		\N
260	iOS architect two		2	ia2@yopmail.com	$2y$12$kQADTvxtJCCtNa.lYbVpH.UhJObcG8yNU8eflUnu93eG0QdAEQnVm	1	\N	test_token	ios	 	2020-07-13 09:57:06	\N	A	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	976464646	\N	\N	1630	0	971	976464646	0	0	U	iOS architect two	\N	Perumanoor, Perumanoor, Kochi, India, 682036	9.947111227447044	76.29633631557226		\N
261	iOS contractor two		2	ic2@yopmail.com	$2y$12$w.QI7OPbrqQEm36Nd1ta8e.EEW6v1fQ3kCQ7ncn8G6jbAiWNaNZNa	1	\N	test_token	ios	 	2020-07-13 09:59:13	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	84646444	\N	\N	9644	0	971	84646444	0	0	U	iOS contractor two	\N	Kanayannur, Kanayannur, Maradu, India, 682040	9.918288268785286	76.32707744836807		\N
262	Fatima		2	fatima.a2solution@gmail.com	$2y$12$uH1FCeIt3yfFN5Pji22ee.xV6xhR252jg5i8AN.WiJli2Gei8lMZi	1	\N	dummy_token	ANDROID	 	2020-07-14 06:41:58	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	568580823	\N	\N	7068	0	971	568580823	0	0	U	Fatima	\N	ALTAREEQ Commercial Information Services.	25.3979669	55.4337995		\N
263	test		2	test@gmail.com	$2y$12$fMi9zbfGEAL.x45e0wQF.u1hI3a5HaH5XAxomg5SX.D8lqEsRyNbi	1	\N	dummy_token	ANDROID	 	2020-07-14 07:15:21	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	664676454	\N	\N	2814	0	971	664676454	0	0	U	test	\N	Ambal Building, Aroor - Thoppumpady Rd, Thoppumpady, Kochi, Kerala 682005, India, 	9.93123275841202	76.26730408519506		\N
264	Nikhil Mohan		2	nikhil.a2solution@gmail.com	$2y$12$oOFryJGxkztlDbFQYSM32.XWWj/NhImSGMxjL.2lHi0PEIbCTgaTa	1	\N	s	android	 	2020-07-14 07:36:34	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9809069391	\N	\N	2262	0	971	9809069391	0	0	U	Nikhil Mohan	\N	\N	\N	\N		\N
265	reo paul		2	reo.a2solution@gmail.com	$2y$12$ezl2H3aabS94RhZ6dCs/jOIu.jlIIytW1WtoCnlMGYv2HxG90aM6u	1	\N	e67qhJDsgWc:APA91bH5zX6gMoc0Ft_3L-4OxK0PUWlX9mBeP_U68hKRIDK-G0lpS3nerANShhNx8x_ntyaaInn44M5ylJmajP0evic7uuaS0RtrcNcaieeInvdj6yaRwJmxj6qdaVGZ4YwcklrSFgAh	android	 	2020-07-14 17:56:04	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8549946646	\N	\N	5297	0	971	8549946646	0	0	U	reo paul	\N	\N	\N	\N		\N
266	Baroz		2	baroz@yopmail.com	$2y$12$e95zNCxMijFRBM6hMBNQ0OSYAsXnsc.ns0iXPJ2DA0jkH2xCDStPa	1	\N	e2xDPFGbHkhqjdGjtSq3FQ:APA91bE59vW3VfQqtgbjfhbmi7A0Gw6ubWUjg3eYAXs9TdOSlVCgAWPGxWc8TSzzhoLvdfNduCcvUyn097eiAXLZLoNkXU6Th6Q5jGK31WRoYTvM0konUUgOQGf4f9anD9g_h8Hb_0rj	ios	 	2020-07-14 17:56:37	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	878575757	\N	\N	7812	0	971	878575757	0	0	U	Baroz	\N	Vadakara, Vadakara, Eramala, India, 673501	11.653668078783474	75.59570576995611		\N
267	reo Paul		2	reo.a2solution@gmail.com	$2y$12$X4ZEnzhtMxZFRgXBcbgk8O9nTdvxBkr05YTPa5x6V39swhsLWFzKm	1	\N	e67qhJDsgWc:APA91bH5zX6gMoc0Ft_3L-4OxK0PUWlX9mBeP_U68hKRIDK-G0lpS3nerANShhNx8x_ntyaaInn44M5ylJmajP0evic7uuaS0RtrcNcaieeInvdj6yaRwJmxj6qdaVGZ4YwcklrSFgAh	android	 	2020-07-14 17:57:17	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	584676346464	\N	\N	5821	0	971	584676346464	0	0	U	reo Paul	\N	\N	\N	\N		\N
268	Reo Paul		2	reo.a2solution@gmail.com	$2y$12$Ayr7fXFcyjF1dIBbw7bzpusKsVgJc1lHuuwWRCZraSLgjFWS9PBCe	1	\N	e67qhJDsgWc:APA91bH5zX6gMoc0Ft_3L-4OxK0PUWlX9mBeP_U68hKRIDK-G0lpS3nerANShhNx8x_ntyaaInn44M5ylJmajP0evic7uuaS0RtrcNcaieeInvdj6yaRwJmxj6qdaVGZ4YwcklrSFgAh	android	 	2020-07-14 18:01:52	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	597666464	\N	\N	5442	0	971	597666464	0	0	U	Reo Paul	\N	\N	\N	\N		\N
269	Nirupam Singh		2	ino@nirupamsingh.com	$2y$12$MRQjmZHlkVo0xNdW/7sgl.hoIZb7CuhuJWPOOyHXHCObQNpe/tWWK	1	\N	d7lrHGRmhUTyp8aQ5gqV9v:APA91bGbd-yBJCU73p2MrwR6oD8iMUHD0sbeG2OcAUkXYN_tT83gKczbqbnjk3XtApuFM8kbB1B4nZpymRlrQu5aaXUAhKB3Z_y3uvxpSN8mX0tc7OPgNIWaficRMr7zoyw0oM-2ibjr	ios	 	2020-07-15 14:51:44	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	586161786	\N	\N	2252	0	971	586161786	0	0	U	Nirupam Singh	\N	Al Abraj Street, Burj Khalifa, Al Abraj Street, Dubai, United Arab Emirates	25.18431471999999	55.25975798999998		\N
270	Alex		2	alex@yopmail.com	$2y$12$HfcJFejetBun35Dyh4zdj.MvXM/7Ph8Yk612LGBBTs5OvwvGPdAu6	1	\N	e2xDPFGbHkhqjdGjtSq3FQ:APA91bE59vW3VfQqtgbjfhbmi7A0Gw6ubWUjg3eYAXs9TdOSlVCgAWPGxWc8TSzzhoLvdfNduCcvUyn097eiAXLZLoNkXU6Th6Q5jGK31WRoYTvM0konUUgOQGf4f9anD9g_h8Hb_0rj	ios	 	2020-07-15 16:54:33	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	64664646	\N	\N	6587	0	971	64664646	0	0	U	Alex	\N	Vadakara, Vadakara, Eramala, India, 673501	11.653028008718449	75.59833287816028		\N
271	Freelancer F		2	freelancer@gmail.com	$2y$12$neGVPDqjV4K1S3jxASs13uEAQiP3jl6joW5N.M3fZyJPzMfs28HAa	1	\N	dummy_token	ANDROID	 	2020-07-16 14:46:12	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8089368925	\N	\N	2272	0	971	8089368925	0	0	U	Freelancer F	\N	Vatakara	11.601558	75.5919758		\N
272	Suresh m		2	suresh@yopmail.com	$2y$12$M6ZBHiYW4Jjhl1eDOSxX3egiPGcDJeGKrSFtnk9TmIzPOPybfRNwG	1	\N	ceGjB3gWIUSXpsCn53IjIu:APA91bGBYiCTCb4eim6sCyrWQpDHQ9hR5p6TgtjKNh2Q4adzNQLx6AmYLIFu7hysymsCEgtdBTHqTYB3g85J78Ba0hS8OfQmcVlqqdNDZofmCHJRB7bt9ZgkxXyCv2gjBDqp8LrDmJVo	ios	 	2020-07-17 10:09:40	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	87144275757	\N	\N	1712	0	971	87144275757	0	0	U	Suresh m	\N	Vadakara, Vadakara, Eramala, India, 673501	11.651933677274844	75.5918884357447		\N
273	PV		2	pv@yopmail.com	$2y$12$.JfxgIAo9NXNzPwfA7lavurA86TfUSDHgnt7EK5xtHxEdP6w6gaZC	1	\N	cDm-AHjJ8UAYktMoWzBEjK:APA91bEx1GNxozLj3zH9Ly53QFDu35OZWUmM8zBIG0ze14wvRnWiT6K5Bb617ZmKX5H4EPJC1JJMIhImGJVn3YZTPfWDFMlDZuEYmkx6nUFA2RbEp916TaGHuaxcvvCzQ-KaGm-AX0hN	ios	 	2020-07-17 10:13:12	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	5454542	\N	\N	6632	0	971	5454542	0	0	U	PV	\N	Vadakara, Vadakara, Eramala, India, 673501	11.653016079618371	75.59826262967957		\N
274	Ulle		2	ulle@yopmail.com	$2y$12$6JQm4XWZjnsP5N8rV7As9uiMwlyb16XIgaziJqRFhkHnYCr5zwNWm	1	\N	cDm-AHjJ8UAYktMoWzBEjK:APA91bEx1GNxozLj3zH9Ly53QFDu35OZWUmM8zBIG0ze14wvRnWiT6K5Bb617ZmKX5H4EPJC1JJMIhImGJVn3YZTPfWDFMlDZuEYmkx6nUFA2RbEp916TaGHuaxcvvCzQ-KaGm-AX0hN	ios	 	2020-07-17 10:13:46	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8683838	\N	\N	6000	0	971	8683838	0	0	U	Ulle	\N	Vadakara, Vadakara, Eramala, India, 673501	11.653663487406535	75.59567807749586		\N
275	Jonas		2	jonas@yopmail.coom	$2y$12$2elgBUOJ/GviJ9WSbZTlBO/MZO/1/QwUy40cKzBBOwZvGODXXmZlC	1	\N	cDm-AHjJ8UAYktMoWzBEjK:APA91bEx1GNxozLj3zH9Ly53QFDu35OZWUmM8zBIG0ze14wvRnWiT6K5Bb617ZmKX5H4EPJC1JJMIhImGJVn3YZTPfWDFMlDZuEYmkx6nUFA2RbEp916TaGHuaxcvvCzQ-KaGm-AX0hN	ios	 	2020-07-17 10:14:50	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	86838333	\N	\N	9484	0	971	86838333	0	0	U	Jonas	\N	Vadakara, Vadakara, Eramala, India, 673501	11.653788527941545	75.59586449005084		\N
276	Ulrich		2	ulrich@yopmail.com	$2y$12$INlmiQ3pkNgC.s11XprhOeL3C.OSD8EPTq3HzNoxr4a7ktGqJ5QaK	1	\N	cDm-AHjJ8UAYktMoWzBEjK:APA91bEx1GNxozLj3zH9Ly53QFDu35OZWUmM8zBIG0ze14wvRnWiT6K5Bb617ZmKX5H4EPJC1JJMIhImGJVn3YZTPfWDFMlDZuEYmkx6nUFA2RbEp916TaGHuaxcvvCzQ-KaGm-AX0hN	ios	 	2020-07-17 10:22:19	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8454545	\N	\N	1744	0	971	8454545	0	0	U	Ulrich	\N	Vadakara, Vadakara, Eramala, India, 673501	11.651942127854138	75.5919382275097		\N
277	Martha		2	martha@yopmail.com	$2y$12$Eps/xEV9w80WE8slXGfvZOuDwP3pe5YWln0TQQdiNWX173yvTYzcu	1	\N	cDm-AHjJ8UAYktMoWzBEjK:APA91bEx1GNxozLj3zH9Ly53QFDu35OZWUmM8zBIG0ze14wvRnWiT6K5Bb617ZmKX5H4EPJC1JJMIhImGJVn3YZTPfWDFMlDZuEYmkx6nUFA2RbEp916TaGHuaxcvvCzQ-KaGm-AX0hN	ios	 	2020-07-17 10:22:58	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	868688	\N	\N	1660	0	971	868688	0	0	U	Martha	\N	Vadakara, Vadakara, Eramala, India, 673501	11.652071623994468	75.59218692771091		\N
278	Katharina		2	katharina@yopmail.com	$2y$12$6TgyKTVNCZuGE8xTvVxtHeTY3QYxxtmhCAwE33OX5JXT.pNwoZhOG	1	\N	cDm-AHjJ8UAYktMoWzBEjK:APA91bEx1GNxozLj3zH9Ly53QFDu35OZWUmM8zBIG0ze14wvRnWiT6K5Bb617ZmKX5H4EPJC1JJMIhImGJVn3YZTPfWDFMlDZuEYmkx6nUFA2RbEp916TaGHuaxcvvCzQ-KaGm-AX0hN	ios	 	2020-07-17 10:24:29	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	3586838	\N	\N	9896	0	971	3586838	0	0	U	Katharina	\N	Vadakara, Vadakara, Eramala, India, 673501	11.651960384219727	75.59194623600476		\N
279	Ajesh		2	ajeshkumarcd@gmail.com	$2y$12$fGDp69JrW/Bbp4VYWHCl/e7k80sMNV6J0nMB5JnUVTyi/I/e8Xf4q	1	\N	cVwRbNHrdUnbpKBnUgdPcK:APA91bFcOdod4DczoRYWan3dtXNnOTYpi44lqMDYVdeOPP-zWGDa1dVolk-x9ZTxw5nIlWSXFApEi-38RJMUoSW9B_6dVLfybjsmAaT-XteXVd6w8SW2gvtuOgVQ2lOD3bTguRG1XV0k	ios	 	2020-07-17 13:01:23	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	508593519	\N	\N	5936	0	971	508593519	0	0	U	Ajesh	\N	Sheikh Khalifa Bin Zayed Street 180–182, Rashideya 1, Sheikh Khalifa Bin Zayed Street, Ajman, United Arab Emirates	25.390608471446857	55.46666518116655		\N
280	iOS freelancer		2	if@yopmail.com	$2y$12$pgOj.lYkE1tlOjVuXONX5u8O1OpCmPpm9W.s72WF/tYe3n4P1FWPa	1	\N	dD9ti7mid0R6oCR_lqC5nl:APA91bFvjxvXLEVYnAJfmyh325bCaQ6Ied5NirQPQpDVEQK0nImh75XsZ7AAtW0pbJjrR_Zv9Xl89IZOWsnwuFqqvHLdoZR-iwvgVLWBYuiXCYj5mAI0t-QYveWFrhp9eCOc1-7RU-dJ	ios	 	2020-07-18 09:54:19	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	656535353	\N	\N	7099	0	971	656535353	0	0	U	iOS freelancer	\N	The Dubai Mall, Burj Khalifa, Dubai, United Arab Emirates	25.1987650006606	55.27960527688265		\N
281	Aswin		2	aswinks11@gmail.com	$2y$12$so1h7j8jSPlUcdQ.6zRUL.7L9q3rUzB3HhBI/uN9UATc28UcztLye	1	\N	dummy_token	ANDROID	 	2020-07-18 14:48:18	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9658231456	\N	\N	4027	0	971	9658231456	0	0	U	Aswin	\N	Iringal	11.545179	75.6028903		\N
282	Aswin ks		2	aswinks111@gmail.com	$2y$12$ncUt2nRyk65OoJjna4I3Vu55/PUj4qDJkhMwk/hDHLESvT29.A1iG	1	\N	dummy_token	ANDROID	 	2020-07-18 14:52:01	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	967845869	\N	\N	7606	0	971	967845869	0	0	U	Aswin ks	\N	New, Mofussil Bus Stand Building, 61/1803, Mavoor Rd, New Bus Stand, EMS Stadium, Arayidathupalam, Kozhikode, Kerala 673004, India, 	11.258197246274415	75.78645877540112		\N
283	Ledger		2	ledger@yopmail.com	$2y$12$I6AonPCre.N6BCaWNlYBpO6n5Ag8kxUh72uQ4XxZ23ebA0eshZsqq	1	\N	eoE-p3NWHEAEsIOu59_7t0:APA91bFtWPoZZC8FDHqFILg7ieI8bOP4qh_WqpQwNwrfVeY1_FiDX7nscjCXSX5QrytEP4onUdvoC1qCKCXZQxuaQJJF2Y9s1S9PdqaelE95XRG6fsFAHdDoIPxyux2jOtN0oBBM7cia	ios	 	2020-07-23 07:23:30	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	124214214	\N	\N	2654	0	971	124214214	0	0	U	Ledger	\N	Financial Center Street, Burj Khalifa, Financial Center Street, Dubai, United Arab Emirates	25.20480009359956	55.27079991996288		\N
284	Ledger		2	ledger@yopmail.com	$2y$12$aS16Aa6GqjtFEddWKMW23eQOhsmhff3vQmBstv3stQfyL.7BDE8Ha	1	\N	c18yTDLNcEIUvVavMJ3aZV:APA91bEbBOKdnjUs6kpc5YOv4vOwpyvTL_7KMjvIn_2AfM1l12jdolCNDQvfVKaUqCqLz5W0KwWpI4PSc5bQ0rKcErWpwc1nBbqqWdlIQC9Gh_T97EHgfA_fZJZALqeY8eWsgf5WMaKf	ios	 	2020-07-23 07:25:02	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	545451844	\N	\N	4672	0	971	545451844	0	0	U	Ledger	\N	Vadakara, Vadakara, Eramala, India, 673501	11.651687844881224	75.59175154693908		\N
285	Aswin		2	aswinks@gmail.com	$2y$12$9a7xbSLH0q12dch6hUXBSeste15x1I8WWIFq8kJ53ZEwZcQTLPfEy	1	\N	fEShrJFfMTc:APA91bGiTmRJP7MtkNgTJFQOB4qao7mttYWR05HFUKo3gHu8py4yNOszoZHvPsujM95JwaYw33eVWAWMcw60ERA-GvoPLEgTFOpU8SyI894ylVEiVmhC4Pbb8kphZGyiGWE5HIF6qh2F	ANDROID	 	2020-07-23 11:57:56	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8089581233	\N	\N	7949	0	971	8089581233	0	0	U	Aswin	\N	Vatakara	11.601558	75.5919758		\N
286	Unni raja		2	unniraja.a2solution@gmail.com	$2y$12$fKEMaFc5k2I01J9ZTJsTQO..kjBlAlBmSthw9D7VNz4a.6cRisqg6	1	\N	fEShrJFfMTc:APA91bGiTmRJP7MtkNgTJFQOB4qao7mttYWR05HFUKo3gHu8py4yNOszoZHvPsujM95JwaYw33eVWAWMcw60ERA-GvoPLEgTFOpU8SyI894ylVEiVmhC4Pbb8kphZGyiGWE5HIF6qh2F	ANDROID	 	2020-07-23 12:02:17	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8023568925	\N	\N	9157	0	971	8023568925	0	0	U	Unni raja	\N	Ernakulam Junction, S Railway Station Rd, Ernakulam South, Kochi, Kerala 682011, India, 	9.969094306484607	76.29099369049072		\N
287	Unni raja		2	unniraja.a2solution@gmail.com	$2y$12$Hr0srLdPbKii5/DPp8sQHeHYYikaSDEFXR8ACX6F3/mA/bgDBMoHa	1	\N	fEShrJFfMTc:APA91bGiTmRJP7MtkNgTJFQOB4qao7mttYWR05HFUKo3gHu8py4yNOszoZHvPsujM95JwaYw33eVWAWMcw60ERA-GvoPLEgTFOpU8SyI894ylVEiVmhC4Pbb8kphZGyiGWE5HIF6qh2F	ANDROID	 	2020-07-23 12:04:51	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	7845123656	\N	\N	4605	0	971	7845123656	0	0	U	Unni raja	\N	38/1735, Gandhinagar Rd, Near BSNL Exchange, Gandhi Nagar, Kadavanthra, Kochi, Kerala 682020, India, 	9.976077594911837	76.29460964351892		\N
288	ghhh		2	yop@yopmail.com	$2y$12$CgryQ6bzrlb/lGD2TKnA8eJsECefOV9mafWnk/fjCWmeo7j2zeDS6	1	\N	dKl1lNwujqQ:APA91bGp0uW5x1CTuw2vxZugSjzBDgrJjnJvhHPawUG7TQLdH-vUVtEjf18lbSmU-NUV43UWfVaCL1AKwDeadEfAcQDYMtDm4B3FtGJhWhzxeulxi5xXJneNVBXWW2vznO5lmClsv8N9	ANDROID	 	2020-07-23 12:07:25	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	6496644	\N	\N	7644	0	971	6496644	0	0	U	ghhh	\N	Kochi	9.9312328	76.26730409999999		\N
289	Daaada		2	dada@yopmail.com	$2y$12$PqzRkCGq8b/stqmC64vLtOdIqt9rTL.ivQrm04QBEPpxMxmwnHwMC	1	\N	s	android	 	2020-07-23 12:13:36	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	98213069395	\N	\N	6517	0	971	98213069395	0	0	U	Daaada	\N	Brother Mavooras Road	9.969772	76.294493		\N
290	Daaada		2	dada@yopmail.com	$2y$12$CM6WSIZ3a6OrEUsbC4lRvuRpqVHNZyGyf6JhUpv/p68yaCMk9fP26	1	\N	s	android	 	2020-07-23 12:14:13	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	98213069395	\N	\N	3427	0	971	98213069395	0	0	U	Daaada	\N	Brother Mavooras Road	9.969772	76.294493		\N
291	Daaada		2	dada@yopmail.com	$2y$12$BoFyhiK3fqu8YLT3LfZyWOzG6/.M5kzIJqlyHICcgvVS77Wqx5fK2	1	\N	s	android	 	2020-07-23 12:14:48	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	98213069395	\N	\N	8885	0	971	98213069395	0	0	U	Daaada	\N	Brother Mavooras Road	9.969772	76.294493		\N
292	Daaada		2	dada@yopmail.com	$2y$12$Q4CYHwgwlbuG0wLbmSLb/eQ17xryLnVJf0gYWp3.LDNKDAqtiyzqC	1	\N	s	android	 	2020-07-23 12:15:17	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	98213069395	\N	\N	6711	0	971	98213069395	0	0	U	Daaada	\N	Brother Mavooras Road	9.969772	76.294493		\N
293	Daaada		2	dada@yopmail.com	$2y$12$lJVJQqPmEuNACLXNUob3luHJ1xhfF7GzrWkLrEDdPRX6ujriM4sTu	1	\N	s	android	 	2020-07-23 12:25:55	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	98213069395	\N	\N	9742	0	971	98213069395	0	0	U	Daaada	\N	Brother Mavooras Road	9.969772	76.294493		\N
294	Daaada		2	dada@yopmail.com	$2y$12$.dhwMwyD35C9h9XZRTK4BOCnoO4kPbo9ozugp19SlG8TpEOFp4jKm	1	\N	s	android	 	2020-07-23 12:31:52	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	98213069395	\N	\N	7061	0	971	98213069395	0	0	U	Daaada	\N	Brother Mavooras Road	9.969772	76.294493		\N
295	ghhh		2	yopmail@yopmail.com	$2y$12$jG4usn1/mzby7O2jYyYjaOaGHbdacp64SnwFML1gjLHZJhRDaVqji	1	\N	dryJR2euQGU:APA91bGdJl_PA_IMRGhG3p-nEq0_vPUudgJZN3fOr2wWMiPd1bmwB9D-0Do2j7kxA7kH0l4APDwzRM9K2DK-bcZQ6cOfsXS21AsfI3gCqtMPwTzZ6xKedI3-58b2uGoTlva5RKS2acyi	ANDROID	 	2020-07-23 12:32:29	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	6797667	\N	\N	2925	0	971	6797667	0	0	U	ghhh	\N	Ambal Building, Aroor - Thoppumpady Rd, Thoppumpady, Kochi, Kerala 682005, India, 	9.93123275841202	76.26730408519506		\N
296	contractor b		2	contractor2@gmail.com	$2y$12$D7W2jIH9dBwI20TN83S3fOHPtwKXI/Fsklgi5NfOZCDZb/57/dRqm	1	\N	fEShrJFfMTc:APA91bGiTmRJP7MtkNgTJFQOB4qao7mttYWR05HFUKo3gHu8py4yNOszoZHvPsujM95JwaYw33eVWAWMcw60ERA-GvoPLEgTFOpU8SyI894ylVEiVmhC4Pbb8kphZGyiGWE5HIF6qh2F	ANDROID	 	2020-07-23 13:43:04	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9623568958	\N	\N	4401	0	971	9623568958	0	0	U	contractor b	\N	Vatakara	11.601558	75.5919758		\N
297	Luis Garcia		2	garcia12@yopmail.com	$2y$12$l5HFh8kJsak.iqepNYDmNOipWvP1lZJ.JIUuboYX4KBd67mW7Ieji	1	\N	s	android	 	2020-07-23 13:51:19	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9809079395	\N	\N	3164	0	971	9809079395	0	0	U	Luis Garcia	\N	Brother Mavooras Road	9.969772	76.294493		\N
298	contractor cc		2	contractor3@gmail.com	$2y$12$B.sPJ4HLkxRcUzipR4bsJu99nq7qj0TPHMvYDvkq1eHRDjvMDUxuK	1	\N	fEShrJFfMTc:APA91bGiTmRJP7MtkNgTJFQOB4qao7mttYWR05HFUKo3gHu8py4yNOszoZHvPsujM95JwaYw33eVWAWMcw60ERA-GvoPLEgTFOpU8SyI894ylVEiVmhC4Pbb8kphZGyiGWE5HIF6qh2F	ANDROID	 	2020-07-23 13:56:10	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	123456789	\N	\N	7203	0	971	123456789	0	0	U	contractor cc	\N	Dubai Mall-Lower Ground Floor - وسط مدينة دبي - دبي - United Arab Emirates, 	25.1987650006606	55.27960527688265		\N
299	Luis Garcia		2	garcia12@yopmail.com	$2y$12$ijn3zb/CtMP1cITttK0ruOrAh7lrJJxvCyePSUZ/4W27JEgQ3hvHC	1	\N	s	android	 	2020-07-23 13:58:37	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9809079395	\N	\N	2232	0	971	9809079395	0	0	U	Luis Garcia	\N	Brother Mavooras Road	9.969772	76.294493		\N
300	Luis Garcia		2	garcia12@yopmail.com	$2y$12$oP2bm4n5Gndhi4yQ2eg.4OeLqxdRP44YOkvNea.J4BOqkxY2bCQ36	1	\N	s	android	 	2020-07-23 13:58:53	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9809079395	\N	\N	2483	0	971	9809079395	0	0	U	Luis Garcia	\N	Brother Mavooras Road	9.969772	76.294493		\N
301	contractor ccc		2	contractor4@gmail.com	$2y$12$NG9.G1XNKTudy7lF0ZNzGepq3BHy/xk93P/ehDu//VvkWAtHyJuM.	1	\N	fEShrJFfMTc:APA91bGiTmRJP7MtkNgTJFQOB4qao7mttYWR05HFUKo3gHu8py4yNOszoZHvPsujM95JwaYw33eVWAWMcw60ERA-GvoPLEgTFOpU8SyI894ylVEiVmhC4Pbb8kphZGyiGWE5HIF6qh2F	ANDROID	 	2020-07-23 14:18:06	\N	C	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	963147258	\N	\N	8215	0	971	963147258	0	0	U	contractor ccc	\N	Dubai	25.2048493	55.2707828		\N
302	Luis Garcia		4	garcy@yopmail.com	$2y$12$Xd/pWL76/nwSfZX4AExQ0.ZkcO4nWt9Q4pqimpUS9J6xwVCu.YZbK	1	\N	s	android	 	2020-08-14 08:44:41	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	1234567890	\N	\N	2999	0	971	1234567890	0	0	U	Luis Garcia	\N	Brother Mavooras Road	9.969772	76.294493		\N
303	Varun Das		4	varun2.a2solution@gmail.com	$2y$12$/19fIX416gCJOtBwmFU26e7nlMopbihZpy0bl0RocrnfCjTjVHir.	1	\N	test_token	ios	 	2020-08-17 08:50:56	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8714427924	\N	\N	1919	0	971	8714427924	0	0	U	Varun Das	\N					\N
304	Varun Das		4	varun3.a2solution@gmail.com	$2y$12$N16UM4Cp3Fb8ZyMNwYujmu0bDGbKmJyBQfhkJy02HPQpcCUvxPgLi	1	\N	test_token	ios	 	2020-08-17 09:21:32	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8714427927	\N	\N	3475	0	971	8714427927	0	0	U	Varun Das	\N					\N
305	Luis Garcia		4	garcia123@yopmail.com	$2y$12$nWoonRCaMSPMySVGZr8dZ.AlX6C145p3LtdtNgbb3Yo9PqXMOrt6W	1	\N	s	android	 	2020-08-18 06:41:14	\N	F	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9809069	\N	\N	1654	0	971	9809069	0	0	U	Luis Garcia	\N	Brother Mavooras Road	9.969772	76.294493		\N
306	Unniraja UnnI		4	unnirajaunni@gmail.com	$2y$12$c1BIevWt0ytrhvTOWkqjueN5pIAvYZnvKi1rIlDduDtyE5Efepipi	1	\N	kjgdjkgkdfjdf	android	 	2020-08-18 07:12:51	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9567230247	\N	\N	4679	0	971	9567230247	0	0	U	Unniraja UnnI	\N	\N	\N	\N		\N
307	joseph Augustine		4	ja@yopmail.com	$2y$12$moYRuDH0DUKtQWT0QeLgzObHjHKtXTWFZZvYcD926wFy7jmMMBS1a	1	\N	test_token	ios	 	2020-08-20 08:38:09	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	11223344	\N	\N	6307	0	971	11223344	0	0	U	joseph Augustine	\N	test_location	9.884656203221558	76.29775274270314		\N
308	Riana  anil		4	riananil2009@gmail.com	$2y$12$e1XAHUFM8Bux0bQjoriNXOyO2lD8y9FZNkmdUDp2UnbwKM1dQ5Ijm	1	\N	eA3hD0YFFEewjHyRZSKn-c:APA91bFmJXxqXUzW5sOjxOecZGibNJ3ngIE3oDi48Q1bk9Z71m8bnr5cBBQ4gSNpKAg9uTnSJVuqjA1EpE9WtW7QrR1HLhTNP_LHHQ0xK6Lp1Wzrxvou593w3xHraebvAYrxTHd6JI44	ios	 	2020-08-22 07:43:18	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	84546646464	\N	\N	7089	0	971	84546646464	0	0	U	Riana  anil	\N	test_location	10.01191632322844	76.32378015759237		\N
309	Alex George		4	varun5.a2solution@gmail.com	$2y$12$/U7EPgWCY.jrVg6khkMaO.bTM4RMVyUrmcLwqgqLNA6iq70qOZdvO	1	\N	fZrr41KJxkxBh7RAJDXUnx:APA91bGtio5-D9uwBuG6CigsqT-n6KzafBVAhGou8gKs9xvpolXf94DXDPU-6wQ2LzNDUBGtWOIn47UkcsFN9qyYGPcPeTSkgKya1ydhp3x4PIrrZmnTpUa5o7a2hvA0UIlmXA2Dv6Ky	ios	 	2020-08-22 10:22:46	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8714427920	\N	\N	7445	0	971	8714427920	0	0	U	Alex George	\N	test_location	11.651757265443075	75.59067544844363		\N
310	Nirupam Singh		4	info@nirupamsingh.com	$2y$12$2nL9H9aGqehyivhFFlQfMu7SMidVy2.0e5CvEcPLFyuKERJf5b3nu	1	\N	eGN9Jy3_dE0wvyF71hdkUQ:APA91bETiaGViCfcSZY4jMpv0zQzHHN3OgJUlevLmyU_xTiymoKABHqqWwVJhJiT0K1WsLxfaLHULWKsOdY3ADA1Zzkzsx46iJHbURlBjwHaf0odZJ4UsyYyFwQY98B1AjpD4MVHSWyY	ios	 	2020-08-23 05:15:06	\N	O	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	509189786	\N	\N	4413	0	971	509189786	0	0	U	Nirupam Singh	\N					\N
311	tojo	paul	4	tojo1@yopmail.com	$2y$12$3N0/vCFrfqb4mdm2CW/Mk.acyRnyQPi2QiU19r0spTMoFDvN7lWOC	1	\N	sdfsdfsdf	ios	 	2020-12-16 08:42:38	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8907777026	\N	\N	2528	0	971	8907777026	0	0	U	\N	\N	\N	\N	\N	\N	18
312	Paru	G	4	paru@gmail.com	$2y$12$ZrHKpVqfeJl0fu8EMvcps.nSK.BN2ijUoDH6LBjHaqdHBGD5LaFBi	1	\N	test_token	ios	 	2020-12-16 13:56:13	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	7894561230	\N	\N	8208	0	971	7894561230	0	0	U	\N	\N	\N	\N	\N	\N	4
313	new	f	4	new@gmail.com	$2y$12$Ob0obefPw3j3nNKsr0fNf.CR.tWxIMsq72vG2LB82qRXynYo6Rzm2	1	\N	test_token	ios	 	2020-12-16 16:34:09	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	1234569870	\N	\N	7719	0	971	1234569870	0	0	U	\N	\N	\N	\N	\N	\N	4
314	a	aa	4	a@a.com	$2y$12$ALKJ9DIJZhOKD2hkXXC7u.yObU.UOU63bytj4CsbGcwAk5k2Ap9Je	1	\N	test_token	ios	 	2020-12-16 16:45:47	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	895624120	\N	\N	7604	0	971	895624120	0	0	U	\N	\N	\N	\N	\N	\N	4
315	www	a	4	q@q.com	$2y$12$EQZWPc5EzXnzBH38jsNKIuh73brbVz7N4/u0UrmpgcdVTEi13G6Je	1	\N	test_token	ios	 	2020-12-16 16:50:35	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	7854621302	\N	\N	6537	0	971	7854621302	0	0	U	\N	\N	\N	\N	\N	\N	4
316	ddd	dddd	4	m@m.com	$2y$12$l4pbKipEDpBZ1rxK4vfMhOjc9/UsNhru8vXg2E5cyvUHTxBqlvuHm	1	\N	test_token	ios	 	2020-12-16 16:54:17	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	7896462130	\N	\N	7255	0	971	7896462130	0	0	U	\N	\N	\N	\N	\N	\N	4
317	Edvg	ddd	4	z@z.com	$2y$12$mlH9/cAEN4Mfb7T4BAeE2eV3VVbgqUvKjCRtBHUyZJvg6xI1kRs5G	1	\N	test_token	ios	 	2020-12-16 17:08:22	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	78954260	\N	\N	3541	0	971	78954260	0	0	U	\N	\N	\N	\N	\N	\N	4
318	we	erst	4	r@h.com	$2y$12$.SpKZSgvfODlKVggHaLxlePszSSU2gDWf6KIO2SLE1nRZAI/0GuFy	1	\N	test_token	ios	 	2020-12-16 17:10:08	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	795624120	\N	\N	7181	0	971	795624120	0	0	U	\N	\N	\N	\N	\N	\N	4
319	we	erst	4	r@h.com	$2y$12$d6.ATNhcLlm.VBkbgWb8HOvdF10RqyJJnmEnORAwbHeRDlN/oQEZ2	1	\N	test_token	ios	 	2020-12-16 17:10:26	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	795624120	\N	\N	5920	0	971	795624120	0	0	U	\N	\N	\N	\N	\N	\N	4
320	tojo	paul	4	a2solution@yopmail.com	$2y$12$1aLfytj11.tE76Ja67.63ew5lv4oMQJr5rsWkI6XYk5Mh9VE1P99C	1	\N	sdfsdfsdf	ios	 	2020-12-19 13:33:24	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	89077770	\N	\N	2600	0	971	89077770	0	0	U	\N	\N	\N	\N	\N	\N	18
321	reo	paul	4	talktoreo@gmail.com	$2y$12$fFqaH3/pRIjGjqMlFkuw1.u4UsRaW3uD3Sfn8nQF0ExwUP4Aesw.K	1	\N	test	ANDROID	 	2020-12-19 14:33:32	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	58698569	\N	\N	3229	0	971	58698569	0	0	U	\N	\N	\N	\N	\N	\N	21
322	hdhd	hdhd	4	ajeshcd@gmail.com	$2y$12$KvPYm2ghgpl22h27CsPRNegfeki1awfLMU3Z/GAhS4OlSxECtJLEe	1	\N	test_token	ios	 	2020-12-19 14:58:08	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	456464646	\N	\N	1272	0	971	456464646	0	0	U	\N	\N	\N	\N	\N	\N	4
323	anu	vinay	4	ananthivinay1@gmail.com	$2y$12$niQzC65Zc7kmyEgChoxMIeWx3lKtpFSnvuZg4KdOuF8BCG34htmvG	1	\N	sdfsdfsdf	android	 	2020-12-23 08:36:40	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9635824710	\N	\N	7287	0	971	9635824710	0	0	U	\N	\N	\N	\N	\N	\N	18
324	anu	vinay	4	ananthivinay@gmail.com	$2y$12$ymSmMmiFziF8AddGBZbrQug7JgNF80Up1aH9GO.mRZEHhShqp2O3y	1	\N	sdfsdfsdf	android	 	2020-12-23 08:38:25	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9635824710	\N	\N	4258	0	971	9635824710	0	0	U	\N	\N	\N	\N	\N	\N	18
325	anu	vinay	4	ananthiexport@gmail.com	$2y$12$gbrnCLqDs32krSFELK2tSe6O6wVXz4immgsIkdbsj2S7w49HbbWoC	1	\N	sdsdsd	android	 	2020-12-23 09:26:33	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9635847210	\N	\N	9696	0	971	9635847210	0	0	U	\N	\N	\N	\N	\N	\N	18
326	Lakshmi	Sarath	4	lakshmi.a2solution@gmail.com	$2y$12$kAtLMQN7rYw75AphllQbqOTT5Dki2so3TmaCKjjiYObX2ylD7xEBa	1	\N	test_token	ios	 	2020-12-23 13:57:11	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9633440360	\N	\N	3300	0	971	9633440360	0	0	U	\N	\N	\N	\N	\N	\N	4
327	Aswin	ks	4	aswin.a2solution@gmail.com	$2y$12$SUxDiUbIyTp/FVvVSUqbb.qNKa7JB/QReW4Vxek80bFhImL3UXwhO	1	\N	test	ANDROID	 	2020-12-23 14:14:34	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8089584944	\N	\N	2212	0	971	8089584944	0	0	U	\N	\N	\N	\N	\N	\N	21
328	Riana	anil	4	riananil2009@gmail.com	$2y$12$nbFHkMjGB4NEul0ovKsxr.2qHDL/4JXhpoIKRNggsnOOzcM6KeUyO	1	\N	test_token	ios	 	2020-12-26 02:39:34	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8754546	\N	\N	7439	0	971	8754546	0	0	U	\N	\N	\N	\N	\N	\N	4
329	hahah	gah	4	a@a.com	$2y$12$U4O4Pjpdxdcj/Yn0UkFUo.lnWre/mc7ilDSyPPE3p6iFk.ii5C4Sm	1	\N	test_token	ios	 	2020-12-27 15:33:58	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	5454545	\N	\N	5947	0	971	5454545	0	0	U	\N	\N	\N	\N	\N	\N	4
330	tojo	paul	4	ananthiexport@gmail.com	$2y$12$yHsNqnbCDCuD1q/u6RWvVeGTnmlXMn39r7KyXaP4LMSRG4LRQ70li	1	\N	sdfsdfsdf	ios	 	2020-12-28 08:24:27	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9658321047	\N	\N	3587	0	971	9658321047	0	0	U	\N	\N	\N	\N	\N	\N	18
331	tojo	paul	4	ananthiexport@gmail.com	$2y$12$YBiSCZf8jNCtDyXAW/.KyuqkHMoyxyaN5yWMxCFNtp9Y0ugOPGxSy	1	\N	sdfsdfsdf	ios	 	2020-12-28 08:25:49	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9658321047	\N	\N	2826	0	971	9658321047	0	0	U	\N	\N	\N	\N	\N	\N	18
332	anu	vinay	4	ananthiexport@gmail.com	$2y$12$gmGTs/D4QArzecvROD/n2OgrkKIZk0g5B/0yhDeGubzeZBaEee9ke	1	\N	sdfsdfsdf	ios	 	2020-12-28 15:32:42	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9658321047	\N	\N	5149	0	971	9658321047	0	0	U	\N	\N	\N	\N	\N	\N	18
333	Nirvedh	Sarath	4	nirvedh@gmail.com	$2y$12$owI8ez2Jfd8Dr7YraH.JveFY5458Ij5AWQ8/DsinrWVS51M2/g9ou	1	\N	test_token	ios	 	2020-12-29 12:12:54	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	98562302	\N	\N	9878	0	971	98562302	0	0	U	\N	\N	\N	\N	\N	\N	4
334	Dheeraj	M	4	dmv@yopmail.com	$2y$12$7CssetJZLvJS10p3ODuJm.JHimR9f24zAs5UwF7Sutp9sACuLdqqC	1	\N	test_token	ios	 	2020-12-29 14:01:04	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8089332181	\N	\N	4807	0	971	8089332181	0	0	U	\N	\N	\N	\N	\N	\N	4
335	Test	User	4	test@yopmail.com	$2y$12$0WU17HqLd0UntNiub857a.dYNqKBXmIP9A43864RtvWg5FviLjh5m	1	\N	eltO2O_lrUmjpC9oEWW04x:APA91bEdekeeG-sMRMxJ11gYmCSab1XwOgdB7ipH0iGxM74eqiaJhIHNF9mHu6EGJp1yNZqNSbu3Up4GdfBNQz4m73YtkLUPAhRXkp96x8QU5D5cnfS15RNkZE0WNgfQ9HNCIzv3NcFH	ios	 	2020-12-31 07:40:39	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8089332181	\N	\N	6640	0	971	8089332181	0	0	U	\N	\N	\N	\N	\N	\N	4
336	Riana	anil	4	riananil2009@gmail.com	$2y$12$PTpKDw4xZ3abtJERoBxpuuRs0.7Rq8iD7KiDskc/5sAOHCV8nJZGm	1	\N	dv4KIxhvnkv-jE9jPdv_nC:APA91bH3n_A6O3SvRk-pduk8lUuFajZ0LnoCAClY42MBgEmP-mIVEKR7Z17vGRCOFiJ9ERG3Ck6if8I2YcO1h84RxnbFv7-TJggiYt6uE4-gGLDx82y7utIEpnAZNN3qqjjslWOJXX39	ios	 	2020-12-31 10:13:35	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	545464634	\N	\N	3587	0	971	545464634	0	0	U	\N	\N	\N	\N	\N	\N	4
337	anu	vinay	4	ananthiexport@gmail.com	$2y$12$.5ofMMzdArHJSiqaqjgDyecwZXeg1oc.LUvc4FHdJ1Hko/9nMCVZi	1	\N	sdfsdfsdf	ios	 	2020-12-31 10:21:47	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9658321234	\N	\N	7921	0	971	9658321234	0	0	U	\N	\N	\N	\N	\N	\N	18
338	hdhdj	hdhd	4	a@a.com	$2y$12$aol5KoSpqMSI5lyxSquLU.tkvlt5mfiz7Py6tV0VPKhumynxkHkIq	1	\N	e6jURZoBDUt3vpyTz9jDaM:APA91bEIXD2JxF9x5WCIgQ_C16TNIpYQw6kdlwfGX6bAB_I_BmZ8kdGsa5380ObqW149rbbyKxROxYFas9u6LjoInYjKbD2h_5PDBE5HJFIuOEJcUeTTEvESP0aSf8497wJWPNz9PYor	ios	 	2021-01-01 13:53:24	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	5454545	\N	\N	1111	0	971	5454545	0	0	U	\N	\N	\N	\N	\N	\N	4
339	Test	Test	4	test@test.com	$2y$12$4lF2XnONXPDDYf/XxA8OCumbUiWaMA0tD8sOX.MZ7juz/5QmdoPKS	1	\N	eBZEK6C-eEnip_dLC46lro:APA91bGRE0gtr4t2aUAwFem9_5ODDrHssq2ESQCIoLhS-NedjScxnADEEZDbVcOyy2Dx5aTAKMFx7cJfpfPeDIbA7kumGJP4bco1rZO3wJsjzo2edb4iXMmFkJKG-fSc3Zvmgb_E61hB	ios	 	2021-01-01 13:55:57	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	850569699	\N	\N	1111	0	971	850569699	0	0	U	\N	\N	\N	\N	\N	\N	4
340	qwerty	q	4	qwerty@yopmail.com	$2y$12$XzBz/Ev9jnPcvvGOAwi2PO4mBmXO1btTfPCREtIS.8I0wogCLPzG6	1	\N	sdfsdfsdf	ios	 	2021-01-01 13:57:43	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	89077755858	\N	\N	1111	0	971	89077755858	0	0	U	\N	\N	\N	\N	\N	\N	18
341	Test	account	4	test@account.com	$2y$12$kYlF4xIyBTiTZaTt.XodAuc12DwzHinEs06/wxeZPiXvX4SLEbBhi	1	\N	dN31ImDV6EfGlJizBrlXOz:APA91bHFYW9wESZLSQOuakC-CYOdYPtMGfSaez9wwr15Mzvs6qyhofaghnl9T80EEj40Fl2-V35HAJDltvLdl1jW3-oSzFk42CUBlh9tz-7aCfzFsGsxnQ8Ca9O5jAoTiUoONTpMFuoA	ios	 	2021-01-01 14:09:19	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	8089656565	\N	\N	1111	0	971	8089656565	0	0	U	\N	\N	\N	\N	\N	\N	21
342	gags	bg	4	b@b.com	$2y$12$/./u8elByC9YQQsig2xiYelL5wJNBHyv4TB9dWHNnQTSyRPQsDK/q	1	\N	fo-SBZ0CW0zajXIX4Dr-tb:APA91bEvBTN-3AI8Z4CyCJ1SScpS5rV5lIUWAdMzHcrLuH5iQCw-PlzKlAQ_-3PCvec_s5e-QUN_IaDOs9gi8QcfbfL42eV1uVvT2ok9aWk8Ni1TJhapf1Km1lByD1TXQhgGo4PWIR6f	ios	 	2021-01-01 15:29:47	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	545454	\N	\N	1111	0	971	545454	0	0	U	\N	\N	\N	\N	\N	\N	21
343	Unniraja	P	4	unniraja.a2solution123@gmail.com	$2y$12$Xfk/oHWCK9K6o8fu6GKHfeq1M.Ul.NrdNI/IEMby.1NG9GNSLVGZ6	1	\N	test	ANDROID	 	2021-01-05 13:20:52	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9567230247	\N	\N	1111	0	971	9567230247	0	0	U	\N	\N	\N	\N	\N	\N	18
344	Unniraja	P	4	unniraja.a2solution123@gmail.com	$2y$12$4pKYJOzopRBLFpKmihuLsOkennDaid3N.cG.wKnKl3kAGz18D7Ecq	1	\N	test	ANDROID	 	2021-01-05 13:29:52	\N	V	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	971	9567230247	\N	\N	1111	0	971	9567230247	0	0	U	\N	\N	\N	\N	\N	\N	18
\.


--
-- Name: user_table_temp_temp_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('user_table_temp_temp_user_id_seq', 344, true);


--
-- Data for Name: user_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY user_type (user_type_id, user_type_name_eng, user_type_name_arb, user_type_status) FROM stdin;
1	User	User	1
2	Branch	Branch	1
1	User	User	1
2	Branch	Branch	1
\.


--
-- Name: user_type_user_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('user_type_user_type_id_seq', 1, false);


--
-- Name: user_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('user_user_id_seq', 470, true);


--
-- Data for Name: vat_percentage; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY vat_percentage (vat_id, vat_perc, status, vat_added_date, included_in_price) FROM stdin;
1	5	1	2018-08-14 00:00:00	1
1	5	1	2018-08-14 00:00:00	1
\.


--
-- Name: vat_percentage_vat_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('vat_percentage_vat_id_seq', 1, true);


--
-- Data for Name: vehicle_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY vehicle_category (vehicle_category_id, vehicle_category_name, vehicle_category_parent_id, vehicle_category_status, vehicle_category_language_code, vehicle_category_created_at, vehicle_type_id) FROM stdin;
2	Apartment	0	1	1	2021-11-01 12:27:18	0
1	Villa	0	1	1	2021-11-01 12:29:55	0
4	Pent House	0	1	1	2021-11-01 12:30:26	0
3	Town House	0	1	1	2021-11-01 12:30:37	0
5	Courtyard	0	1	1	2021-11-02 09:41:55	0
6	Studio	0	1	1	2021-11-02 09:57:31	0
7	Resort 	0	1	1	2021-11-04 04:50:41	0
8	Building	0	1	1	2021-11-09 11:31:44	0
\.


--
-- Data for Name: vehicle_category_list; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY vehicle_category_list (list_id, car_id, vehicle_category_id) FROM stdin;
1	112	1
2	113	2
3	114	4
4	115	3
5	116	1
6	119	1
8	121	1
9	121	6
10	122	2
11	122	5
15	124	3
16	123	9
17	123	10
18	120	4
24	125	1
25	125	7
32	127	4
33	127	10
34	128	3
39	126	2
40	126	8
\.


--
-- Name: vehicle_category_list_list_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('vehicle_category_list_list_id_seq', 40, true);


--
-- Name: vehicle_category_vehicle_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('vehicle_category_vehicle_category_id_seq', 8, true);


--
-- Data for Name: vehicle_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY vehicle_type (id, vehicle_type, language_type) FROM stdin;
1	benz	1
1	Ã˜Â¨Ã™â€ Ã˜Â²	2
1	benz	1
1	Ã˜Â¨Ã™â€ Ã˜Â²	2
\.


--
-- Data for Name: vehicle_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY vehicle_types (vehicle_type_id, vehicle_type_name, vehicle_created_on, vehicle_type_name_arabic, vehicle_status, vehicle_uid) FROM stdin;
1	Buy	2021-04-28 00:00:00	Buy	1	BUY
2	Rent	2021-04-28 00:00:00	Rent	1	RENT
3	Sale	2021-04-28 00:00:00	Sell	1	SELL
\.


--
-- Name: vehicle_types_vehicle_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('vehicle_types_vehicle_type_id_seq', 1, false);


--
-- Data for Name: vehicle_year; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY vehicle_year (year_id, vehicle_year, status, created_date_time) FROM stdin;
1	2000	1	2021-06-28 05:54:20
2	2001	1	2021-06-28 05:54:28
3	2002	1	2021-06-28 05:54:39
4	2003	1	2021-06-28 05:54:47
5	2004	1	2021-06-28 05:54:54
6	2005	1	2021-06-28 05:55:02
7	2006	1	2021-06-28 05:55:14
8	2007	1	2021-06-28 05:55:20
9	2008	1	2021-06-28 05:55:28
10	2009	1	2021-06-28 05:55:36
11	2010	1	2021-06-28 05:55:45
12	2011	1	2021-06-28 05:55:52
13	2012	1	2021-06-28 05:56:00
14	2013	1	2021-06-28 05:56:07
15	2014	1	2021-06-28 05:56:14
16	2015	1	2021-06-28 05:56:21
17	2016	1	2021-06-28 05:56:28
18	2017	1	2021-06-28 05:56:37
19	2018	1	2021-06-28 05:56:44
20	2019	1	2021-06-28 05:56:52
21	2020	1	2021-06-28 05:56:59
22	2021	1	2021-06-28 05:57:06
23	2022	1	2021-06-28 05:57:13
\.


--
-- Name: vehicle_year_year_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('vehicle_year_year_id_seq', 23, true);


--
-- Data for Name: vendor_stores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY vendor_stores (vendor_user_id, store_name_english, store_name_arabic, address, phone, email, location, latitude, longitude, store_status, created_at, updated_at, street, about_store_arabic, about_store_english, building, dial_code, vendor_store_id) FROM stdin;
323	First Store	First store arabic	address	9847823379	sooraj.a4solution@gmail.com	Thodure, France	45.316429	5.168507000000001	1	2010-08-20 13:56:53	2020-08-10 13:56:53	street	about store arabic	about store	66 A	971-	1
323	Second Store	First store arabic	address	9857823379	sooraj.a5solution@gmail.com	53 Montee de la Bourgeat, 38260 Thodure, France	45.316429	5.168507000000001	1	2010-08-20 13:57:13	2020-08-21 06:49:51	street	about store arabic	about store	66 A	971-	2
377	store1	store1	address	3576723324	store1@gmail.com	Office furniture Dubai - Al Safa St - Dubai - United Arab Emirates	25.2028506	55.2716243	1	2020-08-21 08:09:08	2020-08-21 08:09:08	address	about store here	about store here	66 A	971-	3
377	store1	stor	test	234662234	store2@gmail.com	Al Safa St - Dubai - United Arab Emirates			1	2020-08-21 08:10:07	2020-08-21 08:10:07	test	asdasdasdasd basdasdas	asdasdasdsdasdasda	66 A	971-	4
389	Navis Store	Navis Store	sssssfsa sff	3453535	navisanil@gmail.com	Algeria Street 9 2 - Al Mizhar - Dubai - United Arab Emirates	25.23710180058141	55.42460859374998	1	2020-08-21 11:08:11	2020-08-21 11:08:11	sss	sfsfsfsfssddasd	Loskjfkjsflasf	sss	971-	5
389	Navis Store1	sfsdfsdf	dfgdfgdfg dfg dgdfgd	4545754747	navisanil202@gmail.com	Al Safa St - Dubai - United Arab Emirates			1	2020-08-21 11:09:13	2020-08-21 11:09:13	dfgdgd	dgd gdfgdfg	ddgdgdg gdgdgd	dfgdgf	971-	6
\.


--
-- Name: vendor_stores_vendor_store_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('vendor_stores_vendor_store_id_seq', 6, true);


--
-- Data for Name: wallet_token; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY wallet_token (wallet_token_id, card_number, expiry_month, expiry_year, token_number, card_type, token_date, token_amount, user_id, card_number_org, card_cvv, profile_id, token_updated_date) FROM stdin;
\.


--
-- Name: wallet_token_wallet_token_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('wallet_token_wallet_token_id_seq', 1, false);


--
-- Data for Name: wheels; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY wheels (wheel_id, wheel_name, wheel_status, wheel_created, wheel_language_code, vehicle_type) FROM stdin;
1	4 Wheels	1	2021-05-05 04:11:33	1	1
1	4 Wheels	1	2021-05-05 04:11:33	2	1
2	2 Wheels	1	2021-05-05 04:11:48	1	2
2	2 Wheels	1	2021-05-05 04:11:48	2	2
3	3 Wheels	1	2021-05-05 04:12:03	1	2
3	3 Wheels	1	2021-05-05 04:12:03	2	2
4	6 Wheels	1	2021-05-05 04:12:23	1	3
4	6 Wheels	1	2021-05-05 04:12:23	2	3
5	10 Wheels	1	2021-05-05 04:12:39	1	3
5	10 Wheels	1	2021-05-05 04:12:39	2	3
6	12 Wheels	1	2021-05-05 04:12:53	1	3
6	12 Wheels	1	2021-05-05 04:12:53	2	3
7	14 Wheels	1	2021-05-05 04:13:06	1	3
7	14 Wheels	1	2021-05-05 04:13:06	2	3
\.


--
-- Name: wheels_wheel_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('wheels_wheel_id_seq', 1, false);


--
-- Data for Name: witdrawal; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY witdrawal (witdrawal_id, order_block_id, witdrawal_status, witdrawal_request_date, witdrawal_response_date) FROM stdin;
\.


--
-- Name: witdrawal_witdrawal_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('witdrawal_witdrawal_id_seq', 1, false);


--
-- Data for Name: youtube_video; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY youtube_video (video_id, youtube_video_link, youtube_video_id, status, created_date) FROM stdin;
1	https://www.youtube.com/watch?v=cFSuUwivcEk	cFSuUwivcEk	1	2021-10-28 09:22:38
2	https://www.youtube.com/watch?v=uwvK1taYYSQ	uwvK1taYYSQ	1	2021-10-28 09:23:21
3	https://www.youtube.com/watch?v=wsepA1cHJLQ	wsepA1cHJLQ	1	2021-10-28 09:23:53
\.


--
-- Name: youtube_video_video_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('youtube_video_video_id_seq', 7, true);


--
-- Name: public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON SCHEMA public FROM postgres;
GRANT ALL ON SCHEMA public TO postgres;
GRANT ALL ON SCHEMA public TO PUBLIC;


--
-- Name: account_delete_request; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE account_delete_request FROM PUBLIC;
REVOKE ALL ON TABLE account_delete_request FROM postgres;
GRANT ALL ON TABLE account_delete_request TO postgres;


--
-- Name: account_delete_request_request_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE account_delete_request_request_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE account_delete_request_request_id_seq FROM postgres;
GRANT ALL ON SEQUENCE account_delete_request_request_id_seq TO postgres;


--
-- Name: action_master; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE action_master FROM PUBLIC;
REVOKE ALL ON TABLE action_master FROM postgres;
GRANT ALL ON TABLE action_master TO postgres;


--
-- Name: action_master_action_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE action_master_action_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE action_master_action_id_seq FROM postgres;
GRANT ALL ON SEQUENCE action_master_action_id_seq TO postgres;


--
-- Name: admin_audit_trial; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE admin_audit_trial FROM PUBLIC;
REVOKE ALL ON TABLE admin_audit_trial FROM postgres;
GRANT ALL ON TABLE admin_audit_trial TO postgres;


--
-- Name: admin_audit_trial_audit_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE admin_audit_trial_audit_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE admin_audit_trial_audit_id_seq FROM postgres;
GRANT ALL ON SEQUENCE admin_audit_trial_audit_id_seq TO postgres;


--
-- Name: admin_basics; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE admin_basics FROM PUBLIC;
REVOKE ALL ON TABLE admin_basics FROM postgres;
GRANT ALL ON TABLE admin_basics TO postgres;


--
-- Name: admin_basics_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE admin_basics_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE admin_basics_id_seq FROM postgres;
GRANT ALL ON SEQUENCE admin_basics_id_seq TO postgres;


--
-- Name: admin_menu; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE admin_menu FROM PUBLIC;
REVOKE ALL ON TABLE admin_menu FROM postgres;
GRANT ALL ON TABLE admin_menu TO postgres;


--
-- Name: admin_menu_admin_menu_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE admin_menu_admin_menu_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE admin_menu_admin_menu_id_seq FROM postgres;
GRANT ALL ON SEQUENCE admin_menu_admin_menu_id_seq TO postgres;


--
-- Name: admin_user; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE admin_user FROM PUBLIC;
REVOKE ALL ON TABLE admin_user FROM postgres;
GRANT ALL ON TABLE admin_user TO postgres;


--
-- Name: admin_user_admin_user_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE admin_user_admin_user_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE admin_user_admin_user_seq FROM postgres;
GRANT ALL ON SEQUENCE admin_user_admin_user_seq TO postgres;


--
-- Name: amenities; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE amenities FROM PUBLIC;
REVOKE ALL ON TABLE amenities FROM postgres;
GRANT ALL ON TABLE amenities TO postgres;


--
-- Name: amenities_amenities_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE amenities_amenities_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE amenities_amenities_id_seq FROM postgres;
GRANT ALL ON SEQUENCE amenities_amenities_id_seq TO postgres;


--
-- Name: api_currency_values; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE api_currency_values FROM PUBLIC;
REVOKE ALL ON TABLE api_currency_values FROM postgres;
GRANT ALL ON TABLE api_currency_values TO postgres;


--
-- Name: api_currency_values_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE api_currency_values_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE api_currency_values_id_seq FROM postgres;
GRANT ALL ON SEQUENCE api_currency_values_id_seq TO postgres;


--
-- Name: app_homer_offer_popup; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE app_homer_offer_popup FROM PUBLIC;
REVOKE ALL ON TABLE app_homer_offer_popup FROM postgres;
GRANT ALL ON TABLE app_homer_offer_popup TO postgres;


--
-- Name: app_user; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE app_user FROM PUBLIC;
REVOKE ALL ON TABLE app_user FROM postgres;
GRANT ALL ON TABLE app_user TO postgres;


--
-- Name: app_user_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE app_user_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE app_user_id_seq FROM postgres;
GRANT ALL ON SEQUENCE app_user_id_seq TO postgres;


--
-- Name: architect_request; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE architect_request FROM PUBLIC;
REVOKE ALL ON TABLE architect_request FROM postgres;
GRANT ALL ON TABLE architect_request TO postgres;


--
-- Name: architect_request_images; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE architect_request_images FROM PUBLIC;
REVOKE ALL ON TABLE architect_request_images FROM postgres;
GRANT ALL ON TABLE architect_request_images TO postgres;


--
-- Name: architect_request_images_request_image_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE architect_request_images_request_image_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE architect_request_images_request_image_id_seq FROM postgres;
GRANT ALL ON SEQUENCE architect_request_images_request_image_id_seq TO postgres;


--
-- Name: architect_request_request_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE architect_request_request_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE architect_request_request_id_seq FROM postgres;
GRANT ALL ON SEQUENCE architect_request_request_id_seq TO postgres;


--
-- Name: article_type; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE article_type FROM PUBLIC;
REVOKE ALL ON TABLE article_type FROM postgres;
GRANT ALL ON TABLE article_type TO postgres;


--
-- Name: article_type_article_type_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE article_type_article_type_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE article_type_article_type_id_seq FROM postgres;
GRANT ALL ON SEQUENCE article_type_article_type_id_seq TO postgres;


--
-- Name: articles; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE articles FROM PUBLIC;
REVOKE ALL ON TABLE articles FROM postgres;
GRANT ALL ON TABLE articles TO postgres;


--
-- Name: articles_social; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE articles_social FROM PUBLIC;
REVOKE ALL ON TABLE articles_social FROM postgres;
GRANT ALL ON TABLE articles_social TO postgres;


--
-- Name: articles_type_social; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE articles_type_social FROM PUBLIC;
REVOKE ALL ON TABLE articles_type_social FROM postgres;
GRANT ALL ON TABLE articles_type_social TO postgres;


--
-- Name: attribute; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE attribute FROM PUBLIC;
REVOKE ALL ON TABLE attribute FROM postgres;
GRANT ALL ON TABLE attribute TO postgres;


--
-- Name: attribute_attribute_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE attribute_attribute_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE attribute_attribute_id_seq FROM postgres;
GRANT ALL ON SEQUENCE attribute_attribute_id_seq TO postgres;


--
-- Name: attribute_category_map; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE attribute_category_map FROM PUBLIC;
REVOKE ALL ON TABLE attribute_category_map FROM postgres;
GRANT ALL ON TABLE attribute_category_map TO postgres;


--
-- Name: attribute_category_map_attribute_category_map_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE attribute_category_map_attribute_category_map_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE attribute_category_map_attribute_category_map_id_seq FROM postgres;
GRANT ALL ON SEQUENCE attribute_category_map_attribute_category_map_id_seq TO postgres;


--
-- Name: attribute_category_map_attribute_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE attribute_category_map_attribute_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE attribute_category_map_attribute_id_seq FROM postgres;
GRANT ALL ON SEQUENCE attribute_category_map_attribute_id_seq TO postgres;


--
-- Name: attribute_category_map_category_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE attribute_category_map_category_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE attribute_category_map_category_id_seq FROM postgres;
GRANT ALL ON SEQUENCE attribute_category_map_category_id_seq TO postgres;


--
-- Name: attribute_type; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE attribute_type FROM PUBLIC;
REVOKE ALL ON TABLE attribute_type FROM postgres;
GRANT ALL ON TABLE attribute_type TO postgres;


--
-- Name: attribute_type_attribute_type_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE attribute_type_attribute_type_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE attribute_type_attribute_type_id_seq FROM postgres;
GRANT ALL ON SEQUENCE attribute_type_attribute_type_id_seq TO postgres;


--
-- Name: attribute_values; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE attribute_values FROM PUBLIC;
REVOKE ALL ON TABLE attribute_values FROM postgres;
GRANT ALL ON TABLE attribute_values TO postgres;


--
-- Name: attribute_values_attribute_values_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE attribute_values_attribute_values_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE attribute_values_attribute_values_id_seq FROM postgres;
GRANT ALL ON SEQUENCE attribute_values_attribute_values_id_seq TO postgres;


--
-- Name: bank_master; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE bank_master FROM PUBLIC;
REVOKE ALL ON TABLE bank_master FROM postgres;
GRANT ALL ON TABLE bank_master TO postgres;


--
-- Name: bank_master_bank_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE bank_master_bank_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE bank_master_bank_id_seq FROM postgres;
GRANT ALL ON SEQUENCE bank_master_bank_id_seq TO postgres;


--
-- Name: bank_offers; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE bank_offers FROM PUBLIC;
REVOKE ALL ON TABLE bank_offers FROM postgres;
GRANT ALL ON TABLE bank_offers TO postgres;


--
-- Name: bank_offers_offer_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE bank_offers_offer_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE bank_offers_offer_id_seq FROM postgres;
GRANT ALL ON SEQUENCE bank_offers_offer_id_seq TO postgres;


--
-- Name: banner_images; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE banner_images FROM PUBLIC;
REVOKE ALL ON TABLE banner_images FROM postgres;
GRANT ALL ON TABLE banner_images TO postgres;


--
-- Name: banner_images_app; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE banner_images_app FROM PUBLIC;
REVOKE ALL ON TABLE banner_images_app FROM postgres;
GRANT ALL ON TABLE banner_images_app TO postgres;


--
-- Name: banner_images_app_bi_type_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE banner_images_app_bi_type_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE banner_images_app_bi_type_id_seq FROM postgres;
GRANT ALL ON SEQUENCE banner_images_app_bi_type_id_seq TO postgres;


--
-- Name: bidding; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE bidding FROM PUBLIC;
REVOKE ALL ON TABLE bidding FROM postgres;
GRANT ALL ON TABLE bidding TO postgres;


--
-- Name: bidding_bidding_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE bidding_bidding_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE bidding_bidding_id_seq FROM postgres;
GRANT ALL ON SEQUENCE bidding_bidding_id_seq TO postgres;


--
-- Name: body_conditions; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE body_conditions FROM PUBLIC;
REVOKE ALL ON TABLE body_conditions FROM postgres;
GRANT ALL ON TABLE body_conditions TO postgres;


--
-- Name: boq_design_architect; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE boq_design_architect FROM PUBLIC;
REVOKE ALL ON TABLE boq_design_architect FROM postgres;
GRANT ALL ON TABLE boq_design_architect TO postgres;


--
-- Name: boq_design_architect_architect_upload_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE boq_design_architect_architect_upload_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE boq_design_architect_architect_upload_id_seq FROM postgres;
GRANT ALL ON SEQUENCE boq_design_architect_architect_upload_id_seq TO postgres;


--
-- Name: boq_uploads; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE boq_uploads FROM PUBLIC;
REVOKE ALL ON TABLE boq_uploads FROM postgres;
GRANT ALL ON TABLE boq_uploads TO postgres;


--
-- Name: boq_uploads_boq_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE boq_uploads_boq_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE boq_uploads_boq_id_seq FROM postgres;
GRANT ALL ON SEQUENCE boq_uploads_boq_id_seq TO postgres;


--
-- Name: boq_uploads_doc; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE boq_uploads_doc FROM PUBLIC;
REVOKE ALL ON TABLE boq_uploads_doc FROM postgres;
GRANT ALL ON TABLE boq_uploads_doc TO postgres;


--
-- Name: boq_uploads_doc_boq_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE boq_uploads_doc_boq_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE boq_uploads_doc_boq_id_seq FROM postgres;
GRANT ALL ON SEQUENCE boq_uploads_doc_boq_id_seq TO postgres;


--
-- Name: brand; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE brand FROM PUBLIC;
REVOKE ALL ON TABLE brand FROM postgres;
GRANT ALL ON TABLE brand TO postgres;


--
-- Name: brand_slider_images_app; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE brand_slider_images_app FROM PUBLIC;
REVOKE ALL ON TABLE brand_slider_images_app FROM postgres;
GRANT ALL ON TABLE brand_slider_images_app TO postgres;


--
-- Name: brandbanner_images_app; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE brandbanner_images_app FROM PUBLIC;
REVOKE ALL ON TABLE brandbanner_images_app FROM postgres;
GRANT ALL ON TABLE brandbanner_images_app TO postgres;


--
-- Name: brandbanner_images_app_bi_type_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE brandbanner_images_app_bi_type_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE brandbanner_images_app_bi_type_id_seq FROM postgres;
GRANT ALL ON SEQUENCE brandbanner_images_app_bi_type_id_seq TO postgres;


--
-- Name: bulk_notifications; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE bulk_notifications FROM PUBLIC;
REVOKE ALL ON TABLE bulk_notifications FROM postgres;
GRANT ALL ON TABLE bulk_notifications TO postgres;


--
-- Name: bulk_notifications_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE bulk_notifications_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE bulk_notifications_id_seq FROM postgres;
GRANT ALL ON SEQUENCE bulk_notifications_id_seq TO postgres;


--
-- Name: buy_a_car; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE buy_a_car FROM PUBLIC;
REVOKE ALL ON TABLE buy_a_car FROM postgres;
GRANT ALL ON TABLE buy_a_car TO postgres;


--
-- Name: buy_a_car_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE buy_a_car_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE buy_a_car_id_seq FROM postgres;
GRANT ALL ON SEQUENCE buy_a_car_id_seq TO postgres;


--
-- Name: buynow_cart; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE buynow_cart FROM PUBLIC;
REVOKE ALL ON TABLE buynow_cart FROM postgres;
GRANT ALL ON TABLE buynow_cart TO postgres;


--
-- Name: buynow_cart_cart_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE buynow_cart_cart_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE buynow_cart_cart_id_seq FROM postgres;
GRANT ALL ON SEQUENCE buynow_cart_cart_id_seq TO postgres;


--
-- Name: campaigns; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE campaigns FROM PUBLIC;
REVOKE ALL ON TABLE campaigns FROM postgres;
GRANT ALL ON TABLE campaigns TO postgres;


--
-- Name: campaigns_campaigns_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE campaigns_campaigns_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE campaigns_campaigns_id_seq FROM postgres;
GRANT ALL ON SEQUENCE campaigns_campaigns_id_seq TO postgres;


--
-- Name: car_body_type; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE car_body_type FROM PUBLIC;
REVOKE ALL ON TABLE car_body_type FROM postgres;
GRANT ALL ON TABLE car_body_type TO postgres;


--
-- Name: car_extras; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE car_extras FROM PUBLIC;
REVOKE ALL ON TABLE car_extras FROM postgres;
GRANT ALL ON TABLE car_extras TO postgres;


--
-- Name: car_extras_car_extras_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE car_extras_car_extras_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE car_extras_car_extras_id_seq FROM postgres;
GRANT ALL ON SEQUENCE car_extras_car_extras_id_seq TO postgres;


--
-- Name: car_features; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE car_features FROM PUBLIC;
REVOKE ALL ON TABLE car_features FROM postgres;
GRANT ALL ON TABLE car_features TO postgres;


--
-- Name: car_features_list; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE car_features_list FROM PUBLIC;
REVOKE ALL ON TABLE car_features_list FROM postgres;
GRANT ALL ON TABLE car_features_list TO postgres;


--
-- Name: car_features_list_car_feature_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE car_features_list_car_feature_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE car_features_list_car_feature_id_seq FROM postgres;
GRANT ALL ON SEQUENCE car_features_list_car_feature_id_seq TO postgres;


--
-- Name: car_image; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE car_image FROM PUBLIC;
REVOKE ALL ON TABLE car_image FROM postgres;
GRANT ALL ON TABLE car_image TO postgres;


--
-- Name: car_image_car_image_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE car_image_car_image_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE car_image_car_image_id_seq FROM postgres;
GRANT ALL ON SEQUENCE car_image_car_image_id_seq TO postgres;


--
-- Name: car_models; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE car_models FROM PUBLIC;
REVOKE ALL ON TABLE car_models FROM postgres;
GRANT ALL ON TABLE car_models TO postgres;


--
-- Name: car_property_master; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE car_property_master FROM PUBLIC;
REVOKE ALL ON TABLE car_property_master FROM postgres;
GRANT ALL ON TABLE car_property_master TO postgres;


--
-- Name: car_property_master_property_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE car_property_master_property_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE car_property_master_property_id_seq FROM postgres;
GRANT ALL ON SEQUENCE car_property_master_property_id_seq TO postgres;


--
-- Name: car_specs; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE car_specs FROM PUBLIC;
REVOKE ALL ON TABLE car_specs FROM postgres;
GRANT ALL ON TABLE car_specs TO postgres;


--
-- Name: car_specs_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE car_specs_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE car_specs_id_seq FROM postgres;
GRANT ALL ON SEQUENCE car_specs_id_seq TO postgres;


--
-- Name: cars; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE cars FROM PUBLIC;
REVOKE ALL ON TABLE cars FROM postgres;
GRANT ALL ON TABLE cars TO postgres;


--
-- Name: cars_car_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE cars_car_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE cars_car_id_seq FROM postgres;
GRANT ALL ON SEQUENCE cars_car_id_seq TO postgres;


--
-- Name: cart; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE cart FROM PUBLIC;
REVOKE ALL ON TABLE cart FROM postgres;
GRANT ALL ON TABLE cart TO postgres;


--
-- Name: cart_cart_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE cart_cart_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE cart_cart_id_seq FROM postgres;
GRANT ALL ON SEQUENCE cart_cart_id_seq TO postgres;


--
-- Name: cart_user_attribute_value; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE cart_user_attribute_value FROM PUBLIC;
REVOKE ALL ON TABLE cart_user_attribute_value FROM postgres;
GRANT ALL ON TABLE cart_user_attribute_value TO postgres;


--
-- Name: cart_user_attribute_value_cart_user_attribute_value_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE cart_user_attribute_value_cart_user_attribute_value_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE cart_user_attribute_value_cart_user_attribute_value_id_seq FROM postgres;
GRANT ALL ON SEQUENCE cart_user_attribute_value_cart_user_attribute_value_id_seq TO postgres;


--
-- Name: cash_point_transaction; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE cash_point_transaction FROM PUBLIC;
REVOKE ALL ON TABLE cash_point_transaction FROM postgres;
GRANT ALL ON TABLE cash_point_transaction TO postgres;


--
-- Name: cash_point_transaction_cp_transaction_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE cash_point_transaction_cp_transaction_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE cash_point_transaction_cp_transaction_id_seq FROM postgres;
GRANT ALL ON SEQUENCE cash_point_transaction_cp_transaction_id_seq TO postgres;


--
-- Name: cash_points; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE cash_points FROM PUBLIC;
REVOKE ALL ON TABLE cash_points FROM postgres;
GRANT ALL ON TABLE cash_points TO postgres;


--
-- Name: cash_points_cash_points_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE cash_points_cash_points_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE cash_points_cash_points_id_seq FROM postgres;
GRANT ALL ON SEQUENCE cash_points_cash_points_id_seq TO postgres;


--
-- Name: cash_points_transfer; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE cash_points_transfer FROM PUBLIC;
REVOKE ALL ON TABLE cash_points_transfer FROM postgres;
GRANT ALL ON TABLE cash_points_transfer TO postgres;


--
-- Name: cash_points_transfer_cp_transfer_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE cash_points_transfer_cp_transfer_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE cash_points_transfer_cp_transfer_id_seq FROM postgres;
GRANT ALL ON SEQUENCE cash_points_transfer_cp_transfer_id_seq TO postgres;


--
-- Name: category; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE category FROM PUBLIC;
REVOKE ALL ON TABLE category FROM postgres;
GRANT ALL ON TABLE category TO postgres;


--
-- Name: chat; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE chat FROM PUBLIC;
REVOKE ALL ON TABLE chat FROM postgres;
GRANT ALL ON TABLE chat TO postgres;


--
-- Name: chat_chat_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE chat_chat_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE chat_chat_id_seq FROM postgres;
GRANT ALL ON SEQUENCE chat_chat_id_seq TO postgres;


--
-- Name: chat_messages; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE chat_messages FROM PUBLIC;
REVOKE ALL ON TABLE chat_messages FROM postgres;
GRANT ALL ON TABLE chat_messages TO postgres;


--
-- Name: chat_messages_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE chat_messages_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE chat_messages_id_seq FROM postgres;
GRANT ALL ON SEQUENCE chat_messages_id_seq TO postgres;


--
-- Name: city; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE city FROM PUBLIC;
REVOKE ALL ON TABLE city FROM postgres;
GRANT ALL ON TABLE city TO postgres;


--
-- Name: color; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE color FROM PUBLIC;
REVOKE ALL ON TABLE color FROM postgres;
GRANT ALL ON TABLE color TO postgres;


--
-- Name: config; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE config FROM PUBLIC;
REVOKE ALL ON TABLE config FROM postgres;
GRANT ALL ON TABLE config TO postgres;


--
-- Name: contact_us; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE contact_us FROM PUBLIC;
REVOKE ALL ON TABLE contact_us FROM postgres;
GRANT ALL ON TABLE contact_us TO postgres;


--
-- Name: contact_us_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE contact_us_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE contact_us_id_seq FROM postgres;
GRANT ALL ON SEQUENCE contact_us_id_seq TO postgres;


--
-- Name: contractor_type; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE contractor_type FROM PUBLIC;
REVOKE ALL ON TABLE contractor_type FROM postgres;
GRANT ALL ON TABLE contractor_type TO postgres;


--
-- Name: contractor_type_contractor_type_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE contractor_type_contractor_type_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE contractor_type_contractor_type_id_seq FROM postgres;
GRANT ALL ON SEQUENCE contractor_type_contractor_type_id_seq TO postgres;


--
-- Name: country; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE country FROM PUBLIC;
REVOKE ALL ON TABLE country FROM postgres;
GRANT ALL ON TABLE country TO postgres;


--
-- Name: coupon; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE coupon FROM PUBLIC;
REVOKE ALL ON TABLE coupon FROM postgres;
GRANT ALL ON TABLE coupon TO postgres;


--
-- Name: coupon_products; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE coupon_products FROM PUBLIC;
REVOKE ALL ON TABLE coupon_products FROM postgres;
GRANT ALL ON TABLE coupon_products TO postgres;


--
-- Name: coupon_products_coupon_products_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE coupon_products_coupon_products_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE coupon_products_coupon_products_id_seq FROM postgres;
GRANT ALL ON SEQUENCE coupon_products_coupon_products_id_seq TO postgres;


--
-- Name: coupon_category; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE coupon_category FROM PUBLIC;
REVOKE ALL ON TABLE coupon_category FROM postgres;
GRANT ALL ON TABLE coupon_category TO postgres;


--
-- Name: coupon_coupon_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE coupon_coupon_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE coupon_coupon_id_seq FROM postgres;
GRANT ALL ON SEQUENCE coupon_coupon_id_seq TO postgres;


--
-- Name: coupon_usage; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE coupon_usage FROM PUBLIC;
REVOKE ALL ON TABLE coupon_usage FROM postgres;
GRANT ALL ON TABLE coupon_usage TO postgres;


--
-- Name: coupon_usage_coupon_usage_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE coupon_usage_coupon_usage_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE coupon_usage_coupon_usage_id_seq FROM postgres;
GRANT ALL ON SEQUENCE coupon_usage_coupon_usage_id_seq TO postgres;


--
-- Name: currencies; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE currencies FROM PUBLIC;
REVOKE ALL ON TABLE currencies FROM postgres;
GRANT ALL ON TABLE currencies TO postgres;


--
-- Name: currencies_currency_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE currencies_currency_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE currencies_currency_id_seq FROM postgres;
GRANT ALL ON SEQUENCE currencies_currency_id_seq TO postgres;


--
-- Name: currency_rates; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE currency_rates FROM PUBLIC;
REVOKE ALL ON TABLE currency_rates FROM postgres;
GRANT ALL ON TABLE currency_rates TO postgres;


--
-- Name: currency_rates_currency_rate_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE currency_rates_currency_rate_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE currency_rates_currency_rate_id_seq FROM postgres;
GRANT ALL ON SEQUENCE currency_rates_currency_rate_id_seq TO postgres;


--
-- Name: default_cms_content; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE default_cms_content FROM PUBLIC;
REVOKE ALL ON TABLE default_cms_content FROM postgres;
GRANT ALL ON TABLE default_cms_content TO postgres;


--
-- Name: default_cms_content_si_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE default_cms_content_si_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE default_cms_content_si_id_seq FROM postgres;
GRANT ALL ON SEQUENCE default_cms_content_si_id_seq TO postgres;


--
-- Name: design_upload_doc; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE design_upload_doc FROM PUBLIC;
REVOKE ALL ON TABLE design_upload_doc FROM postgres;
GRANT ALL ON TABLE design_upload_doc TO postgres;


--
-- Name: design_upload_doc_design_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE design_upload_doc_design_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE design_upload_doc_design_id_seq FROM postgres;
GRANT ALL ON SEQUENCE design_upload_doc_design_id_seq TO postgres;


--
-- Name: design_uploads; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE design_uploads FROM PUBLIC;
REVOKE ALL ON TABLE design_uploads FROM postgres;
GRANT ALL ON TABLE design_uploads TO postgres;


--
-- Name: design_uploads_design_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE design_uploads_design_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE design_uploads_design_id_seq FROM postgres;
GRANT ALL ON SEQUENCE design_uploads_design_id_seq TO postgres;


--
-- Name: designation_master; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE designation_master FROM PUBLIC;
REVOKE ALL ON TABLE designation_master FROM postgres;
GRANT ALL ON TABLE designation_master TO postgres;


--
-- Name: designation_master_designation_master_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE designation_master_designation_master_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE designation_master_designation_master_id_seq FROM postgres;
GRANT ALL ON SEQUENCE designation_master_designation_master_id_seq TO postgres;


--
-- Name: draw_slip; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE draw_slip FROM PUBLIC;
REVOKE ALL ON TABLE draw_slip FROM postgres;
GRANT ALL ON TABLE draw_slip TO postgres;


--
-- Name: draw_slip_draw_slip_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE draw_slip_draw_slip_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE draw_slip_draw_slip_id_seq FROM postgres;
GRANT ALL ON SEQUENCE draw_slip_draw_slip_id_seq TO postgres;


--
-- Name: drive_system; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE drive_system FROM PUBLIC;
REVOKE ALL ON TABLE drive_system FROM postgres;
GRANT ALL ON TABLE drive_system TO postgres;


--
-- Name: drive_system_drive_system_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE drive_system_drive_system_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE drive_system_drive_system_id_seq FROM postgres;
GRANT ALL ON SEQUENCE drive_system_drive_system_id_seq TO postgres;


--
-- Name: seller_details; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE seller_details FROM PUBLIC;
REVOKE ALL ON TABLE seller_details FROM postgres;
GRANT ALL ON TABLE seller_details TO postgres;


--
-- Name: seller_details_seller_details_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE seller_details_seller_details_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE seller_details_seller_details_id_seq FROM postgres;
GRANT ALL ON SEQUENCE seller_details_seller_details_id_seq TO postgres;


--
-- Name: driver_details; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE driver_details FROM PUBLIC;
REVOKE ALL ON TABLE driver_details FROM postgres;
GRANT ALL ON TABLE driver_details TO postgres;


--
-- Name: driver_earning; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE driver_earning FROM PUBLIC;
REVOKE ALL ON TABLE driver_earning FROM postgres;
GRANT ALL ON TABLE driver_earning TO postgres;


--
-- Name: driver_earning_earning_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE driver_earning_earning_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE driver_earning_earning_id_seq FROM postgres;
GRANT ALL ON SEQUENCE driver_earning_earning_id_seq TO postgres;


--
-- Name: driver_fcm_notification_group; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE driver_fcm_notification_group FROM PUBLIC;
REVOKE ALL ON TABLE driver_fcm_notification_group FROM postgres;
GRANT ALL ON TABLE driver_fcm_notification_group TO postgres;


--
-- Name: driver_response_dr_id_seq; Type: ACL; Schema: public; Owner: jarsite
--

REVOKE ALL ON SEQUENCE driver_response_dr_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE driver_response_dr_id_seq FROM jarsite;
GRANT ALL ON SEQUENCE driver_response_dr_id_seq TO jarsite;
GRANT ALL ON SEQUENCE driver_response_dr_id_seq TO oakstreet;


--
-- Name: driver_response; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE driver_response FROM PUBLIC;
REVOKE ALL ON TABLE driver_response FROM postgres;
GRANT ALL ON TABLE driver_response TO postgres;


--
-- Name: enquiry; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE enquiry FROM PUBLIC;
REVOKE ALL ON TABLE enquiry FROM postgres;
GRANT ALL ON TABLE enquiry TO postgres;


--
-- Name: enquiry_enquiry_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE enquiry_enquiry_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE enquiry_enquiry_id_seq FROM postgres;
GRANT ALL ON SEQUENCE enquiry_enquiry_id_seq TO postgres;


--
-- Name: exchange_rates; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE exchange_rates FROM PUBLIC;
REVOKE ALL ON TABLE exchange_rates FROM postgres;
GRANT ALL ON TABLE exchange_rates TO postgres;


--
-- Name: exchange_rates_exchange_rate_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE exchange_rates_exchange_rate_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE exchange_rates_exchange_rate_id_seq FROM postgres;
GRANT ALL ON SEQUENCE exchange_rates_exchange_rate_id_seq TO postgres;


--
-- Name: external_rating; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE external_rating FROM PUBLIC;
REVOKE ALL ON TABLE external_rating FROM postgres;
GRANT ALL ON TABLE external_rating TO postgres;


--
-- Name: external_rating_rating_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE external_rating_rating_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE external_rating_rating_id_seq FROM postgres;
GRANT ALL ON SEQUENCE external_rating_rating_id_seq TO postgres;


--
-- Name: extras; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE extras FROM PUBLIC;
REVOKE ALL ON TABLE extras FROM postgres;
GRANT ALL ON TABLE extras TO postgres;


--
-- Name: product_order_details; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_order_details FROM PUBLIC;
REVOKE ALL ON TABLE product_order_details FROM postgres;
GRANT ALL ON TABLE product_order_details TO postgres;


--
-- Name: product_order_details_product_order_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_order_details_product_order_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_order_details_product_order_id_seq FROM postgres;
GRANT ALL ON SEQUENCE product_order_details_product_order_id_seq TO postgres;


--
-- Name: failed_product_order_details; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE failed_product_order_details FROM PUBLIC;
REVOKE ALL ON TABLE failed_product_order_details FROM postgres;
GRANT ALL ON TABLE failed_product_order_details TO postgres;


--
-- Name: product_order_history; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_order_history FROM PUBLIC;
REVOKE ALL ON TABLE product_order_history FROM postgres;
GRANT ALL ON TABLE product_order_history TO postgres;


--
-- Name: product_order_history_history_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_order_history_history_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_order_history_history_id_seq FROM postgres;
GRANT ALL ON SEQUENCE product_order_history_history_id_seq TO postgres;


--
-- Name: failed_product_order_history; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE failed_product_order_history FROM PUBLIC;
REVOKE ALL ON TABLE failed_product_order_history FROM postgres;
GRANT ALL ON TABLE failed_product_order_history TO postgres;


--
-- Name: faq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE faq FROM PUBLIC;
REVOKE ALL ON TABLE faq FROM postgres;
GRANT ALL ON TABLE faq TO postgres;


--
-- Name: faq_faq_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE faq_faq_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE faq_faq_id_seq FROM postgres;
GRANT ALL ON SEQUENCE faq_faq_id_seq TO postgres;


--
-- Name: favourate; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE favourate FROM PUBLIC;
REVOKE ALL ON TABLE favourate FROM postgres;
GRANT ALL ON TABLE favourate TO postgres;


--
-- Name: favourate_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE favourate_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE favourate_id_seq FROM postgres;
GRANT ALL ON SEQUENCE favourate_id_seq TO postgres;


--
-- Name: favourate_sellers; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE favourate_sellers FROM PUBLIC;
REVOKE ALL ON TABLE favourate_sellers FROM postgres;
GRANT ALL ON TABLE favourate_sellers TO postgres;


--
-- Name: favourate_sellers_fav_seller_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE favourate_sellers_fav_seller_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE favourate_sellers_fav_seller_id_seq FROM postgres;
GRANT ALL ON SEQUENCE favourate_sellers_fav_seller_id_seq TO postgres;


--
-- Name: followers; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE followers FROM PUBLIC;
REVOKE ALL ON TABLE followers FROM postgres;
GRANT ALL ON TABLE followers TO postgres;


--
-- Name: followers_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE followers_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE followers_id_seq FROM postgres;
GRANT ALL ON SEQUENCE followers_id_seq TO postgres;


--
-- Name: freelance_project_enquiry; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE freelance_project_enquiry FROM PUBLIC;
REVOKE ALL ON TABLE freelance_project_enquiry FROM postgres;
GRANT ALL ON TABLE freelance_project_enquiry TO postgres;


--
-- Name: freelance_project_enquiry_enquiry_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE freelance_project_enquiry_enquiry_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE freelance_project_enquiry_enquiry_id_seq FROM postgres;
GRANT ALL ON SEQUENCE freelance_project_enquiry_enquiry_id_seq TO postgres;


--
-- Name: freelance_projects; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE freelance_projects FROM PUBLIC;
REVOKE ALL ON TABLE freelance_projects FROM postgres;
GRANT ALL ON TABLE freelance_projects TO postgres;


--
-- Name: freelance_projects_freelance_project_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE freelance_projects_freelance_project_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE freelance_projects_freelance_project_id_seq FROM postgres;
GRANT ALL ON SEQUENCE freelance_projects_freelance_project_id_seq TO postgres;


--
-- Name: fuel_type; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE fuel_type FROM PUBLIC;
REVOKE ALL ON TABLE fuel_type FROM postgres;
GRANT ALL ON TABLE fuel_type TO postgres;


--
-- Name: get_a_quote; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE get_a_quote FROM PUBLIC;
REVOKE ALL ON TABLE get_a_quote FROM postgres;
GRANT ALL ON TABLE get_a_quote TO postgres;


--
-- Name: get_a_quote_qutote_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE get_a_quote_qutote_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE get_a_quote_qutote_id_seq FROM postgres;
GRANT ALL ON SEQUENCE get_a_quote_qutote_id_seq TO postgres;


--
-- Name: home_banners; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE home_banners FROM PUBLIC;
REVOKE ALL ON TABLE home_banners FROM postgres;
GRANT ALL ON TABLE home_banners TO postgres;


--
-- Name: home_banners_bottom; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE home_banners_bottom FROM PUBLIC;
REVOKE ALL ON TABLE home_banners_bottom FROM postgres;
GRANT ALL ON TABLE home_banners_bottom TO postgres;


--
-- Name: home_banners_home_banner_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE home_banners_home_banner_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE home_banners_home_banner_id_seq FROM postgres;
GRANT ALL ON SEQUENCE home_banners_home_banner_id_seq TO postgres;


--
-- Name: home_offers; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE home_offers FROM PUBLIC;
REVOKE ALL ON TABLE home_offers FROM postgres;
GRANT ALL ON TABLE home_offers TO postgres;


--
-- Name: home_offers_home_offer_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE home_offers_home_offer_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE home_offers_home_offer_id_seq FROM postgres;
GRANT ALL ON SEQUENCE home_offers_home_offer_id_seq TO postgres;


--
-- Name: hoursepower; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE hoursepower FROM PUBLIC;
REVOKE ALL ON TABLE hoursepower FROM postgres;
GRANT ALL ON TABLE hoursepower TO postgres;


--
-- Name: hoursepower_hourse_power_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE hoursepower_hourse_power_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE hoursepower_hourse_power_id_seq FROM postgres;
GRANT ALL ON SEQUENCE hoursepower_hourse_power_id_seq TO postgres;


--
-- Name: how_it_work; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE how_it_work FROM PUBLIC;
REVOKE ALL ON TABLE how_it_work FROM postgres;
GRANT ALL ON TABLE how_it_work TO postgres;


--
-- Name: how_it_work_work_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE how_it_work_work_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE how_it_work_work_id_seq FROM postgres;
GRANT ALL ON SEQUENCE how_it_work_work_id_seq TO postgres;


--
-- Name: journey; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE journey FROM PUBLIC;
REVOKE ALL ON TABLE journey FROM postgres;
GRANT ALL ON TABLE journey TO postgres;


--
-- Name: journey_journey_driver_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE journey_journey_driver_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE journey_journey_driver_id_seq FROM postgres;
GRANT ALL ON SEQUENCE journey_journey_driver_id_seq TO postgres;


--
-- Name: journey_journey_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE journey_journey_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE journey_journey_id_seq FROM postgres;
GRANT ALL ON SEQUENCE journey_journey_id_seq TO postgres;


--
-- Name: journey_journey_lattitude_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE journey_journey_lattitude_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE journey_journey_lattitude_seq FROM postgres;
GRANT ALL ON SEQUENCE journey_journey_lattitude_seq TO postgres;


--
-- Name: journey_journey_location_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE journey_journey_location_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE journey_journey_location_seq FROM postgres;
GRANT ALL ON SEQUENCE journey_journey_location_seq TO postgres;


--
-- Name: journey_journey_longitude_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE journey_journey_longitude_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE journey_journey_longitude_seq FROM postgres;
GRANT ALL ON SEQUENCE journey_journey_longitude_seq TO postgres;


--
-- Name: journey_journey_status_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE journey_journey_status_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE journey_journey_status_seq FROM postgres;
GRANT ALL ON SEQUENCE journey_journey_status_seq TO postgres;


--
-- Name: mall; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE mall FROM PUBLIC;
REVOKE ALL ON TABLE mall FROM postgres;
GRANT ALL ON TABLE mall TO postgres;


--
-- Name: measurement_point; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE measurement_point FROM PUBLIC;
REVOKE ALL ON TABLE measurement_point FROM postgres;
GRANT ALL ON TABLE measurement_point TO postgres;


--
-- Name: measurement_point_point_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE measurement_point_point_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE measurement_point_point_id_seq FROM postgres;
GRANT ALL ON SEQUENCE measurement_point_point_id_seq TO postgres;


--
-- Name: measurement_point_values; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE measurement_point_values FROM PUBLIC;
REVOKE ALL ON TABLE measurement_point_values FROM postgres;
GRANT ALL ON TABLE measurement_point_values TO postgres;


--
-- Name: measurement_point_values_point_val_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE measurement_point_values_point_val_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE measurement_point_values_point_val_id_seq FROM postgres;
GRANT ALL ON SEQUENCE measurement_point_values_point_val_id_seq TO postgres;


--
-- Name: mechanical_condition; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE mechanical_condition FROM PUBLIC;
REVOKE ALL ON TABLE mechanical_condition FROM postgres;
GRANT ALL ON TABLE mechanical_condition TO postgres;


--
-- Name: menu_permission; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE menu_permission FROM PUBLIC;
REVOKE ALL ON TABLE menu_permission FROM postgres;
GRANT ALL ON TABLE menu_permission TO postgres;


--
-- Name: menu_permission_menu_perm_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE menu_permission_menu_perm_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE menu_permission_menu_perm_id_seq FROM postgres;
GRANT ALL ON SEQUENCE menu_permission_menu_perm_id_seq TO postgres;


--
-- Name: meta_tags; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE meta_tags FROM PUBLIC;
REVOKE ALL ON TABLE meta_tags FROM postgres;
GRANT ALL ON TABLE meta_tags TO postgres;


--
-- Name: meta_tags_meta_tags_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE meta_tags_meta_tags_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE meta_tags_meta_tags_id_seq FROM postgres;
GRANT ALL ON SEQUENCE meta_tags_meta_tags_id_seq TO postgres;


--
-- Name: module_master; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE module_master FROM PUBLIC;
REVOKE ALL ON TABLE module_master FROM postgres;
GRANT ALL ON TABLE module_master TO postgres;


--
-- Name: module_master_module_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE module_master_module_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE module_master_module_id_seq FROM postgres;
GRANT ALL ON SEQUENCE module_master_module_id_seq TO postgres;


--
-- Name: newsletter; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE newsletter FROM PUBLIC;
REVOKE ALL ON TABLE newsletter FROM postgres;
GRANT ALL ON TABLE newsletter TO postgres;


--
-- Name: newsletter_newsletter_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE newsletter_newsletter_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE newsletter_newsletter_id_seq FROM postgres;
GRANT ALL ON SEQUENCE newsletter_newsletter_id_seq TO postgres;


--
-- Name: notification; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE notification FROM PUBLIC;
REVOKE ALL ON TABLE notification FROM postgres;
GRANT ALL ON TABLE notification TO postgres;


--
-- Name: notification_groups; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE notification_groups FROM PUBLIC;
REVOKE ALL ON TABLE notification_groups FROM postgres;
GRANT ALL ON TABLE notification_groups TO postgres;


--
-- Name: notification_groups_notification_group_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE notification_groups_notification_group_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE notification_groups_notification_group_id_seq FROM postgres;
GRANT ALL ON SEQUENCE notification_groups_notification_group_id_seq TO postgres;


--
-- Name: notification_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE notification_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE notification_id_seq FROM postgres;
GRANT ALL ON SEQUENCE notification_id_seq TO postgres;


--
-- Name: notification_message_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE notification_message_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE notification_message_seq FROM postgres;
GRANT ALL ON SEQUENCE notification_message_seq TO postgres;


--
-- Name: notifications; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE notifications FROM PUBLIC;
REVOKE ALL ON TABLE notifications FROM postgres;
GRANT ALL ON TABLE notifications TO postgres;


--
-- Name: notifications_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE notifications_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE notifications_id_seq FROM postgres;
GRANT ALL ON SEQUENCE notifications_id_seq TO postgres;


--
-- Name: notify_dragon_drivers_auto_id_seq; Type: ACL; Schema: public; Owner: jarsite
--

REVOKE ALL ON SEQUENCE notify_dragon_drivers_auto_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE notify_dragon_drivers_auto_id_seq FROM jarsite;
GRANT ALL ON SEQUENCE notify_dragon_drivers_auto_id_seq TO jarsite;
GRANT ALL ON SEQUENCE notify_dragon_drivers_auto_id_seq TO oakstreet;


--
-- Name: notify_dragon_drivers; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE notify_dragon_drivers FROM PUBLIC;
REVOKE ALL ON TABLE notify_dragon_drivers FROM postgres;
GRANT ALL ON TABLE notify_dragon_drivers TO postgres;


--
-- Name: offer; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE offer FROM PUBLIC;
REVOKE ALL ON TABLE offer FROM postgres;
GRANT ALL ON TABLE offer TO postgres;


--
-- Name: offer_bank_master; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE offer_bank_master FROM PUBLIC;
REVOKE ALL ON TABLE offer_bank_master FROM postgres;
GRANT ALL ON TABLE offer_bank_master TO postgres;


--
-- Name: offer_banners_app; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE offer_banners_app FROM PUBLIC;
REVOKE ALL ON TABLE offer_banners_app FROM postgres;
GRANT ALL ON TABLE offer_banners_app TO postgres;


--
-- Name: offer_offer_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE offer_offer_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE offer_offer_id_seq FROM postgres;
GRANT ALL ON SEQUENCE offer_offer_id_seq TO postgres;


--
-- Name: order_reported_issue; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE order_reported_issue FROM PUBLIC;
REVOKE ALL ON TABLE order_reported_issue FROM postgres;
GRANT ALL ON TABLE order_reported_issue TO postgres;


--
-- Name: order_reported_issue_report_issue_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE order_reported_issue_report_issue_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE order_reported_issue_report_issue_id_seq FROM postgres;
GRANT ALL ON SEQUENCE order_reported_issue_report_issue_id_seq TO postgres;


--
-- Name: own_shipping_temp; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE own_shipping_temp FROM PUBLIC;
REVOKE ALL ON TABLE own_shipping_temp FROM postgres;
GRANT ALL ON TABLE own_shipping_temp TO postgres;


--
-- Name: own_shipping_temp_temp_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE own_shipping_temp_temp_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE own_shipping_temp_temp_id_seq FROM postgres;
GRANT ALL ON SEQUENCE own_shipping_temp_temp_id_seq TO postgres;


--
-- Name: own_shipping; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE own_shipping FROM PUBLIC;
REVOKE ALL ON TABLE own_shipping FROM postgres;
GRANT ALL ON TABLE own_shipping TO postgres;


--
-- Name: package; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE package FROM PUBLIC;
REVOKE ALL ON TABLE package FROM postgres;
GRANT ALL ON TABLE package TO postgres;


--
-- Name: package_active_features; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE package_active_features FROM PUBLIC;
REVOKE ALL ON TABLE package_active_features FROM postgres;
GRANT ALL ON TABLE package_active_features TO postgres;


--
-- Name: package_active_features_active_feature_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE package_active_features_active_feature_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE package_active_features_active_feature_id_seq FROM postgres;
GRANT ALL ON SEQUENCE package_active_features_active_feature_id_seq TO postgres;


--
-- Name: package_features; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE package_features FROM PUBLIC;
REVOKE ALL ON TABLE package_features FROM postgres;
GRANT ALL ON TABLE package_features TO postgres;


--
-- Name: package_features_feature_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE package_features_feature_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE package_features_feature_id_seq FROM postgres;
GRANT ALL ON SEQUENCE package_features_feature_id_seq TO postgres;


--
-- Name: package_package_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE package_package_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE package_package_id_seq FROM postgres;
GRANT ALL ON SEQUENCE package_package_id_seq TO postgres;


--
-- Name: partner; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE partner FROM PUBLIC;
REVOKE ALL ON TABLE partner FROM postgres;
GRANT ALL ON TABLE partner TO postgres;


--
-- Name: partner_partner_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE partner_partner_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE partner_partner_id_seq FROM postgres;
GRANT ALL ON SEQUENCE partner_partner_id_seq TO postgres;


--
-- Name: password_reset; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE password_reset FROM PUBLIC;
REVOKE ALL ON TABLE password_reset FROM postgres;
GRANT ALL ON TABLE password_reset TO postgres;


--
-- Name: password_reset_reset_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE password_reset_reset_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE password_reset_reset_id_seq FROM postgres;
GRANT ALL ON SEQUENCE password_reset_reset_id_seq TO postgres;


--
-- Name: payment_refund; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE payment_refund FROM PUBLIC;
REVOKE ALL ON TABLE payment_refund FROM postgres;
GRANT ALL ON TABLE payment_refund TO postgres;


--
-- Name: payment_refund_payment_refund_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE payment_refund_payment_refund_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE payment_refund_payment_refund_id_seq FROM postgres;
GRANT ALL ON SEQUENCE payment_refund_payment_refund_id_seq TO postgres;


--
-- Name: payment_type; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE payment_type FROM PUBLIC;
REVOKE ALL ON TABLE payment_type FROM postgres;
GRANT ALL ON TABLE payment_type TO postgres;


--
-- Name: payment_type_payment_type_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE payment_type_payment_type_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE payment_type_payment_type_id_seq FROM postgres;
GRANT ALL ON SEQUENCE payment_type_payment_type_id_seq TO postgres;


--
-- Name: post_images; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE post_images FROM PUBLIC;
REVOKE ALL ON TABLE post_images FROM postgres;
GRANT ALL ON TABLE post_images TO postgres;


--
-- Name: privacy_policy; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE privacy_policy FROM PUBLIC;
REVOKE ALL ON TABLE privacy_policy FROM postgres;
GRANT ALL ON TABLE privacy_policy TO postgres;


--
-- Name: privacy_policy_privacy_policy_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE privacy_policy_privacy_policy_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE privacy_policy_privacy_policy_id_seq FROM postgres;
GRANT ALL ON SEQUENCE privacy_policy_privacy_policy_id_seq TO postgres;


--
-- Name: product; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE product FROM postgres;
GRANT ALL ON TABLE product TO postgres;


--
-- Name: product_attribute; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_attribute FROM PUBLIC;
REVOKE ALL ON TABLE product_attribute FROM postgres;
GRANT ALL ON TABLE product_attribute TO postgres;


--
-- Name: product_attribute_change_history; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_attribute_change_history FROM PUBLIC;
REVOKE ALL ON TABLE product_attribute_change_history FROM postgres;
GRANT ALL ON TABLE product_attribute_change_history TO postgres;


--
-- Name: product_attribute_product_attribute_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_attribute_product_attribute_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_attribute_product_attribute_id_seq FROM postgres;
GRANT ALL ON SEQUENCE product_attribute_product_attribute_id_seq TO postgres;


--
-- Name: product_category; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_category FROM PUBLIC;
REVOKE ALL ON TABLE product_category FROM postgres;
GRANT ALL ON TABLE product_category TO postgres;


--
-- Name: product_category_change_history; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_category_change_history FROM PUBLIC;
REVOKE ALL ON TABLE product_category_change_history FROM postgres;
GRANT ALL ON TABLE product_category_change_history TO postgres;


--
-- Name: product_category_product_category_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_category_product_category_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_category_product_category_id_seq FROM postgres;
GRANT ALL ON SEQUENCE product_category_product_category_id_seq TO postgres;


--
-- Name: product_celebrity_perc; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_celebrity_perc FROM PUBLIC;
REVOKE ALL ON TABLE product_celebrity_perc FROM postgres;
GRANT ALL ON TABLE product_celebrity_perc TO postgres;


--
-- Name: product_celebrity_perc_perc_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_celebrity_perc_perc_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_celebrity_perc_perc_id_seq FROM postgres;
GRANT ALL ON SEQUENCE product_celebrity_perc_perc_id_seq TO postgres;


--
-- Name: product_change_history; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_change_history FROM PUBLIC;
REVOKE ALL ON TABLE product_change_history FROM postgres;
GRANT ALL ON TABLE product_change_history TO postgres;


--
-- Name: product_change_history_chanage_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_change_history_chanage_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_change_history_chanage_id_seq FROM postgres;
GRANT ALL ON SEQUENCE product_change_history_chanage_id_seq TO postgres;


--
-- Name: product_checkout; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_checkout FROM PUBLIC;
REVOKE ALL ON TABLE product_checkout FROM postgres;
GRANT ALL ON TABLE product_checkout TO postgres;


--
-- Name: product_checkout_checkout_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_checkout_checkout_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_checkout_checkout_id_seq FROM postgres;
GRANT ALL ON SEQUENCE product_checkout_checkout_id_seq TO postgres;


--
-- Name: product_order_driver_view_log; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_order_driver_view_log FROM PUBLIC;
REVOKE ALL ON TABLE product_order_driver_view_log FROM postgres;
GRANT ALL ON TABLE product_order_driver_view_log TO postgres;


--
-- Name: product_order_driver_view_log_product_order_driver_view_log_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_order_driver_view_log_product_order_driver_view_log_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_order_driver_view_log_product_order_driver_view_log_seq FROM postgres;
GRANT ALL ON SEQUENCE product_order_driver_view_log_product_order_driver_view_log_seq TO postgres;


--
-- Name: product_order_report_issue; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_order_report_issue FROM PUBLIC;
REVOKE ALL ON TABLE product_order_report_issue FROM postgres;
GRANT ALL ON TABLE product_order_report_issue TO postgres;


--
-- Name: product_order_report_issue_order_issue_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_order_report_issue_order_issue_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_order_report_issue_order_issue_id_seq FROM postgres;
GRANT ALL ON SEQUENCE product_order_report_issue_order_issue_id_seq TO postgres;


--
-- Name: product_order_status_history; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_order_status_history FROM PUBLIC;
REVOKE ALL ON TABLE product_order_status_history FROM postgres;
GRANT ALL ON TABLE product_order_status_history TO postgres;


--
-- Name: product_order_status_history_order_status_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_order_status_history_order_status_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_order_status_history_order_status_id_seq FROM postgres;
GRANT ALL ON SEQUENCE product_order_status_history_order_status_id_seq TO postgres;


--
-- Name: product_order_user_attribute; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_order_user_attribute FROM PUBLIC;
REVOKE ALL ON TABLE product_order_user_attribute FROM postgres;
GRANT ALL ON TABLE product_order_user_attribute TO postgres;


--
-- Name: product_order_user_attribute_product_order_user_attribute_i_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_order_user_attribute_product_order_user_attribute_i_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_order_user_attribute_product_order_user_attribute_i_seq FROM postgres;
GRANT ALL ON SEQUENCE product_order_user_attribute_product_order_user_attribute_i_seq TO postgres;


--
-- Name: product_product_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_product_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_product_id_seq FROM postgres;
GRANT ALL ON SEQUENCE product_product_id_seq TO postgres;


--
-- Name: product_selected_attributes; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_selected_attributes FROM PUBLIC;
REVOKE ALL ON TABLE product_selected_attributes FROM postgres;
GRANT ALL ON TABLE product_selected_attributes TO postgres;


--
-- Name: product_selected_attributes_product_selected_attributes_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_selected_attributes_product_selected_attributes_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_selected_attributes_product_selected_attributes_id_seq FROM postgres;
GRANT ALL ON SEQUENCE product_selected_attributes_product_selected_attributes_id_seq TO postgres;


--
-- Name: product_specifications; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_specifications FROM PUBLIC;
REVOKE ALL ON TABLE product_specifications FROM postgres;
GRANT ALL ON TABLE product_specifications TO postgres;


--
-- Name: product_specifications_prod_spec_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_specifications_prod_spec_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_specifications_prod_spec_id_seq FROM postgres;
GRANT ALL ON SEQUENCE product_specifications_prod_spec_id_seq TO postgres;


--
-- Name: product_stores; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_stores FROM PUBLIC;
REVOKE ALL ON TABLE product_stores FROM postgres;
GRANT ALL ON TABLE product_stores TO postgres;


--
-- Name: product_stores_product_store_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_stores_product_store_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_stores_product_store_id_seq FROM postgres;
GRANT ALL ON SEQUENCE product_stores_product_store_id_seq TO postgres;


--
-- Name: product_tracking_status; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_tracking_status FROM PUBLIC;
REVOKE ALL ON TABLE product_tracking_status FROM postgres;
GRANT ALL ON TABLE product_tracking_status TO postgres;


--
-- Name: product_tracking_status_product_tracking_status_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_tracking_status_product_tracking_status_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_tracking_status_product_tracking_status_id_seq FROM postgres;
GRANT ALL ON SEQUENCE product_tracking_status_product_tracking_status_id_seq TO postgres;


--
-- Name: product_variations; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE product_variations FROM PUBLIC;
REVOKE ALL ON TABLE product_variations FROM postgres;
GRANT ALL ON TABLE product_variations TO postgres;


--
-- Name: product_variations_product_variations_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE product_variations_product_variations_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_variations_product_variations_id_seq FROM postgres;
GRANT ALL ON SEQUENCE product_variations_product_variations_id_seq TO postgres;


--
-- Name: project; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE project FROM PUBLIC;
REVOKE ALL ON TABLE project FROM postgres;
GRANT ALL ON TABLE project TO postgres;


--
-- Name: project_documents; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE project_documents FROM PUBLIC;
REVOKE ALL ON TABLE project_documents FROM postgres;
GRANT ALL ON TABLE project_documents TO postgres;


--
-- Name: project_documents_doc; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE project_documents_doc FROM PUBLIC;
REVOKE ALL ON TABLE project_documents_doc FROM postgres;
GRANT ALL ON TABLE project_documents_doc TO postgres;


--
-- Name: project_documents_doc_doc_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE project_documents_doc_doc_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE project_documents_doc_doc_id_seq FROM postgres;
GRANT ALL ON SEQUENCE project_documents_doc_doc_id_seq TO postgres;


--
-- Name: project_documents_doc_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE project_documents_doc_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE project_documents_doc_id_seq FROM postgres;
GRANT ALL ON SEQUENCE project_documents_doc_id_seq TO postgres;


--
-- Name: project_project_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE project_project_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE project_project_id_seq FROM postgres;
GRANT ALL ON SEQUENCE project_project_id_seq TO postgres;


--
-- Name: promo_details; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE promo_details FROM PUBLIC;
REVOKE ALL ON TABLE promo_details FROM postgres;
GRANT ALL ON TABLE promo_details TO postgres;


--
-- Name: promo_details_promo_details_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE promo_details_promo_details_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE promo_details_promo_details_id_seq FROM postgres;
GRANT ALL ON SEQUENCE promo_details_promo_details_id_seq TO postgres;


--
-- Name: property; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE property FROM PUBLIC;
REVOKE ALL ON TABLE property FROM postgres;
GRANT ALL ON TABLE property TO postgres;


--
-- Name: property_amenities; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE property_amenities FROM PUBLIC;
REVOKE ALL ON TABLE property_amenities FROM postgres;
GRANT ALL ON TABLE property_amenities TO postgres;


--
-- Name: property_amenities_property_amenities_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE property_amenities_property_amenities_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE property_amenities_property_amenities_id_seq FROM postgres;
GRANT ALL ON SEQUENCE property_amenities_property_amenities_id_seq TO postgres;


--
-- Name: property_bkp; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE property_bkp FROM PUBLIC;
REVOKE ALL ON TABLE property_bkp FROM postgres;
GRANT ALL ON TABLE property_bkp TO postgres;


--
-- Name: property_images; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE property_images FROM PUBLIC;
REVOKE ALL ON TABLE property_images FROM postgres;
GRANT ALL ON TABLE property_images TO postgres;


--
-- Name: property_images_property_images_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE property_images_property_images_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE property_images_property_images_id_seq FROM postgres;
GRANT ALL ON SEQUENCE property_images_property_images_id_seq TO postgres;


--
-- Name: property_property_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE property_property_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE property_property_id_seq FROM postgres;
GRANT ALL ON SEQUENCE property_property_id_seq TO postgres;


--
-- Name: property_types; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE property_types FROM PUBLIC;
REVOKE ALL ON TABLE property_types FROM postgres;
GRANT ALL ON TABLE property_types TO postgres;


--
-- Name: property_types_pk_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE property_types_pk_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE property_types_pk_id_seq FROM postgres;
GRANT ALL ON SEQUENCE property_types_pk_id_seq TO postgres;


--
-- Name: search_history; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE search_history FROM PUBLIC;
REVOKE ALL ON TABLE search_history FROM postgres;
GRANT ALL ON TABLE search_history TO postgres;


--
-- Name: search_history_search_history_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE search_history_search_history_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE search_history_search_history_id_seq FROM postgres;
GRANT ALL ON SEQUENCE search_history_search_history_id_seq TO postgres;


--
-- Name: seller_images; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE seller_images FROM PUBLIC;
REVOKE ALL ON TABLE seller_images FROM postgres;
GRANT ALL ON TABLE seller_images TO postgres;


--
-- Name: seller_images_seller_image_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE seller_images_seller_image_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE seller_images_seller_image_id_seq FROM postgres;
GRANT ALL ON SEQUENCE seller_images_seller_image_id_seq TO postgres;


--
-- Name: sent_rating_email; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE sent_rating_email FROM PUBLIC;
REVOKE ALL ON TABLE sent_rating_email FROM postgres;
GRANT ALL ON TABLE sent_rating_email TO postgres;


--
-- Name: sent_rating_email_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE sent_rating_email_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE sent_rating_email_id_seq FROM postgres;
GRANT ALL ON SEQUENCE sent_rating_email_id_seq TO postgres;


--
-- Name: shipping_charge; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE shipping_charge FROM PUBLIC;
REVOKE ALL ON TABLE shipping_charge FROM postgres;
GRANT ALL ON TABLE shipping_charge TO postgres;


--
-- Name: shipping_class; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE shipping_class FROM PUBLIC;
REVOKE ALL ON TABLE shipping_class FROM postgres;
GRANT ALL ON TABLE shipping_class TO postgres;


--
-- Name: shipping_class_shipping_class_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE shipping_class_shipping_class_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE shipping_class_shipping_class_id_seq FROM postgres;
GRANT ALL ON SEQUENCE shipping_class_shipping_class_id_seq TO postgres;


--
-- Name: shipping_type_desc; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE shipping_type_desc FROM PUBLIC;
REVOKE ALL ON TABLE shipping_type_desc FROM postgres;
GRANT ALL ON TABLE shipping_type_desc TO postgres;


--
-- Name: shipping_type_master; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE shipping_type_master FROM PUBLIC;
REVOKE ALL ON TABLE shipping_type_master FROM postgres;
GRANT ALL ON TABLE shipping_type_master TO postgres;


--
-- Name: shipping_type_master_shipping_type_master_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE shipping_type_master_shipping_type_master_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE shipping_type_master_shipping_type_master_id_seq FROM postgres;
GRANT ALL ON SEQUENCE shipping_type_master_shipping_type_master_id_seq TO postgres;


--
-- Name: slider_images; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE slider_images FROM PUBLIC;
REVOKE ALL ON TABLE slider_images FROM postgres;
GRANT ALL ON TABLE slider_images TO postgres;


--
-- Name: slider_images_app; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE slider_images_app FROM PUBLIC;
REVOKE ALL ON TABLE slider_images_app FROM postgres;
GRANT ALL ON TABLE slider_images_app TO postgres;


--
-- Name: status_master; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE status_master FROM PUBLIC;
REVOKE ALL ON TABLE status_master FROM postgres;
GRANT ALL ON TABLE status_master TO postgres;


--
-- Name: status_master_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE status_master_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE status_master_id_seq FROM postgres;
GRANT ALL ON SEQUENCE status_master_id_seq TO postgres;


--
-- Name: subscribe_email; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE subscribe_email FROM PUBLIC;
REVOKE ALL ON TABLE subscribe_email FROM postgres;
GRANT ALL ON TABLE subscribe_email TO postgres;


--
-- Name: subscribe_email_subscribe_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE subscribe_email_subscribe_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE subscribe_email_subscribe_id_seq FROM postgres;
GRANT ALL ON SEQUENCE subscribe_email_subscribe_id_seq TO postgres;


--
-- Name: suggections_sugg_id_seq; Type: ACL; Schema: public; Owner: jarsite
--

REVOKE ALL ON SEQUENCE suggections_sugg_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE suggections_sugg_id_seq FROM jarsite;
GRANT ALL ON SEQUENCE suggections_sugg_id_seq TO jarsite;
GRANT ALL ON SEQUENCE suggections_sugg_id_seq TO oakstreet;


--
-- Name: suggections; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE suggections FROM PUBLIC;
REVOKE ALL ON TABLE suggections FROM postgres;
GRANT ALL ON TABLE suggections TO postgres;


--
-- Name: temp_car_images; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE temp_car_images FROM PUBLIC;
REVOKE ALL ON TABLE temp_car_images FROM postgres;
GRANT ALL ON TABLE temp_car_images TO postgres;


--
-- Name: temp_car_images_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE temp_car_images_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE temp_car_images_id_seq FROM postgres;
GRANT ALL ON SEQUENCE temp_car_images_id_seq TO postgres;


--
-- Name: temp_product_order_details; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE temp_product_order_details FROM PUBLIC;
REVOKE ALL ON TABLE temp_product_order_details FROM postgres;
GRANT ALL ON TABLE temp_product_order_details TO postgres;


--
-- Name: temp_product_order_details_product_order_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE temp_product_order_details_product_order_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE temp_product_order_details_product_order_id_seq FROM postgres;
GRANT ALL ON SEQUENCE temp_product_order_details_product_order_id_seq TO postgres;


--
-- Name: temp_product_order_history; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE temp_product_order_history FROM PUBLIC;
REVOKE ALL ON TABLE temp_product_order_history FROM postgres;
GRANT ALL ON TABLE temp_product_order_history TO postgres;


--
-- Name: temp_product_order_history_history_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE temp_product_order_history_history_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE temp_product_order_history_history_id_seq FROM postgres;
GRANT ALL ON SEQUENCE temp_product_order_history_history_id_seq TO postgres;


--
-- Name: temp_product_order_user_attribute; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE temp_product_order_user_attribute FROM PUBLIC;
REVOKE ALL ON TABLE temp_product_order_user_attribute FROM postgres;
GRANT ALL ON TABLE temp_product_order_user_attribute TO postgres;


--
-- Name: temp_product_order_user_attri_temp_product_order_user_attri_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE temp_product_order_user_attri_temp_product_order_user_attri_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE temp_product_order_user_attri_temp_product_order_user_attri_seq FROM postgres;
GRANT ALL ON SEQUENCE temp_product_order_user_attri_temp_product_order_user_attri_seq TO postgres;


--
-- Name: temp_reviews; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE temp_reviews FROM PUBLIC;
REVOKE ALL ON TABLE temp_reviews FROM postgres;
GRANT ALL ON TABLE temp_reviews TO postgres;


--
-- Name: tender_uploads; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE tender_uploads FROM PUBLIC;
REVOKE ALL ON TABLE tender_uploads FROM postgres;
GRANT ALL ON TABLE tender_uploads TO postgres;


--
-- Name: tender_uploads_upload_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE tender_uploads_upload_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE tender_uploads_upload_id_seq FROM postgres;
GRANT ALL ON SEQUENCE tender_uploads_upload_id_seq TO postgres;


--
-- Name: tenders; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE tenders FROM PUBLIC;
REVOKE ALL ON TABLE tenders FROM postgres;
GRANT ALL ON TABLE tenders TO postgres;


--
-- Name: tenders_tender_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE tenders_tender_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE tenders_tender_id_seq FROM postgres;
GRANT ALL ON SEQUENCE tenders_tender_id_seq TO postgres;


--
-- Name: terms_and_conditions; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE terms_and_conditions FROM PUBLIC;
REVOKE ALL ON TABLE terms_and_conditions FROM postgres;
GRANT ALL ON TABLE terms_and_conditions TO postgres;


--
-- Name: terms_and_conditions_tc_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE terms_and_conditions_tc_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE terms_and_conditions_tc_id_seq FROM postgres;
GRANT ALL ON SEQUENCE terms_and_conditions_tc_id_seq TO postgres;


--
-- Name: testimonial; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE testimonial FROM PUBLIC;
REVOKE ALL ON TABLE testimonial FROM postgres;
GRANT ALL ON TABLE testimonial TO postgres;


--
-- Name: testimonial_testimonial_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE testimonial_testimonial_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE testimonial_testimonial_id_seq FROM postgres;
GRANT ALL ON SEQUENCE testimonial_testimonial_id_seq TO postgres;


--
-- Name: tracking_driver_autoid; Type: ACL; Schema: public; Owner: jarsite
--

REVOKE ALL ON SEQUENCE tracking_driver_autoid FROM PUBLIC;
REVOKE ALL ON SEQUENCE tracking_driver_autoid FROM jarsite;
GRANT ALL ON SEQUENCE tracking_driver_autoid TO jarsite;
GRANT ALL ON SEQUENCE tracking_driver_autoid TO oakstreet;


--
-- Name: tracking_order_driver; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE tracking_order_driver FROM PUBLIC;
REVOKE ALL ON TABLE tracking_order_driver FROM postgres;
GRANT ALL ON TABLE tracking_order_driver TO postgres;


--
-- Name: transmission_type; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE transmission_type FROM PUBLIC;
REVOKE ALL ON TABLE transmission_type FROM postgres;
GRANT ALL ON TABLE transmission_type TO postgres;


--
-- Name: user_docs; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE user_docs FROM PUBLIC;
REVOKE ALL ON TABLE user_docs FROM postgres;
GRANT ALL ON TABLE user_docs TO postgres;


--
-- Name: user_docs_doc_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE user_docs_doc_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE user_docs_doc_id_seq FROM postgres;
GRANT ALL ON SEQUENCE user_docs_doc_id_seq TO postgres;


--
-- Name: user_otp; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE user_otp FROM PUBLIC;
REVOKE ALL ON TABLE user_otp FROM postgres;
GRANT ALL ON TABLE user_otp TO postgres;


--
-- Name: user_otp_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE user_otp_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE user_otp_id_seq FROM postgres;
GRANT ALL ON SEQUENCE user_otp_id_seq TO postgres;


--
-- Name: user_packages; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE user_packages FROM PUBLIC;
REVOKE ALL ON TABLE user_packages FROM postgres;
GRANT ALL ON TABLE user_packages TO postgres;


--
-- Name: user_packages_user_package_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE user_packages_user_package_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE user_packages_user_package_id_seq FROM postgres;
GRANT ALL ON SEQUENCE user_packages_user_package_id_seq TO postgres;


--
-- Name: user_rating_for_seller; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE user_rating_for_seller FROM PUBLIC;
REVOKE ALL ON TABLE user_rating_for_seller FROM postgres;
GRANT ALL ON TABLE user_rating_for_seller TO postgres;


--
-- Name: user_rating_for_seller_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE user_rating_for_seller_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE user_rating_for_seller_id_seq FROM postgres;
GRANT ALL ON SEQUENCE user_rating_for_seller_id_seq TO postgres;


--
-- Name: user_ratings; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE user_ratings FROM PUBLIC;
REVOKE ALL ON TABLE user_ratings FROM postgres;
GRANT ALL ON TABLE user_ratings TO postgres;


--
-- Name: user_ratings_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE user_ratings_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE user_ratings_id_seq FROM postgres;
GRANT ALL ON SEQUENCE user_ratings_id_seq TO postgres;


--
-- Name: user_shiping_details; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE user_shiping_details FROM PUBLIC;
REVOKE ALL ON TABLE user_shiping_details FROM postgres;
GRANT ALL ON TABLE user_shiping_details TO postgres;


--
-- Name: user_shiping_details_user_shiping_details_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE user_shiping_details_user_shiping_details_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE user_shiping_details_user_shiping_details_id_seq FROM postgres;
GRANT ALL ON SEQUENCE user_shiping_details_user_shiping_details_id_seq TO postgres;


--
-- Name: user_table; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE user_table FROM PUBLIC;
REVOKE ALL ON TABLE user_table FROM postgres;
GRANT ALL ON TABLE user_table TO postgres;


--
-- Name: user_table_temp; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE user_table_temp FROM PUBLIC;
REVOKE ALL ON TABLE user_table_temp FROM postgres;
GRANT ALL ON TABLE user_table_temp TO postgres;


--
-- Name: user_table_temp_temp_user_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE user_table_temp_temp_user_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE user_table_temp_temp_user_id_seq FROM postgres;
GRANT ALL ON SEQUENCE user_table_temp_temp_user_id_seq TO postgres;


--
-- Name: user_type; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE user_type FROM PUBLIC;
REVOKE ALL ON TABLE user_type FROM postgres;
GRANT ALL ON TABLE user_type TO postgres;


--
-- Name: user_type_user_type_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE user_type_user_type_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE user_type_user_type_id_seq FROM postgres;
GRANT ALL ON SEQUENCE user_type_user_type_id_seq TO postgres;


--
-- Name: user_user_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE user_user_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE user_user_id_seq FROM postgres;
GRANT ALL ON SEQUENCE user_user_id_seq TO postgres;


--
-- Name: vat_percentage; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE vat_percentage FROM PUBLIC;
REVOKE ALL ON TABLE vat_percentage FROM postgres;
GRANT ALL ON TABLE vat_percentage TO postgres;


--
-- Name: vat_percentage_vat_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE vat_percentage_vat_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE vat_percentage_vat_id_seq FROM postgres;
GRANT ALL ON SEQUENCE vat_percentage_vat_id_seq TO postgres;


--
-- Name: vehicle_category; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE vehicle_category FROM PUBLIC;
REVOKE ALL ON TABLE vehicle_category FROM postgres;
GRANT ALL ON TABLE vehicle_category TO postgres;


--
-- Name: vehicle_category_list; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE vehicle_category_list FROM PUBLIC;
REVOKE ALL ON TABLE vehicle_category_list FROM postgres;
GRANT ALL ON TABLE vehicle_category_list TO postgres;


--
-- Name: vehicle_category_list_list_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE vehicle_category_list_list_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE vehicle_category_list_list_id_seq FROM postgres;
GRANT ALL ON SEQUENCE vehicle_category_list_list_id_seq TO postgres;


--
-- Name: vehicle_category_vehicle_category_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE vehicle_category_vehicle_category_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE vehicle_category_vehicle_category_id_seq FROM postgres;
GRANT ALL ON SEQUENCE vehicle_category_vehicle_category_id_seq TO postgres;


--
-- Name: vehicle_type; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE vehicle_type FROM PUBLIC;
REVOKE ALL ON TABLE vehicle_type FROM postgres;
GRANT ALL ON TABLE vehicle_type TO postgres;


--
-- Name: vehicle_types; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE vehicle_types FROM PUBLIC;
REVOKE ALL ON TABLE vehicle_types FROM postgres;
GRANT ALL ON TABLE vehicle_types TO postgres;


--
-- Name: vehicle_types_vehicle_type_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE vehicle_types_vehicle_type_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE vehicle_types_vehicle_type_id_seq FROM postgres;
GRANT ALL ON SEQUENCE vehicle_types_vehicle_type_id_seq TO postgres;


--
-- Name: vehicle_year; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE vehicle_year FROM PUBLIC;
REVOKE ALL ON TABLE vehicle_year FROM postgres;
GRANT ALL ON TABLE vehicle_year TO postgres;


--
-- Name: vehicle_year_year_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE vehicle_year_year_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE vehicle_year_year_id_seq FROM postgres;
GRANT ALL ON SEQUENCE vehicle_year_year_id_seq TO postgres;


--
-- Name: vendor_stores; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE vendor_stores FROM PUBLIC;
REVOKE ALL ON TABLE vendor_stores FROM postgres;
GRANT ALL ON TABLE vendor_stores TO postgres;


--
-- Name: vendor_stores_vendor_store_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE vendor_stores_vendor_store_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE vendor_stores_vendor_store_id_seq FROM postgres;
GRANT ALL ON SEQUENCE vendor_stores_vendor_store_id_seq TO postgres;


--
-- Name: wallet_token; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE wallet_token FROM PUBLIC;
REVOKE ALL ON TABLE wallet_token FROM postgres;
GRANT ALL ON TABLE wallet_token TO postgres;


--
-- Name: wallet_token_wallet_token_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE wallet_token_wallet_token_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE wallet_token_wallet_token_id_seq FROM postgres;
GRANT ALL ON SEQUENCE wallet_token_wallet_token_id_seq TO postgres;


--
-- Name: wheels; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE wheels FROM PUBLIC;
REVOKE ALL ON TABLE wheels FROM postgres;
GRANT ALL ON TABLE wheels TO postgres;


--
-- Name: wheels_wheel_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE wheels_wheel_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE wheels_wheel_id_seq FROM postgres;
GRANT ALL ON SEQUENCE wheels_wheel_id_seq TO postgres;


--
-- Name: witdrawal; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE witdrawal FROM PUBLIC;
REVOKE ALL ON TABLE witdrawal FROM postgres;
GRANT ALL ON TABLE witdrawal TO postgres;


--
-- Name: witdrawal_witdrawal_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE witdrawal_witdrawal_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE witdrawal_witdrawal_id_seq FROM postgres;
GRANT ALL ON SEQUENCE witdrawal_witdrawal_id_seq TO postgres;


--
-- Name: youtube_video; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON TABLE youtube_video FROM PUBLIC;
REVOKE ALL ON TABLE youtube_video FROM postgres;
GRANT ALL ON TABLE youtube_video TO postgres;


--
-- Name: youtube_video_video_id_seq; Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON SEQUENCE youtube_video_video_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE youtube_video_video_id_seq FROM postgres;
GRANT ALL ON SEQUENCE youtube_video_video_id_seq TO postgres;


--
-- PostgreSQL database dump complete
--

