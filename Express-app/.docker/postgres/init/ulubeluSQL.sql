DROP TABLE IF EXISTS "public"."admin_forgot_password_trs";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS admin_forgot_password_trs_admin_forgot_password_id_seq;

-- Table Definition
CREATE TABLE "public"."admin_forgot_password_trs" (
    "admin_forgot_password_id" int8 NOT NULL DEFAULT nextval('admin_forgot_password_trs_admin_forgot_password_id_seq'::regclass),
    "admin_id" int8 NOT NULL,
    "admin_forgot_password_uuid" bpchar(36) NOT NULL,
    "admin_forgot_password_otp" varchar(10) NOT NULL,
    "admin_forgot_password_expired" timestamp,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_admin_forgot_password_trs ON public.admin_forgot_password_trs USING btree (admin_forgot_password_id);

DROP TABLE IF EXISTS "public"."admin_level_bind_trs";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS admin_level_bind_trs_admin_level_bind_id_seq;

-- Table Definition
CREATE TABLE "public"."admin_level_bind_trs" (
    "admin_level_bind_id" int8 NOT NULL DEFAULT nextval('admin_level_bind_trs_admin_level_bind_id_seq'::regclass),
    "admin_level_id" int8 NOT NULL,
    "admin_id" int8 NOT NULL,
    "admin_level_bind_uuid" bpchar(36) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_admin_level_bind_trs ON public.admin_level_bind_trs USING btree (admin_level_bind_id);

DROP TABLE IF EXISTS "public"."admin_level_lang_lt";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS admin_level_lang_lt_admin_level_lang_id_seq;

-- Table Definition
CREATE TABLE "public"."admin_level_lang_lt" (
    "admin_level_lang_id" int8 NOT NULL DEFAULT nextval('admin_level_lang_lt_admin_level_lang_id_seq'::regclass),
    "admin_level_id" int8 NOT NULL,
    "language_id" int8 NOT NULL,
    "admin_level_lang_uuid" bpchar(36) NOT NULL,
    "admin_level_lang_title" varchar(255) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_admin_level_lang_lt ON public.admin_level_lang_lt USING btree (admin_level_lang_id);
CREATE UNIQUE INDEX admin_level_lang_lt_admin_level_lang_uuid_key ON public.admin_level_lang_lt USING btree (admin_level_lang_uuid);

DROP TABLE IF EXISTS "public"."admin_level_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS admin_level_ms_admin_level_id_seq;

-- Table Definition
CREATE TABLE "public"."admin_level_ms" (
    "admin_level_id" int8 NOT NULL DEFAULT nextval('admin_level_ms_admin_level_id_seq'::regclass),
    "admin_level_uuid" bpchar(36) NOT NULL,
    "admin_level_code" varchar(255) NOT NULL,
    "admin_level_order" int8 NOT NULL,
    "admin_level_show" bool NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_admin_level_ms ON public.admin_level_ms USING btree (admin_level_id);

DROP TABLE IF EXISTS "public"."admin_log_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS admin_log_ms_admin_log_id_seq;

-- Table Definition
CREATE TABLE "public"."admin_log_ms" (
    "admin_log_id" int8 NOT NULL DEFAULT nextval('admin_log_ms_admin_log_id_seq'::regclass),
    "admin_id" int8 NOT NULL,
    "admin_log_uuid" bpchar(36) NOT NULL,
    "admin_log_notes" text NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_admin_log_ms ON public.admin_log_ms USING btree (admin_log_id);
CREATE UNIQUE INDEX admin_log_ms_admin_log_uuid_key ON public.admin_log_ms USING btree (admin_log_uuid);

DROP TABLE IF EXISTS "public"."admin_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS admin_ms_admin_id_seq;

-- Table Definition
CREATE TABLE "public"."admin_ms" (
    "admin_id" int8 NOT NULL DEFAULT nextval('admin_ms_admin_id_seq'::regclass),
    "admin_uuid" bpchar(36) NOT NULL,
    "admin_email" varchar(100) NOT NULL,
    "admin_password" varchar(255) NOT NULL,
    "admin_name" varchar(255) NOT NULL,
    "admin_phone" varchar(20) NOT NULL,
    "admin_active" bool NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_admin_ms ON public.admin_ms USING btree (admin_id);

DROP TABLE IF EXISTS "public"."admin_token_trs";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS admin_token_trs_admin_token_id_seq;

-- Table Definition
CREATE TABLE "public"."admin_token_trs" (
    "admin_token_id" int8 NOT NULL DEFAULT nextval('admin_token_trs_admin_token_id_seq'::regclass),
    "admin_id" int8 NOT NULL,
    "admin_token_uuid" bpchar(36) NOT NULL,
    "admin_token_expired" timestamp,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_admin_token_trs ON public.admin_token_trs USING btree (admin_token_id);

DROP TABLE IF EXISTS "public"."e_change_quality_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS e_change_quality_ms_e_change_quality_id_seq;

-- Table Definition
CREATE TABLE "public"."e_change_quality_ms" (
    "e_change_quality_id" int8 NOT NULL DEFAULT nextval('e_change_quality_ms_e_change_quality_id_seq'::regclass),
    "member_id" int8 NOT NULL,
    "e_change_quality_uuid" bpchar(36) NOT NULL,
    "e_change_quality_type" int4 NOT NULL,
    "e_change_quality_from_weight" float8 NOT NULL,
    "e_change_quality_to_weight" float8 NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_e_change_quality_ms ON public.e_change_quality_ms USING btree (e_change_quality_id);
CREATE UNIQUE INDEX e_change_quality_ms_e_change_quality_uuid_key ON public.e_change_quality_ms USING btree (e_change_quality_uuid);

DROP TABLE IF EXISTS "public"."e_quality_from_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS e_quality_from_ms_e_quality_from_id_seq;

-- Table Definition
CREATE TABLE "public"."e_quality_from_ms" (
    "e_quality_from_id" int8 NOT NULL DEFAULT nextval('e_quality_from_ms_e_quality_from_id_seq'::regclass),
    "e_change_quality_id" int8 NOT NULL,
    "inventory_item_id" int8 NOT NULL,
    "member_grade_id" int8 NOT NULL,
    "e_quality_from_uuid" bpchar(36) NOT NULL,
    "e_quality_from_weight" float8 NOT NULL,
    "e_quality_from_triage" float8 NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_e_quality_from_ms ON public.e_quality_from_ms USING btree (e_quality_from_id);
CREATE UNIQUE INDEX e_quality_from_ms_e_quality_from_uuid_key ON public.e_quality_from_ms USING btree (e_quality_from_uuid);

DROP TABLE IF EXISTS "public"."e_quality_to_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS e_quality_to_ms_e_quality_to_id_seq;

-- Table Definition
CREATE TABLE "public"."e_quality_to_ms" (
    "e_quality_to_id" int8 NOT NULL DEFAULT nextval('e_quality_to_ms_e_quality_to_id_seq'::regclass),
    "e_change_quality_id" int8 NOT NULL,
    "e_quality_to_uuid" bpchar(36) NOT NULL,
    "inventory_item_id" int8 NOT NULL,
    "member_grade_id" int8 NOT NULL,
    "e_quality_to_type" int4 NOT NULL,
    "e_quality_to_weight" float8 NOT NULL,
    "e_quality_to_triage" float8 NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_e_quality_to_ms ON public.e_quality_to_ms USING btree (e_quality_to_id);
CREATE UNIQUE INDEX e_quality_to_ms_e_quality_to_uuid_key ON public.e_quality_to_ms USING btree (e_quality_to_uuid);

DROP TABLE IF EXISTS "public"."email_complaint_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS email_complaint_ms_email_complaint_id_seq;

-- Table Definition
CREATE TABLE "public"."email_complaint_ms" (
    "email_complaint_id" int8 NOT NULL DEFAULT nextval('email_complaint_ms_email_complaint_id_seq'::regclass),
    "email_complaint_uuid" bpchar(36) NOT NULL,
    "email_complaint_source" varchar(255) NOT NULL,
    "email_complaint_destination" varchar(255) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_email_complaint_ms ON public.email_complaint_ms USING btree (email_complaint_id);
CREATE UNIQUE INDEX email_complaint_ms_email_complaint_uuid_key ON public.email_complaint_ms USING btree (email_complaint_uuid);

DROP TABLE IF EXISTS "public"."email_data_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS email_data_ms_email_data_id_seq;

-- Table Definition
CREATE TABLE "public"."email_data_ms" (
    "email_data_id" int8 NOT NULL DEFAULT nextval('email_data_ms_email_data_id_seq'::regclass),
    "email_data_uuid" bpchar(36) NOT NULL,
    "email_data" text NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_email_data_ms ON public.email_data_ms USING btree (email_data_id);
CREATE UNIQUE INDEX email_data_ms_email_data_uuid_key ON public.email_data_ms USING btree (email_data_uuid);

DROP TABLE IF EXISTS "public"."email_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS email_ms_email_id_seq;

-- Table Definition
CREATE TABLE "public"."email_ms" (
    "email_id" int8 NOT NULL DEFAULT nextval('email_ms_email_id_seq'::regclass),
    "email_uuid" bpchar(36) NOT NULL,
    "email" varchar(255) NOT NULL,
    "email_domain" varchar(255) NOT NULL,
    "email_status" int4 NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_email_ms ON public.email_ms USING btree (email_id);
CREATE UNIQUE INDEX email_ms_email_uuid_key ON public.email_ms USING btree (email_uuid);

DROP TABLE IF EXISTS "public"."email_transaction_destination_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS email_transaction_destination_email_transaction_destination_seq;

-- Table Definition
CREATE TABLE "public"."email_transaction_destination_ms" (
    "email_transaction_destination_id" int8 NOT NULL DEFAULT nextval('email_transaction_destination_email_transaction_destination_seq'::regclass),
    "email_transaction_destination_uuid" bpchar(36) NOT NULL,
    "email_transaction_id" int8 NOT NULL,
    "email_transaction_destination" varchar(255) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_email_transaction_destination_ms ON public.email_transaction_destination_ms USING btree (email_transaction_destination_id);
CREATE UNIQUE INDEX email_transaction_destination_email_transaction_destination_key ON public.email_transaction_destination_ms USING btree (email_transaction_destination_uuid);

DROP TABLE IF EXISTS "public"."email_transaction_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS email_transaction_ms_email_transaction_id_seq;

-- Table Definition
CREATE TABLE "public"."email_transaction_ms" (
    "email_transaction_id" int8 NOT NULL DEFAULT nextval('email_transaction_ms_email_transaction_id_seq'::regclass),
    "email_transaction_uuid" bpchar(36) NOT NULL,
    "email_transaction_notification_type" varchar(255) NOT NULL,
    "email_transaction_timestamp" varchar(255) NOT NULL,
    "email_transaction_source" varchar(255) NOT NULL,
    "email_transaction_arn" varchar(255) NOT NULL,
    "email_transaction_sending_account_id" varchar(255) NOT NULL,
    "email_transaction_message_id" varchar(255) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_email_transaction_ms ON public.email_transaction_ms USING btree (email_transaction_id);
CREATE UNIQUE INDEX email_transaction_ms_email_transaction_uuid_key ON public.email_transaction_ms USING btree (email_transaction_uuid);

DROP TABLE IF EXISTS "public"."email_transaction_recipient_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS email_transaction_recipient_m_email_transaction_recipient_i_seq;

-- Table Definition
CREATE TABLE "public"."email_transaction_recipient_ms" (
    "email_transaction_recipient_id" int8 NOT NULL DEFAULT nextval('email_transaction_recipient_m_email_transaction_recipient_i_seq'::regclass),
    "email_transaction_recipient_uuid" bpchar(36) NOT NULL,
    "email_transaction_status_id" int8 NOT NULL,
    "email_transaction_recipient" varchar(255) NOT NULL,
    "email_transaction_recipient_action" varchar(255) NOT NULL,
    "email_transaction_recipient_status" varchar(255) NOT NULL,
    "email_transaction_recipient_diagnostic_code" varchar(255) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_email_transaction_recipient_ms ON public.email_transaction_recipient_ms USING btree (email_transaction_recipient_id);
CREATE UNIQUE INDEX email_transaction_recipient_m_email_transaction_recipient_u_key ON public.email_transaction_recipient_ms USING btree (email_transaction_recipient_uuid);

DROP TABLE IF EXISTS "public"."email_transaction_status_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS email_transaction_status_ms_email_transaction_status_id_seq;

-- Table Definition
CREATE TABLE "public"."email_transaction_status_ms" (
    "email_transaction_status_id" int8 NOT NULL DEFAULT nextval('email_transaction_status_ms_email_transaction_status_id_seq'::regclass),
    "email_transaction_status_uuid" bpchar(36) NOT NULL,
    "email_transaction_id" int8 NOT NULL,
    "email_transaction_status_timestamp" varchar(255) NOT NULL,
    "email_transaction_status_processing_time_milis" int8 NOT NULL,
    "email_transaction_status_smtp_response" varchar(255) NOT NULL,
    "email_transaction_status_remote_mta_ip" varchar(255) NOT NULL,
    "email_transaction_status_reporting_mta" varchar(255) NOT NULL,
    "email_transaction_status_bounce_type" varchar(255) NOT NULL,
    "email_transaction_status_bounce_sub_type" varchar(255) NOT NULL,
    "email_transaction_status_feedback_id" varchar(255) NOT NULL,
    "email_transaction_status_user_agent" varchar(255) NOT NULL,
    "email_transaction_status_complaint_feedback_type" varchar(255) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_email_transaction_status_ms ON public.email_transaction_status_ms USING btree (email_transaction_status_id);
CREATE UNIQUE INDEX email_transaction_status_ms_email_transaction_status_uuid_key ON public.email_transaction_status_ms USING btree (email_transaction_status_uuid);

DROP TABLE IF EXISTS "public"."eudr_area_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS eudr_area_ms_eudr_area_id_seq;

-- Table Definition
CREATE TABLE "public"."eudr_area_ms" (
    "eudr_area_id" int8 NOT NULL DEFAULT nextval('eudr_area_ms_eudr_area_id_seq'::regclass),
    "eudr_area_uuid" bpchar(36) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_eudr_area_ms ON public.eudr_area_ms USING btree (eudr_area_id);

DROP TABLE IF EXISTS "public"."eudr_polygon_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS eudr_polygon_ms_eudr_polygon_id_seq;

-- Table Definition
CREATE TABLE "public"."eudr_polygon_ms" (
    "eudr_polygon_id" int8 NOT NULL DEFAULT nextval('eudr_polygon_ms_eudr_polygon_id_seq'::regclass),
    "eudr_area_id" int8 NOT NULL,
    "eudr_polygon_uuid" bpchar(36) NOT NULL,
    "eudr_polygon_longitude" float8 NOT NULL,
    "eudr_polygon_latitude" float8 NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_eudr_polygon_ms ON public.eudr_polygon_ms USING btree (eudr_polygon_id);

DROP TABLE IF EXISTS "public"."gender_lang_lt";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS gender_lang_lt_gender_lang_id_seq;

-- Table Definition
CREATE TABLE "public"."gender_lang_lt" (
    "gender_lang_id" int8 NOT NULL DEFAULT nextval('gender_lang_lt_gender_lang_id_seq'::regclass),
    "gender_id" int8 NOT NULL,
    "language_id" int8 NOT NULL,
    "gender_lang_uuid" bpchar(36) NOT NULL,
    "gender_lang_title" varchar(255) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_gender_lang_lt ON public.gender_lang_lt USING btree (gender_lang_id);
CREATE UNIQUE INDEX gender_lang_lt_gender_lang_uuid_key ON public.gender_lang_lt USING btree (gender_lang_uuid);

DROP TABLE IF EXISTS "public"."gender_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS gender_ms_gender_id_seq;

-- Table Definition
CREATE TABLE "public"."gender_ms" (
    "gender_id" int8 NOT NULL DEFAULT nextval('gender_ms_gender_id_seq'::regclass),
    "gender_uuid" bpchar(36) NOT NULL,
    "gender_code" varchar(20) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_gender_ms ON public.gender_ms USING btree (gender_id);

DROP TABLE IF EXISTS "public"."grade_template_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS grade_template_ms_grade_template_id_seq;

-- Table Definition
CREATE TABLE "public"."grade_template_ms" (
    "grade_template_id" int8 NOT NULL DEFAULT nextval('grade_template_ms_grade_template_id_seq'::regclass),
    "grade_template_uuid" bpchar(36) NOT NULL,
    "grade_template_type" int4 NOT NULL,
    "grade_template_name" varchar(255) NOT NULL,
    "grade_template_black" float8 NOT NULL,
    "grade_template_half_black" float8 NOT NULL,
    "grade_template_brown" float8 NOT NULL,
    "grade_template_broken" float8 NOT NULL,
    "grade_template_hole_more_than_2" float8 NOT NULL,
    "grade_template_fm" float8 NOT NULL,
    "grade_template_triage" float8 NOT NULL,
    "grade_template_show" bool NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_grade_template_ms ON public.grade_template_ms USING btree (grade_template_id);
CREATE UNIQUE INDEX grade_template_ms_grade_template_uuid_key ON public.grade_template_ms USING btree (grade_template_uuid);

DROP TABLE IF EXISTS "public"."inventory_item_composition_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS inventory_item_composition_ms_inventory_item_composition_id_seq;

-- Table Definition
CREATE TABLE "public"."inventory_item_composition_ms" (
    "inventory_item_composition_id" int8 NOT NULL DEFAULT nextval('inventory_item_composition_ms_inventory_item_composition_id_seq'::regclass),
    "inventory_item_id" int8 NOT NULL,
    "member_id" int8 NOT NULL,
    "inventory_item_composition_uuid" bpchar(36) NOT NULL,
    "inventory_item_composition_weight" float8 NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_inventory_item_composition_ms ON public.inventory_item_composition_ms USING btree (inventory_item_composition_id);
CREATE UNIQUE INDEX inventory_item_composition_ms_inventory_item_composition_uuid_key ON public.inventory_item_composition_ms USING btree (inventory_item_composition_uuid);

DROP TABLE IF EXISTS "public"."inventory_item_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS inventory_item_ms_inventory_item_id_seq;

-- Table Definition
CREATE TABLE "public"."inventory_item_ms" (
    "inventory_item_id" int8 NOT NULL DEFAULT nextval('inventory_item_ms_inventory_item_id_seq'::regclass),
    "inventory_id" int8 NOT NULL,
    "member_grade_id" int8 NOT NULL,
    "inventory_item_uuid" bpchar(36) NOT NULL,
    "inventory_item_weight" float8 NOT NULL,
    "inventory_item_triage" float8 NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_inventory_item_ms ON public.inventory_item_ms USING btree (inventory_item_id);
CREATE UNIQUE INDEX inventory_item_ms_inventory_item_uuid_key ON public.inventory_item_ms USING btree (inventory_item_uuid);

DROP TABLE IF EXISTS "public"."inventory_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS inventory_ms_inventory_id_seq;

-- Table Definition
CREATE TABLE "public"."inventory_ms" (
    "inventory_id" int8 NOT NULL DEFAULT nextval('inventory_ms_inventory_id_seq'::regclass),
    "member_id" int8 NOT NULL,
    "inventory_uuid" bpchar(36) NOT NULL,
    "inventory_weight" float8 NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_inventory_ms ON public.inventory_ms USING btree (inventory_id);

DROP TABLE IF EXISTS "public"."language_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS language_ms_language_id_seq;

-- Table Definition
CREATE TABLE "public"."language_ms" (
    "language_id" int8 NOT NULL DEFAULT nextval('language_ms_language_id_seq'::regclass),
    "language_uuid" bpchar(36) NOT NULL,
    "language_title" varchar(255) NOT NULL,
    "language_code" varchar(255) NOT NULL,
    "language_order" int8 NOT NULL,
    "language_show" bool NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_language_ms ON public.language_ms USING btree (language_id);
CREATE UNIQUE INDEX language_ms_language_uuid_key ON public.language_ms USING btree (language_uuid);

DROP TABLE IF EXISTS "public"."member_forgot_password_trs";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS member_forgot_password_trs_member_forgot_password_id_seq;

-- Table Definition
CREATE TABLE "public"."member_forgot_password_trs" (
    "member_forgot_password_id" int8 NOT NULL DEFAULT nextval('member_forgot_password_trs_member_forgot_password_id_seq'::regclass),
    "member_id" int8 NOT NULL,
    "member_forgot_password_uuid" bpchar(36) NOT NULL,
    "member_forgot_password_otp" varchar(10) NOT NULL,
    "member_forgot_password_expired" timestamp,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_member_forgot_password_trs ON public.member_forgot_password_trs USING btree (member_forgot_password_id);

DROP TABLE IF EXISTS "public"."member_grade_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS member_grade_ms_member_grade_id_seq;

-- Table Definition
CREATE TABLE "public"."member_grade_ms" (
    "member_grade_id" int8 NOT NULL DEFAULT nextval('member_grade_ms_member_grade_id_seq'::regclass),
    "member_id" int8 NOT NULL,
    "member_grade_uuid" bpchar(36) NOT NULL,
    "member_grade_type" int4 NOT NULL,
    "member_grade_name" varchar(255) NOT NULL,
    "member_grade_black" float8 NOT NULL,
    "member_grade_half_black" float8 NOT NULL,
    "member_grade_brown" float8 NOT NULL,
    "member_grade_broken" float8 NOT NULL,
    "member_grade_hole_more_than_2" float8 NOT NULL,
    "member_grade_fm" float8 NOT NULL,
    "member_grade_triage" float8 NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_member_grade_ms ON public.member_grade_ms USING btree (member_grade_id);
CREATE UNIQUE INDEX member_grade_ms_member_grade_uuid_key ON public.member_grade_ms USING btree (member_grade_uuid);

DROP TABLE IF EXISTS "public"."member_info_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS member_info_ms_member_info_id_seq;

-- Table Definition
CREATE TABLE "public"."member_info_ms" (
    "member_info_id" int8 NOT NULL DEFAULT nextval('member_info_ms_member_info_id_seq'::regclass),
    "member_id" int8 NOT NULL,
    "member_info_uuid" bpchar(36) NOT NULL,
    "member_info_location" varchar(255) NOT NULL,
    "member_info_address" text NOT NULL,
    "member_info_longitude" float8 NOT NULL,
    "member_info_latitude" float8 NOT NULL,
    "member_info_plot" int8 NOT NULL,
    "member_info_area_total" float8 NOT NULL,
    "member_info_production_total" float8 NOT NULL,
    "member_info_seller_total" int8 NOT NULL,
    "member_info_buyer_total" int8 NOT NULL,
    "member_info_success_order_total" int8 NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp,
    "regency_id" int8
);


-- Indices
CREATE UNIQUE INDEX pk_member_info_ms ON public.member_info_ms USING btree (member_info_id);

DROP TABLE IF EXISTS "public"."member_log_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS member_log_ms_member_log_id_seq;

-- Table Definition
CREATE TABLE "public"."member_log_ms" (
    "member_log_id" int8 NOT NULL DEFAULT nextval('member_log_ms_member_log_id_seq'::regclass),
    "member_id" int8 NOT NULL,
    "member_log_uuid" bpchar(36) NOT NULL,
    "member_log_notes" text NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_member_log_ms ON public.member_log_ms USING btree (member_log_id);
CREATE UNIQUE INDEX member_log_ms_member_log_uuid_key ON public.member_log_ms USING btree (member_log_uuid);

DROP TABLE IF EXISTS "public"."member_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS member_ms_member_id_seq;

-- Table Definition
CREATE TABLE "public"."member_ms" (
    "member_id" int8 NOT NULL DEFAULT nextval('member_ms_member_id_seq'::regclass),
    "member_role_id" int8 NOT NULL,
    "gender_id" int8 NOT NULL,
    "member_uuid" bpchar(36) NOT NULL,
    "member_email" varchar(255) NOT NULL,
    "member_password" varchar(255) NOT NULL,
    "member_name" varchar(255) NOT NULL,
    "member_nik" varchar(20) NOT NULL,
    "member_phone" varchar(20) NOT NULL,
    "member_active" bool NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp,
    "member_has_phone" bool,
    "member_type_id" int8
);


-- Indices
CREATE UNIQUE INDEX pk_member_ms ON public.member_ms USING btree (member_id);

DROP TABLE IF EXISTS "public"."member_plot_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS member_plot_ms_member_plot_id_seq;

-- Table Definition
CREATE TABLE "public"."member_plot_ms" (
    "member_plot_id" int8 NOT NULL DEFAULT nextval('member_plot_ms_member_plot_id_seq'::regclass),
    "member_id" int8 NOT NULL,
    "member_plot_uuid" bpchar(36) NOT NULL,
    "member_plot_title" varchar(255) NOT NULL,
    "member_plot_address" text NOT NULL,
    "member_plot_area" float8 NOT NULL,
    "member_plot_production" float8 NOT NULL,
    "member_plot_status" int4 NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_member_plot_ms ON public.member_plot_ms USING btree (member_plot_id);

DROP TABLE IF EXISTS "public"."member_polygon_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS member_polygon_ms_member_polygon_id_seq;

-- Table Definition
CREATE TABLE "public"."member_polygon_ms" (
    "member_polygon_id" int8 NOT NULL DEFAULT nextval('member_polygon_ms_member_polygon_id_seq'::regclass),
    "member_plot_id" int8 NOT NULL,
    "member_polygon_uuid" bpchar(36) NOT NULL,
    "member_polygon_longitude" float8 NOT NULL,
    "member_polygon_latitude" float8 NOT NULL,
    "member_polygon_datetime" timestamp,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_member_polygon_ms ON public.member_polygon_ms USING btree (member_polygon_id);

DROP TABLE IF EXISTS "public"."member_role_lang_lt";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS member_role_lang_lt_member_role_lang_id_seq;

-- Table Definition
CREATE TABLE "public"."member_role_lang_lt" (
    "member_role_lang_id" int8 NOT NULL DEFAULT nextval('member_role_lang_lt_member_role_lang_id_seq'::regclass),
    "member_role_id" int8 NOT NULL,
    "language_id" int8 NOT NULL,
    "member_role_lang_uuid" bpchar(36) NOT NULL,
    "member_role_lang_title" varchar(255) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_member_role_lang_lt ON public.member_role_lang_lt USING btree (member_role_lang_id);
CREATE UNIQUE INDEX member_role_lang_lt_member_role_lang_uuid_key ON public.member_role_lang_lt USING btree (member_role_lang_uuid);

DROP TABLE IF EXISTS "public"."member_role_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS member_role_ms_member_role_id_seq;

-- Table Definition
CREATE TABLE "public"."member_role_ms" (
    "member_role_id" int8 NOT NULL DEFAULT nextval('member_role_ms_member_role_id_seq'::regclass),
    "member_role_uuid" bpchar(36) NOT NULL,
    "member_role_code" varchar(255) NOT NULL,
    "member_role_order" int8 NOT NULL,
    "member_role_show" bool NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_member_role_ms ON public.member_role_ms USING btree (member_role_id);

DROP TABLE IF EXISTS "public"."member_token_trs";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS member_token_trs_member_token_id_seq;

-- Table Definition
CREATE TABLE "public"."member_token_trs" (
    "member_token_id" int8 NOT NULL DEFAULT nextval('member_token_trs_member_token_id_seq'::regclass),
    "member_id" int8 NOT NULL,
    "member_token_uuid" bpchar(36) NOT NULL,
    "member_token_expired" timestamp,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_member_token_trs ON public.member_token_trs USING btree (member_token_id);

DROP TABLE IF EXISTS "public"."member_type_lang_lt";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS member_type_lang_lt_member_type_lang_id_seq;

-- Table Definition
CREATE TABLE "public"."member_type_lang_lt" (
    "member_type_lang_id" int8 NOT NULL DEFAULT nextval('member_type_lang_lt_member_type_lang_id_seq'::regclass),
    "member_type_id" int8 NOT NULL,
    "language_id" int8 NOT NULL,
    "member_type_lang_uuid" bpchar(36) NOT NULL,
    "member_type_lang_title" varchar(255) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_member_type_lang_lt ON public.member_type_lang_lt USING btree (member_type_lang_id);
CREATE UNIQUE INDEX member_type_lang_lt_member_type_lang_uuid_key ON public.member_type_lang_lt USING btree (member_type_lang_uuid);

DROP TABLE IF EXISTS "public"."member_type_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS member_type_ms_member_type_id_seq;

-- Table Definition
CREATE TABLE "public"."member_type_ms" (
    "member_type_id" int8 NOT NULL DEFAULT nextval('member_type_ms_member_type_id_seq'::regclass),
    "member_role_id" int8 NOT NULL,
    "member_type_uuid" bpchar(36) NOT NULL,
    "member_type_code" varchar(255) NOT NULL,
    "member_type_order" int2 NOT NULL,
    "member_type_show" bool NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_member_type_ms ON public.member_type_ms USING btree (member_type_id);
CREATE UNIQUE INDEX member_type_ms_member_type_uuid_key ON public.member_type_ms USING btree (member_type_uuid);

DROP TABLE IF EXISTS "public"."migrations";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS migrations_id_seq;

-- Table Definition
CREATE TABLE "public"."migrations" (
    "id" int8 NOT NULL DEFAULT nextval('migrations_id_seq'::regclass),
    "version" varchar(255) NOT NULL,
    "class" varchar(255) NOT NULL,
    "group" varchar(255) NOT NULL,
    "namespace" varchar(255) NOT NULL,
    "time" int4 NOT NULL,
    "batch" int4 NOT NULL
);


-- Indices
CREATE UNIQUE INDEX pk_migrations ON public.migrations USING btree (id);

DROP TABLE IF EXISTS "public"."order_approval_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS order_approval_ms_order_approval_id_seq;

-- Table Definition
CREATE TABLE "public"."order_approval_ms" (
    "order_approval_id" int8 NOT NULL DEFAULT nextval('order_approval_ms_order_approval_id_seq'::regclass),
    "order_id" int8 NOT NULL,
    "order_approval_uuid" bpchar(36) NOT NULL,
    "order_approval_status" int4 NOT NULL,
    "order_approval_expired" timestamp NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_order_approval_ms ON public.order_approval_ms USING btree (order_approval_id);

DROP TABLE IF EXISTS "public"."order_buyer_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS order_buyer_ms_order_buyer_id_seq;

-- Table Definition
CREATE TABLE "public"."order_buyer_ms" (
    "order_buyer_id" int8 NOT NULL DEFAULT nextval('order_buyer_ms_order_buyer_id_seq'::regclass),
    "order_id" int8 NOT NULL,
    "member_id" int8 NOT NULL,
    "order_buyer_uuid" bpchar(36) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_order_buyer_ms ON public.order_buyer_ms USING btree (order_buyer_id);

DROP TABLE IF EXISTS "public"."order_composition_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS order_composition_ms_order_composition_id_seq;

-- Table Definition
CREATE TABLE "public"."order_composition_ms" (
    "order_composition_id" int8 NOT NULL DEFAULT nextval('order_composition_ms_order_composition_id_seq'::regclass),
    "order_id" int8 NOT NULL,
    "member_id" int8 NOT NULL,
    "order_composition_uuid" bpchar(36) NOT NULL,
    "order_composition_weight" float8 NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_order_composition_ms ON public.order_composition_ms USING btree (order_composition_id);
CREATE UNIQUE INDEX order_composition_ms_order_composition_uuid_key ON public.order_composition_ms USING btree (order_composition_uuid);

DROP TABLE IF EXISTS "public"."order_inventory_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS order_inventory_ms_order_inventory_id_seq;

-- Table Definition
CREATE TABLE "public"."order_inventory_ms" (
    "order_inventory_id" int8 NOT NULL DEFAULT nextval('order_inventory_ms_order_inventory_id_seq'::regclass),
    "order_id" int8 NOT NULL,
    "inventory_item_id" int8 NOT NULL,
    "order_inventory_uuid" bpchar(36) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_order_inventory_ms ON public.order_inventory_ms USING btree (order_inventory_id);
CREATE UNIQUE INDEX order_inventory_ms_order_inventory_uuid_key ON public.order_inventory_ms USING btree (order_inventory_uuid);

DROP TABLE IF EXISTS "public"."order_log_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS order_log_ms_order_log_id_seq;

-- Table Definition
CREATE TABLE "public"."order_log_ms" (
    "order_log_id" int8 NOT NULL DEFAULT nextval('order_log_ms_order_log_id_seq'::regclass),
    "order_id" int8 NOT NULL,
    "order_log_uuid" bpchar(36) NOT NULL,
    "order_log_writer" varchar(255) NOT NULL,
    "order_log_writer_type" varchar(255) NOT NULL,
    "order_log_text" text NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_order_log_ms ON public.order_log_ms USING btree (order_log_id);

DROP TABLE IF EXISTS "public"."order_mapbox_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS order_mapbox_ms_order_mapbox_id_seq;

-- Table Definition
CREATE TABLE "public"."order_mapbox_ms" (
    "order_mapbox_id" int8 NOT NULL DEFAULT nextval('order_mapbox_ms_order_mapbox_id_seq'::regclass),
    "order_id" int8 NOT NULL,
    "order_mapbox_uuid" bpchar(36) NOT NULL,
    "order_mapbox_longitude" float8 NOT NULL,
    "order_mapbox_latitude" float8 NOT NULL,
    "order_mapbox_json" text NOT NULL,
    "order_mapbox_address_name" varchar(255) NOT NULL,
    "order_mapbox_address_street_name" varchar(255) NOT NULL,
    "order_mapbox_address_number" varchar(255) NOT NULL,
    "order_mapbox_street_name" varchar(255) NOT NULL,
    "order_mapbox_neighborhood_name" varchar(255) NOT NULL,
    "order_mapbox_postcode" varchar(255) NOT NULL,
    "order_mapbox_place_name" varchar(255) NOT NULL,
    "order_mapbox_district_name" varchar(255) NOT NULL,
    "order_mapbox_region_name" varchar(255) NOT NULL,
    "order_mapbox_country_name" varchar(255) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_order_mapbox_ms ON public.order_mapbox_ms USING btree (order_mapbox_id);

DROP TABLE IF EXISTS "public"."order_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS order_ms_order_id_seq;

-- Table Definition
CREATE TABLE "public"."order_ms" (
    "order_id" int8 NOT NULL DEFAULT nextval('order_ms_order_id_seq'::regclass),
    "order_uuid" bpchar(36) NOT NULL,
    "order_number" int4 NOT NULL,
    "order_date" date NOT NULL,
    "order_weight" float8 NOT NULL,
    "order_weight_proof" text NOT NULL,
    "order_item_proof" text NOT NULL,
    "order_seller_proof" text NOT NULL,
    "order_longitude" float8 NOT NULL,
    "order_latitude" float8 NOT NULL,
    "order_place_name" varchar(255) NOT NULL,
    "order_type" int4 NOT NULL,
    "order_status" int4 NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp,
    "order_remaining_weight" float8
);


-- Indices
CREATE UNIQUE INDEX pk_order_ms ON public.order_ms USING btree (order_id);
CREATE UNIQUE INDEX order_ms_order_uuid_key ON public.order_ms USING btree (order_uuid);

DROP TABLE IF EXISTS "public"."order_proof_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS order_proof_ms_order_proof_id_seq;

-- Table Definition
CREATE TABLE "public"."order_proof_ms" (
    "order_proof_id" int8 NOT NULL DEFAULT nextval('order_proof_ms_order_proof_id_seq'::regclass),
    "member_id" int8 NOT NULL,
    "order_id" int8 NOT NULL,
    "proof_id" int8 NOT NULL,
    "order_proof_uuid" bpchar(36) NOT NULL,
    "order_proof_image" text NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_order_proof_ms ON public.order_proof_ms USING btree (order_proof_id);
CREATE UNIQUE INDEX order_proof_ms_order_proof_uuid_key ON public.order_proof_ms USING btree (order_proof_uuid);

DROP TABLE IF EXISTS "public"."order_seller_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS order_seller_ms_order_seller_id_seq;

-- Table Definition
CREATE TABLE "public"."order_seller_ms" (
    "order_seller_id" int8 NOT NULL DEFAULT nextval('order_seller_ms_order_seller_id_seq'::regclass),
    "order_id" int8 NOT NULL,
    "member_id" int8 NOT NULL,
    "order_seller_uuid" bpchar(36) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_order_seller_ms ON public.order_seller_ms USING btree (order_seller_id);

DROP TABLE IF EXISTS "public"."proof_flow_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS proof_flow_ms_proof_flow_id_seq;

-- Table Definition
CREATE TABLE "public"."proof_flow_ms" (
    "proof_flow_id" int8 NOT NULL DEFAULT nextval('proof_flow_ms_proof_flow_id_seq'::regclass),
    "proof_flow_uuid" bpchar(36) NOT NULL,
    "proof_flow" varchar(255) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_proof_flow_ms ON public.proof_flow_ms USING btree (proof_flow_id);
CREATE UNIQUE INDEX proof_flow_ms_proof_flow_uuid_key ON public.proof_flow_ms USING btree (proof_flow_uuid);

DROP TABLE IF EXISTS "public"."proof_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS proof_ms_proof_id_seq;

-- Table Definition
CREATE TABLE "public"."proof_ms" (
    "proof_id" int8 NOT NULL DEFAULT nextval('proof_ms_proof_id_seq'::regclass),
    "proof_flow_id" int8 NOT NULL,
    "role_id" int8 NOT NULL,
    "proof_uuid" bpchar(36) NOT NULL,
    "proof_title" varchar(255) NOT NULL,
    "proof_code" varchar(255) NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_proof_ms ON public.proof_ms USING btree (proof_id);
CREATE UNIQUE INDEX proof_ms_proof_uuid_key ON public.proof_ms USING btree (proof_uuid);

DROP TABLE IF EXISTS "public"."province_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS province_ms_province_id_seq;

-- Table Definition
CREATE TABLE "public"."province_ms" (
    "province_id" int8 NOT NULL DEFAULT nextval('province_ms_province_id_seq'::regclass),
    "province_uuid" bpchar(36) NOT NULL,
    "province_title" varchar(255) NOT NULL,
    "province_code" varchar(255) NOT NULL,
    "province_order" int2 NOT NULL,
    "province_show" bool NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_province_ms ON public.province_ms USING btree (province_id);
CREATE UNIQUE INDEX province_ms_province_uuid_key ON public.province_ms USING btree (province_uuid);

DROP TABLE IF EXISTS "public"."randement_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS randement_ms_randement_id_seq;

-- Table Definition
CREATE TABLE "public"."randement_ms" (
    "randement_id" int8 NOT NULL DEFAULT nextval('randement_ms_randement_id_seq'::regclass),
    "order_id" int8 NOT NULL,
    "randement_uuid" bpchar(36) NOT NULL,
    "randement_percentage" float8 NOT NULL,
    "randement_water_percentage" float8 NOT NULL,
    "randement_husk_percentage" float8 NOT NULL,
    "randement_cherry_percentage" float8 NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_randement_ms ON public.randement_ms USING btree (randement_id);
CREATE UNIQUE INDEX randement_ms_randement_uuid_key ON public.randement_ms USING btree (randement_uuid);

DROP TABLE IF EXISTS "public"."regency_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS regency_ms_regency_id_seq;

-- Table Definition
CREATE TABLE "public"."regency_ms" (
    "regency_id" int8 NOT NULL DEFAULT nextval('regency_ms_regency_id_seq'::regclass),
    "province_id" int8 NOT NULL,
    "regency_uuid" bpchar(36) NOT NULL,
    "regency_title" varchar(255) NOT NULL,
    "regency_code" varchar(255) NOT NULL,
    "regency_order" int2 NOT NULL,
    "regency_show" bool NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_regency_ms ON public.regency_ms USING btree (regency_id);
CREATE UNIQUE INDEX regency_ms_regency_uuid_key ON public.regency_ms USING btree (regency_uuid);

DROP TABLE IF EXISTS "public"."transaction_ms";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS transaction_ms_transaction_id_seq;

-- Table Definition
CREATE TABLE "public"."transaction_ms" (
    "transaction_id" int8 NOT NULL DEFAULT nextval('transaction_ms_transaction_id_seq'::regclass),
    "inventory_id" int8 NOT NULL,
    "order_id" int8 NOT NULL,
    "transaction_uuid" bpchar(36) NOT NULL,
    "transaction_weight" float8 NOT NULL,
    "transaction_type" int4 NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    "deleted_at" timestamp
);


-- Indices
CREATE UNIQUE INDEX pk_transaction_ms ON public.transaction_ms USING btree (transaction_id);
CREATE UNIQUE INDEX transaction_ms_transaction_uuid_key ON public.transaction_ms USING btree (transaction_uuid);


INSERT INTO "public"."admin_level_bind_trs" ("admin_level_bind_id", "admin_level_id", "admin_id", "admin_level_bind_uuid", "created_at", "updated_at", "deleted_at") VALUES
(1, 1, 1, '19a5cc9a-68e4-42fd-9fa2-4e7a2bc7222c', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(2, 1, 2, '4679b199-1b93-4bda-b338-d12d90e48195', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(3, 2, 3, 'ea3398b2-985e-4271-aea9-a23a3cfbd70b', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL);
INSERT INTO "public"."admin_level_lang_lt" ("admin_level_lang_id", "admin_level_id", "language_id", "admin_level_lang_uuid", "admin_level_lang_title", "created_at", "updated_at", "deleted_at") VALUES
(1, 1, 1, '590ae884-2807-4ad0-8a21-fc93e2d1cc67', 'Admin', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(2, 1, 2, '90a8b88c-ee35-4bea-9d02-7a215a3bd472', 'Admin', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(3, 2, 1, 'cd1355bc-6874-4ed2-870d-cdd20471d2fb', 'Staff', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(4, 2, 2, '637eafda-89dc-4b72-81fb-c460794a16a9', 'Staf', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL);
INSERT INTO "public"."admin_level_ms" ("admin_level_id", "admin_level_uuid", "admin_level_code", "admin_level_order", "admin_level_show", "created_at", "updated_at", "deleted_at") VALUES
(1, 'f3d0acd3-275c-4ccd-91a6-561d83920296', 'admin', 1, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(2, '0e5390f1-fb50-4daa-b374-0b45b9bca8fd', 'staff', 2, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL);

INSERT INTO "public"."admin_ms" ("admin_id", "admin_uuid", "admin_email", "admin_password", "admin_name", "admin_phone", "admin_active", "created_at", "updated_at", "deleted_at") VALUES
(1, 'f4b3b47f-5e5a-4e9d-afa1-8cfd0b9154ca', 'filbert@onerosolutions.com', '$2y$10$1t6I3EbDiofJbXESlgQMPO1vrroI7Qjcf1YuJLVKdTR5etjwkYjeG', 'Admin Onero', '081234567890', 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(2, 'a2473c73-0918-44f6-9608-ff152dc59474', 'rinaldi@intraniaga.com', '$2y$10$yBQUhyGJGYrgNxBCWVHuV.ZtRsSXOiiVYfkNF9QqOOCVMWLzjGNTi', 'Rinaldi', '081234567890', 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(3, '4604643e-21ab-4255-9808-aa669fc55873', 'filbertlimena@gmail.com', '$2y$10$ts3Qj.NgCI9LNdFLLa1NCuZCYEqMFy0XHBM6mHYAg6OTfrBr3SOAO', 'Staff Onero', '081234567890', 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL);
INSERT INTO "public"."admin_token_trs" ("admin_token_id", "admin_id", "admin_token_uuid", "admin_token_expired", "created_at", "updated_at", "deleted_at") VALUES
(1, 3, '71572ab6-6978-4577-87e0-b57e09a2d733', NULL, '2025-09-02 14:56:13', '2025-09-02 14:56:13', NULL);












INSERT INTO "public"."gender_lang_lt" ("gender_lang_id", "gender_id", "language_id", "gender_lang_uuid", "gender_lang_title", "created_at", "updated_at", "deleted_at") VALUES
(1, 1, 1, '1abd0078-a467-43b5-9cb9-f62aa4e9b636', 'Male', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(2, 1, 2, '48387089-0f7b-495a-b7bd-4d8f3f183aa7', 'Laki-laki', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(3, 2, 1, 'fdf1dc81-bede-4897-b84c-5d18860bd93d', 'Female', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(4, 2, 2, 'a66f15f4-86b9-4408-8969-e85ca9951e60', 'Perempuan', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL);
INSERT INTO "public"."gender_ms" ("gender_id", "gender_uuid", "gender_code", "created_at", "updated_at", "deleted_at") VALUES
(1, '96b1813c-671a-4e7b-881a-cddbd046dc88', 'male', '2025-09-02 14:55:23', '2025-09-02 14:55:23', NULL),
(2, 'f5f33baf-9072-4cbb-80d8-2f9aca3dbba7', 'female', '2025-09-02 14:55:23', '2025-09-02 14:55:23', NULL);
INSERT INTO "public"."grade_template_ms" ("grade_template_id", "grade_template_uuid", "grade_template_type", "grade_template_name", "grade_template_black", "grade_template_half_black", "grade_template_brown", "grade_template_broken", "grade_template_hole_more_than_2", "grade_template_fm", "grade_template_triage", "grade_template_show", "created_at", "updated_at", "deleted_at") VALUES
(1, 'c50848d8-9609-423a-a7a9-e1d4cd9a3ea6', 0, 'G1', 0.2, 0.2, 0.3, 0.2, 0.3, 0, 1.2, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(2, '0f9e9013-e25b-46ea-97c8-eb1e6f6536b4', 0, 'G2', 0.6, 0.6, 0.6, 0, 0.6, 0.1, 2.5, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(3, '8fbd72cd-4204-482e-b6dc-f53685afef67', 0, 'G3', 1, 1, 1, 0.3, 1, 0.2, 4.5, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(4, 'bb6f5f4d-a9d6-4fbc-a295-a344ef78259c', 0, 'D60', 1.2, 1.2, 1.2, 1.2, 1.2, 0.3, 6.3, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(5, 'b02abbe2-367d-46e7-99a0-a257cb895736', 0, 'D80', 1.5, 1.5, 1.5, 1.5, 1.5, 0.4, 7.9, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(6, 'f7cb6f89-2671-4681-bbf5-f327b3a96314', 0, 'D120', 2, 2, 2, 2, 2, 0.5, 10.5, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(7, 'e75b0699-936f-4b87-aa47-f78528bd3a44', 0, 'D150', 3, 3, 3, 3, 3, 0.7, 15.7, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(8, 'f52cfb39-0fe0-4e98-9b7c-db08b4284649', 0, '20/25', 5, 5, 5, 5, 4, 1, 25, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(9, '9ab67317-caa4-43e5-97bc-08cb138ee825', 0, '30/35', 6, 7, 7, 6.5, 7, 1.5, 35, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(10, '344e809b-59f2-443b-8ebb-7f923be699f6', 0, '40/45', 8, 9, 9, 8.5, 8, 2.5, 45, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(11, 'ca5aa20f-49ce-4c70-999c-cc4cc4201d03', 0, '50/55', 9, 9, 9, 15, 9, 4, 55, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(12, '1090f090-2d3f-452d-843f-9c161033ec9f', 0, '60/65', 10, 10, 10, 19, 10, 6, 65, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(13, '2fa32939-9213-4f2b-b0ec-5b1c77025d01', 0, '70/75', 11, 11, 11, 21, 11, 10, 75, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(14, '33c23502-02df-4646-a23c-848ec18812d2', 0, '80/85', 12, 12, 12, 25, 11, 13, 85, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(15, 'f5d735e9-a19f-4660-a484-c79cb1f39f86', 1, 'LBR', 16, 16, 17, 17, 17, 17, 100, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL);
INSERT INTO "public"."inventory_item_composition_ms" ("inventory_item_composition_id", "inventory_item_id", "member_id", "inventory_item_composition_uuid", "inventory_item_composition_weight", "created_at", "updated_at", "deleted_at") VALUES
(1, 1, 1, '5072da63-5235-47a0-9a6c-f7ef981a1ac3', 0.376968, '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL),
(2, 2, 1, '410acd08-2411-4e58-ba19-a35994a9bded', 7.8396, '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL),
(3, 3, 1, 'e5aefed1-8f43-47b7-9c13-25a5013a4bf6', 0.123432, '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL),
(4, 1, 2, '2bcbd178-0193-40be-817f-cb32c1853af6', 0.376968, '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL),
(5, 2, 2, '0fc0fcd2-32c3-4922-bad9-b8a0c27778ae', 7.8396, '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL),
(6, 3, 2, 'ad3266c9-874a-4846-8a47-52ec85199886', 0.123432, '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL),
(7, 1, 3, '335b5220-aabc-4a58-937c-eafaec3b6100', 0.376968, '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL),
(8, 2, 3, '9eb2b049-405d-493f-acc0-31921ba50c85', 7.8396, '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL),
(9, 3, 3, 'd9bd1063-93d4-439d-9bc0-e3f36bbf51c2', 0.123432, '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL);
INSERT INTO "public"."inventory_item_ms" ("inventory_item_id", "inventory_id", "member_grade_id", "inventory_item_uuid", "inventory_item_weight", "inventory_item_triage", "created_at", "updated_at", "deleted_at") VALUES
(1, 1, 15, 'ee281e85-15aa-4f21-885e-6a010d4f0132', 1.13, 100, '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL),
(2, 1, 12, 'b1d2a5d1-40c9-44b4-a580-1b5b1218ee1d', 23.5, 1.2, '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL),
(3, 1, 7, '83beb20a-048a-4d9f-93b1-4e4dd55ff288', 0.37, 4.52, '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL);
INSERT INTO "public"."inventory_ms" ("inventory_id", "member_id", "inventory_uuid", "inventory_weight", "created_at", "updated_at", "deleted_at") VALUES
(1, 5, 'e9e88a8d-8061-4ad7-97b8-5aa104352da9', 25, '2025-09-02 14:59:30', '2025-09-02 16:26:04', NULL);
INSERT INTO "public"."language_ms" ("language_id", "language_uuid", "language_title", "language_code", "language_order", "language_show", "created_at", "updated_at", "deleted_at") VALUES
(1, 'bdba56eb-0722-4f0d-8a2f-15d620b243a3', 'English', 'en', 1, 't', '2025-09-02 14:55:23', '2025-09-02 14:55:23', NULL),
(2, '0a7da979-44ae-4ffc-8c28-a0204ac76eab', 'Bahasa Indonesia', 'id', 2, 't', '2025-09-02 14:55:23', '2025-09-02 14:55:23', NULL);

INSERT INTO "public"."member_grade_ms" ("member_grade_id", "member_id", "member_grade_uuid", "member_grade_type", "member_grade_name", "member_grade_black", "member_grade_half_black", "member_grade_brown", "member_grade_broken", "member_grade_hole_more_than_2", "member_grade_fm", "member_grade_triage", "created_at", "updated_at", "deleted_at") VALUES
(1, 5, 'c8012d79-77f0-4144-b493-5d96a2373605', 0, '20/25', 5, 5, 5, 5, 4, 1, 25, '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL),
(2, 5, 'd32ef2d1-d313-450d-89eb-bb2a2875daea', 0, '30/35', 6, 7, 7, 6.5, 7, 1.5, 35, '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL),
(3, 5, 'edf8c144-a56c-47dd-a014-38814b7b4bb0', 0, '40/45', 8, 9, 9, 8.5, 8, 2.5, 45, '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL),
(4, 5, '932b0b9d-c29e-4b61-a086-433ae45e935e', 0, '50/55', 9, 9, 9, 15, 9, 4, 55, '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL),
(5, 5, '2c3c0385-5263-48a1-ae3a-9e5ae2d0d8b7', 0, '60/65', 10, 10, 10, 19, 10, 6, 65, '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL),
(6, 5, 'd673a0f4-5e7c-4cde-ba34-bf20c39acd0c', 0, '70/75', 11, 11, 11, 21, 11, 10, 75, '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL),
(7, 5, '3dac3599-9bba-4897-a289-d829e9ef45e4', 0, '80/85', 12, 12, 12, 25, 11, 13, 85, '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL),
(8, 5, '96a8cc62-f107-456a-a6f5-0337b5de9f35', 0, 'D120', 2, 2, 2, 2, 2, 0.5, 10.5, '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL),
(9, 5, 'cadb74f3-281f-4b11-8de5-5b963a3a8844', 0, 'D150', 3, 3, 3, 3, 3, 0.7, 15.7, '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL),
(10, 5, 'c22e8245-9313-49c8-936d-aed08f647f29', 0, 'D60', 1.2, 1.2, 1.2, 1.2, 1.2, 0.3, 6.3, '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL),
(11, 5, '3f671948-0131-4316-ad1a-fe036ac73c27', 0, 'D80', 1.5, 1.5, 1.5, 1.5, 1.5, 0.4, 7.9, '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL),
(12, 5, '9e936fce-381a-4f1d-9d45-082672b61eb3', 0, 'G1', 0.2, 0.2, 0.3, 0.2, 0.3, 0, 1.2, '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL),
(13, 5, '470e3857-da6f-4ff4-8f22-88739dfae962', 0, 'G2', 0.6, 0.6, 0.6, 0, 0.6, 0.1, 2.5, '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL),
(14, 5, '131cf452-409a-404f-b8bf-818becdc478b', 0, 'G3', 1, 1, 1, 0.3, 1, 0.2, 4.5, '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL),
(15, 5, 'a4de8c6a-d2c8-4c7d-a534-87386c0b0aa8', 1, 'LBR', 16, 16, 17, 17, 17, 17, 100, '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL);
INSERT INTO "public"."member_info_ms" ("member_info_id", "member_id", "member_info_uuid", "member_info_location", "member_info_address", "member_info_longitude", "member_info_latitude", "member_info_plot", "member_info_area_total", "member_info_production_total", "member_info_seller_total", "member_info_buyer_total", "member_info_success_order_total", "created_at", "updated_at", "deleted_at", "regency_id") VALUES
(1, 1, '64d8f7dc-1660-4fc1-9afb-5bf4a68acc4e', 'Farmer 1 Location', 'Farmer 1 Address', 0, 0, 0, 0, 0, 0, 1, 1, '2025-09-02 14:56:54', '2025-09-02 15:43:23', NULL, 0),
(2, 2, 'c8350a7d-08a0-4af2-b93e-8cc5d97ddf83', 'Farmer 2 Location', 'Farmer 2 Address
', 0, 0, 0, 0, 0, 0, 1, 1, '2025-09-02 14:57:21', '2025-09-02 15:45:02', NULL, 0),
(3, 3, '1718f20b-1f2a-4be1-b3e2-0633c18dd0dd', 'Farmer 3 Location', 'Farmer 3 Address', 0, 0, 0, 0, 0, 0, 1, 1, '2025-09-02 14:57:49', '2025-09-02 15:45:59', NULL, 0),
(5, 5, 'f1af83c9-3e99-4742-b8bd-c0a35add9db1', 'Exporter Location', 'Exporter Address', 0, 0, 0, 0, 0, 1, 0, 1, '2025-09-02 14:59:30', '2025-09-02 15:49:57', NULL, 159),
(4, 4, 'dba9f65d-ab5e-462b-b22f-0eae1fdc34a4', 'Collector Location', 'Collector Address', 891237598127, 9348750938, 0, 0, 0, 1, 1, 4, '2025-09-02 14:58:54', '2025-09-02 15:49:57', NULL, 0);

INSERT INTO "public"."member_ms" ("member_id", "member_role_id", "gender_id", "member_uuid", "member_email", "member_password", "member_name", "member_nik", "member_phone", "member_active", "created_at", "updated_at", "deleted_at", "member_has_phone", "member_type_id") VALUES
(1, 1, 2, '02955736-d558-4cc7-85cb-b1f8daea30f1', 'Farmer1@mail.com', '$2y$10$p2pvEgtd0iAMew500tBlCuuz0FkgnKjvrpCWdbzffwyC5jdZrTH3W', 'Farmer 1', '0918325806123758', '081254314523462', 't', '2025-09-02 14:56:54', '2025-09-02 14:56:54', NULL, 't', 0),
(2, 1, 1, '25d56c21-bb59-41bd-b1a5-451511736071', 'farmer2@mail.com', '$2y$10$4kevavB4XMQUap7Y/EjHZe9f3oEdf8qnZ6XAk6gyT6pSM9kR2Gxr.', 'Farmer 2', '7832568720105819', '081523875813250', 't', '2025-09-02 14:57:21', '2025-09-02 14:57:21', NULL, 't', 0),
(3, 1, 1, '422c6815-6e5f-4247-a7c5-1d7aecc862dc', 'farmer3@mail.com', '$2y$10$ifsZO0Jz1u7nfZJ6PsVyAuwWBKq2agF.vCz6VjYN3kVpOh1blk7Nu', 'Farmer 3', '9831275198263598', '085321787561827', 't', '2025-09-02 14:57:49', '2025-09-02 14:57:49', NULL, 't', 0),
(5, 3, 0, 'f80be46c-d684-4b27-b60e-c6216d7ca275', 'exporter@mail.com', '$2y$10$xTsU4bqtiGXO/sPOJjHPDeJyN1oBWereDFVHU1cLaUtQgWSyNVd2W', 'Exporter', '', '091283501237589', 't', '2025-09-02 14:59:30', '2025-09-02 14:59:30', NULL, 't', 2),
(4, 2, 1, '817d638f-a829-4805-8a42-76f4f8273d33', 'collector@mail.com', '$2y$10$tF0FSsrC/6R1jj.3zsaVuenPtkT1MOg0UJT7RxloSHo7C0uVQ757u', 'Collector', '0912375912638756', '081239567128376', 't', '2025-09-02 14:58:54', '2025-09-02 14:58:54', NULL, 't', 0);


INSERT INTO "public"."member_role_lang_lt" ("member_role_lang_id", "member_role_id", "language_id", "member_role_lang_uuid", "member_role_lang_title", "created_at", "updated_at", "deleted_at") VALUES
(1, 1, 1, 'b95325a9-f339-42bf-9e3f-96582cb72b28', 'Farmer', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(2, 1, 2, '28830e5d-9c3e-48c9-930e-d939d694cb27', 'Petani', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(3, 2, 1, '42bfd787-dced-4cb9-8616-701a4e67c8fa', 'Collector', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(4, 2, 2, '7166582d-da82-422e-b8fb-6fc94e799c99', 'Pengepul', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(5, 3, 1, 'aef38931-002c-4468-9e59-2fe970df5b5c', 'Exporter', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(6, 3, 2, '029c16c7-d155-4a45-8aa2-a909367aabff', 'Exportir', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(7, 4, 1, '6dc553e7-0049-4b25-8bfe-9e095c450f99', 'Buyer', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(8, 4, 2, '0253815f-8a74-4c76-aee4-90addaebe76d', 'Pembeli', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL);
INSERT INTO "public"."member_role_ms" ("member_role_id", "member_role_uuid", "member_role_code", "member_role_order", "member_role_show", "created_at", "updated_at", "deleted_at") VALUES
(1, '193f9bd9-c769-4152-a9bb-0ef1c0b40053', 'farmer', 1, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(2, 'a3d135fb-d96d-4b1e-b48f-88b44868c30e', 'collector', 2, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(3, 'ff8d529f-9a70-4694-a5db-657160108451', 'exporter', 3, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(4, 'dccc9aca-ea78-42b8-946d-7a0a730b4ca8', 'buyer', 4, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL);
INSERT INTO "public"."member_token_trs" ("member_token_id", "member_id", "member_token_uuid", "member_token_expired", "created_at", "updated_at", "deleted_at") VALUES
(5, 5, '4920d8a1-c79f-4f62-b31c-50be72c82b48', '2025-09-03 15:47:19', '2025-09-02 15:47:19', '2025-09-02 15:47:19', NULL),
(6, 5, '91d2f3bd-55bd-4f03-805a-c07a2970cf40', '2025-09-03 15:47:36', '2025-09-02 15:47:36', '2025-09-02 15:47:36', NULL),
(7, 4, 'be4ab315-3f43-4e1f-b91e-59011eb1edba', '2025-09-03 15:47:57', '2025-09-02 15:47:57', '2025-09-02 15:47:57', NULL);
INSERT INTO "public"."member_type_lang_lt" ("member_type_lang_id", "member_type_id", "language_id", "member_type_lang_uuid", "member_type_lang_title", "created_at", "updated_at", "deleted_at") VALUES
(1, 1, 1, 'd729fd17-7aed-4fb3-b073-e9457bdf2b3a', 'Individual', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(2, 1, 2, '73dc516f-bc1c-4341-966e-39245feb4cc6', 'Individu', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(3, 2, 1, 'f7967518-1042-4c54-b2c3-d6a0c09444cd', 'Company', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(4, 2, 2, 'e8adaab9-405a-413d-89b9-837761595876', 'Perusahaan', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(5, 3, 1, '02fcc4c0-6c87-4d17-8a61-c1a05c300c01', 'Trader', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(6, 3, 2, '0b6539c1-a214-4429-8a73-10f5df2b1f51', 'Pedagang', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL);
INSERT INTO "public"."member_type_ms" ("member_type_id", "member_role_id", "member_type_uuid", "member_type_code", "member_type_order", "member_type_show", "created_at", "updated_at", "deleted_at") VALUES
(1, 3, 'db96fb3f-b039-4652-9a14-2310c546b34e', 'individual', 1, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(2, 3, '19d5a97a-7231-41a7-8ae6-29de3ec53421', 'company', 2, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(3, 4, '56c94b66-80a2-4cd9-bd3a-aa486f8c232b', 'trader', 2, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL);
INSERT INTO "public"."migrations" ("id", "version", "class", "group", "namespace", "time", "batch") VALUES
(1, '2024-07-22-102743', 'App\Database\Migrations\InitialDatabase', 'default', 'App', 1756799716, 1),
(2, '2025-08-19-071727', 'App\Database\Migrations\Phase2', 'default', 'App', 1756799716, 1),
(3, '2025-08-19-080851', 'App\Database\Migrations\UpdateAdminLevelMs', 'default', 'App', 1756799716, 1),
(4, '2025-08-19-080935', 'App\Database\Migrations\UpdateMemberRoleMs', 'default', 'App', 1756799716, 1),
(5, '2025-08-19-080948', 'App\Database\Migrations\UpdateGenderMs', 'default', 'App', 1756799716, 1),
(6, '2025-08-19-081304', 'App\Database\Migrations\UpdateMemberMs', 'default', 'App', 1756799716, 1),
(7, '2025-08-22-100231', 'App\Database\Migrations\AddRegencyId', 'default', 'App', 1756799716, 1),
(8, '2025-08-25-121215', 'App\Database\Migrations\UpdateOrderMs', 'default', 'App', 1756799716, 1);
INSERT INTO "public"."order_approval_ms" ("order_approval_id", "order_id", "order_approval_uuid", "order_approval_status", "order_approval_expired", "created_at", "updated_at", "deleted_at") VALUES
(1, 1, '5be90bed-a60c-41ff-9d85-18028eff25ce', 1, '2025-09-02 15:58:06', '2025-09-02 15:43:07', '2025-09-02 15:43:23', NULL),
(2, 2, '989947c8-b7af-41ec-88ef-7c77e3a1f8f5', 1, '2025-09-02 15:59:36', '2025-09-02 15:44:36', '2025-09-02 15:45:02', NULL),
(3, 3, 'f74d3a79-8d2d-4622-b447-a891bf4b9cc3', 1, '2025-09-02 16:00:37', '2025-09-02 15:45:37', '2025-09-02 15:45:59', NULL),
(4, 4, '5644362a-5d0e-4bc9-9fb8-f5e4b80b9d3b', 1, '2025-09-02 16:04:41', '2025-09-02 15:49:41', '2025-09-02 15:49:57', NULL);
INSERT INTO "public"."order_buyer_ms" ("order_buyer_id", "order_id", "member_id", "order_buyer_uuid", "created_at", "updated_at", "deleted_at") VALUES
(1, 1, 4, 'e34f2ca2-a1ad-45d2-b60a-5a8c63145196', '2025-09-02 15:41:50', '2025-09-02 15:41:50', NULL),
(2, 2, 4, 'e87b197b-1cf7-45b7-8092-7a230cd601f1', '2025-09-02 15:43:06', '2025-09-02 15:43:06', NULL),
(3, 3, 4, 'f84f9bc8-2adb-4822-9847-e2df00d85458', '2025-09-02 15:44:44', '2025-09-02 15:44:44', NULL),
(4, 4, 5, '959b5ec9-5fb3-47e3-9aaf-40c92004f91b', '2025-09-02 15:47:04', '2025-09-02 15:47:04', NULL);
INSERT INTO "public"."order_composition_ms" ("order_composition_id", "order_id", "member_id", "order_composition_uuid", "order_composition_weight", "created_at", "updated_at", "deleted_at") VALUES
(6, 4, 2, '2df98718-db11-48c1-9fcc-c536a5a5a363', 8.34, '2025-09-02 15:49:27', '2025-09-02 15:49:27', NULL),
(7, 4, 3, '9cc5febd-075f-4384-b215-58ae98ac9bf1', 8.34, '2025-09-02 15:49:27', '2025-09-02 15:49:27', NULL),
(5, 4, 1, 'a4449210-db6e-4c1f-9442-774c8e4c3d13', 8.34, '2025-09-02 15:49:27', '2025-09-02 15:49:27', NULL);
INSERT INTO "public"."order_inventory_ms" ("order_inventory_id", "order_id", "inventory_item_id", "order_inventory_uuid", "created_at", "updated_at", "deleted_at") VALUES
(1, 4, 1, '4b96f5f4-3499-4b54-8a70-984175d7967f', '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL),
(2, 4, 2, 'c25e4874-9ca6-475f-ba35-d5bca155f15b', '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL),
(3, 4, 3, '4d6cc9b5-8729-490f-989d-a689be60094f', '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL);

INSERT INTO "public"."order_mapbox_ms" ("order_mapbox_id", "order_id", "order_mapbox_uuid", "order_mapbox_longitude", "order_mapbox_latitude", "order_mapbox_json", "order_mapbox_address_name", "order_mapbox_address_street_name", "order_mapbox_address_number", "order_mapbox_street_name", "order_mapbox_neighborhood_name", "order_mapbox_postcode", "order_mapbox_place_name", "order_mapbox_district_name", "order_mapbox_region_name", "order_mapbox_country_name", "created_at", "updated_at", "deleted_at") VALUES
(1, 1, 'f8a11c8a-ade3-42a1-966a-ec2dfb261b8c', 109.3261931, -0.0572853, '{"type":"FeatureCollection","features":[{"type":"Feature","id":"dXJuOm1ieHBsYzpGeUhzWnc","geometry":{"type":"Point","coordinates":[109.32818,-0.06478]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpGeUhzWnc","feature_type":"neighborhood","full_address":"Parittokaya, 78121, Pontianak Selatan, Pontianak, West Kalimantan, Indonesia","name":"Parittokaya","name_preferred":"Parittokaya","coordinates":{"longitude":109.32818,"latitude":-0.06478},"place_formatted":"78121, Pontianak Selatan, Pontianak, West Kalimantan, Indonesia","bbox":[109.310747,-0.081974,109.346565,-0.045445],"context":{"postcode":{"mapbox_id":"dXJuOm1ieHBsYzpBek9PWnc","name":"78121"},"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","name":"Pontianak Selatan"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"neighborhood":{"mapbox_id":"dXJuOm1ieHBsYzpGeUhzWnc","name":"Parittokaya","wikidata_id":"Q21292917"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBek9PWnc","geometry":{"type":"Point","coordinates":[109.333845,-0.047811]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBek9PWnc","feature_type":"postcode","full_address":"78121, Pontianak, West Kalimantan, Indonesia","name":"78121","name_preferred":"78121","coordinates":{"longitude":109.333845,"latitude":-0.047811},"place_formatted":"Pontianak, West Kalimantan, Indonesia","bbox":[109.303862,-0.081974,109.346565,-0.035405],"context":{"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","name":"Pontianak Selatan"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"postcode":{"mapbox_id":"dXJuOm1ieHBsYzpBek9PWnc","name":"78121"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBakFxWnc","geometry":{"type":"Point","coordinates":[109.343025,-0.032114]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","feature_type":"locality","full_address":"Pontianak Selatan, Pontianak, West Kalimantan, Indonesia","name":"Pontianak Selatan","name_preferred":"Pontianak Selatan","coordinates":{"longitude":109.343025,"latitude":-0.032114},"place_formatted":"Pontianak, West Kalimantan, Indonesia","bbox":[109.303862,-0.081974,109.355108,-0.026075],"context":{"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","name":"Pontianak Selatan"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpQY2hu","geometry":{"type":"Point","coordinates":[109.33922,-0.029624]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","feature_type":"place","full_address":"Pontianak, West Kalimantan, Indonesia","name":"Pontianak","name_preferred":"Pontianak","coordinates":{"longitude":109.33922,"latitude":-0.029624},"place_formatted":"West Kalimantan, Indonesia","bbox":[109.272099,-0.097407,109.384123,0.038096],"context":{"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBc1Ju","geometry":{"type":"Point","coordinates":[109.344749,-0.02269]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","feature_type":"region","full_address":"West Kalimantan, Indonesia","name":"West Kalimantan","name_preferred":"West Kalimantan","coordinates":{"longitude":109.344749,"latitude":-0.02269},"place_formatted":"Indonesia","bbox":[108.60012,-3.153902,114.220466,2.180369],"context":{"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","region_code":"KB","region_code_full":"ID-KB","wikidata_id":"Q3916"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpJbWM","geometry":{"type":"Point","coordinates":[106.827216,-6.175554]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","feature_type":"country","full_address":"Indonesia","name":"Indonesia","name_preferred":"Indonesia","coordinates":{"longitude":106.827216,"latitude":-6.175554},"bbox":[94.915567,-11.092338,141.022151,6.160877],"context":{"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","country_code":"ID","country_code_alpha_3":"IDN","wikidata_id":"Q252"}}}}],"attribution":"NOTICE: © 2025 Mapbox and its suppliers. All rights reserved. Use of this data is subject to the Mapbox Terms of Service (https://www.mapbox.com/about/maps/). This response and the information it contains may not be retained."}', '', '', '', '', 'Parittokaya', '78121', 'Pontianak', '', 'West Kalimantan', 'Indonesia', '2025-09-02 15:41:50', '2025-09-02 15:41:50', NULL),
(2, 2, 'c90d94e8-1acc-4942-bf99-746b6ac0e12a', 109.3261917, -0.0572872, '{"type":"FeatureCollection","features":[{"type":"Feature","id":"dXJuOm1ieHBsYzpGeUhzWnc","geometry":{"type":"Point","coordinates":[109.32818,-0.06478]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpGeUhzWnc","feature_type":"neighborhood","full_address":"Parittokaya, 78121, Pontianak Selatan, Pontianak, West Kalimantan, Indonesia","name":"Parittokaya","name_preferred":"Parittokaya","coordinates":{"longitude":109.32818,"latitude":-0.06478},"place_formatted":"78121, Pontianak Selatan, Pontianak, West Kalimantan, Indonesia","bbox":[109.310747,-0.081974,109.346565,-0.045445],"context":{"postcode":{"mapbox_id":"dXJuOm1ieHBsYzpBek9PWnc","name":"78121"},"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","name":"Pontianak Selatan"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"neighborhood":{"mapbox_id":"dXJuOm1ieHBsYzpGeUhzWnc","name":"Parittokaya","wikidata_id":"Q21292917"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBek9PWnc","geometry":{"type":"Point","coordinates":[109.333845,-0.047811]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBek9PWnc","feature_type":"postcode","full_address":"78121, Pontianak, West Kalimantan, Indonesia","name":"78121","name_preferred":"78121","coordinates":{"longitude":109.333845,"latitude":-0.047811},"place_formatted":"Pontianak, West Kalimantan, Indonesia","bbox":[109.303862,-0.081974,109.346565,-0.035405],"context":{"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","name":"Pontianak Selatan"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"postcode":{"mapbox_id":"dXJuOm1ieHBsYzpBek9PWnc","name":"78121"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBakFxWnc","geometry":{"type":"Point","coordinates":[109.343025,-0.032114]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","feature_type":"locality","full_address":"Pontianak Selatan, Pontianak, West Kalimantan, Indonesia","name":"Pontianak Selatan","name_preferred":"Pontianak Selatan","coordinates":{"longitude":109.343025,"latitude":-0.032114},"place_formatted":"Pontianak, West Kalimantan, Indonesia","bbox":[109.303862,-0.081974,109.355108,-0.026075],"context":{"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","name":"Pontianak Selatan"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpQY2hu","geometry":{"type":"Point","coordinates":[109.33922,-0.029624]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","feature_type":"place","full_address":"Pontianak, West Kalimantan, Indonesia","name":"Pontianak","name_preferred":"Pontianak","coordinates":{"longitude":109.33922,"latitude":-0.029624},"place_formatted":"West Kalimantan, Indonesia","bbox":[109.272099,-0.097407,109.384123,0.038096],"context":{"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBc1Ju","geometry":{"type":"Point","coordinates":[109.344749,-0.02269]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","feature_type":"region","full_address":"West Kalimantan, Indonesia","name":"West Kalimantan","name_preferred":"West Kalimantan","coordinates":{"longitude":109.344749,"latitude":-0.02269},"place_formatted":"Indonesia","bbox":[108.60012,-3.153902,114.220466,2.180369],"context":{"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","region_code":"KB","region_code_full":"ID-KB","wikidata_id":"Q3916"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpJbWM","geometry":{"type":"Point","coordinates":[106.827216,-6.175554]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","feature_type":"country","full_address":"Indonesia","name":"Indonesia","name_preferred":"Indonesia","coordinates":{"longitude":106.827216,"latitude":-6.175554},"bbox":[94.915567,-11.092338,141.022151,6.160877],"context":{"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","country_code":"ID","country_code_alpha_3":"IDN","wikidata_id":"Q252"}}}}],"attribution":"NOTICE: © 2025 Mapbox and its suppliers. All rights reserved. Use of this data is subject to the Mapbox Terms of Service (https://www.mapbox.com/about/maps/). This response and the information it contains may not be retained."}', '', '', '', '', 'Parittokaya', '78121', 'Pontianak', '', 'West Kalimantan', 'Indonesia', '2025-09-02 15:43:06', '2025-09-02 15:43:06', NULL),
(3, 3, '819ff5f6-c417-4f03-9dc0-ced0cafe4f2d', 109.3261727, -0.0572655, '{"type":"FeatureCollection","features":[{"type":"Feature","id":"dXJuOm1ieHBsYzpGeUhzWnc","geometry":{"type":"Point","coordinates":[109.32818,-0.06478]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpGeUhzWnc","feature_type":"neighborhood","full_address":"Parittokaya, 78121, Pontianak Selatan, Pontianak, West Kalimantan, Indonesia","name":"Parittokaya","name_preferred":"Parittokaya","coordinates":{"longitude":109.32818,"latitude":-0.06478},"place_formatted":"78121, Pontianak Selatan, Pontianak, West Kalimantan, Indonesia","bbox":[109.310747,-0.081974,109.346565,-0.045445],"context":{"postcode":{"mapbox_id":"dXJuOm1ieHBsYzpBek9PWnc","name":"78121"},"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","name":"Pontianak Selatan"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"neighborhood":{"mapbox_id":"dXJuOm1ieHBsYzpGeUhzWnc","name":"Parittokaya","wikidata_id":"Q21292917"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBek9PWnc","geometry":{"type":"Point","coordinates":[109.333845,-0.047811]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBek9PWnc","feature_type":"postcode","full_address":"78121, Pontianak, West Kalimantan, Indonesia","name":"78121","name_preferred":"78121","coordinates":{"longitude":109.333845,"latitude":-0.047811},"place_formatted":"Pontianak, West Kalimantan, Indonesia","bbox":[109.303862,-0.081974,109.346565,-0.035405],"context":{"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","name":"Pontianak Selatan"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"postcode":{"mapbox_id":"dXJuOm1ieHBsYzpBek9PWnc","name":"78121"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBakFxWnc","geometry":{"type":"Point","coordinates":[109.343025,-0.032114]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","feature_type":"locality","full_address":"Pontianak Selatan, Pontianak, West Kalimantan, Indonesia","name":"Pontianak Selatan","name_preferred":"Pontianak Selatan","coordinates":{"longitude":109.343025,"latitude":-0.032114},"place_formatted":"Pontianak, West Kalimantan, Indonesia","bbox":[109.303862,-0.081974,109.355108,-0.026075],"context":{"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","name":"Pontianak Selatan"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpQY2hu","geometry":{"type":"Point","coordinates":[109.33922,-0.029624]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","feature_type":"place","full_address":"Pontianak, West Kalimantan, Indonesia","name":"Pontianak","name_preferred":"Pontianak","coordinates":{"longitude":109.33922,"latitude":-0.029624},"place_formatted":"West Kalimantan, Indonesia","bbox":[109.272099,-0.097407,109.384123,0.038096],"context":{"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBc1Ju","geometry":{"type":"Point","coordinates":[109.344749,-0.02269]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","feature_type":"region","full_address":"West Kalimantan, Indonesia","name":"West Kalimantan","name_preferred":"West Kalimantan","coordinates":{"longitude":109.344749,"latitude":-0.02269},"place_formatted":"Indonesia","bbox":[108.60012,-3.153902,114.220466,2.180369],"context":{"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","region_code":"KB","region_code_full":"ID-KB","wikidata_id":"Q3916"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpJbWM","geometry":{"type":"Point","coordinates":[106.827216,-6.175554]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","feature_type":"country","full_address":"Indonesia","name":"Indonesia","name_preferred":"Indonesia","coordinates":{"longitude":106.827216,"latitude":-6.175554},"bbox":[94.915567,-11.092338,141.022151,6.160877],"context":{"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","country_code":"ID","country_code_alpha_3":"IDN","wikidata_id":"Q252"}}}}],"attribution":"NOTICE: © 2025 Mapbox and its suppliers. All rights reserved. Use of this data is subject to the Mapbox Terms of Service (https://www.mapbox.com/about/maps/). This response and the information it contains may not be retained."}', '', '', '', '', 'Parittokaya', '78121', 'Pontianak', '', 'West Kalimantan', 'Indonesia', '2025-09-02 15:44:44', '2025-09-02 15:44:44', NULL),
(4, 4, 'ff94171d-b2ba-4a50-a481-a79e7461a4d8', 109.3261727, -0.0572655, '', '', '', '', '', 'Parittokaya', '78121', 'Pontianak', '', 'West Kalimantan', 'Indonesia', '2025-09-02 15:47:04', '2025-09-02 15:47:04', NULL),
(5, 4, '64aa658c-150e-4568-8dd2-8efa5c407aa2', 109.3261821, -0.0572721, '{"type":"FeatureCollection","features":[{"type":"Feature","id":"dXJuOm1ieHBsYzpGeUhzWnc","geometry":{"type":"Point","coordinates":[109.32818,-0.06478]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpGeUhzWnc","feature_type":"neighborhood","full_address":"Parittokaya, 78121, Pontianak Selatan, Pontianak, West Kalimantan, Indonesia","name":"Parittokaya","name_preferred":"Parittokaya","coordinates":{"longitude":109.32818,"latitude":-0.06478},"place_formatted":"78121, Pontianak Selatan, Pontianak, West Kalimantan, Indonesia","bbox":[109.310747,-0.081974,109.346565,-0.045445],"context":{"postcode":{"mapbox_id":"dXJuOm1ieHBsYzpBek9PWnc","name":"78121"},"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","name":"Pontianak Selatan"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"neighborhood":{"mapbox_id":"dXJuOm1ieHBsYzpGeUhzWnc","name":"Parittokaya","wikidata_id":"Q21292917"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBek9PWnc","geometry":{"type":"Point","coordinates":[109.333845,-0.047811]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBek9PWnc","feature_type":"postcode","full_address":"78121, Pontianak, West Kalimantan, Indonesia","name":"78121","name_preferred":"78121","coordinates":{"longitude":109.333845,"latitude":-0.047811},"place_formatted":"Pontianak, West Kalimantan, Indonesia","bbox":[109.303862,-0.081974,109.346565,-0.035405],"context":{"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","name":"Pontianak Selatan"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"postcode":{"mapbox_id":"dXJuOm1ieHBsYzpBek9PWnc","name":"78121"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBakFxWnc","geometry":{"type":"Point","coordinates":[109.343025,-0.032114]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","feature_type":"locality","full_address":"Pontianak Selatan, Pontianak, West Kalimantan, Indonesia","name":"Pontianak Selatan","name_preferred":"Pontianak Selatan","coordinates":{"longitude":109.343025,"latitude":-0.032114},"place_formatted":"Pontianak, West Kalimantan, Indonesia","bbox":[109.303862,-0.081974,109.355108,-0.026075],"context":{"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","name":"Pontianak Selatan"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpQY2hu","geometry":{"type":"Point","coordinates":[109.33922,-0.029624]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","feature_type":"place","full_address":"Pontianak, West Kalimantan, Indonesia","name":"Pontianak","name_preferred":"Pontianak","coordinates":{"longitude":109.33922,"latitude":-0.029624},"place_formatted":"West Kalimantan, Indonesia","bbox":[109.272099,-0.097407,109.384123,0.038096],"context":{"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBc1Ju","geometry":{"type":"Point","coordinates":[109.344749,-0.02269]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","feature_type":"region","full_address":"West Kalimantan, Indonesia","name":"West Kalimantan","name_preferred":"West Kalimantan","coordinates":{"longitude":109.344749,"latitude":-0.02269},"place_formatted":"Indonesia","bbox":[108.60012,-3.153902,114.220466,2.180369],"context":{"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","region_code":"KB","region_code_full":"ID-KB","wikidata_id":"Q3916"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpJbWM","geometry":{"type":"Point","coordinates":[106.827216,-6.175554]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","feature_type":"country","full_address":"Indonesia","name":"Indonesia","name_preferred":"Indonesia","coordinates":{"longitude":106.827216,"latitude":-6.175554},"bbox":[94.915567,-11.092338,141.022151,6.160877],"context":{"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","country_code":"ID","country_code_alpha_3":"IDN","wikidata_id":"Q252"}}}}],"attribution":"NOTICE: © 2025 Mapbox and its suppliers. All rights reserved. Use of this data is subject to the Mapbox Terms of Service (https://www.mapbox.com/about/maps/). This response and the information it contains may not be retained."}', '', '', '', '', 'Parittokaya', '78121', 'Pontianak', '', 'West Kalimantan', 'Indonesia', '2025-09-02 15:48:38', '2025-09-02 15:48:38', NULL),
(6, 4, 'bef3700f-ecc7-4173-b869-f5fecdb3dd96', 109.3261768, -0.0572424, '{"type":"FeatureCollection","features":[{"type":"Feature","id":"dXJuOm1ieHBsYzpGeUhzWnc","geometry":{"type":"Point","coordinates":[109.32818,-0.06478]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpGeUhzWnc","feature_type":"neighborhood","full_address":"Parittokaya, 78121, Pontianak Selatan, Pontianak, West Kalimantan, Indonesia","name":"Parittokaya","name_preferred":"Parittokaya","coordinates":{"longitude":109.32818,"latitude":-0.06478},"place_formatted":"78121, Pontianak Selatan, Pontianak, West Kalimantan, Indonesia","bbox":[109.310747,-0.081974,109.346565,-0.045445],"context":{"postcode":{"mapbox_id":"dXJuOm1ieHBsYzpBek9PWnc","name":"78121"},"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","name":"Pontianak Selatan"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"neighborhood":{"mapbox_id":"dXJuOm1ieHBsYzpGeUhzWnc","name":"Parittokaya","wikidata_id":"Q21292917"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBek9PWnc","geometry":{"type":"Point","coordinates":[109.333845,-0.047811]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBek9PWnc","feature_type":"postcode","full_address":"78121, Pontianak, West Kalimantan, Indonesia","name":"78121","name_preferred":"78121","coordinates":{"longitude":109.333845,"latitude":-0.047811},"place_formatted":"Pontianak, West Kalimantan, Indonesia","bbox":[109.303862,-0.081974,109.346565,-0.035405],"context":{"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","name":"Pontianak Selatan"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"postcode":{"mapbox_id":"dXJuOm1ieHBsYzpBek9PWnc","name":"78121"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBakFxWnc","geometry":{"type":"Point","coordinates":[109.343025,-0.032114]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","feature_type":"locality","full_address":"Pontianak Selatan, Pontianak, West Kalimantan, Indonesia","name":"Pontianak Selatan","name_preferred":"Pontianak Selatan","coordinates":{"longitude":109.343025,"latitude":-0.032114},"place_formatted":"Pontianak, West Kalimantan, Indonesia","bbox":[109.303862,-0.081974,109.355108,-0.026075],"context":{"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"locality":{"mapbox_id":"dXJuOm1ieHBsYzpBakFxWnc","name":"Pontianak Selatan"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpQY2hu","geometry":{"type":"Point","coordinates":[109.33922,-0.029624]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","feature_type":"place","full_address":"Pontianak, West Kalimantan, Indonesia","name":"Pontianak","name_preferred":"Pontianak","coordinates":{"longitude":109.33922,"latitude":-0.029624},"place_formatted":"West Kalimantan, Indonesia","bbox":[109.272099,-0.097407,109.384123,0.038096],"context":{"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","wikidata_id":"Q3916","region_code":"KB","region_code_full":"ID-KB"},"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"place":{"mapbox_id":"dXJuOm1ieHBsYzpQY2hu","name":"Pontianak","wikidata_id":"Q14168"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpBc1Ju","geometry":{"type":"Point","coordinates":[109.344749,-0.02269]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","feature_type":"region","full_address":"West Kalimantan, Indonesia","name":"West Kalimantan","name_preferred":"West Kalimantan","coordinates":{"longitude":109.344749,"latitude":-0.02269},"place_formatted":"Indonesia","bbox":[108.60012,-3.153902,114.220466,2.180369],"context":{"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","wikidata_id":"Q252","country_code":"ID","country_code_alpha_3":"IDN"},"region":{"mapbox_id":"dXJuOm1ieHBsYzpBc1Ju","name":"West Kalimantan","region_code":"KB","region_code_full":"ID-KB","wikidata_id":"Q3916"}}}},{"type":"Feature","id":"dXJuOm1ieHBsYzpJbWM","geometry":{"type":"Point","coordinates":[106.827216,-6.175554]},"properties":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","feature_type":"country","full_address":"Indonesia","name":"Indonesia","name_preferred":"Indonesia","coordinates":{"longitude":106.827216,"latitude":-6.175554},"bbox":[94.915567,-11.092338,141.022151,6.160877],"context":{"country":{"mapbox_id":"dXJuOm1ieHBsYzpJbWM","name":"Indonesia","country_code":"ID","country_code_alpha_3":"IDN","wikidata_id":"Q252"}}}}],"attribution":"NOTICE: © 2025 Mapbox and its suppliers. All rights reserved. Use of this data is subject to the Mapbox Terms of Service (https://www.mapbox.com/about/maps/). This response and the information it contains may not be retained."}', '', '', '', '', 'Parittokaya', '78121', 'Pontianak', '', 'West Kalimantan', 'Indonesia', '2025-09-02 15:49:27', '2025-09-02 15:49:27', NULL);
INSERT INTO "public"."order_ms" ("order_id", "order_uuid", "order_number", "order_date", "order_weight", "order_weight_proof", "order_item_proof", "order_seller_proof", "order_longitude", "order_latitude", "order_place_name", "order_type", "order_status", "created_at", "updated_at", "deleted_at", "order_remaining_weight") VALUES
(1, '36bfa28d-2489-4880-9262-a0c0c5e21a71', 1, '2025-09-02', 500, '1756802498_1fd0b49152e483acbc1d.jpg', '1756802499_391c9eb4b0c087c8b95e.jpg', '1756802499_0fbd2754d0afcfe6e404.jpg', 109.3261931, -0.0572853, 'Pontianak', 0, 1, '2025-09-02 15:41:50', '2025-09-02 15:47:04', NULL, 490),
(2, '65299b1e-d437-48a0-a11c-a0baaca9ef1b', 2, '2025-09-02', 500, '1756802581_aa2f1f724683e9c7e16d.jpg', '1756802581_b38310b000693b1ea3c5.jpg', '1756802581_e154061403ee13d1d72a.jpg', 109.3261917, -0.0572872, 'Pontianak', 0, 1, '2025-09-02 15:43:06', '2025-09-02 15:47:04', NULL, 490),
(3, 'b2155a33-7c58-4a96-9893-9ec7e40880a0', 3, '2025-09-02', 5000, '1756802679_121cdb83f6448ca1f8e9.jpg', '1756802679_49e473154f0bafa8aedc.jpg', '1756802679_55f7d9a7efb32c5dacf0.jpg', 109.3261727, -0.0572655, 'Pontianak', 0, 1, '2025-09-02 15:44:44', '2025-09-02 15:47:04', NULL, 4990),
(4, '9304c1fd-b1ca-4895-99b6-14c7d133a45c', 4, '2025-09-02', 25, '', '', '', 109.3261727, -0.0572655, '', 0, 1, '2025-09-02 15:47:04', '2025-09-02 15:49:57', NULL, 0);
INSERT INTO "public"."order_proof_ms" ("order_proof_id", "member_id", "order_id", "proof_id", "order_proof_uuid", "order_proof_image", "created_at", "updated_at", "deleted_at") VALUES
(1, 4, 4, 1, 'a1e33b45-1e9a-45f9-9f41-3d3b4c845347', '1756802824_ab97adce0eaee174469a.jpg', '2025-09-02 15:47:04', '2025-09-02 15:47:04', NULL),
(2, 4, 4, 2, '29126fa8-e305-4a37-a668-c6a1adcfbfdd', '1756802824_d00ee49f3e9d340a3e56.jpg', '2025-09-02 15:47:04', '2025-09-02 15:47:04', NULL),
(3, 4, 4, 3, 'c2f0b5dd-9e5f-46b1-b488-76ab5f0791e0', '1756802824_4bb5afabcb01837f10b3.jpg', '2025-09-02 15:47:04', '2025-09-02 15:47:04', NULL),
(4, 5, 4, 4, '1060ba53-b2d2-4da7-92d8-c5e1c248ac78', '1756802917_29c437a2c2ffcd291217.jpg', '2025-09-02 15:48:38', '2025-09-02 15:48:38', NULL),
(5, 5, 4, 5, 'b57f0ab6-b5a6-4a33-a30a-6a9692859db0', '1756802917_ac74a2ff77b6eb5c02e1.jpg', '2025-09-02 15:48:38', '2025-09-02 15:48:38', NULL),
(6, 5, 4, 6, '118c532a-df53-424a-b1b2-4d2f6fb12323', '1756802966_e90bc24ddf2a1332ebee.jpg', '2025-09-02 15:49:27', '2025-09-02 15:49:27', NULL),
(7, 5, 4, 7, 'cdd2ce82-495d-4e2e-85eb-7044af504f09', '1756802966_e7630f95bb8982d093cf.jpg', '2025-09-02 15:49:27', '2025-09-02 15:49:27', NULL);
INSERT INTO "public"."order_seller_ms" ("order_seller_id", "order_id", "member_id", "order_seller_uuid", "created_at", "updated_at", "deleted_at") VALUES
(1, 1, 1, '0fa212e1-8fd6-4a64-b56f-19a2ae038c55', '2025-09-02 15:41:50', '2025-09-02 15:41:50', NULL),
(2, 2, 2, 'fee2d31a-92c1-4d03-a38b-742d14633d88', '2025-09-02 15:43:06', '2025-09-02 15:43:06', NULL),
(3, 3, 3, 'aef3d85e-1b19-4a9d-bfd6-c2be34fe4a30', '2025-09-02 15:44:44', '2025-09-02 15:44:44', NULL),
(4, 4, 4, 'd8e087c1-0b36-4194-a8a7-7523b17cdbf1', '2025-09-02 15:47:04', '2025-09-02 15:47:04', NULL);
INSERT INTO "public"."proof_flow_ms" ("proof_flow_id", "proof_flow_uuid", "proof_flow", "created_at", "updated_at", "deleted_at") VALUES
(1, '1e528b42-f67c-4dbe-9b82-20e4099c5987', 'collector_to_exporter', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(2, '032b369b-07a8-47fc-aeab-7a10fec241c9', 'collector_to_collector', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(3, '89915a3e-3f26-467f-98ec-3e5abbcc505a', 'exporter_truck_in', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(4, '1227b75a-937a-460c-ac16-26848f738e45', 'exporter_truck_out', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL);
INSERT INTO "public"."proof_ms" ("proof_id", "proof_flow_id", "role_id", "proof_uuid", "proof_title", "proof_code", "created_at", "updated_at", "deleted_at") VALUES
(1, 1, 2, '73aed99b-f333-4a02-ac62-dec4565cf0cd', 'Gambar Bukti Berat Barang', 'gambar_bukti_berat_barang', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(2, 1, 2, 'fec945f4-178e-410f-9e1d-7026c582e25c', 'Gambar Bukti Truk Tampak Depan', 'gambar_bukti_truk_tampak_depan', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(3, 1, 2, 'd509727b-a01f-4e01-87b6-6b1aab9fd5f6', 'Gambar Bukti Truk Tampak Belakang', 'gambar_bukti_truk_tampak_belakang', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(4, 3, 3, '90517cbb-a8ff-416a-902c-17131cdcf383', 'Gambar Bukti Berat Barang', 'gambar_bukti_berat_barang', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(5, 3, 3, 'c04d6149-acfb-4a5b-9e42-1d9bd43f4ad6', 'Gambar Bukti Truk Datang', 'gambar_bukti_truk_datang', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(6, 4, 3, '8f704ed3-f304-484e-8097-52d1c30447f6', 'Gambar Bukti Berat Barang', 'gambar_bukti_berat_barang', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(7, 4, 3, '7eb59140-3fe3-4ccc-bea8-aa2d4daac42e', 'Gambar Bukti Truk Keluar', 'gambar_bukti_truk_keluar', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL);
INSERT INTO "public"."province_ms" ("province_id", "province_uuid", "province_title", "province_code", "province_order", "province_show", "created_at", "updated_at", "deleted_at") VALUES
(1, 'ce108c6d-59eb-46bc-8749-b974bbe2a47f', 'ACEH', 'aceh', 1, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(2, '04ffdc0d-0df7-41e0-851a-f8cc3b288aa9', 'SUMATERA UTARA', 'sumatera_utara', 2, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(3, '0178e4d9-eec1-4bb8-93ac-7cf5240fe2d0', 'SUMATERA BARAT', 'sumatera_barat', 3, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(4, 'c11c0e62-b5c3-40c3-a3ec-2cec5954cbb8', 'RIAU', 'riau', 4, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(5, 'af3154f8-dd37-43d3-a955-a1027093a886', 'JAMBI', 'jambi', 5, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(6, '44a919ce-8fdc-4d57-815c-a0a578ef1ccf', 'SUMATERA SELATAN', 'sumatera_selatan', 6, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(7, '9d9bbcaf-58c6-4412-8066-bf6cb2ce101d', 'BENGKULU', 'bengkulu', 7, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(8, '10cdbdb2-c812-46ee-9267-273782287180', 'LAMPUNG', 'lampung', 8, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(9, '84ae7b7d-f9da-48b5-95b3-60e9da996ca6', 'KEPULAUAN BANGKA BELITUNG', 'kepulauan_bangka_belitung', 9, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(10, '786fccf3-ecb3-434e-b8af-82853fe472d8', 'KEPULAUAN RIAU', 'kepulauan_riau', 10, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(11, 'a6d52d5b-af67-4734-87c8-89f405f2c0a2', 'DKI JAKARTA', 'dki_jakarta', 11, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(12, 'd5b78974-9e7b-4062-8c80-61f0e4761f16', 'JAWA BARAT', 'jawa_barat', 12, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(13, 'df861c34-1761-45ef-b7a8-fcb53895e729', 'JAWA TENGAH', 'jawa_tengah', 13, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(14, '6d45ba63-7d70-4137-a57b-a106f2abfdc6', 'DI YOGYAKARTA', 'di_yogyakarta', 14, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(15, 'f1f301a9-b52b-4563-be9d-5568375db6d5', 'JAWA TIMUR', 'jawa_timur', 15, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(16, 'c675155e-82a0-48c6-a424-02168a59627d', 'BANTEN', 'banten', 16, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(17, 'f8892215-5d9a-4c33-9f9c-16ffc7f310b3', 'BALI', 'bali', 17, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(18, '66867520-1f3a-435e-aae8-53db48c8be93', 'NUSA TENGGARA BARAT', 'nusa_tenggara_barat', 18, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(19, '3df5c7d0-de9f-44d5-a73d-36b0285ccb8b', 'NUSA TENGGARA TIMUR', 'nusa_tenggara_timur', 19, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(20, '8b34e4d4-5afe-4f8e-b364-61cb41a041e7', 'KALIMANTAN BARAT', 'kalimantan_barat', 20, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(21, 'a0a9f2d3-be2d-455f-bb4a-8d534f46202c', 'KALIMANTAN TENGAH', 'kalimantan_tengah', 21, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(22, 'e877ad74-1f17-43e9-80f8-f8cbbebf4cb8', 'KALIMANTAN SELATAN', 'kalimantan_selatan', 22, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(23, '94e74dfa-abdb-490e-99d2-9eb43dc377ec', 'KALIMANTAN TIMUR', 'kalimantan_timur', 23, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(24, '06499b84-c968-4716-b914-4e2956b159c8', 'KALIMANTAN UTARA', 'kalimantan_utara', 24, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(25, '74d7c9ac-8577-4b81-80f6-60e684a6a79f', 'SULAWESI UTARA', 'sulawesi_utara', 25, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(26, '1fe2217c-d56c-410a-af15-89168c0401d5', 'SULAWESI TENGAH', 'sulawesi_tengah', 26, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(27, '8f20977b-b58b-45ee-8760-481aa2175f77', 'SULAWESI SELATAN', 'sulawesi_selatan', 27, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(28, 'd3009105-e9c7-4871-a144-44dab743d5d2', 'SULAWESI TENGGARA', 'sulawesi_tenggara', 28, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(29, '1c9c6a01-a662-4bb7-973f-aec29f29400f', 'GORONTALO', 'gorontalo', 29, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(30, '69e6d96f-cc0f-463f-9cda-344c2287dede', 'SULAWESI BARAT', 'sulawesi_barat', 30, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(31, 'cd6df575-7cd5-4e96-b42c-4a25fdcae962', 'MALUKU', 'maluku', 31, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(32, '864d5410-ed93-47bd-ae19-efa237c0c050', 'MALUKU UTARA', 'maluku_utara', 32, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(33, '2b455aa8-56b3-451d-a846-ff16f543e7f0', 'PAPUA BARAT', 'papua_barat', 33, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(34, 'a4dc9425-470e-49ac-87fe-7ccf99a97694', 'PAPUA BARAT DAYA', 'papua_barat_daya', 34, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(35, 'ec3aab0d-519b-4fa5-aa75-61aceba9790e', 'PAPUA', 'papua', 35, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(36, '5c970baf-d297-44f6-8b59-aadf58e764b7', 'PAPUA SELATAN', 'papua_selatan', 36, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(37, '63857f19-523e-4fff-86c7-3ec1d31ce40e', 'PAPUA TENGAH', 'papua_tengah', 37, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL),
(38, '893b31ef-af81-49e3-8859-ea98f7a3ffc7', 'PAPUA PEGUNUNGAN', 'papua_pegunungan', 38, 't', '2025-09-02 14:55:24', '2025-09-02 14:55:24', NULL);
INSERT INTO "public"."randement_ms" ("randement_id", "order_id", "randement_uuid", "randement_percentage", "randement_water_percentage", "randement_husk_percentage", "randement_cherry_percentage", "created_at", "updated_at", "deleted_at") VALUES
(1, 4, '784d1fae-8767-40dd-8ba1-65f763170f1d', 94, 15, 3, 3, '2025-09-02 16:26:04', '2025-09-02 16:26:04', NULL);
INSERT INTO "public"."regency_ms" ("regency_id", "province_id", "regency_uuid", "regency_title", "regency_code", "regency_order", "regency_show", "created_at", "updated_at", "deleted_at") VALUES
(1, 1, '37eae5a5-2c05-4e92-a41e-0942cf06eaae', 'KAB. SIMEULUE', 'kab_simeulue', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(2, 1, 'f18d33da-124a-4688-90fc-7ffe11e768bf', 'KAB. ACEH SINGKIL', 'kab_aceh_singkil', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(3, 1, 'd8ad71a8-7daa-49df-acb8-e0fdd9cbbc1e', 'KAB. ACEH SELATAN', 'kab_aceh_selatan', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(4, 1, 'e5be0d28-0e33-4f72-8db0-ae7797e169c2', 'KAB. ACEH TENGGARA', 'kab_aceh_tenggara', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(5, 1, '9fb24b66-1988-4dfa-acd3-76fb3d731b18', 'KAB. ACEH TIMUR', 'kab_aceh_timur', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(6, 1, '1b5cf6c8-09c7-4a55-8544-a977429a23d8', 'KAB. ACEH TENGAH', 'kab_aceh_tengah', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(7, 1, '3d6a9549-09cd-416e-b1c2-d84cf75ab0d6', 'KAB. ACEH BARAT', 'kab_aceh_barat', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(8, 1, '414bd76c-5a67-4eff-9367-17178fd85f04', 'KAB. ACEH BESAR', 'kab_aceh_besar', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(9, 1, '462bae41-7e36-4392-a664-155e69dd6b12', 'KAB. PIDIE', 'kab_pidie', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(10, 1, '13f0138b-a3db-4273-88b4-66e471ed17ca', 'KAB. BIREUEN', 'kab_bireuen', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(11, 1, 'f9859a0e-ffa8-4731-8eeb-e57ac0409b0f', 'KAB. ACEH UTARA', 'kab_aceh_utara', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(12, 1, '779ffcff-f785-4f99-bb98-ca48da30c43c', 'KAB. ACEH BARAT DAYA', 'kab_aceh_barat_daya', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(13, 1, 'b6f6d03d-3499-4d1f-9ad5-82b86230bb47', 'KAB. GAYO LUES', 'kab_gayo_lues', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(14, 1, '65225b7e-9c6e-40e7-8ec9-3b265f5850f4', 'KAB. ACEH TAMIANG', 'kab_aceh_tamiang', 14, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(15, 1, '83e4fda6-d932-4bbe-925c-085052f6fc63', 'KAB. NAGAN RAYA', 'kab_nagan_raya', 15, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(16, 1, 'e5a23635-60b7-445b-b000-5c6b79582f77', 'KAB. ACEH JAYA', 'kab_aceh_jaya', 16, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(17, 1, '02e42c7c-98e6-4e97-beeb-3f2a72e650a9', 'KAB. BENER MERIAH', 'kab_bener_meriah', 17, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(18, 1, 'a20e6e16-611e-43fb-9c0c-22c171c2c913', 'KAB. PIDIE JAYA', 'kab_pidie_jaya', 18, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(19, 1, 'd269804f-14ca-476d-89c3-e484fbd34cc0', 'KOTA BANDA ACEH', 'kota_banda_aceh', 19, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(20, 1, 'dff484c2-6a2a-4584-b827-4fa3e1ffbd10', 'KOTA SABANG', 'kota_sabang', 20, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(21, 1, '03b79b89-9e25-44bc-a2e8-ae45c0241933', 'KOTA LANGSA', 'kota_langsa', 21, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(22, 1, 'cb706713-8c3a-4ce5-a581-9f0d022fe3c4', 'KOTA LHOKSEUMAWE', 'kota_lhokseumawe', 22, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(23, 1, '967747b5-eccf-4f5c-b7e6-085ed2a054e1', 'KOTA SUBULUSSALAM', 'kota_subulussalam', 23, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(24, 2, '932ea150-ea2f-49af-af5c-e996249acb2f', 'KAB. NIAS', 'kab_nias', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(25, 2, '00e582fe-6c4f-4e0b-8533-02cd66294d5c', 'KAB. MANDAILING NATAL', 'kab_mandailing_natal', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(26, 2, '8cf3d736-1910-4e82-99b6-b19f036307b9', 'KAB. TAPANULI SELATAN', 'kab_tapanuli_selatan', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(27, 2, '232ad5d2-b05f-4ac4-a8cd-cc85c0d05664', 'KAB. TAPANULI TENGAH', 'kab_tapanuli_tengah', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(28, 2, '861f0369-9460-46ab-b169-b846ad4521fe', 'KAB. TAPANULI UTARA', 'kab_tapanuli_utara', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(29, 2, '46c9978f-5a74-43a4-8f05-acc1fc0a3878', 'KAB. TOBA', 'kab_toba', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(30, 2, '61003c80-b7cf-4ebc-97e3-2fbfdd853ffc', 'KAB. LABUHANBATU', 'kab_labuhanbatu', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(31, 2, '001548e0-7a4b-49cb-be37-e8771dae76f7', 'KAB. ASAHAN', 'kab_asahan', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(32, 2, 'c0fb2166-2044-4dad-a225-50f4c11b300e', 'KAB. SIMALUNGUN', 'kab_simalungun', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(33, 2, 'f5f4a9e6-9091-4f76-9fd8-f84eff960e56', 'KAB. DAIRI', 'kab_dairi', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(34, 2, '4729626b-d6db-43c6-b7c7-b755ea1b58b7', 'KAB. KARO', 'kab_karo', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(35, 2, 'd60e6b0e-0290-4689-952f-996c26727843', 'KAB. DELI SERDANG', 'kab_deli_serdang', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(36, 2, 'd2773c26-698c-4244-88e4-0485a4e9274e', 'KAB. LANGKAT', 'kab_langkat', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(37, 2, 'e5732b5c-1a65-4a4b-b8fb-6077688395fc', 'KAB. NIAS SELATAN', 'kab_nias_selatan', 14, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(38, 2, 'b53e3979-675d-4a35-b608-4ab7cad8fd62', 'KAB. HUMBANG HASUNDUTAN', 'kab_humbang_hasundutan', 15, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(39, 2, '39708253-49f3-4149-b43a-14adb31d9ce5', 'KAB. PAKPAK BHARAT', 'kab_pakpak_bharat', 16, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(40, 2, 'b6aa5bab-70de-40e8-8346-e7efa6f027c6', 'KAB. SAMOSIR', 'kab_samosir', 17, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(41, 2, '8520ce6d-8565-4077-9275-4238e147bab5', 'KAB. SERDANG BEDAGAI', 'kab_serdang_bedagai', 18, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(42, 2, '2788f17a-7439-4e35-8a4f-8f986130d944', 'KAB. BATU BARA', 'kab_batu_bara', 19, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(43, 2, 'a7c28cfe-d15c-4683-bd62-cc4eddc6c71e', 'KAB. PADANG LAWAS UTARA', 'kab_padang_lawas_utara', 20, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(44, 2, '86dd5283-5b73-40a2-a767-70e8ade10289', 'KAB. PADANG LAWAS', 'kab_padang_lawas', 21, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(45, 2, '9fce288d-ea9c-4fbd-955b-6417062d6746', 'KAB. LABUHANBATU SELATAN', 'kab_labuhanbatu_selatan', 22, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(46, 2, '3994b299-9b03-4372-a728-fa9a2cf705ba', 'KAB. LABUHANBATU UTARA', 'kab_labuhanbatu_utara', 23, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(47, 2, 'ad01dda6-4364-4a84-8ec0-7f0929fb8896', 'KAB. NIAS UTARA', 'kab_nias_utara', 24, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(48, 2, 'd7791717-c527-454a-b535-285935ed1063', 'KAB. NIAS BARAT', 'kab_nias_barat', 25, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(49, 2, '0aefaa56-f4dd-412a-bfc7-47a72d4f817c', 'KOTA SIBOLGA', 'kota_sibolga', 26, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(50, 2, 'fba6a79b-ef19-423f-b24b-b27f1b47cd18', 'KOTA TANJUNG BALAI', 'kota_tanjung_balai', 27, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(51, 2, '384faa81-3ec3-4c95-bbbd-f00cae8b77f6', 'KOTA PEMATANGSIANTAR', 'kota_pematangsiantar', 28, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(52, 2, '28c5de4d-6725-45d1-a309-aeee4df1882d', 'KOTA TEBING TINGGI', 'kota_tebing_tinggi', 29, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(53, 2, '5f064ac9-05e4-4edd-8982-33f8c33d53c0', 'KOTA MEDAN', 'kota_medan', 30, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(54, 2, '7950e1ce-ee10-4c82-bb89-04af74440f2d', 'KOTA BINJAI', 'kota_binjai', 31, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(55, 2, '6b9f2d82-2971-4b9f-864e-ec1f0acffe94', 'KOTA PADANG SIDEMPUAN', 'kota_padang_sidempuan', 32, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(56, 2, '63729b58-9114-49ef-9533-71c06979798a', 'KOTA GUNUNGSITOLI', 'kota_gunungsitoli', 33, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(57, 3, 'ddd88ace-4dd5-4ede-8fce-eee0a227595d', 'KAB. KEPULAUAN MENTAWAI', 'kab_kepulauan_mentawai', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(58, 3, 'f24bf4f9-0564-411d-b429-1c55764faa66', 'KAB. PESISIR SELATAN', 'kab_pesisir_selatan', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(59, 3, '7d6e1d31-4faf-4f3e-8d9b-10d57c37fd47', 'KAB. SOLOK', 'kab_solok', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(60, 3, '2ccac5b5-b8d9-4d4d-a711-9e570320e892', 'KAB. SIJUNJUNG', 'kab_sijunjung', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(61, 3, '216043b4-ce80-421c-8aa1-70c1a4b18e65', 'KAB. TANAH DATAR', 'kab_tanah_datar', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(62, 3, 'dbd20d6d-aef7-46d7-8d88-0380dc2773ce', 'KAB. PADANG PARIAMAN', 'kab_padang_pariaman', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(63, 3, 'd868b847-df60-43b8-94b0-2035c54dedd5', 'KAB. AGAM', 'kab_agam', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(64, 3, 'dd70cffb-ba01-41df-8ff5-fd47b19cce2c', 'KAB. LIMA PULUH KOTA', 'kab_lima_puluh_kota', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(65, 3, 'ec8dc9c0-f140-41c0-b11a-a63d5b31e83c', 'KAB. PASAMAN', 'kab_pasaman', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(66, 3, '7151cf8b-9c08-4458-899f-cfa545102d82', 'KAB. SOLOK SELATAN', 'kab_solok_selatan', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(67, 3, 'bae34d90-f9cd-4509-8053-7dc4f111a8b9', 'KAB. DHARMASRAYA', 'kab_dharmasraya', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(68, 3, '50d12657-cba1-4675-924e-6dc6aeac179b', 'KAB. PASAMAN BARAT', 'kab_pasaman_barat', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(69, 3, 'b476a092-ec3d-4300-ae8b-e06923f9a712', 'KOTA PADANG', 'kota_padang', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(70, 3, 'ce934dfb-f021-4322-8aa3-c8ef462e275e', 'KOTA SOLOK', 'kota_solok', 14, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(71, 3, '60a101ea-b96f-4cc4-993c-aeb92c54c3db', 'KOTA SAWAHLUNTO', 'kota_sawahlunto', 15, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(72, 3, '118986a3-fcb2-497c-b1d0-613a9a64f564', 'KOTA PADANG PANJANG', 'kota_padang_panjang', 16, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(73, 3, '8fc736ed-6e96-436a-b411-2a2f5a693cb5', 'KOTA BUKITTINGGI', 'kota_bukittinggi', 17, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(74, 3, '5ce12cdb-cd2e-4e7a-93d6-adf304e75b11', 'KOTA PAYAKUMBUH', 'kota_payakumbuh', 18, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(75, 3, '25ebdcd9-1524-4378-96a1-0614f7e7bebc', 'KOTA PARIAMAN', 'kota_pariaman', 19, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(76, 4, 'b11c4af1-1002-4121-af81-04f58227f84e', 'KAB. KUANTAN SINGINGI', 'kab_kuantan_singingi', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(77, 4, 'e19f4d00-67a6-48f9-bda9-0ade23fca1c9', 'KAB. INDRAGIRI HULU', 'kab_indragiri_hulu', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(78, 4, 'eb597da7-d6ba-48d1-bd0b-0a9b00fd2560', 'KAB. INDRAGIRI HILIR', 'kab_indragiri_hilir', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(79, 4, '63e1e281-11e5-4a1c-ad6b-a51abcf317e7', 'KAB. PELALAWAN', 'kab_pelalawan', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(80, 4, '4f470306-1438-4479-b3c0-eefc1756045f', 'KAB. SIAK', 'kab_siak', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(81, 4, 'eee72357-d5b2-4ffa-a5dd-ab66f81b972d', 'KAB. KAMPAR', 'kab_kampar', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(82, 4, '813b8947-b014-43d2-ae98-4d76482b02b9', 'KAB. ROKAN HULU', 'kab_rokan_hulu', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(83, 4, '7d528946-0e71-4aaa-8854-409d53fdfe9f', 'KAB. BENGKALIS', 'kab_bengkalis', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(84, 4, 'dd43248a-4ab1-4d04-9642-8883ddb47c7f', 'KAB. ROKAN HILIR', 'kab_rokan_hilir', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(85, 4, 'e470955b-9f94-41de-b8a1-2a6a65e4ffe5', 'KAB. KEPULAUAN MERANTI', 'kab_kepulauan_meranti', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(86, 4, 'd45f025e-f227-4be5-aeb2-5cf9ce0d1086', 'KOTA PEKANBARU', 'kota_pekanbaru', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(87, 4, 'd5bde19b-3446-428c-9477-a93578e7fe52', 'KOTA DUMAI', 'kota_dumai', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(88, 5, 'd38f3cc9-5f51-4ca7-8460-f2e71148fb67', 'KAB. KERINCI', 'kab_kerinci', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(89, 5, '4b534899-cf4f-4ced-9f7a-aa3f6c87a068', 'KAB. MERANGIN', 'kab_merangin', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(90, 5, '0e0d954d-6ec5-4836-85c2-1515d7e40f0d', 'KAB. SAROLANGUN', 'kab_sarolangun', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(91, 5, 'e5480a13-1234-4d49-bbbb-1459c81b8822', 'KAB. BATANGHARI', 'kab_batanghari', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(92, 5, '2e2c909c-67d1-4f23-a317-0be3209ba6c5', 'KAB. MUARO JAMBI', 'kab_muaro_jambi', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(93, 5, '8fb98faf-d33e-4592-87fe-e0da91f941c9', 'KAB. TANJUNG JABUNG TIMUR', 'kab_tanjung_jabung_timur', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(94, 5, 'ae4b2d35-ac2d-449d-a4ba-fde16da341f8', 'KAB. TANJUNG JABUNG BARAT', 'kab_tanjung_jabung_barat', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(95, 5, '705593fb-2eb0-4f7f-bf1c-759e901a6913', 'KAB. TEBO', 'kab_tebo', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(96, 5, 'd62cfe6b-a292-4b79-84ca-e4e7236f8acc', 'KAB. BUNGO', 'kab_bungo', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(97, 5, 'e1cd3641-462d-455b-9c3e-12408ec92971', 'KOTA JAMBI', 'kota_jambi', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(98, 5, '65e1d25f-e300-47fc-b7b1-4c39fdf0c884', 'KOTA SUNGAI PENUH', 'kota_sungai_penuh', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(99, 6, 'c762647d-957e-4102-8a72-e7c78c98bb2f', 'KAB. OGAN KOMERING ULU', 'kab_ogan_komering_ulu', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(100, 6, '9bb5232c-0f59-49e0-b8a2-0b75b45651c4', 'KAB. OGAN KOMERING ILIR', 'kab_ogan_komering_ilir', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(101, 6, '127f4064-2425-4c85-aa0b-62737dc3a6a6', 'KAB. MUARA ENIM', 'kab_muara_enim', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(102, 6, '196e71be-a36f-4e14-ba72-bc3d341566dc', 'KAB. LAHAT', 'kab_lahat', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(103, 6, '9ea319e0-f3f2-4143-a543-e3efe2e1b71a', 'KAB. MUSI RAWAS', 'kab_musi_rawas', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(104, 6, '28cd06dd-0e25-4739-af0f-56b5de291b04', 'KAB. MUSI BANYUASIN', 'kab_musi_banyuasin', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(105, 6, '7b980972-9784-4453-8c45-a5eb700d6155', 'KAB. BANYUASIN', 'kab_banyuasin', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(106, 6, '16942af6-8978-4a0a-a3cb-dce5ae688be7', 'KAB. OGAN KOMERING ULU
SELATAN', 'kab_ogan_komering_ulu_selatan', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(107, 6, '2c4db9f5-6938-44e9-ba83-6eb2d4d8a511', 'KAB. OGAN KOMERING ULU TIMUR', 'kab_ogan_komering_ulu_timur', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(108, 6, '663ab8d6-4cff-4ac3-9931-50ce5ff28ea1', 'KAB. OGAN ILIR', 'kab_ogan_ilir', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(109, 6, '681d95d3-a9aa-4d6e-9f70-9f2078d7b0e2', 'KAB. EMPAT LAWANG', 'kab_empat_lawang', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(110, 6, '1ee02a33-958c-41c2-8469-07f61cf0b10f', 'KAB. PENUKAL ABAB LEMATANG
ILIR', 'kab_penukal_abab_lematang_ilir', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(111, 6, 'fdcdcab6-901c-421d-8038-273ec111d744', 'KAB. MUSI RAWAS UTARA', 'kab_musi_rawas_utara', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(112, 6, '2aa97373-54b2-4562-8ff7-acc56aead50d', 'KOTA PALEMBANG', 'kota_palembang', 14, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(113, 6, 'fbe77dfb-5a93-4b38-bd8e-1b9a268f9d3f', 'KOTA PRABUMULIH', 'kota_prabumulih', 15, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(114, 6, '3faebcbb-6ea2-499c-abd2-ed34bdc84691', 'KOTA PAGAR ALAM', 'kota_pagar_alam', 16, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(115, 6, '5b6685b3-84b5-463d-91a0-45b195a09ee2', 'KOTA LUBUK LINGGAU', 'kota_lubuk_linggau', 17, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(116, 7, '3751a0f0-b021-47c2-a14a-49523e0142ed', 'KAB. BENGKULU SELATAN', 'kab_bengkulu_selatan', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(117, 7, '5666b312-a3b8-49a6-bc40-6160e018b71a', 'KAB. REJANG LEBONG', 'kab_rejang_lebong', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(118, 7, 'ae562b80-9afc-44d1-ac27-bdab31b43b70', 'KAB. BENGKULU UTARA', 'kab_bengkulu_utara', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(119, 7, '57bfa58a-cfc0-47a6-af08-aa625ae7c7c4', 'KAB. KAUR', 'kab_kaur', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(120, 7, '8ca86fdc-668b-4cdf-8a00-f56e32e6cab2', 'KAB. SELUMA', 'kab_seluma', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(121, 7, '3c74aab4-b7e9-470f-ae15-f9359e077c89', 'KAB. MUKO MUKO', 'kab_muko_muko', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(122, 7, '498f94be-4acb-4956-9e5f-4db1c704d23a', 'KAB. LEBONG', 'kab_lebong', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(123, 7, 'bb76c4ba-cc5b-4d51-b969-b300e6b319c9', 'KAB. KEPAHIANG', 'kab_kepahiang', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(124, 7, '82400d9f-0de6-4ff6-bd49-95ef08d2eb6e', 'KAB. BENGKULU TENGAH', 'kab_bengkulu_tengah', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(125, 7, 'b45cd0e1-b058-4096-82f2-54f9df65e9b5', 'KOTA BENGKULU', 'kota_bengkulu', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(126, 8, 'dfb3ce11-81bd-40a3-843c-ac515fed873a', 'KAB. LAMPUNG BARAT', 'kab_lampung_barat', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(127, 8, '1719c136-560c-4b1a-99f5-45f1a8139c6f', 'KAB. TANGGAMUS', 'kab_tanggamus', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(128, 8, '02ce0251-1d72-4f38-adf6-e2c64b5bab3b', 'KAB. LAMPUNG SELATAN', 'kab_lampung_selatan', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(129, 8, '63aea420-6ead-4f0a-88df-1118c1d1a8ce', 'KAB. LAMPUNG TIMUR', 'kab_lampung_timur', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(130, 8, '53fa5f54-80b6-4ad4-b783-41b717dd016e', 'KAB. LAMPUNG TENGAH', 'kab_lampung_tengah', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(131, 8, 'c0e9b486-5ea2-4b46-b54e-305508b7c9bd', 'KAB. LAMPUNG UTARA', 'kab_lampung_utara', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(132, 8, '3f245487-3247-4b77-92ee-dc3854616b47', 'KAB. WAY KANAN', 'kab_way_kanan', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(133, 8, '3f13dbff-ea51-4447-aada-cb4b4bb1b3c3', 'KAB. TULANG BAWANG', 'kab_tulang_bawang', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(134, 8, '3c8e4da4-9aaa-4cbf-8dc8-2f454e8a5337', 'KAB. PESAWARAN', 'kab_pesawaran', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(135, 8, 'aaa84dda-6eb7-4725-a5ca-b803ba1f638c', 'KAB. PRINGSEWU', 'kab_pringsewu', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(136, 8, 'fe92f751-a670-4927-8915-2738d98c77b8', 'KAB. MESUJI', 'kab_mesuji', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(137, 8, '67a23a8d-c893-4ae9-9b24-2b646aca5ce4', 'KAB. TULANG BAWANG BARAT', 'kab_tulang_bawang_barat', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(138, 8, 'ebbeadf0-4e14-47f5-b643-3f072862b5da', 'KAB. PESISIR BARAT', 'kab_pesisir_barat', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(139, 8, '4f38d2be-14c0-4bfc-924d-9016a467ab18', 'KOTA BANDAR LAMPUNG', 'kota_bandar_lampung', 14, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(140, 8, '71247ce1-55e6-4377-935c-da587a0ff6ff', 'KOTA METRO', 'kota_metro', 15, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(141, 9, 'e397a066-29d7-47b0-81da-1b0139a83162', 'KAB. BANGKA', 'kab_bangka', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(142, 9, '2cdfc479-0fc6-471f-938d-6498d54d22e4', 'KAB. BELITUNG', 'kab_belitung', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(143, 9, 'cd8b704f-feac-495a-89ec-f52aae1cb99c', 'KAB. BANGKA BARAT', 'kab_bangka_barat', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(144, 9, 'fb048ef0-886c-4eba-8a86-7d926f3dc8a3', 'KAB. BANGKA TENGAH', 'kab_bangka_tengah', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(145, 9, 'a943534e-c572-45f0-a57e-1018ebeb61ad', 'KAB. BANGKA SELATAN', 'kab_bangka_selatan', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(146, 9, 'b3c793bc-d9a0-4fc5-89b8-f1b4c2cefedf', 'KAB. BELITUNG TIMUR', 'kab_belitung_timur', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(147, 9, 'a5fd91c1-482b-4e42-badf-a34b13f18d5d', 'KOTA PANGKAL PINANG', 'kota_pangkal_pinang', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(148, 10, '69f4bac7-3795-41c2-a70a-f8c05cb00893', 'KAB. KARIMUN', 'kab_karimun', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(149, 10, 'adbd5b97-ff10-4b9e-8feb-4a0f4529b7c7', 'KAB. BINTAN', 'kab_bintan', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(150, 10, '0f39ada1-51d0-4a10-bdb4-e1cb382ea9ee', 'KAB. NATUNA', 'kab_natuna', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(151, 10, 'adbff9e8-7468-4098-afba-9b77e94e3aad', 'KAB. LINGGA', 'kab_lingga', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(152, 10, '50affc06-2f2a-4482-9e84-29a90dbf1136', 'KAB. KEPULAUAN ANAMBAS', 'kab_kepulauan_anambas', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(153, 10, '8431a2c6-8db1-44de-a676-f64f86591336', 'KOTA BATAM', 'kota_batam', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(154, 10, 'ccd40e7e-3777-4c60-b378-93b647ace96e', 'KOTA TANJUNG PINANG', 'kota_tanjung_pinang', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(155, 11, 'b459c900-4901-4a13-a0d3-c186b548948d', 'KAB. ADM. KEP. SERIBU', 'kab_adm_kep_seribu', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(156, 11, '7f0464c9-5837-440c-8ba7-02d4a817070c', 'KOTA ADM. JAKARTA SELATAN', 'kota_adm_jakarta_selatan', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(157, 11, 'e8c9f6e4-dd28-46a1-92a3-823fb339a12d', 'KOTA ADM. JAKARTA TIMUR', 'kota_adm_jakarta_timur', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(158, 11, '3a22d100-f662-42ed-8a71-94eb9165cd73', 'KOTA ADM. JAKARTA PUSAT', 'kota_adm_jakarta_pusat', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(159, 11, '205c9292-26c9-4dda-b7d5-66a165b7ba5b', 'KOTA ADM. JAKARTA BARAT', 'kota_adm_jakarta_barat', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(160, 11, '7e4ae4b6-3620-4f50-81da-5c035f90418f', 'KOTA ADM. JAKARTA UTARA', 'kota_adm_jakarta_utara', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(161, 12, '2cf11c7f-3f61-4213-b80b-92b863d5cb67', 'KAB. BOGOR', 'kab_bogor', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(162, 12, '5816fcae-bb2e-4ee5-befa-b8b416bee4fa', 'KAB. SUKABUMI', 'kab_sukabumi', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(163, 12, '049af54b-66d1-4866-bb25-c6275f3b02de', 'KAB. CIANJUR', 'kab_cianjur', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(164, 12, '58343f7f-8d62-46d5-b2b9-ca02fa870308', 'KAB. BANDUNG', 'kab_bandung', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(165, 12, 'dd3eaf97-3a6c-402f-925e-72b43fc51a14', 'KAB. GARUT', 'kab_garut', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(166, 12, '0d966a57-35e8-4b01-9523-6dfad536beaf', 'KAB. TASIKMALAYA', 'kab_tasikmalaya', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(167, 12, 'c407025a-7e4e-43be-a6a3-7ae900d74459', 'KAB. CIAMIS', 'kab_ciamis', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(168, 12, 'ad879212-18eb-4381-8a34-088ff0f38315', 'KAB. KUNINGAN', 'kab_kuningan', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(169, 12, 'e03097de-15f0-4746-8780-6c56b2ca5217', 'KAB. CIREBON', 'kab_cirebon', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(170, 12, '41fe92f6-d385-4b85-9ff9-adb70817c11e', 'KAB. MAJALENGKA', 'kab_majalengka', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(171, 12, 'b71f18ed-d280-4596-aeab-e6187fe7fc20', 'KAB. SUMEDANG', 'kab_sumedang', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(172, 12, '4bd3141f-8469-4c81-953e-e0c3e6650eed', 'KAB. INDRAMAYU', 'kab_indramayu', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(173, 12, 'e8f3121b-6e43-4074-a2b6-4e9a4412708a', 'KAB. SUBANG', 'kab_subang', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(174, 12, '1730cde3-3079-493b-9d99-46f10040da2f', 'KAB. PURWAKARTA', 'kab_purwakarta', 14, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(175, 12, '68bc5f0b-5a92-4cbd-8dc6-e76a1fd4bbac', 'KAB. KARAWANG', 'kab_karawang', 15, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(176, 12, 'bad8461c-031b-4da4-9c81-a7637c173797', 'KAB. BEKASI', 'kab_bekasi', 16, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(177, 12, '25ad4e3d-380e-4e13-8eea-521629f23736', 'KAB. BANDUNG BARAT', 'kab_bandung_barat', 17, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(178, 12, '27139ea0-fc8b-418d-95ec-c108625d5903', 'KAB. PANGANDARAN', 'kab_pangandaran', 18, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(179, 12, '229a014e-b430-47a7-afcb-25055d7bb023', 'KOTA BOGOR', 'kota_bogor', 19, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(180, 12, 'dcc6864b-b9c1-4ae0-af3f-bed77b148089', 'KOTA SUKABUMI', 'kota_sukabumi', 20, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(181, 12, 'a49aca63-774e-4ae0-82da-d5a3c9e36430', 'KOTA BANDUNG', 'kota_bandung', 21, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(182, 12, '531fa47b-54e3-455c-9f26-3aaed801282b', 'KOTA CIREBON', 'kota_cirebon', 22, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(183, 12, '25be324d-28ef-457b-9c2c-a9cb2b1dc436', 'KOTA BEKASI', 'kota_bekasi', 23, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(184, 12, 'cb8f328c-6001-4879-a785-c2639c42e079', 'KOTA DEPOK', 'kota_depok', 24, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(185, 12, 'adc118c7-4e52-4dfb-ae78-fd4fa79bd87a', 'KOTA CIMAHI', 'kota_cimahi', 25, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(186, 12, '137d40fb-851d-44f7-9088-bb6a92ec1b47', 'KOTA TASIKMALAYA', 'kota_tasikmalaya', 26, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(187, 12, '2c109016-8091-4491-a696-4cb143c5fcd7', 'KOTA BANJAR', 'kota_banjar', 27, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(188, 13, '41f4bc0d-8191-4d26-83cb-9006ab1c3fc5', 'KAB. CILACAP', 'kab_cilacap', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(189, 13, '94d8cbbf-7deb-4902-9907-082c17a2d507', 'KAB. BANYUMAS', 'kab_banyumas', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(190, 13, '3a03421c-428f-4e8a-96e8-ff512243227e', 'KAB. PURBALINGGA', 'kab_purbalingga', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(191, 13, '283cefcc-b380-4457-aa7e-63ffbc585560', 'KAB. BANJARNEGARA', 'kab_banjarnegara', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(192, 13, 'fab88c3d-fbf7-426c-b8cc-edc63901e9a6', 'KAB. KEBUMEN', 'kab_kebumen', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(193, 13, 'f5db6468-4360-40ef-b15f-f24bbf6e5703', 'KAB. PURWOREJO', 'kab_purworejo', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(194, 13, '3c749c82-3243-4b62-bea8-8dcf0b66ab4b', 'KAB. WONOSOBO', 'kab_wonosobo', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(195, 13, 'e6563d71-aa6e-4b35-87c5-5d2fe7708f1b', 'KAB. MAGELANG', 'kab_magelang', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(196, 13, 'a2a5169f-9b53-45c8-9578-efd73e2f3b5f', 'KAB. BOYOLALI', 'kab_boyolali', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(197, 13, '21d0059e-8a63-4f81-b8c5-efac7b3cc6c3', 'KAB. KLATEN', 'kab_klaten', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(198, 13, '51048625-ccc6-4711-95a2-8ee3454e7127', 'KAB. SUKOHARJO', 'kab_sukoharjo', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(199, 13, '5476070f-32fb-406c-827a-60f3f1f9e4f9', 'KAB. WONOGIRI', 'kab_wonogiri', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(200, 13, '6784b48d-a217-48bb-ad2c-137154a17ebf', 'KAB. KARANGANYAR', 'kab_karanganyar', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(201, 13, '6d25a64b-7a93-4157-946e-224803272a6b', 'KAB. SRAGEN', 'kab_sragen', 14, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(202, 13, '8baab8a2-abe8-4577-8c9d-201032d5386d', 'KAB. GROBOGAN', 'kab_grobogan', 15, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(203, 13, 'c71b2dcf-d223-4993-bba4-bd54962dd373', 'KAB. BLORA', 'kab_blora', 16, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(204, 13, '5b1e5314-f158-417a-b2fd-16167382914c', 'KAB. REMBANG', 'kab_rembang', 17, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(205, 13, 'f299b817-4ea0-4a89-9c03-64ba4dba6a31', 'KAB. PATI', 'kab_pati', 18, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(206, 13, '8dd0e148-8063-4212-b7cd-7d318cda2e85', 'KAB. KUDUS', 'kab_kudus', 19, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(207, 13, '3bda0b49-952e-4f28-ab5d-1567149a9a3b', 'KAB. JEPARA', 'kab_jepara', 20, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(208, 13, '3582b542-2960-4ab8-9e6c-99492eb42a9b', 'KAB. DEMAK', 'kab_demak', 21, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(209, 13, '00f18daf-70f5-4566-991a-aca18271449d', 'KAB. SEMARANG', 'kab_semarang', 22, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(210, 13, 'b92dd0dc-7cb8-43c3-b210-bb476161c7cb', 'KAB. TEMANGGUNG', 'kab_temanggung', 23, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(211, 13, '3c9a3d7d-4ca2-40e2-a918-57a332a163a4', 'KAB. KENDAL', 'kab_kendal', 24, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(212, 13, 'eb9c3f15-d0ff-436d-b8e1-e94ffd7ca1aa', 'KAB. BATANG', 'kab_batang', 25, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(213, 13, 'f8da51b0-e84e-4057-afc6-153e5f072a5b', 'KAB. PEKALONGAN', 'kab_pekalongan', 26, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(214, 13, '271748ec-11a2-4051-9030-327e641b8b3e', 'KAB. PEMALANG', 'kab_pemalang', 27, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(215, 13, '9e94dd63-3637-4a4a-af41-68a87ec9cbc7', 'KAB. TEGAL', 'kab_tegal', 28, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(216, 13, 'fd4e701b-37bf-492c-98f7-76f28aca97ca', 'KAB. BREBES', 'kab_brebes', 29, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(217, 13, '8d332d22-c1b3-4a59-a8a0-08bc86d7e411', 'KOTA MAGELANG', 'kota_magelang', 30, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(218, 13, 'b2308f44-590c-4c59-9687-65e060462910', 'KOTA SURAKARTA', 'kota_surakarta', 31, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(219, 13, 'fae0d95d-de93-462f-986e-0883be0362de', 'KOTA SALATIGA', 'kota_salatiga', 32, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(220, 13, '5a95d8b2-102f-4a32-ae56-755708b99efc', 'KOTA SEMARANG', 'kota_semarang', 33, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(221, 13, '1b855e4a-e452-4175-b964-9e11c3b9f989', 'KOTA PEKALONGAN', 'kota_pekalongan', 34, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(222, 13, '1acb346a-ae4a-440c-919f-50b21b16ef0e', 'KOTA TEGAL', 'kota_tegal', 35, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(223, 14, '73d0ce83-d32a-4d40-8f60-618972e2ad40', 'KAB. KULON PROGO', 'kab_kulon_progo', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(224, 14, 'e97d1c84-f08f-4c6b-bbef-5b589d09d045', 'KAB. BANTUL', 'kab_bantul', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(225, 14, '023b8b69-ec30-4cfa-9f10-de027673745c', 'KAB. GUNUNGKIDUL', 'kab_gunungkidul', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(226, 14, 'c8c12774-9ca6-4fcc-9b60-40ee519f5fcb', 'KAB. SLEMAN', 'kab_sleman', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(227, 14, 'd17d824f-4079-4e2d-accd-3e06fa5f7b57', 'KOTA YOGYAKARTA', 'kota_yogyakarta', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(228, 15, 'e0d86cbd-002f-46da-95f7-b721ba6ba375', 'KAB. PACITAN', 'kab_pacitan', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(229, 15, '28250cdc-34f1-4a45-bf73-58bba014db69', 'KAB. PONOROGO', 'kab_ponorogo', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(230, 15, 'f2262cc0-9796-4dc5-9a7d-b6ccb3342be1', 'KAB. TRENGGALEK', 'kab_trenggalek', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(231, 15, '8fd469ac-d53d-4b6b-904f-dc0d9cd2c0c1', 'KAB. TULUNGAGUNG', 'kab_tulungagung', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(232, 15, '2d789918-e04f-42db-a67d-c5c6fe49ff22', 'KAB. BLITAR', 'kab_blitar', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(233, 15, '37797afd-b3fd-4fd1-8572-bb260e73b53e', 'KAB. KEDIRI', 'kab_kediri', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(234, 15, 'd028d750-5d8f-46cb-a59a-c3843d881dda', 'KAB. MALANG', 'kab_malang', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(235, 15, '98247d8b-e81d-422f-a0cf-6c89fa9ac973', 'KAB. LUMAJANG', 'kab_lumajang', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(236, 15, '27621b77-972d-4035-b303-1100577619c4', 'KAB. JEMBER', 'kab_jember', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(237, 15, '86c7edf3-da0a-4c00-a4d9-6396deee16d1', 'KAB. BANYUWANGI', 'kab_banyuwangi', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(238, 15, '09e63253-2bf0-4efb-8b57-81bef2d8f499', 'KAB. BONDOWOSO', 'kab_bondowoso', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(239, 15, '2df97c3a-1307-4d85-b705-87994cc82061', 'KAB. SITUBONDO', 'kab_situbondo', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(240, 15, '9fe2e7fa-9357-4fb1-8724-350dcbd9e9a7', 'KAB. PROBOLINGGO', 'kab_probolinggo', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(241, 15, '318dc37d-bdfd-46de-8690-34a0cc95d017', 'KAB. PASURUAN', 'kab_pasuruan', 14, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(242, 15, 'f54699df-ab3a-41d0-b37c-b6780b44beac', 'KAB. SIDOARJO', 'kab_sidoarjo', 15, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(243, 15, '24a1cfb4-3dc0-4686-a926-d673e2ac5564', 'KAB. MOJOKERTO', 'kab_mojokerto', 16, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(244, 15, 'f6e87df9-0be2-472e-a288-a3bef0fa225e', 'KAB. JOMBANG', 'kab_jombang', 17, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(245, 15, '4326935d-fe4f-49b5-bf22-ff8ea2664302', 'KAB. NGANJUK', 'kab_nganjuk', 18, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(246, 15, '00acd6e4-ce07-46d2-a290-567b25086f4f', 'KAB. MADIUN', 'kab_madiun', 19, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(247, 15, '3227313c-e426-4421-97d0-cffd557d7b77', 'KAB. MAGETAN', 'kab_magetan', 20, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(248, 15, '568cb3a5-adaf-40ad-b878-81c360126cb2', 'KAB. NGAWI', 'kab_ngawi', 21, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(249, 15, 'e532eccd-5520-4d0b-b7f3-898e15dff0d4', 'KAB. BOJONEGORO', 'kab_bojonegoro', 22, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(250, 15, 'b6eef753-f7ad-4e87-b605-83bee7934a52', 'KAB. TUBAN', 'kab_tuban', 23, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(251, 15, '722a72c6-a6c9-48ee-8dd6-d70aece54597', 'KAB. LAMONGAN', 'kab_lamongan', 24, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(252, 15, '47711dcc-4f08-48c0-a456-f5f11a09b792', 'KAB. GRESIK', 'kab_gresik', 25, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(253, 15, '2b34ecad-5a4a-4d2a-8bf3-c9736a09593d', 'KAB. BANGKALAN', 'kab_bangkalan', 26, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(254, 15, 'ea92c79b-3496-43d4-9b6e-9ace60ec27df', 'KAB. SAMPANG', 'kab_sampang', 27, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(255, 15, '9ccda809-cf45-4a6d-8ca4-21d3f9e4ae8f', 'KAB. PAMEKASAN', 'kab_pamekasan', 28, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(256, 15, '76660492-8755-4f76-a715-dac6a3113d69', 'KAB. SUMENEP', 'kab_sumenep', 29, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(257, 15, '1e5fbeda-96b4-452b-bf2c-fe1390d77d27', 'KOTA KEDIRI', 'kota_kediri', 30, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(258, 15, 'b52c0200-9826-4912-a6aa-5c078519862d', 'KOTA BLITAR', 'kota_blitar', 31, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(259, 15, '59244bb8-b2cf-4a09-9568-98c1c369589e', 'KOTA MALANG', 'kota_malang', 32, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(260, 15, 'c07cccd4-d4a9-42e4-a87b-6cdd9e12a47c', 'KOTA PROBOLINGGO', 'kota_probolinggo', 33, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(261, 15, 'ab4987b7-7b40-4e43-a0b5-77cc52928aeb', 'KOTA PASURUAN', 'kota_pasuruan', 34, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(262, 15, '5bd4bc0f-d166-4281-bcf3-332cc99f254f', 'KOTA MOJOKERTO', 'kota_mojokerto', 35, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(263, 15, '66dab5c5-4cf5-4976-8e30-e510961c1231', 'KOTA MADIUN', 'kota_madiun', 36, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(264, 15, 'cb1e4a28-b843-4c30-9a01-694a4a8aa3fb', 'KOTA SURABAYA', 'kota_surabaya', 37, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(265, 15, '798e344a-3ee8-4e7b-b927-b8dad9cd9d2f', 'KOTA BATU', 'kota_batu', 38, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(266, 16, '748c4e76-24d3-4fe3-83de-dd9a02a2d656', 'KAB. PANDEGLANG', 'kab_pandeglang', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(267, 16, 'c6cb7bee-bea1-4b28-9f6c-117a4f752850', 'KAB. LEBAK', 'kab_lebak', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(268, 16, '01b6a0dd-2d8d-402b-92bb-8d3fdcf85738', 'KAB. TANGERANG', 'kab_tangerang', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(269, 16, '39056c70-50f9-4538-af10-e18757371d85', 'KAB. SERANG', 'kab_serang', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(270, 16, 'a748999c-ba28-42cc-9522-282d5ca09d33', 'KOTA TANGERANG', 'kota_tangerang', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(271, 16, '8b5a1467-f904-4441-a8ba-5c9cae47cd52', 'KOTA CILEGON', 'kota_cilegon', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(272, 16, '0663f194-b99a-491f-9880-5d9ae65ac309', 'KOTA SERANG', 'kota_serang', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(273, 16, '912973ce-259f-44ef-8838-7d1e4b4a1037', 'KOTA TANGERANG SELATAN', 'kota_tangerang_selatan', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(274, 17, 'ef47d8e4-1360-49f8-a2d8-e15ae0e5dd98', 'KAB. JEMBRANA', 'kab_jembrana', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(275, 17, '88fa42be-e35c-41e7-a3a5-cf64b76fa5fd', 'KAB. TABANAN', 'kab_tabanan', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(276, 17, '357ac380-94c1-4ad1-a66f-b856158fa5ef', 'KAB. BADUNG', 'kab_badung', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(277, 17, 'f62b9b29-bfc2-4e0c-ad2f-c87ee66f0e1a', 'KAB. GIANYAR', 'kab_gianyar', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(278, 17, 'c69d6637-628f-4215-82b7-ba0ce336c7d2', 'KAB. KLUNGKUNG', 'kab_klungkung', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(279, 17, '23e477dc-0276-439e-b8b4-2a896fdf69c2', 'KAB. BANGLI', 'kab_bangli', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(280, 17, '1c26f37c-bc55-46bb-9448-f5a58b97eaba', 'KAB. KARANGASEM', 'kab_karangasem', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(281, 17, '1907f2e9-eadd-4cb8-b275-d1def32df8bf', 'KAB. BULELENG', 'kab_buleleng', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(282, 17, '65426d14-e36b-4b3f-92a0-c2d9da6ddae9', 'KOTA DENPASAR', 'kota_denpasar', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(283, 18, '25b0500d-8f2f-4ab7-9d1f-efcd5332308b', 'KAB. LOMBOK BARAT', 'kab_lombok_barat', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(284, 18, '7bdf62af-ea3d-4683-8e0f-f6383100e2df', 'KAB. LOMBOK TENGAH', 'kab_lombok_tengah', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(285, 18, '572c37d7-be9e-4208-bb6b-f1977c627ce6', 'KAB. LOMBOK TIMUR', 'kab_lombok_timur', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(286, 18, '7c6b8752-df2a-4822-8b2b-da1dc25c4609', 'KAB. SUMBAWA', 'kab_sumbawa', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(287, 18, '9243c52e-badb-4a92-bb25-182a98fe8dab', 'KAB. DOMPU', 'kab_dompu', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(288, 18, '2bdb0a2d-94d7-4177-88b7-ab5dac9ff2d4', 'KAB. BIMA', 'kab_bima', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(289, 18, 'e3c3dd2f-d106-4937-abfc-d4eca615de22', 'KAB. SUMBAWA BARAT', 'kab_sumbawa_barat', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(290, 18, '041ff169-8afa-4652-9186-7657706883cc', 'KAB. LOMBOK UTARA', 'kab_lombok_utara', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(291, 18, '32300af5-e8a4-43ac-9580-89ef049e0fd6', 'KOTA MATARAM', 'kota_mataram', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(292, 18, '1a047b5b-4adf-4f98-832a-2f2f137bf468', 'KOTA BIMA', 'kota_bima', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(293, 19, '7735fda6-a1b0-4b1f-9988-5eb35ad2df68', 'KAB. SUMBA BARAT', 'kab_sumba_barat', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(294, 19, 'fed981b9-6fc5-4ae1-b232-a11caec247db', 'KAB. SUMBA TIMUR', 'kab_sumba_timur', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(295, 19, 'b1c2729d-44e1-4090-9bd7-b2adf9e40c21', 'KAB. KUPANG', 'kab_kupang', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(296, 19, '6c19c8ca-469f-4c13-8583-deb49bcdede6', 'KAB TIMOR TENGAH SELATAN', 'kab_timor_tengah_selatan', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(297, 19, '63565f95-484c-46a7-947e-20230f04edd3', 'KAB. TIMOR TENGAH UTARA', 'kab_timor_tengah_utara', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(298, 19, '2994b908-9ee2-49c8-94d3-ecd605908a65', 'KAB. BELU', 'kab_belu', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(299, 19, '98229674-2452-43af-9955-6344872b16da', 'KAB. ALOR', 'kab_alor', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(300, 19, 'ed395cb2-d095-44f5-8157-0e321217627e', 'KAB. LEMBATA', 'kab_lembata', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(301, 19, '19cacdcd-3dc0-48eb-aae5-7b300ecf31df', 'KAB. FLORES TIMUR', 'kab_flores_timur', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(302, 19, '4c4cf1db-acc8-42e6-b062-230d42ba99e3', 'KAB. SIKKA', 'kab_sikka', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(303, 19, '17419741-ba32-4c02-afef-cf14d64e3323', 'KAB. ENDE', 'kab_ende', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(304, 19, 'eb3c7bf5-a102-47fa-b0c2-add604658a30', 'KAB. NGADA', 'kab_ngada', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(305, 19, '165124ec-e419-4a10-a8b1-f1696056af97', 'KAB. MANGGARAI', 'kab_manggarai', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(306, 19, '24cd3e70-3214-43a0-86d6-1f0515730886', 'KAB. ROTE NDAO', 'kab_rote_ndao', 14, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(307, 19, '6d012d12-6ab4-4144-9ba6-3f2c4c4e590a', 'KAB. MANGGARAI BARAT', 'kab_manggarai_barat', 15, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(308, 19, '0970f687-2b23-46e3-9a3c-d86dc5ab3c2d', 'KAB. SUMBA TENGAH', 'kab_sumba_tengah', 16, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(309, 19, '7673d314-1f6a-433c-9f24-c3b82c4d71e1', 'KAB. SUMBA BARAT DAYA', 'kab_sumba_barat_daya', 17, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(310, 19, '6c09be71-0c88-4272-b0c9-a066fae52c0c', 'KAB. NAGEKEO', 'kab_nagekeo', 18, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(311, 19, 'ec38933b-ccae-435b-81c9-4ad93b092670', 'KAB. MANGGARAI TIMUR', 'kab_manggarai_timur', 19, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(312, 19, 'caad5497-c299-499b-b7ca-c77d7a06d10a', 'KAB. SABU RAIJUA', 'kab_sabu_raijua', 20, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(313, 19, 'aeec46ff-63f5-4d05-bd1a-ad50bd3aa482', 'KAB. MALAKA', 'kab_malaka', 21, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(314, 19, '7732bd2b-4023-4c1c-b675-1f33ec822171', 'KOTA KUPANG', 'kota_kupang', 22, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(315, 20, 'de3bc836-2127-4dbd-ae26-0a60dcbfdc0b', 'KAB. SAMBAS', 'kab_sambas', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(316, 20, 'dc72fe81-f0c8-4330-9a29-166aa4d8fa8e', 'KAB. BENGKAYANG', 'kab_bengkayang', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(317, 20, 'aadd5ef2-35d3-411a-8487-5405a58a3b22', 'KAB. LANDAK', 'kab_landak', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(318, 20, '151e20a0-ad7d-4e80-8855-50095b0b6215', 'KAB. MEMPAWAH', 'kab_mempawah', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(319, 20, '22effad6-fd43-49dc-9933-df24e0bfce77', 'KAB. SANGGAU', 'kab_sanggau', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(320, 20, '938963c9-0260-4dfb-946b-c43db13bbca0', 'KAB. KETAPANG', 'kab_ketapang', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(321, 20, '4ed0a253-a22b-4db8-95bd-08039bb85314', 'KAB. SINTANG', 'kab_sintang', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(322, 20, '8709ba1e-7769-4500-b55c-038886b7f7d9', 'KAB. KAPUAS HULU', 'kab_kapuas_hulu', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(323, 20, '4d4f00c9-937c-4060-adfa-5632beabe84a', 'KAB. SEKADAU', 'kab_sekadau', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(324, 20, 'ec71199e-4620-4396-bf70-12e146c0f0bd', 'KAB. MELAWI', 'kab_melawi', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(325, 20, '75dcc199-ff1f-4d7f-97a7-ab71c9d1fec7', 'KAB. KAYONG UTARA', 'kab_kayong_utara', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(326, 20, '8bda4c7a-daff-43ab-a516-7a8a0952c6fe', 'KAB. KUBU RAYA', 'kab_kubu_raya', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(327, 20, '54937552-3e87-4b58-9b8d-01f8a6152703', 'KOTA PONTIANAK', 'kota_pontianak', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(328, 20, '3cc27856-f883-46a7-8266-d7d471a7f455', 'KOTA SINGKAWANG', 'kota_singkawang', 14, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(329, 21, 'daa1b2e3-a02a-4600-8e2c-6ddacb585200', 'KAB. KOTAWARINGIN BARAT', 'kab_kotawaringin_barat', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(330, 21, '66c56add-b0a1-4c1b-b7b7-7a736d3c542b', 'KAB. KOTAWARINGIN TIMUR', 'kab_kotawaringin_timur', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(331, 21, '4a0126df-0df8-4fc9-a5d9-5f887e86f458', 'KAB. KAPUAS', 'kab_kapuas', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(332, 21, '620be2a8-4285-4f7f-bca2-16863cd45002', 'KAB. BARITO SELATAN', 'kab_barito_selatan', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(333, 21, '1780b34b-47d7-4e3e-bfc0-e63115ee2b07', 'KAB. BARITO UTARA', 'kab_barito_utara', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(334, 21, '78ede60a-86a0-4d21-bc31-64f251a4dbec', 'KAB. SUKAMARA', 'kab_sukamara', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(335, 21, 'c9cb4997-77ee-49d7-9a43-430307a0920b', 'KAB. LAMANDAU', 'kab_lamandau', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(336, 21, '2ea38ca1-df2d-4f96-8541-7661558860e9', 'KAB. SERUYAN', 'kab_seruyan', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(337, 21, '23b4f461-d2d5-4e68-ac78-152c08a24da2', 'KAB. KATINGAN', 'kab_katingan', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(338, 21, '5143ea94-c678-474e-92b9-0ede7c848b8d', 'KAB. PULANG PISAU', 'kab_pulang_pisau', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(339, 21, '4677c13d-6a6a-48cd-918d-972010c47438', 'KAB. GUNUNG MAS', 'kab_gunung_mas', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(340, 21, 'f300c7c6-8738-4e14-9e76-2a002e1877ed', 'KAB. BARITO TIMUR', 'kab_barito_timur', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(341, 21, '44434829-6194-4bc3-80a1-1a56f8368f6e', 'KAB. MURUNG RAYA', 'kab_murung_raya', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(342, 21, '8557833c-7c9e-4599-81c3-7804dec60f6b', 'KOTA PALANGKARAYA', 'kota_palangkaraya', 14, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(343, 22, '7ff908ac-1780-49c1-a537-172141905aba', 'KAB. TANAH LAUT', 'kab_tanah_laut', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(344, 22, '6c23d3c8-3739-47ab-b0b0-64a2ed2632d4', 'KAB. KOTABARU', 'kab_kotabaru', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(345, 22, '0a58a3dc-ee86-4a3a-9d8a-d36b1b67cc7f', 'KAB. BANJAR', 'kab_banjar', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(346, 22, 'f9e0781c-e2b3-4545-a6a3-b129fa67a81a', 'KAB. BARITO KUALA', 'kab_barito_kuala', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(347, 22, '86e7f30e-75b6-4ed3-964b-525f92d2d18e', 'KAB. TAPIN', 'kab_tapin', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(348, 22, '71622568-c9a5-493f-bef1-67f964cc62f7', 'KAB. HULU SUNGAI SELATAN', 'kab_hulu_sungai_selatan', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(349, 22, '17e7a896-c41c-4462-a024-537da6547310', 'KAB. HULU SUNGAI TENGAH', 'kab_hulu_sungai_tengah', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(350, 22, '3cc26845-3023-4f4d-800c-152474d8847d', 'KAB. HULU SUNGAI UTARA', 'kab_hulu_sungai_utara', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(351, 22, 'bc3cc32d-1459-47b6-a977-9d368a35e5d9', 'KAB. TABALONG', 'kab_tabalong', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(352, 22, 'abe08877-5116-4933-b180-9ba4843c7ed4', 'KAB. TANAH BUMBU', 'kab_tanah_bumbu', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(353, 22, '446c5d95-81d4-4cd4-b6eb-15fdaacca336', 'KAB. BALANGAN', 'kab_balangan', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(354, 22, '87226a0a-ca31-4217-8321-e2a4224d9cf3', 'KOTA BANJARMASIN', 'kota_banjarmasin', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(355, 22, 'ed393a89-9645-443c-9ef2-b6a2cc1d2940', 'KOTA BANJARBARU', 'kota_banjarbaru', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(356, 23, 'ca262097-a372-4d25-af01-03968fb75599', 'KAB. PASER', 'kab_paser', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(357, 23, '87ac25d3-d1c3-443f-9534-6b6cf7a1545c', 'KAB. KUTAI BARAT', 'kab_kutai_barat', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(358, 23, 'e40d2ccf-1fc7-49a0-af0c-49b0b548541b', 'KAB. KUTAI KARTANEGARA', 'kab_kutai_kartanegara', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(359, 23, '94aecb05-c8b4-48fc-ba23-5dabbb604a6a', 'KAB. KUTAI TIMUR', 'kab_kutai_timur', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(360, 23, '8b44fcec-fe90-4c4c-902b-2d7f5783dbc7', 'KAB. BERAU', 'kab_berau', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(361, 23, 'aa53233f-8ea3-4fed-9da7-7ce01c878c9c', 'KAB. PENAJAM PASER UTARA', 'kab_penajam_paser_utara', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(362, 23, '98ccf638-e72c-41d3-a6b9-6988b91848d7', 'KAB. MAHAKAM ULU', 'kab_mahakam_ulu', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(363, 23, '95ba2d63-817e-4e53-9e0d-71d1dd4768e4', 'KOTA BALIKPAPAN', 'kota_balikpapan', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(364, 23, 'fe89eef3-4c34-44e2-8f29-e2ed115b2892', 'KOTA SAMARINDA', 'kota_samarinda', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(365, 23, '87bc9eb5-d539-4f0f-bdf1-88b0a4717242', 'KOTA BONTANG', 'kota_bontang', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(366, 24, '70705067-c4df-4fb4-b7a5-b3ab358ebd2c', 'KAB. MALINAU', 'kab_malinau', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(367, 24, '72a57ce6-cb47-41c2-b58b-2b60a1a9a279', 'KAB. BULUNGAN', 'kab_bulungan', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(368, 24, 'e61dbb5d-9b15-49de-83c7-c364b11bc152', 'KAB. TANA TIDUNG', 'kab_tana_tidung', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(369, 24, '345346a0-17f7-48c8-8ad7-78afef9d76f4', 'KAB. NUNUKAN', 'kab_nunukan', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(370, 24, 'e7f1a559-c677-48cc-93c9-e0d34cfdebba', 'KOTA TARAKAN', 'kota_tarakan', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(371, 25, 'a08414a2-a971-4ec7-b803-94cf87375d58', 'KAB. BOLAANG MONGONDOW', 'kab_bolaang_mongondow', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(372, 25, 'f55ffec8-a1e3-421e-a23e-96e9f256c852', 'KAB. MINAHASA', 'kab_minahasa', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(373, 25, '437927c3-1bf6-42fe-8a3c-9150a87464e8', 'KAB. KEPULAUAN SANGIHE', 'kab_kepulauan_sangihe', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(374, 25, '8b969e74-39ab-4d7b-a7f8-e48cc404f014', 'KAB. KEPULAUAN TALAUD', 'kab_kepulauan_talaud', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(375, 25, '1f04bfb2-ff62-4d73-a0a5-67f18e7a9850', 'KAB. MINAHASA SELATAN', 'kab_minahasa_selatan', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(376, 25, '1808f6d7-313d-4262-b6ef-e0c40ed196ed', 'KAB. MINAHASA UTARA', 'kab_minahasa_utara', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(377, 25, 'f8dd8365-2f5f-4c19-972c-6a11d2a1af9f', 'KAB. BOLAANG MONGONDOW UTARA', 'kab_bolaang_mongondow_utara', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(378, 25, 'acfd2219-31a2-4cde-a774-534cd3bfa3d0', 'KAB. KEP. SIAU TAGULANDANG BIARO', 'kab_kep_siau_tagulandang_biaro', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(379, 25, '6c5a8045-d1db-41dd-9508-0dbfb27be858', 'KAB. MINAHASA TENGGARA', 'kab_minahasa_tenggara', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(380, 25, '1d551e64-796d-485c-a714-5af57a9fc412', 'KAB. BOLAANG MONGONDOW SELATAN', 'kab_bolaang_mongondow_selatan', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(381, 25, '50d0430e-d21c-4557-bbbc-58eb6e7d9b2d', 'KAB. BOLAANG MONGONDOW TIMUR', 'kab_bolaang_mongondow_timur', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(382, 25, 'ccbc9edc-8755-404b-832a-758382aae2bc', 'KOTA MANADO', 'kota_manado', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(383, 25, '755fa53d-6837-454a-b4d3-b26a96cace59', 'KOTA BITUNG', 'kota_bitung', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(384, 25, 'afaa0550-3a91-484b-9444-62440df6ca63', 'KOTA TOMOHON', 'kota_tomohon', 14, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(385, 25, 'a423a590-7879-4de2-b37d-f8a92b2cfba0', 'KOTA KOTAMOBAGU', 'kota_kotamobagu', 15, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(386, 26, 'd063b01b-bb0e-4fa2-b953-829d0dd3dd4b', 'KAB. BANGGAI KEPULAUAN', 'kab_banggai_kepulauan', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(387, 26, 'e3d9f9f2-fa21-44fe-a1b0-d4be0f3746f6', 'KAB. BANGGAI', 'kab_banggai', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(388, 26, 'ea1fb0f7-9544-4f4c-874d-12f0dcbdcff0', 'KAB. MOROWALI', 'kab_morowali', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(389, 26, '5cb9ea09-7aab-4ab6-a069-80a7c0379d16', 'KAB. POSO', 'kab_poso', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(390, 26, 'f8d2ef61-40a4-45c3-a2b7-4dbc526ce76b', 'KAB. DONGGALA', 'kab_donggala', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(391, 26, '6bfac802-dba6-41c0-8437-6f3cd95fcb0f', 'KAB. TOLI TOLI', 'kab_toli_toli', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(392, 26, '499563bb-c32d-47a6-b4c5-f63f29936530', 'KAB. BUOL', 'kab_buol', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(393, 26, 'bb342d8a-260d-48c3-b72e-fa33b7c42ad9', 'KAB. PARIGI MOUTONG', 'kab_parigi_moutong', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(394, 26, '6309e7f9-dc86-4fd0-b26a-00f045fab74f', 'KAB. TOJO UNA UNA', 'kab_tojo_una_una', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(395, 26, '94499c42-6dfb-405f-9a3c-0ee45f40a3b6', 'KAB. SIGI', 'kab_sigi', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(396, 26, '3a7ede0e-381d-47b8-b546-1e2874e9ec18', 'KAB. BANGGAI LAUT', 'kab_banggai_laut', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(397, 26, 'c70dedeb-a7f3-4850-b5dd-fa48168f612a', 'KAB. MOROWALI UTARA', 'kab_morowali_utara', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(398, 26, '7489867c-6bd7-4658-8c32-4979f47a492b', 'KOTA PALU', 'kota_palu', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(399, 27, 'b77b892f-8c10-42af-bb1c-57c89e42d297', 'KAB. KEPULAUAN SELAYAR', 'kab_kepulauan_selayar', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(400, 27, '3fad5337-3655-4346-8d4a-239853dfce13', 'KAB. BULUKUMBA', 'kab_bulukumba', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(401, 27, '30e475d3-7703-494b-8c5c-36b373aaf346', 'KAB. BANTAENG', 'kab_bantaeng', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(402, 27, 'b48261b6-829e-46fc-ae6a-1b7b1d0ff6c2', 'KAB. JENEPONTO', 'kab_jeneponto', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(403, 27, '9e32fff7-51f0-4a38-b155-3e8c64378f92', 'KAB. TAKALAR', 'kab_takalar', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(404, 27, '3d3b1ccd-70d5-4827-9986-c8a4af751257', 'KAB. GOWA', 'kab_gowa', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(405, 27, '1e5db66a-27e7-463b-8963-4a869ffe0e1a', 'KAB. SINJAI', 'kab_sinjai', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(406, 27, 'c3b61d77-9efc-4416-9f9b-2c2423c3cfb7', 'KAB. MAROS', 'kab_maros', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(407, 27, 'cc725fc4-c3e0-4d76-92cf-887d4d7600a1', 'KAB. PANGKAJENE DAN KEPULAUAN', 'kab_pangkajene_dan_kepulauan', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(408, 27, 'f33d541d-5619-4d66-a51b-2f55dcf318d1', 'KAB. BARRU', 'kab_barru', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(409, 27, 'e1846061-9396-4b3f-a966-cc55db4e9827', 'KAB. BONE', 'kab_bone', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(410, 27, 'c3d3586b-1afd-4822-92d4-0753a86ffb09', 'KAB. SOPPENG', 'kab_soppeng', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(411, 27, '3df6e726-2218-4bb8-917f-02947c8e937d', 'KAB. WAJO', 'kab_wajo', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(412, 27, '91ea4013-37f6-41a6-ad45-94c9fc80b930', 'KAB. SIDENRENG RAPPANG', 'kab_sidenreng_rappang', 14, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(413, 27, 'e4513a50-b6af-4894-b3bd-7812efdcc54b', 'KAB. PINRANG', 'kab_pinrang', 15, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(414, 27, 'eaf111f8-3394-4823-934c-c1983e8acb3c', 'KAB. ENREKANG', 'kab_enrekang', 16, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(415, 27, '8b15c3e8-615e-4cda-8bf4-6ca5988ded4f', 'KAB. LUWU', 'kab_luwu', 17, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(416, 27, '4d42e9ee-47ef-47b8-a30d-38b837fc68cc', 'KAB. TANA TORAJA', 'kab_tana_toraja', 18, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(417, 27, '9e765c73-45dd-41e2-b63c-88c8d4bcb83d', 'KAB. LUWU UTARA', 'kab_luwu_utara', 19, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(418, 27, '80539724-44e3-43b2-b63c-ec43e8fab16a', 'KAB. LUWU TIMUR', 'kab_luwu_timur', 20, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(419, 27, 'e36524a7-7846-4525-bd7d-4a7119cf2497', 'KAB. TORAJA UTARA', 'kab_toraja_utara', 21, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(420, 27, '8b56e844-4a45-4bf3-abc8-9402b4e84761', 'KOTA MAKASSAR', 'kota_makassar', 22, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(421, 27, 'fe38272e-f834-4dcd-95d7-57badc650ff6', 'KOTA PAREPARE', 'kota_parepare', 23, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(422, 27, 'ff8b82b0-7c53-4fd2-a769-277afc6ce39c', 'KOTA PALOPO', 'kota_palopo', 24, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(423, 28, '4a44ba83-2b8b-4f31-aacd-a14cf60d65c0', 'KAB. BUTON', 'kab_buton', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(424, 28, '93a48d2f-6319-41ad-afa9-854d73230841', 'KAB. MUNA', 'kab_muna', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(425, 28, 'b6c672da-9732-4e9c-8be7-b81e7de3088a', 'KAB. KONAWE', 'kab_konawe', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(426, 28, 'a8a53b7c-c9df-44dd-9c90-81b8259dbfa8', 'KAB. KOLAKA', 'kab_kolaka', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(427, 28, '9607d327-acec-48ca-9ace-b80b4677b5d1', 'KAB. KONAWE SELATAN', 'kab_konawe_selatan', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(428, 28, 'b1604855-4a20-479e-a42e-fe1545c640f8', 'KAB. BOMBANA', 'kab_bombana', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(429, 28, '55ce8e89-47d7-4a78-aabd-ef88e26b8e67', 'KAB. WAKATOBI', 'kab_wakatobi', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(430, 28, 'ecd60cc8-3374-4eda-9a14-cb9eebde47ce', 'KAB. KOLAKA UTARA', 'kab_kolaka_utara', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(431, 28, '670c6f1f-8589-49da-9e90-7802dc50ffc9', 'KAB. BUTON UTARA', 'kab_buton_utara', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(432, 28, 'd65eb2fe-945d-4ce0-b8b7-c80afc773b92', 'KAB. KONAWE UTARA', 'kab_konawe_utara', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(433, 28, '4ad39d85-f184-4a43-ae92-3cae684abb85', 'KAB. KOLAKA TIMUR', 'kab_kolaka_timur', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(434, 28, '297eb8c0-9b83-4085-b7e1-d45a00e0b5df', 'KAB. KONAWE KEPULAUAN', 'kab_konawe_kepulauan', 12, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(435, 28, '114ad3a3-f254-417e-87d7-4a406cc29941', 'KAB. MUNA BARAT', 'kab_muna_barat', 13, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(436, 28, '47cad77c-7284-47dc-a09d-8d11bde85b89', 'KAB. BUTON TENGAH', 'kab_buton_tengah', 14, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(437, 28, 'c3329842-b8bf-4f7b-8e42-041461841e1a', 'KAB. BUTON SELATAN', 'kab_buton_selatan', 15, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(438, 28, 'dbc0d4d1-d8da-41f1-8e49-32a95666cd3d', 'KOTA KENDARI', 'kota_kendari', 16, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(439, 28, '14b8085c-e37a-4290-8d5c-023419c7d90b', 'KOTA BAU BAU', 'kota_bau_bau', 17, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(440, 29, '2380632e-3a61-48a5-9f32-4764bcc24fbc', 'KAB. BOALEMO', 'kab_boalemo', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(441, 29, '81d31841-c879-4d60-b442-bc60b3244864', 'KAB. GORONTALO', 'kab_gorontalo', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(442, 29, '69eaf048-b9c2-476d-a991-582f312cb55b', 'KAB. POHUWATO', 'kab_pohuwato', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(443, 29, '4deb6fd8-5f4b-4098-bb55-b3f2f978e48c', 'KAB. BONE BOLANGO', 'kab_bone_bolango', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(444, 29, 'fbf64b0f-3543-408a-8a92-c576eb905fca', 'KAB. GORONTALO UTARA', 'kab_gorontalo_utara', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(445, 29, 'e277e595-39bb-4485-b727-5977f0132394', 'KOTA GORONTALO', 'kota_gorontalo', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(446, 30, '649d6afa-ec56-4b7f-bf08-75ababd899f9', 'KAB. MAJENE', 'kab_majene', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(447, 30, '68d7fd19-d55e-4778-8ffc-c4db98c14bf2', 'KAB. POLEWALI MANDAR', 'kab_polewali_mandar', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(448, 30, '66ca4e3a-25eb-445d-ba59-af528205fddd', 'KAB. MAMASA', 'kab_mamasa', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(449, 30, '9063e09e-8f9a-4d7c-b0a6-6660c7dff512', 'KAB. MAMUJU', 'kab_mamuju', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(450, 30, 'fc7fbce8-d55e-4811-a89b-5f64214eff38', 'KAB. PASANGKAYU', 'kab_pasangkayu', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(451, 30, '6aa54108-f0a2-4e16-a8e3-bd6f0aab0cc6', 'KAB. MAMUJU TENGAH', 'kab_mamuju_tengah', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(452, 31, '926c7632-89ca-44ba-bc99-bf28250d5253', 'KAB. KEPULAUAN TANIMBAR', 'kab_kepulauan_tanimbar', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(453, 31, '59c62ff6-d94e-489e-8b46-da214b37c26e', 'KAB. MALUKU TENGGARA', 'kab_maluku_tenggara', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(454, 31, '69c31bdd-29f2-498c-9ef6-425b9006b0e3', 'KAB. MALUKU TENGAH', 'kab_maluku_tengah', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(455, 31, '0ee85d9a-940c-482f-a8f3-3700d238b37c', 'KAB. BURU', 'kab_buru', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(456, 31, 'cfb96d07-4da8-4a7b-9a48-49933b274c49', 'KAB. KEPULAUAN ARU', 'kab_kepulauan_aru', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(457, 31, '9bf75dd9-2e14-455c-b714-0f2af7fe29fd', 'KAB. SERAM BAGIAN BARAT', 'kab_seram_bagian_barat', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(458, 31, '13ab7fb9-697b-46f0-9d5c-494737e8244d', 'KAB. SERAM BAGIAN TIMUR', 'kab_seram_bagian_timur', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(459, 31, 'f42dc7a6-37f3-4bae-9bea-c3bdfd97e21f', 'KAB. MALUKU BARAT DAYA', 'kab_maluku_barat_daya', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(460, 31, '095a2ce5-9ff7-4839-90f7-da2482239a2d', 'KAB. BURU SELATAN', 'kab_buru_selatan', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(461, 31, '549af896-19c4-4887-b81e-d645d6b06526', 'KOTA AMBON', 'kota_ambon', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(462, 31, 'e91d2cfa-8ed1-4a6b-bdc3-eedcf82ff0ca', 'KOTA TUAL', 'kota_tual', 11, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(463, 32, '9b12c61d-06d5-4a2f-b36d-ef4e8e4bc995', 'KAB. HALMAHERA BARAT', 'kab_halmahera_barat', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(464, 32, '55c6e64e-1cc5-4f5d-9740-e70571793b16', 'KAB. HALMAHERA TENGAH', 'kab_halmahera_tengah', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(465, 32, '05e9a1f7-e229-4c22-90b6-7d0fae3ad7c6', 'KAB. KEPULAUAN SULA', 'kab_kepulauan_sula', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(466, 32, '70bbeb3d-b0b5-4b50-a4f7-58513d954d32', 'KAB. HALMAHERA SELATAN', 'kab_halmahera_selatan', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(467, 32, 'e7fd7a3b-e228-4c56-8226-b2221cf4679c', 'KAB. HALMAHERA UTARA', 'kab_halmahera_utara', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(468, 32, '00350f8b-4257-46e8-9305-8a1024933e4c', 'KAB. HALMAHERA TIMUR', 'kab_halmahera_timur', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(469, 32, 'f3b1f93b-fdc6-40d3-b99c-97e1bc808a68', 'KAB. PULAU MOROTAI', 'kab_pulau_morotai', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(470, 32, 'd09597db-9749-4bba-8709-88bb775fa469', 'KAB. PULAU TALIABU', 'kab_pulau_taliabu', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(471, 32, '11592297-24dd-48e2-838a-3b9a6f4b3243', 'KOTA TERNATE', 'kota_ternate', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(472, 32, 'bef976cd-067c-4441-90c0-7f684fb1562b', 'KOTA TIDORE KEPULAUAN', 'kota_tidore_kepulauan', 10, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(473, 33, 'd9632c8f-bdb2-4499-94ee-7378d0f84dbc', 'KAB. FAK FAK', 'kab_fak_fak', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(474, 33, '211182f7-a3a3-4e50-ab44-ec76879818ef', 'KAB. KAIMANA', 'kab_kaimana', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(475, 33, 'd92669b7-8259-4e9c-9f8b-08639e2094d8', 'KAB. TELUK WONDAMA', 'kab_teluk_wondama', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(476, 33, '7cddbf6d-1715-4388-8c92-f80d5bb7b6a5', 'KAB. TELUK BINTUNI', 'kab_teluk_bintuni', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(477, 33, '0e4897cd-bde2-4601-a0a1-e3eedebae9da', 'KAB. MANOKWARI', 'kab_manokwari', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(478, 33, '21739104-e5ba-40ce-9174-ad127a9a3718', 'KAB. MANOKWARI SELATAN', 'kab_manokwari_selatan', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(479, 33, 'e58b85c0-4be7-496a-9a77-4c037bfc4bca', 'KAB. PEGUNUNGAN ARFAK', 'kab_pegunungan_arfak', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(480, 34, '8f5e9045-39b8-4ab8-921d-c6245381b8f4', 'KAB. RAJA AMPAT', 'kab_raja_ampat', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(481, 34, '9ea3744e-88da-45dc-b37d-c6db9ec018c2', 'KAB. SORONG', 'kab_sorong', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(482, 34, 'da2c723c-1998-4ebf-a437-1820e5f97d67', 'KAB. SORONG SELATAN', 'kab_sorong_selatan', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(483, 34, 'd0bdd8de-59b1-4f8c-b33c-e8d66f6fd832', 'KAB. MAYBRAT', 'kab_maybrat', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(484, 34, '2b4af1e7-4d55-4389-b3f6-a21d9f380e10', 'KAB. TAMBRAUW', 'kab_tambrauw', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(485, 34, '2dcd9f1e-63d4-49cd-a812-2d8a8a6a89ff', 'KOTA SORONG', 'kota_sorong', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(486, 35, 'f4d583b9-9845-4e20-98a0-6ea4360ef0aa', 'KAB. JAYAPURA', 'kab_jayapura', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(487, 35, '385e4579-c02b-4e47-bb9c-f9944ead766f', 'KAB. KEPULAUAN YAPEN', 'kab_kepulauan_yapen', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(488, 35, '4f34e74e-8ac6-44b1-baa8-75570bf0c46f', 'KAB. BIAK NUMFOR', 'kab_biak_numfor', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(489, 35, 'bffc44db-443b-4675-a524-359c86be2ab7', 'KAB. SARMI', 'kab_sarmi', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(490, 35, 'd400fa0f-853a-406e-90d4-9075bcf8279d', 'KAB. KEEROM', 'kab_keerom', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(491, 35, '378c3798-5be9-4a96-ba5b-7850d9ed1920', 'KAB. WAROPEN', 'kab_waropen', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(492, 35, '02cc2943-5a61-458b-b807-5d85419947fa', 'KAB. SUPIORI', 'kab_supiori', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(493, 35, '107e90bb-ebe3-43f6-ac44-d67d2b6b56a8', 'KAB. MAMBERAMO RAYA', 'kab_mamberamo_raya', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(494, 35, 'c229a971-ad8a-4993-a1c4-6b34e75055f5', 'KOTA JAYAPURA', 'kota_jayapura', 9, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(495, 36, '06aa5a0b-4c14-469f-ae4e-115f9961fc51', 'KAB. MERAUKE', 'kab_merauke', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(496, 36, 'b87e47a3-f106-4412-bc10-bb8b3143c8e8', 'KAB. BOVEN DIGOEL', 'kab_boven_digoel', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(497, 36, 'ce8d14d6-e440-4a10-a6c4-56002d3c88a1', 'KAB. MAPPI', 'kab_mappi', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(498, 36, '92f7d80c-2e59-4a22-b68e-6f10fc33f28a', 'KAB. ASMAT', 'kab_asmat', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(499, 37, '9fe34a6b-738a-49e8-9d57-4b6d3238fcd1', 'KAB. MIMIKA', 'kab_mimika', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(500, 37, '293d0710-c8d5-4c5b-a3c2-f5ebb440789d', 'KAB. DOGIYAI', 'kab_dogiyai', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(501, 37, '75f1670d-735b-4c63-88a5-972d2774d353', 'KAB. DEIYAI', 'kab_deiyai', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(502, 37, 'f3b8a41e-7f9f-4551-af44-ebfa87b05927', 'KAB. NABIRE', 'kab_nabire', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(503, 37, '539e6ed2-dbaa-4442-9334-76512b646eb4', 'KAB. PANIAI', 'kab_paniai', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(504, 37, '27d136ef-f1f7-4c7c-b1be-8bbc25d9b4a0', 'KAB. INTAN JAYA', 'kab_intan_jaya', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(505, 37, '0edc05cb-ddfb-42b5-84c8-a092a6ab48f0', 'KAB. PUNCAK', 'kab_puncak', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(506, 37, 'ec37f12f-9026-4201-8f4f-ee63f3c9657f', 'KAB. PUNCAK JAYA', 'kab_puncak_jaya', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(507, 38, '8c5b773a-0ad8-4617-b175-fb2beee9488a', 'KAB. NDUGA', 'kab_nduga', 1, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(508, 38, 'eb4406d0-0fe0-45e6-ae81-11d70a4beffc', 'KAB. JAYAWIJAYA', 'kab_jayawijaya', 2, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(509, 38, '671e583f-006f-4654-a275-bc392cae66a2', 'KAB. LANNY JAYA', 'kab_lanny_jaya', 3, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(510, 38, 'ff8b27c0-a00a-4b02-a64b-bb9c30eb8af7', 'KAB. TOLIKARA', 'kab_tolikara', 4, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(511, 38, '96e845e2-5339-43f8-ba5c-4e6187f690c6', 'KAB. MAMBERAMO TENGAH', 'kab_mamberamo_tengah', 5, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(512, 38, '6b277679-3d10-4132-8267-b943e3766ca8', 'KAB. YALIMO', 'kab_yalimo', 6, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(513, 38, '3eaaa50d-f3ed-40f0-bbe7-9b171fcc7c96', 'KAB. YAHUKIMO', 'kab_yahukimo', 7, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL),
(514, 38, '80302e5a-d6bd-42de-a62d-050fd3fcaf56', 'KAB. PEGUNUNGAN BINTANG', 'kab_pegunungan_bintang', 8, 't', '2025-09-02 14:55:25', '2025-09-02 14:55:25', NULL);

SELECT setval('admin_forgot_password_trs_admin_forgot_password_id_seq', (SELECT MAX(admin_forgot_password_id) FROM admin_forgot_password_trs), false);
SELECT setval('admin_level_bind_trs_admin_level_bind_id_seq', (SELECT MAX(admin_level_bind_id) FROM admin_level_bind_trs), false);
SELECT setval('admin_level_lang_lt_admin_level_lang_id_seq', (SELECT MAX(admin_level_lang_id) FROM admin_level_lang_lt), false);
SELECT setval('admin_level_ms_admin_level_id_seq', (SELECT MAX(admin_level_id) FROM admin_level_ms), false);
SELECT setval('admin_log_ms_admin_log_id_seq', (SELECT MAX(admin_log_id) FROM admin_log_ms), false);
SELECT setval('admin_ms_admin_id_seq', (SELECT MAX(admin_id) FROM admin_ms), false);
SELECT setval('admin_token_trs_admin_token_id_seq', (SELECT MAX(admin_token_id) FROM admin_token_trs), false);
SELECT setval('e_change_quality_ms_e_change_quality_id_seq', (SELECT MAX(e_change_quality_id) FROM e_change_quality_ms), false);
SELECT setval('e_quality_from_ms_e_quality_from_id_seq', (SELECT MAX(e_quality_from_id) FROM e_quality_from_ms), false);
SELECT setval('e_quality_to_ms_e_quality_to_id_seq', (SELECT MAX(e_quality_to_id) FROM e_quality_to_ms), false);
SELECT setval('email_complaint_ms_email_complaint_id_seq', (SELECT MAX(email_complaint_id) FROM email_complaint_ms), false);
SELECT setval('email_data_ms_email_data_id_seq', (SELECT MAX(email_data_id) FROM email_data_ms), false);
SELECT setval('email_ms_email_id_seq', (SELECT MAX(email_id) FROM email_ms), false);
SELECT setval('email_transaction_destination_email_transaction_destination_seq', (SELECT MAX(email_transaction_destination_id) FROM email_transaction_destination_ms), false);
SELECT setval('email_transaction_ms_email_transaction_id_seq', (SELECT MAX(email_transaction_id) FROM email_transaction_ms), false);
SELECT setval('email_transaction_recipient_m_email_transaction_recipient_i_seq', (SELECT MAX(email_transaction_recipient_id) FROM email_transaction_recipient_ms), false);
SELECT setval('email_transaction_status_ms_email_transaction_status_id_seq', (SELECT MAX(email_transaction_status_id) FROM email_transaction_status_ms), false);
SELECT setval('eudr_area_ms_eudr_area_id_seq', (SELECT MAX(eudr_area_id) FROM eudr_area_ms), false);
SELECT setval('eudr_polygon_ms_eudr_polygon_id_seq', (SELECT MAX(eudr_polygon_id) FROM eudr_polygon_ms), false);
SELECT setval('gender_lang_lt_gender_lang_id_seq', (SELECT MAX(gender_lang_id) FROM gender_lang_lt), false);
SELECT setval('gender_ms_gender_id_seq', (SELECT MAX(gender_id) FROM gender_ms), false);
SELECT setval('grade_template_ms_grade_template_id_seq', (SELECT MAX(grade_template_id) FROM grade_template_ms), false);
SELECT setval('inventory_item_composition_ms_inventory_item_composition_id_seq', (SELECT MAX(inventory_item_composition_id) FROM inventory_item_composition_ms), false);
SELECT setval('inventory_item_ms_inventory_item_id_seq', (SELECT MAX(inventory_item_id) FROM inventory_item_ms), false);
SELECT setval('inventory_ms_inventory_id_seq', (SELECT MAX(inventory_id) FROM inventory_ms), false);
SELECT setval('language_ms_language_id_seq', (SELECT MAX(language_id) FROM language_ms), false);
SELECT setval('member_forgot_password_trs_member_forgot_password_id_seq', (SELECT MAX(member_forgot_password_id) FROM member_forgot_password_trs), false);
SELECT setval('member_grade_ms_member_grade_id_seq', (SELECT MAX(member_grade_id) FROM member_grade_ms), false);
SELECT setval('member_info_ms_member_info_id_seq', (SELECT MAX(member_info_id) FROM member_info_ms), false);
SELECT setval('member_log_ms_member_log_id_seq', (SELECT MAX(member_log_id) FROM member_log_ms), false);
SELECT setval('member_ms_member_id_seq', (SELECT MAX(member_id) FROM member_ms), false);
SELECT setval('member_plot_ms_member_plot_id_seq', (SELECT MAX(member_plot_id) FROM member_plot_ms), false);
SELECT setval('member_polygon_ms_member_polygon_id_seq', (SELECT MAX(member_polygon_id) FROM member_polygon_ms), false);
SELECT setval('member_role_lang_lt_member_role_lang_id_seq', (SELECT MAX(member_role_lang_id) FROM member_role_lang_lt), false);
SELECT setval('member_role_ms_member_role_id_seq', (SELECT MAX(member_role_id) FROM member_role_ms), false);
SELECT setval('member_token_trs_member_token_id_seq', (SELECT MAX(member_token_id) FROM member_token_trs), false);
SELECT setval('member_type_lang_lt_member_type_lang_id_seq', (SELECT MAX(member_type_lang_id) FROM member_type_lang_lt), false);
SELECT setval('member_type_ms_member_type_id_seq', (SELECT MAX(member_type_id) FROM member_type_ms), false);
SELECT setval('migrations_id_seq', (SELECT MAX(id) FROM migrations), false);
SELECT setval('order_approval_ms_order_approval_id_seq', (SELECT MAX(order_approval_id) FROM order_approval_ms), false);
SELECT setval('order_buyer_ms_order_buyer_id_seq', (SELECT MAX(order_buyer_id) FROM order_buyer_ms), false);
SELECT setval('order_composition_ms_order_composition_id_seq', (SELECT MAX(order_composition_id) FROM order_composition_ms), false);
SELECT setval('order_inventory_ms_order_inventory_id_seq', (SELECT MAX(order_inventory_id) FROM order_inventory_ms), false);
SELECT setval('order_log_ms_order_log_id_seq', (SELECT MAX(order_log_id) FROM order_log_ms), false);
SELECT setval('order_mapbox_ms_order_mapbox_id_seq', (SELECT MAX(order_mapbox_id) FROM order_mapbox_ms), false);
SELECT setval('order_ms_order_id_seq', (SELECT MAX(order_id) FROM order_ms), false);
SELECT setval('order_proof_ms_order_proof_id_seq', (SELECT MAX(order_proof_id) FROM order_proof_ms), false);
SELECT setval('order_seller_ms_order_seller_id_seq', (SELECT MAX(order_seller_id) FROM order_seller_ms), false);
SELECT setval('proof_flow_ms_proof_flow_id_seq', (SELECT MAX(proof_flow_id) FROM proof_flow_ms), false);
SELECT setval('proof_ms_proof_id_seq', (SELECT MAX(proof_id) FROM proof_ms), false);
SELECT setval('province_ms_province_id_seq', (SELECT MAX(province_id) FROM province_ms), false);
SELECT setval('randement_ms_randement_id_seq', (SELECT MAX(randement_id) FROM randement_ms), false);
SELECT setval('regency_ms_regency_id_seq', (SELECT MAX(regency_id) FROM regency_ms), false);
SELECT setval('transaction_ms_transaction_id_seq', (SELECT MAX(transaction_id) FROM transaction_ms), false);