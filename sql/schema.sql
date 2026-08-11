--
-- PostgreSQL database dump
--


-- Dumped from database version 14.19 (Homebrew)
-- Dumped by pg_dump version 14.19 (Homebrew)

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

SET default_table_access_method = "heap";

--
-- Name: application_documents; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."application_documents" (
    "id" integer NOT NULL,
    "application_id" integer,
    "document_type" character varying(50),
    "file_path" "text",
    "is_required" boolean DEFAULT true,
    "upload_date" "date" DEFAULT CURRENT_DATE
);


--
-- Name: application_documents_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE "public"."application_documents_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: application_documents_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE "public"."application_documents_id_seq" OWNED BY "public"."application_documents"."id";


--
-- Name: applications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."applications" (
    "id" integer NOT NULL,
    "student_id" integer NOT NULL,
    "scholarship_id" integer NOT NULL,
    "status" character varying(20) DEFAULT 'pending'::character varying,
    "application_message" "text",
    "date_applied" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "date_reviewed" timestamp without time zone
);


--
-- Name: applications_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE "public"."applications_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: applications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE "public"."applications_id_seq" OWNED BY "public"."applications"."id";


--
-- Name: awards; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."awards" (
    "id" integer NOT NULL,
    "application_id" integer,
    "amount" numeric(10,2),
    "award_date" timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    "payment_status" character varying(20) DEFAULT 'pending'::character varying,
    "notes" "text",
    "payment_method" character varying(100),
    "payment_reference" character varying(200),
    "disbursement_date" "date"
);


--
-- Name: awards_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE "public"."awards_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: awards_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE "public"."awards_id_seq" OWNED BY "public"."awards"."id";


