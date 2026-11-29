CREATE TABLE "mumail_account" (
	"id" text PRIMARY KEY NOT NULL,
	"account_id" text NOT NULL,
	"provider_id" text NOT NULL,
	"user_id" text NOT NULL,
	"access_token" text,
	"refresh_token" text,
	"id_token" text,
	"access_token_expires_at" timestamp,
	"refresh_token_expires_at" timestamp,
	"scope" text,
	"password" text,
	"created_at" timestamp NOT NULL,
	"updated_at" timestamp NOT NULL
);
--> statement-breakpoint
CREATE TABLE "mumail_google_connection" (
	"id" text PRIMARY KEY NOT NULL,
	"user_id" text NOT NULL,
	"email" text NOT NULL,
	"access_token" text NOT NULL,
	"refresh_token" text,
	"scope" text NOT NULL,
	"expires_at" timestamp NOT NULL,
	"created_at" timestamp NOT NULL,
	"updated_at" timestamp NOT NULL
);
--> statement-breakpoint
DROP TABLE "mumail_google_account" CASCADE;--> statement-breakpoint
DROP TABLE "mumail_user_password" CASCADE;--> statement-breakpoint
ALTER TABLE "mumail_account" ADD CONSTRAINT "mumail_account_user_id_mumail_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."mumail_user"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "mumail_google_connection" ADD CONSTRAINT "mumail_google_connection_user_id_mumail_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."mumail_user"("id") ON DELETE no action ON UPDATE no action;