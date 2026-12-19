BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "bookmarks" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "storyId" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "bookmarks_unique_idx" ON "bookmarks" USING btree ("userId", "storyId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "contributions" (
    "id" bigserial PRIMARY KEY,
    "storyId" bigint NOT NULL,
    "contributorId" bigint NOT NULL,
    "note" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "contributions_story_idx" ON "contributions" USING btree ("storyId");
CREATE INDEX "contributions_user_idx" ON "contributions" USING btree ("contributorId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "places" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "category" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "city" text NOT NULL,
    "state" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "places_coords_idx" ON "places" USING btree ("latitude", "longitude");
CREATE INDEX "places_category_idx" ON "places" USING btree ("category");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "stories" (
    "id" bigserial PRIMARY KEY,
    "placeId" bigint NOT NULL,
    "authorId" bigint NOT NULL,
    "title" text NOT NULL,
    "content" text NOT NULL,
    "originalLanguage" text NOT NULL DEFAULT 'en'::text,
    "status" text NOT NULL DEFAULT 'pendingReview'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "stories_place_idx" ON "stories" USING btree ("placeId");
CREATE INDEX "stories_author_idx" ON "stories" USING btree ("authorId");
CREATE INDEX "stories_status_idx" ON "stories" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "story_media" (
    "id" bigserial PRIMARY KEY,
    "storyId" bigint NOT NULL,
    "mediaType" text NOT NULL,
    "storagePath" text NOT NULL,
    "caption" text,
    "durationSeconds" bigint,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "story_media_story_idx" ON "story_media" USING btree ("storyId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "story_sources" (
    "id" bigserial PRIMARY KEY,
    "storyId" bigint NOT NULL,
    "title" text NOT NULL,
    "url" text,
    "citation" text,
    "permissionNote" text,
    "verifiedById" bigint,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "story_sources_story_idx" ON "story_sources" USING btree ("storyId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "story_translations" (
    "id" bigserial PRIMARY KEY,
    "storyId" bigint NOT NULL,
    "language" text NOT NULL,
    "translatedTitle" text NOT NULL,
    "translatedContent" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "story_translations_unique_idx" ON "story_translations" USING btree ("storyId", "language");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_profiles" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "displayName" text NOT NULL,
    "preferredLanguage" text NOT NULL DEFAULT 'en'::text,
    "bio" text,
    "isModerator" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_profiles_auth_user_idx" ON "user_profiles" USING btree ("authUserId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "bookmarks"
    ADD CONSTRAINT "bookmarks_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profiles"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "bookmarks"
    ADD CONSTRAINT "bookmarks_fk_1"
    FOREIGN KEY("storyId")
    REFERENCES "stories"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "contributions"
    ADD CONSTRAINT "contributions_fk_0"
    FOREIGN KEY("storyId")
    REFERENCES "stories"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "contributions"
    ADD CONSTRAINT "contributions_fk_1"
    FOREIGN KEY("contributorId")
    REFERENCES "user_profiles"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "stories"
    ADD CONSTRAINT "stories_fk_0"
    FOREIGN KEY("placeId")
    REFERENCES "places"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "stories"
    ADD CONSTRAINT "stories_fk_1"
    FOREIGN KEY("authorId")
    REFERENCES "user_profiles"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "story_media"
    ADD CONSTRAINT "story_media_fk_0"
    FOREIGN KEY("storyId")
    REFERENCES "stories"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "story_sources"
    ADD CONSTRAINT "story_sources_fk_0"
    FOREIGN KEY("storyId")
    REFERENCES "stories"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "story_sources"
    ADD CONSTRAINT "story_sources_fk_1"
    FOREIGN KEY("verifiedById")
    REFERENCES "user_profiles"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "story_translations"
    ADD CONSTRAINT "story_translations_fk_0"
    FOREIGN KEY("storyId")
    REFERENCES "stories"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR traverl_diaries
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('traverl_diaries', '20261219164536910', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219164536910', "timestamp" = now();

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
