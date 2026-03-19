-- Permettre la suppression d'un produit en supprimant les order_items associés (CASCADE).
-- Sans cela, la suppression échoue si le produit est référencé dans des commandes.
ALTER TABLE public.order_items
  DROP CONSTRAINT IF EXISTS order_items_product_id_fkey;

ALTER TABLE public.order_items
  ADD CONSTRAINT order_items_product_id_fkey
  FOREIGN KEY (product_id)
  REFERENCES public.products(id)
  ON DELETE CASCADE;
