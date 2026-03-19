# Checklist des informations à remplir dans Xcode — IMASITI

Ce document liste toutes les informations à vérifier et remplir dans Xcode avant de soumettre l'app à l'App Store.

---

## 1. Ouvrir le projet

```bash
open ios/Runner.xcworkspace
```

**Important** : ouvrir le fichier `.xcworkspace` (et non `.xcodeproj`).

---

## 2. Sélectionner la cible Runner

1. Cliquer sur le projet **Runner** dans le navigateur de gauche
2. Sélectionner la cible **Runner** (sous TARGETS)
3. Onglet **General**

---

## 3. Informations à remplir (onglet General)

| Champ | Valeur actuelle | À vérifier |
|-------|-----------------|------------|
| **Display Name** | IMASITI | Nom affiché sous l'icône sur l'iPhone |
| **Bundle Identifier** | `com.apps.colways` | Doit correspondre à App Store Connect |
| **Version** | 1.0.0 | Version affichée (CFBundleShortVersionString) |
| **Build** | 3 | Numéro de build — augmenter à chaque soumission |

> **Note** : Version et Build sont souvent gérés par Flutter via `pubspec.yaml` (version: 1.0.0+3). Si Xcode montre des valeurs différentes, exécuter `flutter build ios` pour régénérer.

---

## 4. Signing & Capabilities

1. Onglet **Signing & Capabilities**
2. Cocher **Automatically manage signing**
3. **Team** : sélectionner votre équipe Apple Developer
4. **Bundle Identifier** : doit être `com.apps.colways`

### Capabilities requises (à ajouter si absentes)

- **Push Notifications** ✓
- **Sign in with Apple** ✓

---

## 5. Onglet Info (Info.plist)

Les valeurs suivantes sont déjà configurées dans `ios/Runner/Info.plist` :

| Clé | Valeur |
|-----|--------|
| CFBundleDisplayName | IMASITI |
| NSFaceIDUsageDescription | Nous utilisons Face ID pour sécuriser l'accès à votre compte. |
| ITSAppUsesNonExemptEncryption | false |
| UIBackgroundModes | remote-notification |

---

## 6. Compte Apple Developer

Avant d'archiver :

1. **Apple Developer Program** : compte actif (99 $/an)
2. **Certificats** : créer un certificat de distribution si nécessaire
3. **Profiles** : profil de provisioning **App Store** pour `com.apps.colways`

---

## 7. Avant d'archiver

- [ ] Team sélectionnée dans Signing & Capabilities
- [ ] Bundle ID `com.apps.colways` correspond à App Store Connect
- [ ] Version et Build à jour
- [ ] Destination : **Any iOS Device (arm64)** ou appareil physique connecté

---

## 8. Créer l'archive

1. Menu **Product** → **Archive**
2. Attendre la fin de l'archivage
3. Dans l'**Organizer** : **Distribute App** → **App Store Connect** → **Upload**

---

## Valeurs de référence pour IMASITI

| Élément | Valeur |
|---------|--------|
| Nom de l'app | IMASITI |
| Bundle ID | com.apps.colways |
| Version actuelle | 1.0.0 |
| Build actuel | 3 |
| Type | E-commerce / Shopping |

---

*Document généré pour le projet Colways/IMASITI.*
