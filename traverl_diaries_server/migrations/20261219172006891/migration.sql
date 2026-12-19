BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "moderation_logs" (
    "id" bigserial PRIMARY KEY,
    "storyId" bigint NOT NULL,
    "adminUserId" bigint NOT NULL,
    "previousStatus" text NOT NULL,
    "newStatus" text NOT NULL,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "moderation_logs_story_idx" ON "moderation_logs" USING btree ("storyId");
CREATE INDEX "moderation_logs_created_idx" ON "moderation_logs" USING btree ("createdAt");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "moderation_logs"
    ADD CONSTRAINT "moderation_logs_fk_0"
    FOREIGN KEY("storyId")
    REFERENCES "stories"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "moderation_logs"
    ADD CONSTRAINT "moderation_logs_fk_1"
    FOREIGN KEY("adminUserId")
    REFERENCES "user_profiles"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR traverl_diaries
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('traverl_diaries', '20261219172006891', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219172006891', "timestamp" = now();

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
