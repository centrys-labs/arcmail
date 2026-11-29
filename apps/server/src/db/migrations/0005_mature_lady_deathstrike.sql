ALTER TABLE "mumail_google_connection" RENAME TO "mumail_connection";--> statement-breakpoint
ALTER TABLE "mumail_connection" DROP CONSTRAINT "mumail_google_connection_user_id_mumail_user_id_fk";
--> statement-breakpoint
ALTER TABLE "mumail_connection" ADD COLUMN "provider_id" text NOT NULL;--> statement-breakpoint
ALTER TABLE "mumail_session" ADD COLUMN "connectionId" text;--> statement-breakpoint
ALTER TABLE "mumail_connection" ADD CONSTRAINT "mumail_connection_user_id_mumail_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."mumail_user"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "mumail_connection" ADD CONSTRAINT "mumail_connection_email_unique" UNIQUE("email");