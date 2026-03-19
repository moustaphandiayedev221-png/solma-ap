# Cohérence linguistique – contenus admin multi-langue

## Résumé

L’application client Colways gère désormais la localisation de manière cohérente selon la langue choisie (français/anglais). Les textes statiques de l’interface sont traduits. **Les contenus gérés par l’admin** (bannières, sections, produits) restent en une seule langue tant que les migrations et l’admin ne sont pas adaptés.

## Modifications effectuées (app client)

### Textes localisés côté client

- **Bannière** : « HIGH QUALITY MATERIALS » → traduit en « HAUTE QUALITÉ MATÉRIAUX » (FR) / « HIGH QUALITY MATERIALS » (EN)
- **Sections** : Populaire, Tenues Africaines, Sacs à Main, Sport → utilisent l10n selon la locale
- **Catégories** : All/Tout, Men/Hommes, Women/Femmes, Kids/Enfants → utilisent l10n selon la locale
- **Navigation** : Home, Search, Cart, Profile → déjà localisés via l10n
- **Why choose IMASITI**, **Delivery worldwide**, etc. → déjà localisés via l10n

### Contenus admin non traduits (encore)

| Source        | Champs concernés                               | Statut actuel                          |
|---------------|-------------------------------------------------|----------------------------------------|
| `banners`     | title, subtitle, accent_text, cta_text, tagline | Une seule langue en base               |
| `products`    | name, description                               | Une seule langue en base               |
| `product_sections` | display_name                            | Une seule langue en base               |
| `categories`  | name                                            | Une seule langue en base               |

## Plan de mise en place multi-langue côté admin

### Option A : colonnes par langue (simple)

Ajouter des colonnes par langue pour chaque champ traduisible.

Exemple pour `banners` :

```sql
-- Migration 042_banners_multilangue.sql
ALTER TABLE public.banners
  ADD COLUMN IF NOT EXISTS title_fr TEXT,
  ADD COLUMN IF NOT EXISTS title_en TEXT,
  ADD COLUMN IF NOT EXISTS subtitle_fr TEXT,
  ADD COLUMN IF NOT EXISTS subtitle_en TEXT,
  ADD COLUMN IF NOT EXISTS accent_text_fr TEXT,
  ADD COLUMN IF NOT EXISTS accent_text_en TEXT,
  ADD COLUMN IF NOT EXISTS cta_text_fr TEXT,
  ADD COLUMN IF NOT EXISTS cta_text_en TEXT;

-- Copier les données existantes dans la locale par défaut (fr)
UPDATE public.banners SET
  title_fr = title,
  subtitle_fr = subtitle,
  accent_text_fr = accent_text,
  cta_text_fr = COALESCE(cta_text, 'Acheter')
WHERE title_fr IS NULL;
```

### Option B : table de traductions (flexible)

Une table `translations` avec `(entity_type, entity_id, locale, key, value)` permet d’ajouter de nouvelles langues sans modifier le schéma.

### Adaptation de l’app client

L’app client doit sélectionner les colonnes selon la locale active :

```dart
// Exemple dans banner_repository
Future<List<BannerModel>> getBanners(String locale) async {
  final lang = locale.startsWith('fr') ? 'fr' : 'en';
  final res = await supabase
      .from('banners')
      .select('*, title_$lang, subtitle_$lang, accent_text_$lang, cta_text_$lang');
  // ...
}
```

### Adaptation de l’admin (colways_admins)

L’interface admin doit permettre de saisir les textes en français et en anglais pour :

- Bannières : title, subtitle, accent_text, cta_text, tagline
- Produits : name, description
- Sections : display_name
- Catégories : name

## Recommandations

1. **Court terme** : conserver les contenus admin dans la langue principale (ex. français) et continuer à utiliser les traductions côté client pour les éléments statiques et les clés connues (sections, catégories).
2. **Moyen terme** : implémenter l’option A (colonnes par langue) pour `banners` et `product_sections`, puis pour `products` et `categories`.
3. **Long terme** : envisager l’option B si plus de deux langues sont nécessaires.
