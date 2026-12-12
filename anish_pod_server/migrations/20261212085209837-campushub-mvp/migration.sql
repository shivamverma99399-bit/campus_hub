BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "campus_event" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "organizingCollege" text NOT NULL,
    "city" text NOT NULL,
    "categorySlug" text NOT NULL,
    "eventDate" timestamp without time zone NOT NULL,
    "registrationDeadline" timestamp without time zone NOT NULL,
    "mode" text NOT NULL,
    "venue" text NOT NULL,
    "shortTagline" text NOT NULL,
    "description" text NOT NULL,
    "eligibility" text NOT NULL,
    "prizeInfo" text NOT NULL,
    "schedule" json NOT NULL,
    "registrationUrl" text NOT NULL,
    "bannerSeed" bigint NOT NULL,
    "isFeatured" boolean NOT NULL DEFAULT false,
    "isTrending" boolean NOT NULL DEFAULT false,
    "isSampleData" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "campus_event_category_idx" ON "campus_event" USING btree ("categorySlug");
CREATE INDEX "campus_event_date_idx" ON "campus_event" USING btree ("eventDate");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "event_bookmark" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "eventId" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "event_bookmark_user_event_idx" ON "event_bookmark" USING btree ("authUserId", "eventId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "event_category" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "sortOrder" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "event_category_slug_idx" ON "event_category" USING btree ("slug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "student_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "fullName" text NOT NULL,
    "collegeName" text NOT NULL,
    "degreeAndYear" text NOT NULL,
    "city" text NOT NULL,
    "email" text NOT NULL,
    "interests" json NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "student_profile_user_idx" ON "student_profile" USING btree ("authUserId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "event_bookmark"
    ADD CONSTRAINT "event_bookmark_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "event_bookmark"
    ADD CONSTRAINT "event_bookmark_fk_1"
    FOREIGN KEY("eventId")
    REFERENCES "campus_event"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "student_profile"
    ADD CONSTRAINT "student_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR anish_pod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('anish_pod', '20261212085209837-campushub-mvp', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261212085209837-campushub-mvp', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