--
-- Name: donor_users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."donor_users" (
    "id" integer NOT NULL,
    "username" character varying(50) NOT NULL,
    "password_hash" character varying(64) NOT NULL,
    "created_at" timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: donor_users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE "public"."donor_users_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: donor_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE "public"."donor_users_id_seq" OWNED BY "public"."donor_users"."id";


--
-- Name: donors; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."donors" (
    "id" integer NOT NULL,
    "donor_user_id" integer NOT NULL,
    "donor_code" character varying(20),
    "name" character varying(100),
    "donor_type" character varying(20) DEFAULT 'Individual'::character varying,
    "contact_email" character varying(100),
    "contact_phone" character varying(20),
    "address" "text",
    "profile_completed" boolean DEFAULT false,
    "created_at" timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: donors_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE "public"."donors_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: donors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE "public"."donors_id_seq" OWNED BY "public"."donors"."id";


--
-- Name: eligibility_criteria; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."eligibility_criteria" (
    "id" integer NOT NULL,
    "scholarship_id" integer,
    "criterion_text" "text",
    "min_gpa" numeric(3,2),
    "required_major" character varying(100),
    "need_based" boolean DEFAULT false
);


--
-- Name: eligibility_criteria_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE "public"."eligibility_criteria_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: eligibility_criteria_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE "public"."eligibility_criteria_id_seq" OWNED BY "public"."eligibility_criteria"."id";


--
-- Name: scholarships; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."scholarships" (
    "id" integer NOT NULL,
    "donor_id" integer NOT NULL,
    "title" character varying(200) NOT NULL,
    "description" "text",
    "amount" numeric(10,2) NOT NULL,
    "requirements" "text",
    "deadline" "date",
    "is_active" boolean DEFAULT true,
    "created_at" timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: scholarships_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE "public"."scholarships_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: scholarships_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE "public"."scholarships_id_seq" OWNED BY "public"."scholarships"."id";


--
-- Name: student_users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."student_users" (
    "id" integer NOT NULL,
    "username" character varying(50) NOT NULL,
    "password_hash" character varying(64) NOT NULL,
    "created_at" timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: student_users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE "public"."student_users_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: student_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE "public"."student_users_id_seq" OWNED BY "public"."student_users"."id";


--
-- Name: students; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."students" (
    "id" integer NOT NULL,
    "student_user_id" integer NOT NULL,
    "student_code" character varying(20),
    "first_name" character varying(50),
    "last_name" character varying(50),
    "email" character varying(100),
    "phone" character varying(20),
    "date_of_birth" "date",
    "address" "text",
    "major" character varying(100),
    "gpa" numeric(3,2),
    "profile_completed" boolean DEFAULT false,
    "created_at" timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: students_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE "public"."students_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: students_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE "public"."students_id_seq" OWNED BY "public"."students"."id";


--
-- Name: system_users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE "public"."system_users" (
    "id" integer NOT NULL,
    "username" character varying(50) NOT NULL,
    "password_hash" character varying(64) NOT NULL,
    "role" character varying(20) DEFAULT 'admin'::character varying,
    "created_at" timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: system_users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE "public"."system_users_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: system_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE "public"."system_users_id_seq" OWNED BY "public"."system_users"."id";


--
-- Name: application_documents id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."application_documents" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."application_documents_id_seq"'::"regclass");


--
-- Name: applications id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."applications" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."applications_id_seq"'::"regclass");


--
-- Name: awards id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."awards" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."awards_id_seq"'::"regclass");


--
-- Name: donor_users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."donor_users" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."donor_users_id_seq"'::"regclass");


--
-- Name: donors id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."donors" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."donors_id_seq"'::"regclass");


--
-- Name: eligibility_criteria id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."eligibility_criteria" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."eligibility_criteria_id_seq"'::"regclass");


--
-- Name: scholarships id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."scholarships" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."scholarships_id_seq"'::"regclass");


--
-- Name: student_users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."student_users" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."student_users_id_seq"'::"regclass");


--
-- Name: students id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."students" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."students_id_seq"'::"regclass");


--
-- Name: system_users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."system_users" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."system_users_id_seq"'::"regclass");


--
-- Name: application_documents application_documents_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."application_documents"
    ADD CONSTRAINT "application_documents_pkey" PRIMARY KEY ("id");


--
-- Name: applications applications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."applications"
    ADD CONSTRAINT "applications_pkey" PRIMARY KEY ("id");


--
-- Name: applications applications_student_id_scholarship_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."applications"
    ADD CONSTRAINT "applications_student_id_scholarship_id_key" UNIQUE ("student_id", "scholarship_id");


--
-- Name: awards awards_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."awards"
    ADD CONSTRAINT "awards_pkey" PRIMARY KEY ("id");


--
-- Name: donor_users donor_users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."donor_users"
    ADD CONSTRAINT "donor_users_pkey" PRIMARY KEY ("id");


--
-- Name: donor_users donor_users_username_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."donor_users"
    ADD CONSTRAINT "donor_users_username_key" UNIQUE ("username");


--
-- Name: donors donors_donor_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."donors"
    ADD CONSTRAINT "donors_donor_code_key" UNIQUE ("donor_code");


--
-- Name: donors donors_donor_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."donors"
    ADD CONSTRAINT "donors_donor_user_id_key" UNIQUE ("donor_user_id");


--
-- Name: donors donors_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."donors"
    ADD CONSTRAINT "donors_pkey" PRIMARY KEY ("id");


--
-- Name: eligibility_criteria eligibility_criteria_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."eligibility_criteria"
    ADD CONSTRAINT "eligibility_criteria_pkey" PRIMARY KEY ("id");


--
-- Name: scholarships scholarships_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."scholarships"
    ADD CONSTRAINT "scholarships_pkey" PRIMARY KEY ("id");


--
-- Name: student_users student_users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."student_users"
    ADD CONSTRAINT "student_users_pkey" PRIMARY KEY ("id");


--
-- Name: student_users student_users_username_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."student_users"
    ADD CONSTRAINT "student_users_username_key" UNIQUE ("username");


--
-- Name: students students_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."students"
    ADD CONSTRAINT "students_pkey" PRIMARY KEY ("id");


--
-- Name: students students_student_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."students"
    ADD CONSTRAINT "students_student_code_key" UNIQUE ("student_code");


--
-- Name: students students_student_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."students"
    ADD CONSTRAINT "students_student_user_id_key" UNIQUE ("student_user_id");


--
-- Name: system_users system_users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."system_users"
    ADD CONSTRAINT "system_users_pkey" PRIMARY KEY ("id");


--
-- Name: system_users system_users_username_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."system_users"
    ADD CONSTRAINT "system_users_username_key" UNIQUE ("username");


--
-- Name: idx_applications_scholarship; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_applications_scholarship" ON "public"."applications" USING "btree" ("scholarship_id");


--
-- Name: idx_applications_student; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_applications_student" ON "public"."applications" USING "btree" ("student_id");


--
-- Name: idx_donor_users_username; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_donor_users_username" ON "public"."donor_users" USING "btree" ("username");


--
-- Name: idx_donors_code; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_donors_code" ON "public"."donors" USING "btree" ("donor_code");


--
-- Name: idx_donors_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_donors_user_id" ON "public"."donors" USING "btree" ("donor_user_id");


--
-- Name: idx_scholarships_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_scholarships_active" ON "public"."scholarships" USING "btree" ("is_active");


--
-- Name: idx_scholarships_donor; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_scholarships_donor" ON "public"."scholarships" USING "btree" ("donor_id");


--
-- Name: idx_student_users_username; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_student_users_username" ON "public"."student_users" USING "btree" ("username");


--
-- Name: idx_students_code; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_students_code" ON "public"."students" USING "btree" ("student_code");


--
-- Name: idx_students_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_students_user_id" ON "public"."students" USING "btree" ("student_user_id");


--
-- Name: idx_system_users_username; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_system_users_username" ON "public"."system_users" USING "btree" ("username");


--
-- Name: applications applications_scholarship_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."applications"
    ADD CONSTRAINT "applications_scholarship_id_fkey" FOREIGN KEY ("scholarship_id") REFERENCES "public"."scholarships"("id") ON DELETE CASCADE;


--
-- Name: applications applications_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."applications"
    ADD CONSTRAINT "applications_student_id_fkey" FOREIGN KEY ("student_id") REFERENCES "public"."students"("id") ON DELETE CASCADE;


--
-- Name: donors donors_donor_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."donors"
    ADD CONSTRAINT "donors_donor_user_id_fkey" FOREIGN KEY ("donor_user_id") REFERENCES "public"."donor_users"("id") ON DELETE CASCADE;


--
-- Name: scholarships scholarships_donor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."scholarships"
    ADD CONSTRAINT "scholarships_donor_id_fkey" FOREIGN KEY ("donor_id") REFERENCES "public"."donors"("id") ON DELETE CASCADE;


--
-- Name: students students_student_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY "public"."students"
    ADD CONSTRAINT "students_student_user_id_fkey" FOREIGN KEY ("student_user_id") REFERENCES "public"."student_users"("id") ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--
