



ALTER TABLE public.admin_user ADD COLUMN  remember_token text;


-- Table: public.users

-- DROP TABLE IF EXISTS public.users;

CREATE TABLE IF NOT EXISTS public.users
(
    id serial NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    email_verified_at timestamp(0) without time zone,
    password character varying(255) NOT NULL,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    user_type character varying(255) DEFAULT 'user',
    CONSTRAINT users_pkey PRIMARY KEY (id),
    CONSTRAINT users_email_unique UNIQUE (email)
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.users
    OWNER to jarsite_baytik_holiday_db;




-- Table: public.password_resets

-- 
DROP TABLE IF EXISTS public.password_resets;

CREATE TABLE IF NOT EXISTS public.password_resets
(
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
)


ALTER TABLE IF EXISTS public.password_resets
    OWNER to jarsite_baytik_holiday_db;
-- Index: password_resets_email_index

-- DROP INDEX IF EXISTS public.password_resets_email_index;



-- Table: public.personal_access_tokens

-- 
DROP TABLE IF EXISTS public.personal_access_tokens;

CREATE TABLE IF NOT EXISTS public.personal_access_tokens
(
    id serial NOT NULL,
    tokenable_type character varying(255) NOT NULL,
    tokenable_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    token character varying(64) NOT NULL,
    abilities text COLLATE pg_catalog."default",
    last_used_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT personal_access_tokens_pkey PRIMARY KEY (id),
    CONSTRAINT personal_access_tokens_token_unique UNIQUE (token)
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.personal_access_tokens
    OWNER to jarsite_baytik_holiday_db;
-- Index: personal_access_tokens_tokenable_type_tokenable_id_index

-- DROP INDEX IF EXISTS public.personal_access_tokens_tokenable_type_tokenable_id_index;


-- Table: public.failed_jobs

--
 DROP TABLE IF EXISTS public.failed_jobs;

CREATE TABLE IF NOT EXISTS public.failed_jobs
(
    id serial NOT NULL,
    uuid character varying(255) NOT NULL,
    connection text NOT NULL,
    queue text NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT failed_jobs_pkey PRIMARY KEY (id),
    CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid)
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.failed_jobs
    OWNER to jarsite_baytik_holiday_db;







-- Table: public.category

DROP TABLE IF EXISTS public.category;

CREATE TABLE IF NOT EXISTS public.category
(
    id serial NOT NULL,
    parent_id integer,
    name_en character varying(100),
    name_ar character varying(100),
    status smallint NOT NULL DEFAULT 1,
    sort_order integer,
    banner_image character varying(100),
    language_code integer,
    icon character varying(30),
    commission double precision,
    app_icon character varying(100),
    hot integer DEFAULT 0,
    meta_title text,
    meta_keyword text,
    meta_description text,
    allow_product_listing integer,
    uid character varying(30),
    app_action smallint DEFAULT 1,
    measurement_required smallint DEFAULT 0,
    gender character varying(10),
    allow_attributes smallint DEFAULT 0,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE IF EXISTS public.category OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.category TO jarsite_baytik_holiday_db;


-- Table: public.prperty_types
 --
 DROP TABLE IF EXISTS public.property_types;

CREATE TABLE IF NOT EXISTS public.property_types
(
    id serial NOT NULL,
    parent_id integer,
    name_en character varying(100),
    name_ar character varying(100),
    status smallint NOT NULL DEFAULT 1,
    sort_order integer,
    banner_image character varying(100),
    language_code integer,
    icon character varying(30),
    commission double precision,
    app_icon character varying(100),
    hot integer DEFAULT 0,
    meta_title text,
    meta_keyword text,
    meta_description text,
    allow_product_listing integer,
    uid character varying(30),
    app_action smallint DEFAULT 1,
    measurement_required smallint DEFAULT 0,
    gender character varying(10),
    allow_attributes smallint DEFAULT 0,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);

ALTER TABLE IF EXISTS public.property_types OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.property_types TO jarsite_baytik_holiday_db;



ALTER TABLE IF EXISTS public.amenities
    ADD COLUMN created_at timestamp without time zone;
    
ALTER TABLE IF EXISTS public.amenities
    ADD COLUMN updated_at timestamp without time zone;




-- 
DROP TABLE IF EXISTS public.user_rating_reviews;

CREATE TABLE IF NOT EXISTS public.user_rating_reviews
(
    id serial NOT NULL,
    user_id bigint NOT NULL,
    property_id bigint NOT NULL,
    ratings integer NOT NULL,
    reviews character varying(500),
    status smallint NOT NULL DEFAULT (1)::smallint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE IF EXISTS public.user_rating_reviews OWNER to jarsite_baytik_holiday_db;



    
    -- INSERT INTO public.user_rating_reviews(
    -- id, user_id, property_id, ratings, reviews, status, created_at, updated_at)
    -- VALUES (1,2, 25, 4, 'aadad aad ee qwe qw qwe qwe qw', 1,'2022-01-18 18:50:49','2022-01-18 18:50:49');





-- Table: public.faq

DROP TABLE IF EXISTS public.faq;

CREATE TABLE IF NOT EXISTS public.faq
(
    id serial NOT NULL,
    title_en character varying(255),
    title_ar character varying(255),
    desc_en text,
    desc_ar text,
    status smallint DEFAULT 1,
    meta_title text,
    meta_keyword text,
    meta_description text,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);

ALTER TABLE IF EXISTS public.faq OWNER to jarsite_baytik_holiday_db;

GRANT ALL ON TABLE public.faq TO jarsite_baytik_holiday_db;


ALTER TABLE IF EXISTS public.users
    ADD COLUMN first_name character varying(100),
    ADD COLUMN last_name character varying(100),
    ADD COLUMN store_id integer,
    ADD COLUMN country_id integer,
    ADD COLUMN gender character varying(100),
    ADD COLUMN status integer,
    ADD COLUMN device_token character varying(500),
    ADD COLUMN device_type character varying(20),
    ADD COLUMN created_by integer,
    ADD COLUMN image character varying(500),
    ADD COLUMN facebook_link character varying(200),
    ADD COLUMN twitter_link character varying(200),
    ADD COLUMN instagram_link character varying(200),
    ADD COLUMN snapchat_link character varying(200),
    ADD COLUMN telegram_link character varying(200),
    ADD COLUMN login_type character varying(50),
    ADD COLUMN background_image character varying(500),
    ADD COLUMN fcm_token character varying(300),
    ADD COLUMN fcm_followers_group character varying(300),
    ADD COLUMN about_me text,
    ADD COLUMN social_key character varying(50),
    ADD COLUMN user_custom_id character varying(100),
    ADD COLUMN specialization character varying(2000),
    ADD COLUMN acces_token character varying(100),
    ADD COLUMN last_login timestamp without time zone,
    ADD COLUMN access_token character varying(100),
    ADD COLUMN dial_code character varying(5),
    ADD COLUMN phone_number character varying(20),
    ADD COLUMN referal_code character varying(100),
    ADD COLUMN firebase_user_key character varying(128),
    ADD COLUMN phone_otp character varying(10),
    ADD COLUMN phone_verified smallint DEFAULT 0,
    ADD COLUMN email_verified smallint DEFAULT 0,
    ADD COLUMN temp_dial_code character varying(5),
    ADD COLUMN temp_phone_number character varying(20),
    ADD COLUMN points double precision DEFAULT 0,
    ADD COLUMN used_points double precision DEFAULT 0,
    ADD COLUMN registration_type character varying(2),
    ADD COLUMN invitation_code character varying(10),
    ADD COLUMN location character varying(500),
    ADD COLUMN latitude character varying(30),
    ADD COLUMN longitude character varying(30),
    ADD COLUMN is_deleted integer,
    ADD COLUMN trade_license_no character varying(100);






-- Table: public.contact_us_settings

-- 
DROP TABLE IF EXISTS public.contact_us_settings;

CREATE TABLE IF NOT EXISTS public.contact_us_settings
(
    id serial NOT NULL,
    title_en character varying(255),
    title_ar character varying(255),
    email character varying(255),
    mobile character varying(50),
    desc_en text,
    desc_ar text,
    location text,
    latitude text,
    longitude text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);

ALTER TABLE IF EXISTS public.contact_us_settings OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.contact_us_settings TO jarsite_baytik_holiday_db;

-- Table: public.contact_us_queries

-- 
DROP TABLE IF EXISTS public.contact_us_queries;

CREATE TABLE IF NOT EXISTS public.contact_us_queries
(
    id serial NOT NULL,
    full_name character varying(255),
    email character varying(255),
    mobile character varying(50),
    subject text,
    message text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);
ALTER TABLE IF EXISTS public.contact_us_queries OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.contact_us_queries TO jarsite_baytik_holiday_db;


INSERT INTO public.contact_us_queries(
    id, full_name, email, mobile, subject, message, created_at, updated_at)
    VALUES (1, 'aamir', 'dasdas@ada.as', '213123', 'qweqweqe', 'qwqwwqe', '2022-01-19 19:50:49','2022-01-19 18:50:49');



-- Table: public.customer_requests

-- 
DROP TABLE IF EXISTS public.customer_requests;

CREATE TABLE IF NOT EXISTS public.customer_requests
(
    id serial NOT NULL,
    user_id bigint,
    property_id bigint,
    service_id bigint,
    name character varying(255),
    email character varying(255),
    mobile character varying(255),
    type character varying(255) DEFAULT 'prperty',
    status character varying(255) DEFAULT 'open',
    subject text,
    message text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);
ALTER TABLE IF EXISTS public.customer_requests OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.customer_requests TO jarsite_baytik_holiday_db;


INSERT INTO public.customer_requests(
    id, user_id, property_id, name, email, mobile, type, status, subject, message, created_at, updated_at)
    VALUES (1, 2, 25, 'aamir', 'asd@dsad.asd', 'assa', 'property', 'open', 'asdas', 'asdasdsd', '2022-01-19 19:50:49','2022-01-19 18:50:49');




-- 20-01-2022

-- Table: public.vehicle_category

 DROP TABLE IF EXISTS public.vehicle_category;

CREATE TABLE IF NOT EXISTS public.vehicle_category
(
    id serial NOT NULL,
    parent_id integer,
    name_en character varying(100),
    name_ar character varying(100),
    status smallint NOT NULL DEFAULT 1,
    sort_order integer,
    banner_image character varying(100),
    language_code integer,
    icon character varying(30),
    commission double precision,
    app_icon character varying(100),
    hot integer DEFAULT 0,
    meta_title text,
    meta_keyword text,
    meta_description text,
    allow_product_listing integer,
    uid character varying(30),
    app_action smallint DEFAULT 1,
    measurement_required smallint DEFAULT 0,
    gender character varying(10),
    allow_attributes smallint DEFAULT 0,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);
ALTER TABLE IF EXISTS public.vehicle_category OWNER to jarsite_baytik_holiday_db;

GRANT ALL ON TABLE public.vehicle_category TO jarsite_baytik_holiday_db;



-- Table: public.cars

DROP TABLE IF EXISTS public.cars;

CREATE TABLE IF NOT EXISTS public.cars
(
    id serial NOT NULL,
    title_en text,
    title_ar text,
    user_id integer,
    make_id integer,
    car_vender_id integer,
    vehicle_category integer,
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
    kilometer text,
    price double precision,
    status integer,
    car_type integer,
    year_of_model text,
    body_condition_id integer,
    mechanical_condition_id integer,
    fuel_economy text,
    is_featured_ad integer DEFAULT 0,
    is_vip_ad integer DEFAULT 0,
    is_latest_car integer DEFAULT 0,
    car_spec integer DEFAULT 0,
    doors integer,
    seater integer,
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
    is_deleted integer DEFAULT 0,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE IF EXISTS public.cars OWNER to jarsite_baytik_holiday_db;

GRANT ALL ON TABLE public.cars TO jarsite_baytik_holiday_db;



-- Table: public.policies

-- 
DROP TABLE IF EXISTS public.policies;

CREATE TABLE IF NOT EXISTS public.policies
(
    id serial NOT NULL,
    title_en character varying(255),
    title_ar character varying(255),
    status integer DEFAULT 1,
    desc_en text,
    desc_ar text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE IF EXISTS public.policies OWNER to jarsite_baytik_holiday_db;

GRANT ALL ON TABLE public.policies TO jarsite_baytik_holiday_db;





-- 21-02-2022

-- Table: public.articles

-- 
DROP TABLE IF EXISTS public.articles;

CREATE TABLE IF NOT EXISTS public.articles
(
    id serial NOT NULL,
    title_en character varying(255),
    title_ar character varying(255),
    status integer DEFAULT 1,
    desc_en text,
    desc_ar text,
    meta_title text,
    meta_keyword text,
    meta_description text,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE IF EXISTS public.articles OWNER to jarsite_baytik_holiday_db;

GRANT ALL ON TABLE public.articles TO jarsite_baytik_holiday_db;






-- Table: public.customer_bookings

-- 
DROP TABLE IF EXISTS public.customer_bookings;

CREATE TABLE IF NOT EXISTS public.customer_bookings
(
    id serial NOT NULL,
    user_id bigint,
    property_id bigint,
    service_id bigint,
    name character varying(255),
    email character varying(255),
    mobile character varying(255),
    type character varying(255) DEFAULT 'prperty',
    status character varying(255) DEFAULT 'open',
    message text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);
ALTER TABLE IF EXISTS public.customer_bookings OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.customer_bookings TO jarsite_baytik_holiday_db;


INSERT INTO public.customer_bookings(
    id, user_id, property_id, name, email, mobile, type, status, message, created_at, updated_at)
    VALUES (1, 2, 25, 'aamir', 'asd@dsad.asd', 'assa', 'property', 'open', 'asdas', '2022-01-19 19:50:49','2022-01-19 18:50:49');



-- Table: public.vendor_stores

-- 
DROP TABLE IF EXISTS public.vendor_stores;

CREATE TABLE IF NOT EXISTS public.vendor_stores
(
    id serial NOT NULL,
    user_id integer,
    title_en character varying(255),
    title_ar character varying(255),
    status integer DEFAULT 1,
    dial_code character varying(20),
    phone character varying(120),
    email character varying(150),
    address text,
    street text,
    image_icon character varying(255),
    banner_image character varying(255),
    location character varying(255),
    latitude character varying(255),
    longitude character varying(255),
    about_store_en text,
    about_store_ar text,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);

ALTER TABLE IF EXISTS public.vendor_stores  OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.vendor_stores TO jarsite_baytik_holiday_db;


INSERT INTO public.vendor_stores(
        user_id,title_en,title_ar,status,dial_code,phone,email,address,street,location,latitude,longitude,about_store_en,about_store_ar,created_at,updated_at
        )
    VALUES (
             '2',
             'store name',
             'store name ar',
             '1', 
              '+971',
              '12312',
             'asd@dsad.asd',
             'address',
             'street',
             'asdasdda',
             '12',
             '12',
             'aboout store',
             'aboout store ar',
             '2022-01-19 19:50:49','2022-01-19 18:50:49'
             );



-- 24-02-2022

-- Table: public.transactions

-- 
DROP TABLE IF EXISTS public.transactions;

CREATE TABLE IF NOT EXISTS public.transactions
(
    id serial NOT NULL,
    user_id integer,
    customer_booking_id integer,
    amount integer,
    payment_status character varying(100),
    transaction_type character varying(255),
    payment_id character varying(100),
    payment_response text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);

ALTER TABLE IF EXISTS public.transactions  OWNER to jarsite_baytik_holiday_db;

GRANT ALL ON TABLE public.transactions TO jarsite_baytik_holiday_db;


-- Table: public.search_history

--
DROP TABLE IF EXISTS public.search_history;

CREATE TABLE IF NOT EXISTS public.search_history
(
    id serial NOT NULL,
    search_user_id integer,
    property_id integer,
    service_id integer,
    keyword text,
    language smallint DEFAULT 1,
    created_at timestamp(0) without time zone DEFAULT now(),
    updated_at timestamp(0) without time zone DEFAULT now()
);

ALTER TABLE IF EXISTS public.search_history OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.search_history TO jarsite_baytik_holiday_db;


-- Table: public.discount_coupons
DROP TABLE IF EXISTS public.discount_coupons;

CREATE TABLE IF NOT EXISTS public.discount_coupons
(
    id serial NOT NULL,
    code character varying(255),
    usage character varying(255),
    usage_per_user integer DEFAULT 1,
    discount integer DEFAULT 0,
    discount_type character varying(255) DEFAULT 'amount',
    status integer DEFAULT 1,
    start_date timestamp(0) without time zone DEFAULT now(),
    end_date timestamp(0) without time zone DEFAULT now(),
    created_at timestamp(0) without time zone DEFAULT now(),
    updated_at timestamp(0) without time zone DEFAULT now(),
    deleted_at timestamp(0) without time zone DEFAULT NULL
);

ALTER TABLE IF EXISTS public.discount_coupons OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.discount_coupons TO jarsite_baytik_holiday_db;





-- Table: public.service_types

-- 
DROP TABLE IF EXISTS public.service_types;

CREATE TABLE IF NOT EXISTS public.service_types
(
    id serial NOT NULL,
    parent_id integer,
    name_en character varying(255),
    name_ar character varying(255),
    status smallint NOT NULL DEFAULT 1,
    sort_order integer,
    banner_image character varying(255),
    language_code integer,
    icon character varying(30),
    commission double precision,
    app_icon character varying(255),
    hot integer DEFAULT 0,
    meta_title text,
    meta_keyword text,
    meta_description text,
    allow_product_listing integer,
    uid character varying(30),
    app_action smallint DEFAULT 1,
    measurement_required smallint DEFAULT 0,
    gender character varying(10),
    allow_attributes smallint DEFAULT 0,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE IF EXISTS public.service_types  OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.service_types TO jarsite_baytik_holiday_db;




-- Table: public.services

-- DROP TABLE IF EXISTS public.services;

CREATE TABLE IF NOT EXISTS public.services
(
    id serial NOT NULL,
    service_type_id integer,
    name_en character varying(255),
    name_ar character varying(255),
    sort_order integer,
    price double precision DEFAULT 0.00,
    desc_en text,
    desc_ar text,
    language_code integer,
    icon character varying(255),
    image character varying(255),
    status integer DEFAULT 1,
    featured integer,
    service_type character varying(255) DEFAULT 'single',
    rates_array text,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE IF EXISTS public.services OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.services TO jarsite_baytik_holiday_db;


DROP TABLE IF EXISTS public.service_rates;

CREATE TABLE IF NOT EXISTS public.service_rates
(
    id serial NOT NULL,
    service_id integer,
    service_time character varying(255),
    price double precision DEFAULT 0.00,
    desc_en text,
    desc_ar text,
    status integer DEFAULT 1,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE IF EXISTS public.service_rates OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.service_rates TO jarsite_baytik_holiday_db;



DROP TABLE IF EXISTS public.wishlist;

CREATE TABLE IF NOT EXISTS public.wishlist
(
    id serial NOT NULL,
    user_id bigint NOT NULL,
    property_id bigint NOT NULL,
    service_id bigint NOT NULL,
    type character varying(255) DEFAULT 'property',
    status integer DEFAULT 1,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE IF EXISTS public.wishlist OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.wishlist TO jarsite_baytik_holiday_db;


ALTER TABLE IF EXISTS public.customer_bookings
    ADD COLUMN booking_start_date timestamp without time zone,
    ADD COLUMN booking_end_date timestamp without time zone,
    ADD COLUMN booking_price double precision DEFAULT 0.00,
    ADD COLUMN booking_days integer,
    ADD COLUMN booking_code character varying(255),
    ADD COLUMN guest_number integer,
    ADD COLUMN rooms integer;

-- Table: public.subscribe_email

-- DROP TABLE IF EXISTS public.subscribe_email;

CREATE TABLE IF NOT EXISTS public.subscribe_email
(
    id serial NOT NULL,
    email character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);

ALTER TABLE IF EXISTS public.subscribe_email  OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.subscribe_email TO jarsite_baytik_holiday_db;





-- Table: public.city

-- 
DROP TABLE IF EXISTS public.city;
CREATE TABLE IF NOT EXISTS public.city
(
    id serial NOT NULL,
    country_id integer,
    city_name_en character varying(255),
    city_name_ar character varying(255),
    city_language_code integer,
    status integer DEFAULT 1,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);
ALTER TABLE IF EXISTS public.city OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.city TO jarsite_baytik_holiday_db;

-- Table: public.areas

-- 
DROP TABLE IF EXISTS public.areas;

CREATE TABLE IF NOT EXISTS public.areas
(
    id serial NOT NULL,
    city_id integer,
    name_en character varying(255),
    name_ar character varying(255),
    status integer DEFAULT 1,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);

ALTER TABLE IF EXISTS public.areas OWNER to jarsite_baytik_holiday_db;

GRANT ALL ON TABLE public.areas TO jarsite_baytik_holiday_db;



ALTER TABLE IF EXISTS public.property
    ADD COLUMN area_id integer;

ALTER TABLE IF EXISTS public.property_nearby
    ADD COLUMN area_id integer;


ALTER TABLE IF EXISTS public.areas
    ADD COLUMN is_featured integer;

ALTER TABLE IF EXISTS public.areas
    ADD COLUMN banner_image text;



DROP TABLE IF EXISTS public.partners;
CREATE TABLE IF NOT EXISTS public.partners
(
    id serial NOT NULL,
    name character varying(200),
    image character varying(300),
    status boolean,
    created_at time(0) without time zone,
    updated_at time(0) without time zone
);

ALTER TABLE IF EXISTS public.partners OWNER to jarsite_baytik_holiday_db;
GRANT ALL ON TABLE public.partners TO jarsite_baytik_holiday_db;



ALTER TABLE public.user_rating_reviews
ADD COLUMN rating_type character varying(255) default 'property',
ADD COLUMN service_id integer default 0 ;


ALTER TABLE public.service_types
    ADD COLUMN desc_en text,
    ADD COLUMN desc_ar text,
    ADD COLUMN price character varying(50),
    ADD COLUMN work_details_array text,
    ADD COLUMN safty_array text,
    ADD COLUMN notes_array text,
    ADD COLUMN slug_custom_url text,
    ADD COLUMN webimage_array text,
    ADD COLUMN appimage_array text,
    ADD COLUMN thumbnail text;

ALTER TABLE public.users
    ADD COLUMN providers_id integer;

ALTER TABLE public.users
    ADD COLUMN company_name character varying(255),
    ADD COLUMN city_id integer,
    ADD COLUMN user_service_type text,
    ADD COLUMN user_areas text,
    ADD COLUMN trade_license text;



-- 14-feb-2022

ALTER TABLE public.users
    ADD COLUMN passport_id character varying(255),
    ADD COLUMN emirates_id character varying(255);


---17-02-2022
ALTER TABLE public.customer_bookings   
    ADD COLUMN service_type_id integer,
    ADD COLUMN service_provider_id integer,
    ADD COLUMN address_type integer,
    ADD COLUMN job_price_from double precision,
    ADD COLUMN job_price_to double precision,
    ADD COLUMN job_request_status character varying(255),
    ADD COLUMN job_location character varying(2000),
    ADD COLUMN job_longitude character varying(255),
    ADD COLUMN job_lattitude character varying(255),
    ADD COLUMN job_request_type integer DEFAULT 0,
    ADD COLUMN job_total_price double precision,
    ADD COLUMN job_date timestamp without time zone,
    ADD COLUMN job_time timestamp without time zone,
    ADD COLUMN job_validity_date timestamp without time zone,
    ADD COLUMN job_validity_time timestamp without time zone,
    ADD COLUMN payment_method character varying(255),
    ADD COLUMN vat_percentage double precision DEFAULT 0,
    ADD COLUMN discount double precision DEFAULT 0,
    ADD COLUMN grand_total double precision DEFAULT 0,
    ADD COLUMN is_approoved integer DEFAULT 0,
    ADD COLUMN document character varying(100),
    ADD COLUMN city character varying(500),
    ADD COLUMN state character varying(500),
    ADD COLUMN description text,
    ADD COLUMN refuse_reason text,
    ADD COLUMN address_id bigint,
    ADD COLUMN area character varying(255),
    ADD COLUMN signature character varying(255),
    ADD COLUMN image text,
    ADD COLUMN time_taken text,
    ADD COLUMN selected_days text,
    ADD COLUMN request_mode integer DEFAULT 1;

COMMENT ON COLUMN customer_bookings.job_request_status IS 'pending, confirmed, rejected, accepted, approved, completed';
COMMENT ON COLUMN customer_bookings.type IS 'property, service';




UPDATE  public.customer_bookings SET
property_id  = null WHERE id = 24;
UPDATE  public.customer_bookings SET
service_id  = 2 WHERE id = 24;
UPDATE  public.customer_bookings SET
type  = 'service' WHERE id = 24;
UPDATE  public.customer_bookings SET
service_provider_id  = 17 WHERE id = 24;

UPDATE  public.customer_bookings SET
status  = 'pending' WHERE id = 24;

-- 18-02-2022

ALTER TABLE public.customer_bookings
ADD COLUMN rate_id integer DEFAULT 0

ALTER TABLE public.customer_bookings   
    ADD COLUMN area_id integer DEFAULT 0
   