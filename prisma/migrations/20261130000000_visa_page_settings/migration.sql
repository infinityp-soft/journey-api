-- Admin-editable heading and description (EN/TH) above the visa guides on the public Visa page.
-- Empty values fall back to the website's default text.
CREATE TABLE "visa_page_settings" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "guides_title_en" TEXT,
    "guides_title_th" TEXT,
    "guides_description_en" TEXT,
    "guides_description_th" TEXT,
    "is_singleton" BOOLEAN NOT NULL DEFAULT true,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "visa_page_settings_pkey" PRIMARY KEY ("id")
);
CREATE UNIQUE INDEX "visa_page_settings_is_singleton_key" ON "visa_page_settings"("is_singleton");
INSERT INTO "visa_page_settings" ("is_singleton", "updated_at") VALUES (true, CURRENT_TIMESTAMP) ON CONFLICT DO NOTHING;
