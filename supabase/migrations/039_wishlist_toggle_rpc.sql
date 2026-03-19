-- RPC atomique pour toggle wishlist (évite les race conditions).
-- Usage: SELECT * FROM toggle_wishlist('user_id', 'product_id');
-- Retourne: true si ajouté, false si retiré.
CREATE OR REPLACE FUNCTION public.toggle_wishlist(
  p_user_id UUID,
  p_product_id UUID
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_exists BOOLEAN;
BEGIN
  -- Vérifier que l'utilisateur est bien le demandeur
  IF auth.uid() IS DISTINCT FROM p_user_id THEN
    RAISE EXCEPTION 'Unauthorized: user_id does not match session';
  END IF;

  SELECT EXISTS (
    SELECT 1 FROM wishlist
    WHERE user_id = p_user_id AND product_id = p_product_id
  ) INTO v_exists;

  IF v_exists THEN
    DELETE FROM wishlist WHERE user_id = p_user_id AND product_id = p_product_id;
    RETURN false; -- retiré
  ELSE
    INSERT INTO wishlist (user_id, product_id)
    VALUES (p_user_id, p_product_id)
    ON CONFLICT (user_id, product_id) DO NOTHING; -- idempotent si race
    RETURN true;  -- ajouté
  END IF;
END;
$$;

-- RLS : la fonction utilise SECURITY DEFINER mais vérifie auth.uid().
-- Pas de policy supplémentaire nécessaire car la fonction fait la vérification.
