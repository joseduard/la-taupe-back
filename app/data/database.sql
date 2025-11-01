BEGIN;
DROP TABLE IF EXISTS
"user",
"establishment",
"rating",
"event",
"tag",
"picture",
"establisment_has_tag",
"event_has_tag";
CREATE TABLE IF NOT EXISTS "user" (
    "id" serial PRIMARY KEY,
    "email" varchar NOT NULL UNIQUE,
    "role" varchar NOT NULL,
    "token" varchar UNIQUE,
    "password" varchar NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
    "updated_at" TIMESTAMPTZ
);
CREATE TABLE IF NOT EXISTS "establishment" (
    "id" serial PRIMARY KEY,
    "name" varchar NOT NULL UNIQUE,
    "address" text NOT NULL,
    "phone" varchar NOT NULL,
    "siret" varchar NOT NULL,
    "website" varchar,
    "sitting_places" integer,
    "description" text,
    "email" varchar NOT NULL,
    "slug" varchar NOT NULL,
    "user_id" integer NOT NULL REFERENCES "user" ("id"),
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
    "updated_at" TIMESTAMPTZ
);
CREATE TABLE IF NOT EXISTS "rating" (
    "id" serial PRIMARY KEY,
    "content" varchar NOT NULL UNIQUE,
    "user_id" integer NOT NULL REFERENCES "user" ("id"),
    "establishment_id" integer NOT NULL REFERENCES "establishment" ("id"),
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
    "updated_at" TIMESTAMPTZ
);
CREATE TABLE IF NOT EXISTS "event" (
    "id" serial PRIMARY KEY,
    "name" varchar NOT NULL,
    "date" integer NOT NULL,
    "description" TEXT,
    "event_picture" varchar,
    "establishment_id" integer NOT NULL REFERENCES "establishment" ("id"),
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
    "updated_at" TIMESTAMPTZ
);
CREATE TABLE IF NOT EXISTS "tag" (
    "id" serial PRIMARY KEY,
    "name" varchar NOT NULL,
    "picture_path" varchar,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
    "updated_at" TIMESTAMPTZ
);
CREATE TABLE IF NOT EXISTS "picture" (
    "id" serial PRIMARY KEY,
    "picture_path" varchar NOT NULL,
    "alt" varchar NOT NULL,
    "establishment_id" integer NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
    "updated_at" TIMESTAMPTZ
);
CREATE TABLE IF NOT EXISTS "establishment_has_tag" (
    "establishment_id" integer NOT NULL REFERENCES "establishment" ("id"),
    "tag_id" integer NOT NULL REFERENCES "tag" ("id")
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
    "updated_at" TIMESTAMPTZ
);
CREATE TABLE IF NOT EXISTS "event_has_tag" (
    "event_id" integer REFERENCES "event" ("id"),
    "tag_id" integer NOT NULL REFERENCES "tag" ("id")
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
    "updated_at" TIMESTAMPTZ
);
COMMIT;