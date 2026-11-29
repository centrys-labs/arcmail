CREATE TABLE "mumail_email_template" (
	"id" text PRIMARY KEY NOT NULL,
	"user_id" text NOT NULL,
	"name" text NOT NULL,
	"subject" text,
	"body" text,
	"to" jsonb,
	"cc" jsonb,
	"bcc" jsonb,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
ALTER TABLE "mumail_email_template" ADD CONSTRAINT "mumail_email_template_user_id_mumail_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."mumail_user"("id") ON DELETE cascade ON UPDATE no action;