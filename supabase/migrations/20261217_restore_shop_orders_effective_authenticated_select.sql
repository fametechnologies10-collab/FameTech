-- The 2026-10-12 storefront lockdown revoked ALL from authenticated on this view, but the
-- shop owner dashboard (/dashboard/shop, /dashboard/shop/orders) reads it directly with the
-- user's session. The view is security_invoker=true, so shop_orders / orders RLS still
-- restricts each caller to their own shop's rows. anon stays revoked; no write grants.
GRANT SELECT ON public.shop_orders_effective TO authenticated;
