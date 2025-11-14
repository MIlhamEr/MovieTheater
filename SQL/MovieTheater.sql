CREATE TABLE "movie" (
  "movie_id" varchar PRIMARY KEY,
  "title" varchar(50),
  "genre" varchar(50),
  "duration" float(3),
  "rating" float(5),
  "director" varchar(30)
);

CREATE TABLE "studio" (
  "studio_id" varchar PRIMARY KEY,
  "studio_name" varchar,
  "capacity" int
);

CREATE TABLE "schedule" (
  "schedule_id" varchar PRIMARY KEY,
  "movie_id" varchar,
  "studio_id" varchar,
  "time" time
);

CREATE TABLE "seat" (
  "seat_id" varchar PRIMARY KEY,
  "studio_id" varchar,
  "seat" char(2)
);

CREATE TABLE "ticket" (
  "tiket_id" varchar PRIMARY KEY,
  "movie_id" varchar,
  "cust_id" varchar,
  "studio_id" varchar,
  "quantity" int,
  "price" decimal(10,2),
  "purchase_time" timestamp
);

CREATE TABLE "customer" (
  "cust_id" varchar PRIMARY KEY,
  "name" varchar(30),
  "email" varchar(50)
);

CREATE TABLE "staff" (
  "staff_id" varchar PRIMARY KEY,
  "name" varchar(30)
);

CREATE TABLE "transaction" (
  "transaction_id" varchar PRIMARY KEY,
  "staff_id" varchar,
  "tiket_id" varchar,
  "transaction_date" date
);

ALTER TABLE "studio" ADD FOREIGN KEY ("studio_id") REFERENCES "schedule" ("studio_id");

ALTER TABLE "studio" ADD FOREIGN KEY ("studio_id") REFERENCES "seat" ("studio_id");

ALTER TABLE "studio" ADD FOREIGN KEY ("studio_id") REFERENCES "ticket" ("studio_id");

ALTER TABLE "customer" ADD FOREIGN KEY ("cust_id") REFERENCES "ticket" ("cust_id");

ALTER TABLE "staff" ADD FOREIGN KEY ("staff_id") REFERENCES "transaction" ("staff_id");

ALTER TABLE "ticket" ADD FOREIGN KEY ("tiket_id") REFERENCES "transaction" ("tiket_id");

ALTER TABLE "ticket" ADD FOREIGN KEY ("movie_id") REFERENCES "movie" ("movie_id");

ALTER TABLE "schedule" ADD FOREIGN KEY ("movie_id") REFERENCES "movie" ("movie_id");
