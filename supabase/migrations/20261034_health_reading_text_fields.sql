-- The mobile profile model stores these optional readings as strings, and
-- sends an empty string when the user leaves them blank.
ALTER TABLE public.user_health_data
  ALTER COLUMN blood_pressure_top TYPE TEXT USING blood_pressure_top::TEXT,
  ALTER COLUMN blood_pressure_bottom TYPE TEXT USING blood_pressure_bottom::TEXT,
  ALTER COLUMN bpm TYPE TEXT USING bpm::TEXT;

NOTIFY pgrst, 'reload schema';
