-- ProfileEntity reads weight, height and oxygen_level as strings. Keep the
-- stored measurements compatible with its text input fields.
ALTER TABLE public.user_health_data
  ALTER COLUMN weight TYPE TEXT USING weight::TEXT,
  ALTER COLUMN height TYPE TEXT USING height::TEXT,
  ALTER COLUMN oxygen_level TYPE TEXT USING oxygen_level::TEXT;

NOTIFY pgrst, 'reload schema';
