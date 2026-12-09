-- Plano de hospedagem vitalício (pagamento único) e comissão por venda.
BEGIN;
CREATE TABLE IF NOT EXISTS public.publisher_hosting_plans (
 user_id TEXT PRIMARY KEY REFERENCES public.app_users(id) ON DELETE CASCADE,
 hosting_fee_cents BIGINT NOT NULL DEFAULT 0 CHECK (hosting_fee_cents IN (0,100000)),
 hosting_fee_paid_at TIMESTAMPTZ,
 commission_percent INTEGER NOT NULL DEFAULT 30 CHECK (commission_percent IN (15,30)),
 payment_reference TEXT,
 updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
 CHECK ((hosting_fee_paid_at IS NULL AND commission_percent=30) OR (hosting_fee_paid_at IS NOT NULL AND commission_percent=15))
);
INSERT INTO public.publisher_hosting_plans(user_id)
 SELECT id FROM public.app_users ON CONFLICT(user_id) DO NOTHING;
COMMIT;
