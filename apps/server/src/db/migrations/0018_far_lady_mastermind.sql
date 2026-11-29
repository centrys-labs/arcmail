ALTER TABLE "mumail_connection" DROP CONSTRAINT "mumail_connection_email_unique";--> statement-breakpoint
ALTER TABLE "mumail_early_access" ADD COLUMN "is_early_access" boolean DEFAULT false NOT NULL;