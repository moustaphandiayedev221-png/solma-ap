-- =====================================================
-- 040 – RPC atomique pour création de commande
-- =====================================================
-- Évite les commandes orphelines (sans lignes) en cas
-- d'échec partiel lors de l'insertion des order_items.

CREATE OR REPLACE FUNCTION public.create_order_atomic(
  p_user_id UUID,
  p_total DECIMAL,
  p_shipping_address JSONB DEFAULT NULL,
  p_promo_code TEXT DEFAULT NULL,
  p_discount_amount DECIMAL DEFAULT 0,
  p_items JSONB DEFAULT '[]'
)
RETURNS UUID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_order_id UUID;
  v_item JSONB;
BEGIN
  -- Insert order
  INSERT INTO public.orders (
    user_id,
    status,
    total,
    shipping_address,
    promo_code,
    discount_amount
  )
  VALUES (
    p_user_id,
    'paid',
    p_total,
    p_shipping_address,
    NULLIF(TRIM(p_promo_code), ''),
    COALESCE(p_discount_amount, 0)
  )
  RETURNING id INTO v_order_id;

  -- Insert order items (atomically in same transaction)
  FOR v_item IN SELECT * FROM jsonb_array_elements(p_items)
  LOOP
    INSERT INTO public.order_items (
      order_id,
      product_id,
      name,
      price,
      quantity,
      size,
      color
    )
    VALUES (
      v_order_id,
      (v_item->>'product_id')::UUID,
      v_item->>'name',
      (v_item->>'price')::DECIMAL,
      (v_item->>'quantity')::INTEGER,
      NULLIF(TRIM(v_item->>'size'), ''),
      NULLIF(TRIM(v_item->>'color'), '')
    );
  END LOOP;

  RETURN v_order_id;
END;
$$;

-- Grant execute to authenticated users
GRANT EXECUTE ON FUNCTION public.create_order_atomic(UUID, DECIMAL, JSONB, TEXT, DECIMAL, JSONB)
  TO authenticated;
GRANT EXECUTE ON FUNCTION public.create_order_atomic(UUID, DECIMAL, JSONB, TEXT, DECIMAL, JSONB)
  TO service_role;
