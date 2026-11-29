CREATE TABLE "mumail_user_hotkeys" (
	"user_id" text PRIMARY KEY NOT NULL,
	"shortcuts" jsonb NOT NULL,
	"created_at" timestamp NOT NULL,
	"updated_at" timestamp NOT NULL
);
--> statement-breakpoint
ALTER TABLE "mumail_user_hotkeys" ADD CONSTRAINT "mumail_user_hotkeys_user_id_mumail_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."mumail_user"("id") ON DELETE no action ON UPDATE no action;