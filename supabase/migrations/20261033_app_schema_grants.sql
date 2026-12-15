-- Tables and grants required by the mobile app on a fresh Supabase project.

CREATE TABLE IF NOT EXISTS public.user_health_data (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  full_name TEXT,
  dob TEXT,
  gender TEXT,
  weight NUMERIC,
  weight_unit TEXT,
  height NUMERIC,
  height_unit TEXT,
  target_weight NUMERIC,
  target_weight_unit TEXT,
  goal_duration_months INTEGER,
  calorie_goal INTEGER,
  oxygen_level NUMERIC,
  bpm INTEGER,
  blood_pressure_top INTEGER,
  blood_pressure_bottom INTEGER,
  smokes TEXT,
  activity TEXT,
  sleep TEXT,
  dietary_preference TEXT,
  health_conditions TEXT,
  medicines TEXT,
  allergies TEXT,
  onboarding_completed BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

ALTER TABLE public.user_health_data ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS user_health_data_read_own ON public.user_health_data;
CREATE POLICY user_health_data_read_own ON public.user_health_data
  FOR SELECT TO authenticated USING (id = auth.uid());
DROP POLICY IF EXISTS user_health_data_insert_own ON public.user_health_data;
CREATE POLICY user_health_data_insert_own ON public.user_health_data
  FOR INSERT TO authenticated WITH CHECK (id = auth.uid());
DROP POLICY IF EXISTS user_health_data_update_own ON public.user_health_data;
CREATE POLICY user_health_data_update_own ON public.user_health_data
  FOR UPDATE TO authenticated USING (id = auth.uid()) WITH CHECK (id = auth.uid());
GRANT SELECT, INSERT, UPDATE ON public.user_health_data TO authenticated;
REVOKE ALL ON public.user_health_data FROM anon;
REVOKE DELETE, TRUNCATE ON public.user_health_data FROM authenticated;

CREATE TABLE IF NOT EXISTS public.proprietary_products (
  barcode TEXT PRIMARY KEY,
  product_name TEXT NOT NULL,
  serving_size TEXT,
  calories NUMERIC,
  protein_g NUMERIC,
  carbs_g NUMERIC,
  fat_g NUMERIC,
  fiber_g NUMERIC,
  sugar_g NUMERIC,
  sodium_mg NUMERIC,
  source TEXT,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
ALTER TABLE public.proprietary_products ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS proprietary_products_read ON public.proprietary_products;
CREATE POLICY proprietary_products_read ON public.proprietary_products
  FOR SELECT TO anon, authenticated USING (TRUE);
DROP POLICY IF EXISTS proprietary_products_insert ON public.proprietary_products;
CREATE POLICY proprietary_products_insert ON public.proprietary_products
  FOR INSERT TO authenticated WITH CHECK (TRUE);
GRANT SELECT ON public.proprietary_products TO anon, authenticated;
GRANT INSERT ON public.proprietary_products TO authenticated;
GRANT ALL ON public.proprietary_products TO service_role;
REVOKE UPDATE, DELETE, TRUNCATE ON public.proprietary_products FROM anon, authenticated;

-- RLS policies already restrict these rows to the signed-in owner. PostgreSQL
-- table grants are also required before those policies can be evaluated.
GRANT SELECT ON public.player_stats, public.daily_reports,
  public.point_events, public.user_badges TO authenticated;
GRANT SELECT ON public.score_categories, public.point_rules,
  public.levels, public.badges, public.communities TO anon, authenticated;
GRANT SELECT, INSERT, DELETE ON public.community_members TO authenticated;
GRANT SELECT, DELETE ON public.notifications TO authenticated;
