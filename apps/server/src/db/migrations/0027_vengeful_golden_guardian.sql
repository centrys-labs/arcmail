ALTER TABLE "mumail_user" ADD COLUMN "phone_number" text;--> statement-breakpoint
ALTER TABLE "mumail_user" ADD COLUMN "phone_number_verified" boolean;--> statement-breakpoint
ALTER TABLE "mumail_user" ADD CONSTRAINT "mumail_user_phone_number_unique" UNIQUE("phone_number");