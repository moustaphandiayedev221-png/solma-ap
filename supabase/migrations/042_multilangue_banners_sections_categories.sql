-- =============================================================================
-- Support multi-langue (FR/EN) pour les contenus admin
-- Colonnes _fr et _en ; fallback sur les colonnes existantes
-- =============================================================================

-- ---- BANNIÈRES ----
ALTER TABLE public.banners
  ADD COLUMN IF NOT EXISTS title_fr TEXT,
  ADD COLUMN IF NOT EXISTS title_en TEXT,
  ADD COLUMN IF NOT EXISTS subtitle_fr TEXT,
  ADD COLUMN IF NOT EXISTS subtitle_en TEXT,
  ADD COLUMN IF NOT EXISTS accent_text_fr TEXT,
  ADD COLUMN IF NOT EXISTS accent_text_en TEXT,
  ADD COLUMN IF NOT EXISTS cta_text_fr TEXT,
  ADD COLUMN IF NOT EXISTS cta_text_en TEXT;

-- Remplir _fr depuis les colonnes existantes
UPDATE public.banners SET
  title_fr = COALESCE(title_fr, title),
  subtitle_fr = COALESCE(subtitle_fr, subtitle),
  accent_text_fr = COALESCE(accent_text_fr, accent_text),
  cta_text_fr = COALESCE(cta_text_fr, COALESCE(cta_text, 'Acheter'))
WHERE title_fr IS NULL OR title_fr = '';

-- Traductions EN pour les bannières existantes (seed)
UPDATE public.banners SET
  title_en = CASE
    WHEN title = 'Meilleure vente' THEN 'Best Sale'
    WHEN title = 'Nouvelle collection' THEN 'New Collection'
    WHEN title = 'Livraison gratuite' THEN 'Free Shipping'
    WHEN title = 'Exclusivité' THEN 'Exclusive'
    ELSE COALESCE(title_en, title)
  END,
  subtitle_en = CASE
    WHEN subtitle = 'Réduction' THEN 'Discount'
    WHEN subtitle = 'Printemps 2026' THEN 'Spring 2026'
    WHEN subtitle = 'Sur toutes les commandes' THEN 'On all orders'
    WHEN subtitle = 'Édition limitée' THEN 'Limited Edition'
    ELSE COALESCE(subtitle_en, subtitle)
  END,
  accent_text_en = CASE
    WHEN accent_text = 'Jusqu''à ' THEN 'Up to '
    WHEN accent_text = 'Dès ' THEN 'Over '
    WHEN accent_text = 'Uniquement sur ' THEN 'Only on '
    ELSE COALESCE(accent_text_en, accent_text)
  END,
  cta_text_en = CASE
    WHEN cta_text = 'Acheter' OR cta_text IS NULL THEN 'Shop Now'
    WHEN cta_text = 'Explorer' THEN 'Explore'
    WHEN cta_text = 'Commander' THEN 'Order Now'
    WHEN cta_text = 'Découvrir' THEN 'Discover'
    ELSE COALESCE(cta_text_en, cta_text)
  END
WHERE title_en IS NULL OR title_en = '';


-- ---- SECTIONS PRODUIT ----
ALTER TABLE public.product_sections
  ADD COLUMN IF NOT EXISTS display_name_fr TEXT,
  ADD COLUMN IF NOT EXISTS display_name_en TEXT;

UPDATE public.product_sections SET
  display_name_fr = COALESCE(display_name_fr, display_name),
  display_name_en = CASE key
    WHEN 'popular' THEN COALESCE(display_name_en, 'Popular')
    WHEN 'tenues-africaines' THEN COALESCE(display_name_en, 'African Outfits')
    WHEN 'sacs-a-main' THEN COALESCE(display_name_en, 'Handbags')
    WHEN 'sports' THEN COALESCE(display_name_en, 'Sports')
    WHEN 'new' THEN COALESCE(display_name_en, 'New arrivals')
    ELSE COALESCE(display_name_en, display_name)
  END;

-- ---- CATÉGORIES ----
ALTER TABLE public.categories
  ADD COLUMN IF NOT EXISTS name_fr TEXT,
  ADD COLUMN IF NOT EXISTS name_en TEXT;

UPDATE public.categories SET
  name_fr = COALESCE(name_fr, name),
  name_en = CASE slug
    WHEN 'all' THEN COALESCE(name_en, 'All')
    WHEN 'men' THEN COALESCE(name_en, 'Men')
    WHEN 'women' THEN COALESCE(name_en, 'Women')
    WHEN 'kids' THEN COALESCE(name_en, 'Kids')
    ELSE COALESCE(name_en, name)
  END;

-- ---- PRODUITS ----
ALTER TABLE public.products
  ADD COLUMN IF NOT EXISTS name_fr TEXT,
  ADD COLUMN IF NOT EXISTS name_en TEXT,
  ADD COLUMN IF NOT EXISTS description_fr TEXT,
  ADD COLUMN IF NOT EXISTS description_en TEXT;

UPDATE public.products SET
  name_fr = COALESCE(name_fr, name),
  description_fr = COALESCE(description_fr, description);
