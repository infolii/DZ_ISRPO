CREATE TABLE IF NOT EXISTS "users" (
	"id" INTEGER,
	"full_name" VARCHAR(150) NOT NULL,
	"login" VARCHAR(50) NOT NULL UNIQUE,
	"password_hash" VARCHAR(255) NOT NULL,
	"role" VARCHAR(50) NOT NULL,
	"department" VARCHAR(100),
	"email" VARCHAR(100) NOT NULL UNIQUE,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "categories" (
	"id" INTEGER,
	"name" VARCHAR(50) NOT NULL UNIQUE,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "priorities" (
	"id" INTEGER,
	"name" VARCHAR(50) NOT NULL UNIQUE,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "severities" (
	"id" INTEGER,
	"name" VARCHAR(50) NOT NULL UNIQUE,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "statuses" (
	"id" INTEGER,
	"name" VARCHAR(50) NOT NULL UNIQUE,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "tickets" (
	"id" INTEGER,
	"created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"closed_at" TIMESTAMP,
	"subject" VARCHAR(200) NOT NULL,
	"description" TEXT NOT NULL,
	"assignee_id" INTEGER,
	"requester_id" INTEGER NOT NULL,
	"category_id" INTEGER NOT NULL,
	"priority_id" INTEGER NOT NULL,
	"severity_id" INTEGER NOT NULL,
	"status_id" INTEGER NOT NULL,
	"rejection_reason" TEXT,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "comments" (
	"id" INTEGER,
	"content" VARCHAR(255) NOT NULL,
	"created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"ticket_id" INTEGER NOT NULL,
	"author_id" INTEGER NOT NULL,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "equipment" (
	"id" INTEGER,
	"name" VARCHAR(150) NOT NULL,
	"quantity" INTEGER NOT NULL DEFAULT 0,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "equipment_statuses" (
	"id" INTEGER,
	"name" VARCHAR(50) NOT NULL UNIQUE,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "equipment_requests" (
	"id" INTEGER,
	"description" VARCHAR(255) NOT NULL,
	"quantity" INTEGER NOT NULL,
	"equipment_id" INTEGER NOT NULL,
	"status_id" INTEGER NOT NULL,
	"worker_id" INTEGER NOT NULL,
	"admin_id" INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "equipment_write_offs" (
	"id" INTEGER,
	"quantity" INTEGER NOT NULL,
	"worker_id" INTEGER NOT NULL,
	"equipment_id" INTEGER NOT NULL,
	"ticket_id" INTEGER NOT NULL,
	PRIMARY KEY("id")
);

ALTER TABLE "tickets"
ADD FOREIGN KEY("assignee_id") REFERENCES "users"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "tickets"
ADD FOREIGN KEY("requester_id") REFERENCES "users"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "tickets"
ADD FOREIGN KEY("category_id") REFERENCES "categories"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "tickets"
ADD FOREIGN KEY("priority_id") REFERENCES "priorities"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "tickets"
ADD FOREIGN KEY("severity_id") REFERENCES "severities"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "tickets"
ADD FOREIGN KEY("status_id") REFERENCES "statuses"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "comments"
ADD FOREIGN KEY("ticket_id") REFERENCES "tickets"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "comments"
ADD FOREIGN KEY("author_id") REFERENCES "users"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "equipment_requests"
ADD FOREIGN KEY("equipment_id") REFERENCES "equipment"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "equipment_requests"
ADD FOREIGN KEY("status_id") REFERENCES "equipment_statuses"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "equipment_requests"
ADD FOREIGN KEY("worker_id") REFERENCES "users"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "equipment_requests"
ADD FOREIGN KEY("admin_id") REFERENCES "users"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "equipment_write_offs"
ADD FOREIGN KEY("worker_id") REFERENCES "users"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "equipment_write_offs"
ADD FOREIGN KEY("equipment_id") REFERENCES "equipment"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "equipment_write_offs"
ADD FOREIGN KEY("ticket_id") REFERENCES "tickets"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;