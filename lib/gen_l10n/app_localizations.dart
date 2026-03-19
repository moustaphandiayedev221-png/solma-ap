import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen_l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('fr')];

  /// No description provided for @appTitle.
  ///
  /// In fr, this message translates to:
  /// **'IMASITI'**
  String get appTitle;

  /// No description provided for @welcomeBack.
  ///
  /// In fr, this message translates to:
  /// **'Bon retour'**
  String get welcomeBack;

  /// No description provided for @signInSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Connectez-vous pour continuer sur IMASITI'**
  String get signInSubtitle;

  /// No description provided for @email.
  ///
  /// In fr, this message translates to:
  /// **'E-mail'**
  String get email;

  /// No description provided for @emailHint.
  ///
  /// In fr, this message translates to:
  /// **'votre@email.com'**
  String get emailHint;

  /// No description provided for @emailRequired.
  ///
  /// In fr, this message translates to:
  /// **'E-mail requis'**
  String get emailRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In fr, this message translates to:
  /// **'E-mail invalide'**
  String get emailInvalid;

  /// No description provided for @password.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get password;

  /// No description provided for @passwordRequired.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe requis'**
  String get passwordRequired;

  /// No description provided for @passwordMinLength.
  ///
  /// In fr, this message translates to:
  /// **'Min. 6 caractères'**
  String get passwordMinLength;

  /// No description provided for @signIn.
  ///
  /// In fr, this message translates to:
  /// **'Connexion'**
  String get signIn;

  /// No description provided for @dontHaveAccount.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de compte ? '**
  String get dontHaveAccount;

  /// No description provided for @signUp.
  ///
  /// In fr, this message translates to:
  /// **'Inscription'**
  String get signUp;

  /// No description provided for @createAccount.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get createAccount;

  /// No description provided for @joinSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Rejoignez IMASITI pour la meilleure expérience chaussures'**
  String get joinSubtitle;

  /// No description provided for @fullName.
  ///
  /// In fr, this message translates to:
  /// **'Nom complet'**
  String get fullName;

  /// No description provided for @fullNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Jean Dupont'**
  String get fullNameHint;

  /// No description provided for @nameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Nom requis'**
  String get nameRequired;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In fr, this message translates to:
  /// **'Déjà un compte ? '**
  String get alreadyHaveAccount;

  /// No description provided for @errorPrefix.
  ///
  /// In fr, this message translates to:
  /// **'Erreur : {message}'**
  String errorPrefix(String message);

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In fr, this message translates to:
  /// **'E-mail ou mot de passe incorrect.'**
  String get errorInvalidCredentials;

  /// No description provided for @errorEmailAlreadyRegistered.
  ///
  /// In fr, this message translates to:
  /// **'Un compte existe déjà avec cet e-mail.'**
  String get errorEmailAlreadyRegistered;

  /// No description provided for @errorEmailNotConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez confirmer votre e-mail avant de vous connecter.'**
  String get errorEmailNotConfirmed;

  /// No description provided for @errorInvalidResetToken.
  ///
  /// In fr, this message translates to:
  /// **'Le code de réinitialisation est invalide ou expiré.'**
  String get errorInvalidResetToken;

  /// No description provided for @errorWeakPassword.
  ///
  /// In fr, this message translates to:
  /// **'Le mot de passe est trop faible. Utilisez au moins 6 caractères.'**
  String get errorWeakPassword;

  /// No description provided for @errorInvalidEmail.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail invalide.'**
  String get errorInvalidEmail;

  /// No description provided for @navHome.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get navHome;

  /// No description provided for @navSearch.
  ///
  /// In fr, this message translates to:
  /// **'Recherche'**
  String get navSearch;

  /// No description provided for @navCart.
  ///
  /// In fr, this message translates to:
  /// **'Panier'**
  String get navCart;

  /// No description provided for @navProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @bestSale.
  ///
  /// In fr, this message translates to:
  /// **'Meilleure vente'**
  String get bestSale;

  /// No description provided for @bestChoice.
  ///
  /// In fr, this message translates to:
  /// **'Meilleur choix'**
  String get bestChoice;

  /// No description provided for @discount.
  ///
  /// In fr, this message translates to:
  /// **'Réduction'**
  String get discount;

  /// No description provided for @upTo.
  ///
  /// In fr, this message translates to:
  /// **'Jusqu\'à '**
  String get upTo;

  /// No description provided for @shopNow.
  ///
  /// In fr, this message translates to:
  /// **'Acheter'**
  String get shopNow;

  /// No description provided for @categoryAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout'**
  String get categoryAll;

  /// No description provided for @categoryMen.
  ///
  /// In fr, this message translates to:
  /// **'Hommes'**
  String get categoryMen;

  /// No description provided for @categoryWomen.
  ///
  /// In fr, this message translates to:
  /// **'Femmes'**
  String get categoryWomen;

  /// No description provided for @categoryKids.
  ///
  /// In fr, this message translates to:
  /// **'Enfants'**
  String get categoryKids;

  /// No description provided for @sectionPopular.
  ///
  /// In fr, this message translates to:
  /// **'Populaire'**
  String get sectionPopular;

  /// No description provided for @sectionNewArrivals.
  ///
  /// In fr, this message translates to:
  /// **'Publicité'**
  String get sectionNewArrivals;

  /// No description provided for @sectionNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouveautés'**
  String get sectionNew;

  /// No description provided for @sectionTenuesAfricaines.
  ///
  /// In fr, this message translates to:
  /// **'Tenues Africaines'**
  String get sectionTenuesAfricaines;

  /// No description provided for @sectionSacsAMain.
  ///
  /// In fr, this message translates to:
  /// **'Sacs à Main'**
  String get sectionSacsAMain;

  /// No description provided for @sectionSports.
  ///
  /// In fr, this message translates to:
  /// **'Sport'**
  String get sectionSports;

  /// No description provided for @seeAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout voir'**
  String get seeAll;

  /// No description provided for @loadingProducts.
  ///
  /// In fr, this message translates to:
  /// **'Chargement des produits…'**
  String get loadingProducts;

  /// No description provided for @loading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement…'**
  String get loading;

  /// No description provided for @loadError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de chargement.'**
  String get loadError;

  /// No description provided for @retry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get retry;

  /// No description provided for @errorConnection.
  ///
  /// In fr, this message translates to:
  /// **'Pas de connexion. Vérifiez votre réseau.'**
  String get errorConnection;

  /// No description provided for @noConnectionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pas de connexion'**
  String get noConnectionTitle;

  /// No description provided for @noConnectionSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérifiez que votre Wi‑Fi ou vos données mobiles sont activés, puis réessayez.'**
  String get noConnectionSubtitle;

  /// No description provided for @noConnectionRetry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get noConnectionRetry;

  /// No description provided for @connectionErrorToast.
  ///
  /// In fr, this message translates to:
  /// **'Erreur de connexion Internet'**
  String get connectionErrorToast;

  /// No description provided for @errorTimeout.
  ///
  /// In fr, this message translates to:
  /// **'La connexion a expiré. Réessayez.'**
  String get errorTimeout;

  /// No description provided for @errorGeneric.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur est survenue. Réessayez.'**
  String get errorGeneric;

  /// No description provided for @noProducts.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit'**
  String get noProducts;

  /// No description provided for @profile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get profile;

  /// No description provided for @notSignedIn.
  ///
  /// In fr, this message translates to:
  /// **'Non connecté'**
  String get notSignedIn;

  /// No description provided for @edit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get edit;

  /// No description provided for @statistics.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques'**
  String get statistics;

  /// No description provided for @moreDetails.
  ///
  /// In fr, this message translates to:
  /// **'Plus de détails'**
  String get moreDetails;

  /// No description provided for @totalShipping.
  ///
  /// In fr, this message translates to:
  /// **'Commandes'**
  String get totalShipping;

  /// No description provided for @rating.
  ///
  /// In fr, this message translates to:
  /// **'Note'**
  String get rating;

  /// No description provided for @point.
  ///
  /// In fr, this message translates to:
  /// **'Points'**
  String get point;

  /// No description provided for @review.
  ///
  /// In fr, this message translates to:
  /// **'Avis'**
  String get review;

  /// No description provided for @privacySecurity.
  ///
  /// In fr, this message translates to:
  /// **'Confidentialité et sécurité'**
  String get privacySecurity;

  /// No description provided for @privacySecuritySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Gérez votre mot de passe, vos données et vos préférences de confidentialité.'**
  String get privacySecuritySubtitle;

  /// No description provided for @privacySecuritySectionAccount.
  ///
  /// In fr, this message translates to:
  /// **'Compte'**
  String get privacySecuritySectionAccount;

  /// No description provided for @privacySecurityChangePassword.
  ///
  /// In fr, this message translates to:
  /// **'Changer le mot de passe'**
  String get privacySecurityChangePassword;

  /// No description provided for @privacySecurityChangePasswordDesc.
  ///
  /// In fr, this message translates to:
  /// **'Mettez à jour régulièrement votre mot de passe pour plus de sécurité'**
  String get privacySecurityChangePasswordDesc;

  /// No description provided for @privacySecurityNewPassword.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau mot de passe'**
  String get privacySecurityNewPassword;

  /// No description provided for @privacySecurityPasswordUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe mis à jour'**
  String get privacySecurityPasswordUpdated;

  /// No description provided for @privacySecuritySectionData.
  ///
  /// In fr, this message translates to:
  /// **'Données et confidentialité'**
  String get privacySecuritySectionData;

  /// No description provided for @privacySecurityPolicyDesc.
  ///
  /// In fr, this message translates to:
  /// **'Consultez comment nous collectons et utilisons vos données'**
  String get privacySecurityPolicyDesc;

  /// No description provided for @privacySecuritySectionDanger.
  ///
  /// In fr, this message translates to:
  /// **'Zone de danger'**
  String get privacySecuritySectionDanger;

  /// No description provided for @privacySecurityDeleteAccount.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le compte'**
  String get privacySecurityDeleteAccount;

  /// No description provided for @privacySecurityDeleteAccountDesc.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer définitivement votre compte et toutes vos données'**
  String get privacySecurityDeleteAccountDesc;

  /// No description provided for @privacySecurityDeleteAccountConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Cette action est irréversible. Toutes vos données seront définitivement supprimées. Souhaitez-vous vraiment continuer ?'**
  String get privacySecurityDeleteAccountConfirm;

  /// No description provided for @privacySecurityDeleteAccountContact.
  ///
  /// In fr, this message translates to:
  /// **'Pour supprimer votre compte, contactez moustaphandiayedev221@gmail.com'**
  String get privacySecurityDeleteAccountContact;

  /// No description provided for @notificationPreference.
  ///
  /// In fr, this message translates to:
  /// **'Préférences de notification'**
  String get notificationPreference;

  /// No description provided for @faq.
  ///
  /// In fr, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @helpCenter.
  ///
  /// In fr, this message translates to:
  /// **'Centre d\'aide'**
  String get helpCenter;

  /// No description provided for @locationNotSet.
  ///
  /// In fr, this message translates to:
  /// **'Non renseigné'**
  String get locationNotSet;

  /// No description provided for @orderHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique des commandes'**
  String get orderHistory;

  /// No description provided for @wishlist.
  ///
  /// In fr, this message translates to:
  /// **'Favoris'**
  String get wishlist;

  /// No description provided for @addresses.
  ///
  /// In fr, this message translates to:
  /// **'Adresses'**
  String get addresses;

  /// No description provided for @paymentMethods.
  ///
  /// In fr, this message translates to:
  /// **'Moyens de paiement'**
  String get paymentMethods;

  /// No description provided for @notifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @darkMode.
  ///
  /// In fr, this message translates to:
  /// **'Mode sombre'**
  String get darkMode;

  /// No description provided for @signOut.
  ///
  /// In fr, this message translates to:
  /// **'Déconnexion'**
  String get signOut;

  /// No description provided for @settings.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settings;

  /// No description provided for @myCart.
  ///
  /// In fr, this message translates to:
  /// **'Mon panier'**
  String get myCart;

  /// No description provided for @clear.
  ///
  /// In fr, this message translates to:
  /// **'Vider'**
  String get clear;

  /// No description provided for @confirmClearCart.
  ///
  /// In fr, this message translates to:
  /// **'Vider le panier ?'**
  String get confirmClearCart;

  /// No description provided for @promoCode.
  ///
  /// In fr, this message translates to:
  /// **'Code promo'**
  String get promoCode;

  /// No description provided for @apply.
  ///
  /// In fr, this message translates to:
  /// **'Appliquer'**
  String get apply;

  /// No description provided for @promoCodeApplied.
  ///
  /// In fr, this message translates to:
  /// **'Code appliqué'**
  String get promoCodeApplied;

  /// No description provided for @invalidPromoCode.
  ///
  /// In fr, this message translates to:
  /// **'Code invalide'**
  String get invalidPromoCode;

  /// No description provided for @total.
  ///
  /// In fr, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @proceedToCheckout.
  ///
  /// In fr, this message translates to:
  /// **'Passer la commande'**
  String get proceedToCheckout;

  /// No description provided for @checkout.
  ///
  /// In fr, this message translates to:
  /// **'Paiement'**
  String get checkout;

  /// No description provided for @shippingAddress.
  ///
  /// In fr, this message translates to:
  /// **'Adresse de livraison'**
  String get shippingAddress;

  /// No description provided for @payment.
  ///
  /// In fr, this message translates to:
  /// **'Paiement'**
  String get payment;

  /// No description provided for @change.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get change;

  /// No description provided for @subtotal.
  ///
  /// In fr, this message translates to:
  /// **'Sous-total'**
  String get subtotal;

  /// No description provided for @shipping.
  ///
  /// In fr, this message translates to:
  /// **'Livraison'**
  String get shipping;

  /// No description provided for @tax.
  ///
  /// In fr, this message translates to:
  /// **'TVA'**
  String get tax;

  /// No description provided for @paySecurely.
  ///
  /// In fr, this message translates to:
  /// **'Payer en toute sécurité'**
  String get paySecurely;

  /// No description provided for @orderRecapSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Récapitulatif de la commande'**
  String get orderRecapSubtitle;

  /// No description provided for @productNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Produit introuvable'**
  String get productNotFound;

  /// No description provided for @sportShoes.
  ///
  /// In fr, this message translates to:
  /// **'Chaussures de sport'**
  String get sportShoes;

  /// No description provided for @selectSize.
  ///
  /// In fr, this message translates to:
  /// **'Choisir la pointure'**
  String get selectSize;

  /// No description provided for @pleaseSelectSize.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez sélectionner une pointure'**
  String get pleaseSelectSize;

  /// No description provided for @pleaseSelectColour.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez sélectionner une couleur'**
  String get pleaseSelectColour;

  /// No description provided for @description.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @productInformation.
  ///
  /// In fr, this message translates to:
  /// **'Information'**
  String get productInformation;

  /// No description provided for @colour.
  ///
  /// In fr, this message translates to:
  /// **'Couleur'**
  String get colour;

  /// No description provided for @quantityLabel.
  ///
  /// In fr, this message translates to:
  /// **'Quantité :'**
  String get quantityLabel;

  /// No description provided for @priceLabel.
  ///
  /// In fr, this message translates to:
  /// **'Prix'**
  String get priceLabel;

  /// No description provided for @readMore.
  ///
  /// In fr, this message translates to:
  /// **'Lire la suite'**
  String get readMore;

  /// No description provided for @showLess.
  ///
  /// In fr, this message translates to:
  /// **'Voir moins'**
  String get showLess;

  /// No description provided for @descriptions.
  ///
  /// In fr, this message translates to:
  /// **'Descriptions'**
  String get descriptions;

  /// No description provided for @specifications.
  ///
  /// In fr, this message translates to:
  /// **'Spécifications'**
  String get specifications;

  /// No description provided for @colors.
  ///
  /// In fr, this message translates to:
  /// **'Couleurs'**
  String get colors;

  /// No description provided for @stock.
  ///
  /// In fr, this message translates to:
  /// **'Stock'**
  String get stock;

  /// No description provided for @learnMore.
  ///
  /// In fr, this message translates to:
  /// **'En savoir plus'**
  String get learnMore;

  /// No description provided for @addToCart.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter au panier'**
  String get addToCart;

  /// No description provided for @buyNow.
  ///
  /// In fr, this message translates to:
  /// **'Acheter maintenant'**
  String get buyNow;

  /// No description provided for @specialOffers.
  ///
  /// In fr, this message translates to:
  /// **'Offres spéciales'**
  String get specialOffers;

  /// No description provided for @sizeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Pointure {value}'**
  String sizeLabel(String value);

  /// No description provided for @appTagline.
  ///
  /// In fr, this message translates to:
  /// **'L\'excellence à chaque pas'**
  String get appTagline;

  /// No description provided for @getStarted.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get getStarted;

  /// No description provided for @next.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get next;

  /// No description provided for @orderHistoryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Historique des commandes'**
  String get orderHistoryTitle;

  /// No description provided for @noOrders.
  ///
  /// In fr, this message translates to:
  /// **'Aucune commande'**
  String get noOrders;

  /// No description provided for @noOrdersSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Vos commandes passées apparaîtront ici'**
  String get noOrdersSubtitle;

  /// No description provided for @delivered.
  ///
  /// In fr, this message translates to:
  /// **'Livré'**
  String get delivered;

  /// No description provided for @orderNumber.
  ///
  /// In fr, this message translates to:
  /// **'Commande n°{number}'**
  String orderNumber(String number);

  /// No description provided for @itemsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} article(s)'**
  String itemsCount(int count);

  /// No description provided for @pageNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Page non trouvée : {uri}'**
  String pageNotFound(String uri);

  /// No description provided for @appearance.
  ///
  /// In fr, this message translates to:
  /// **'Apparence'**
  String get appearance;

  /// No description provided for @themeSystem.
  ///
  /// In fr, this message translates to:
  /// **'Système'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In fr, this message translates to:
  /// **'Clair'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get themeDark;

  /// No description provided for @about.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get about;

  /// No description provided for @appVersion.
  ///
  /// In fr, this message translates to:
  /// **'Version {version}'**
  String appVersion(String version);

  /// No description provided for @comingSoon.
  ///
  /// In fr, this message translates to:
  /// **'Bientôt disponible'**
  String get comingSoon;

  /// No description provided for @noAddresses.
  ///
  /// In fr, this message translates to:
  /// **'Aucune adresse enregistrée'**
  String get noAddresses;

  /// No description provided for @addAddress.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une adresse'**
  String get addAddress;

  /// No description provided for @noPaymentMethods.
  ///
  /// In fr, this message translates to:
  /// **'Aucun moyen de paiement'**
  String get noPaymentMethods;

  /// No description provided for @addCard.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une carte'**
  String get addCard;

  /// No description provided for @paymentOnDelivery.
  ///
  /// In fr, this message translates to:
  /// **'Paiement à la livraison'**
  String get paymentOnDelivery;

  /// No description provided for @paymentOnDeliveryDescription.
  ///
  /// In fr, this message translates to:
  /// **'Payez en espèces ou par carte lors de la réception de votre colis.'**
  String get paymentOnDeliveryDescription;

  /// No description provided for @paymentMobileMoney.
  ///
  /// In fr, this message translates to:
  /// **'Mobile Money'**
  String get paymentMobileMoney;

  /// No description provided for @paymentMobileMoneyDescription.
  ///
  /// In fr, this message translates to:
  /// **'Orange Money, MTN Money, Wave… Payez depuis votre portefeuille mobile.'**
  String get paymentMobileMoneyDescription;

  /// No description provided for @paymentByCard.
  ///
  /// In fr, this message translates to:
  /// **'Carte bancaire'**
  String get paymentByCard;

  /// No description provided for @editProfile.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le profil'**
  String get editProfile;

  /// No description provided for @pushNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications push'**
  String get pushNotifications;

  /// No description provided for @ordersAndReminders.
  ///
  /// In fr, this message translates to:
  /// **'Commandes et rappels'**
  String get ordersAndReminders;

  /// No description provided for @offersAndPromos.
  ///
  /// In fr, this message translates to:
  /// **'Offres et promos'**
  String get offersAndPromos;

  /// No description provided for @discountsAndNew.
  ///
  /// In fr, this message translates to:
  /// **'Réductions et publicités'**
  String get discountsAndNew;

  /// No description provided for @orderPlacedSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Commande enregistrée avec succès'**
  String get orderPlacedSuccess;

  /// No description provided for @addressLabel.
  ///
  /// In fr, this message translates to:
  /// **'Libellé (ex. Maison, Bureau)'**
  String get addressLabel;

  /// No description provided for @fullNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Nom requis'**
  String get fullNameRequired;

  /// No description provided for @addressLine1.
  ///
  /// In fr, this message translates to:
  /// **'Adresse ligne 1'**
  String get addressLine1;

  /// No description provided for @addressLine1Required.
  ///
  /// In fr, this message translates to:
  /// **'Adresse requise'**
  String get addressLine1Required;

  /// No description provided for @addressLine2.
  ///
  /// In fr, this message translates to:
  /// **'Adresse ligne 2 (optionnel)'**
  String get addressLine2;

  /// No description provided for @city.
  ///
  /// In fr, this message translates to:
  /// **'Ville'**
  String get city;

  /// No description provided for @cityRequired.
  ///
  /// In fr, this message translates to:
  /// **'Ville requise'**
  String get cityRequired;

  /// No description provided for @region.
  ///
  /// In fr, this message translates to:
  /// **'Région'**
  String get region;

  /// No description provided for @regionOptional.
  ///
  /// In fr, this message translates to:
  /// **'Région (pour les frais de livraison)'**
  String get regionOptional;

  /// No description provided for @postalCode.
  ///
  /// In fr, this message translates to:
  /// **'Code postal'**
  String get postalCode;

  /// No description provided for @country.
  ///
  /// In fr, this message translates to:
  /// **'Pays'**
  String get country;

  /// No description provided for @countryRequired.
  ///
  /// In fr, this message translates to:
  /// **'Pays requis'**
  String get countryRequired;

  /// No description provided for @phone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone'**
  String get phone;

  /// No description provided for @setAsDefault.
  ///
  /// In fr, this message translates to:
  /// **'Définir par défaut'**
  String get setAsDefault;

  /// No description provided for @saveAddress.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get saveAddress;

  /// No description provided for @editAddress.
  ///
  /// In fr, this message translates to:
  /// **'Modifier l\'adresse'**
  String get editAddress;

  /// No description provided for @deleteAddress.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get deleteAddress;

  /// No description provided for @deleteAddressConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cette adresse ?'**
  String get deleteAddressConfirm;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @addressSaved.
  ///
  /// In fr, this message translates to:
  /// **'Adresse enregistrée'**
  String get addressSaved;

  /// No description provided for @addressDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Adresse supprimée'**
  String get addressDeleted;

  /// No description provided for @markAllAsRead.
  ///
  /// In fr, this message translates to:
  /// **'Tout marquer comme lu'**
  String get markAllAsRead;

  /// No description provided for @notificationsToday.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get notificationsToday;

  /// No description provided for @notificationsYesterday.
  ///
  /// In fr, this message translates to:
  /// **'Hier'**
  String get notificationsYesterday;

  /// No description provided for @notificationsThisWeek.
  ///
  /// In fr, this message translates to:
  /// **'Cette semaine'**
  String get notificationsThisWeek;

  /// No description provided for @notificationsOlder.
  ///
  /// In fr, this message translates to:
  /// **'Plus ancien'**
  String get notificationsOlder;

  /// No description provided for @noNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Aucune notification'**
  String get noNotifications;

  /// No description provided for @noNotificationsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Vous serez notifié des commandes, promos et actualités ici.'**
  String get noNotificationsSubtitle;

  /// No description provided for @signInToSeeNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Connectez-vous pour voir vos notifications.'**
  String get signInToSeeNotifications;

  /// No description provided for @notificationsTabAll.
  ///
  /// In fr, this message translates to:
  /// **'Toutes'**
  String get notificationsTabAll;

  /// No description provided for @notificationsTabOrders.
  ///
  /// In fr, this message translates to:
  /// **'Commandes'**
  String get notificationsTabOrders;

  /// No description provided for @notificationsTabPromo.
  ///
  /// In fr, this message translates to:
  /// **'Publicité'**
  String get notificationsTabPromo;

  /// No description provided for @notificationsTabSystem.
  ///
  /// In fr, this message translates to:
  /// **'Système'**
  String get notificationsTabSystem;

  /// No description provided for @quietHours.
  ///
  /// In fr, this message translates to:
  /// **'Heures silencieuses'**
  String get quietHours;

  /// No description provided for @quietHoursDescription.
  ///
  /// In fr, this message translates to:
  /// **'Ne pas déranger la nuit'**
  String get quietHoursDescription;

  /// No description provided for @quietHoursNoNotification.
  ///
  /// In fr, this message translates to:
  /// **'Aucune notification entre ces heures'**
  String get quietHoursNoNotification;

  /// No description provided for @quietHoursFrom.
  ///
  /// In fr, this message translates to:
  /// **'De'**
  String get quietHoursFrom;

  /// No description provided for @quietHoursTo.
  ///
  /// In fr, this message translates to:
  /// **'À'**
  String get quietHoursTo;

  /// No description provided for @noNotificationsFilterSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Essayez de modifier vos critères de recherche'**
  String get noNotificationsFilterSubtitle;

  /// No description provided for @close.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get close;

  /// No description provided for @bannerNewCollection.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle collection'**
  String get bannerNewCollection;

  /// No description provided for @bannerNewCollectionSub.
  ///
  /// In fr, this message translates to:
  /// **'Printemps 2026'**
  String get bannerNewCollectionSub;

  /// No description provided for @bannerExplore.
  ///
  /// In fr, this message translates to:
  /// **'Explorer'**
  String get bannerExplore;

  /// No description provided for @bannerFreeShipping.
  ///
  /// In fr, this message translates to:
  /// **'Livraison gratuite'**
  String get bannerFreeShipping;

  /// No description provided for @bannerFreeShippingSub.
  ///
  /// In fr, this message translates to:
  /// **'Sur toutes les commandes'**
  String get bannerFreeShippingSub;

  /// No description provided for @bannerOver.
  ///
  /// In fr, this message translates to:
  /// **'Dès '**
  String get bannerOver;

  /// No description provided for @bannerOrderNow.
  ///
  /// In fr, this message translates to:
  /// **'Commander'**
  String get bannerOrderNow;

  /// No description provided for @bannerExclusive.
  ///
  /// In fr, this message translates to:
  /// **'Exclusivité'**
  String get bannerExclusive;

  /// No description provided for @bannerExclusiveSub.
  ///
  /// In fr, this message translates to:
  /// **'Édition limitée'**
  String get bannerExclusiveSub;

  /// No description provided for @bannerOnlyOn.
  ///
  /// In fr, this message translates to:
  /// **'Uniquement sur '**
  String get bannerOnlyOn;

  /// No description provided for @bannerDiscover.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir'**
  String get bannerDiscover;

  /// No description provided for @wishlistEmptySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez des favoris depuis les fiches produit.'**
  String get wishlistEmptySubtitle;

  /// No description provided for @removeFromWishlist.
  ///
  /// In fr, this message translates to:
  /// **'Retirer des favoris'**
  String get removeFromWishlist;

  /// No description provided for @addAllToCart.
  ///
  /// In fr, this message translates to:
  /// **'Tout ajouter au panier'**
  String get addAllToCart;

  /// No description provided for @editProfileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le profil'**
  String get editProfileTitle;

  /// No description provided for @phoneNumber.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de téléphone'**
  String get phoneNumber;

  /// No description provided for @phoneNumberHint.
  ///
  /// In fr, this message translates to:
  /// **'06 12 34 56 78'**
  String get phoneNumberHint;

  /// No description provided for @emailAddress.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail'**
  String get emailAddress;

  /// No description provided for @dateOfBirth.
  ///
  /// In fr, this message translates to:
  /// **'Date de naissance'**
  String get dateOfBirth;

  /// No description provided for @dateOfBirthHint.
  ///
  /// In fr, this message translates to:
  /// **'JJ/MM/AAAA'**
  String get dateOfBirthHint;

  /// No description provided for @addressAndLocation.
  ///
  /// In fr, this message translates to:
  /// **'Adresse et emplacement'**
  String get addressAndLocation;

  /// No description provided for @addLocation.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un lieu'**
  String get addLocation;

  /// No description provided for @save.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get save;

  /// No description provided for @profileUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Profil mis à jour'**
  String get profileUpdated;

  /// No description provided for @cardholderName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du titulaire'**
  String get cardholderName;

  /// No description provided for @cardholderNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Jean Dupont'**
  String get cardholderNameHint;

  /// No description provided for @cardholderNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Nom du titulaire requis'**
  String get cardholderNameRequired;

  /// No description provided for @cardNumber.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de carte'**
  String get cardNumber;

  /// No description provided for @cardNumberHint.
  ///
  /// In fr, this message translates to:
  /// **'1234 5678 9012 3456'**
  String get cardNumberHint;

  /// No description provided for @cardNumberRequired.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de carte requis'**
  String get cardNumberRequired;

  /// No description provided for @cardNumberInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de carte invalide'**
  String get cardNumberInvalid;

  /// No description provided for @expiryDate.
  ///
  /// In fr, this message translates to:
  /// **'Date d\'expiration'**
  String get expiryDate;

  /// No description provided for @expiryDateHint.
  ///
  /// In fr, this message translates to:
  /// **'MM/AA'**
  String get expiryDateHint;

  /// No description provided for @expiryDateRequired.
  ///
  /// In fr, this message translates to:
  /// **'Date d\'expiration requise'**
  String get expiryDateRequired;

  /// No description provided for @expiryDateInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Date d\'expiration invalide'**
  String get expiryDateInvalid;

  /// No description provided for @cvv.
  ///
  /// In fr, this message translates to:
  /// **'CVV'**
  String get cvv;

  /// No description provided for @cvvHint.
  ///
  /// In fr, this message translates to:
  /// **'123'**
  String get cvvHint;

  /// No description provided for @cvvRequired.
  ///
  /// In fr, this message translates to:
  /// **'CVV requis'**
  String get cvvRequired;

  /// No description provided for @cvvInvalid.
  ///
  /// In fr, this message translates to:
  /// **'CVV invalide'**
  String get cvvInvalid;

  /// No description provided for @cardSaved.
  ///
  /// In fr, this message translates to:
  /// **'Carte enregistrée'**
  String get cardSaved;

  /// No description provided for @orderDetailTitle.
  ///
  /// In fr, this message translates to:
  /// **'Détails de la commande'**
  String get orderDetailTitle;

  /// No description provided for @orderStatusPending.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get orderStatusPending;

  /// No description provided for @orderStatusPaid.
  ///
  /// In fr, this message translates to:
  /// **'Payé'**
  String get orderStatusPaid;

  /// No description provided for @orderStatusShipped.
  ///
  /// In fr, this message translates to:
  /// **'Expédié'**
  String get orderStatusShipped;

  /// No description provided for @orderStatusDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Livré'**
  String get orderStatusDelivered;

  /// No description provided for @orderStatusCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulé'**
  String get orderStatusCancelled;

  /// No description provided for @orderReceiptThankYou.
  ///
  /// In fr, this message translates to:
  /// **'Merci pour votre commande'**
  String get orderReceiptThankYou;

  /// No description provided for @checkoutRecapFooter.
  ///
  /// In fr, this message translates to:
  /// **'Payer dans l\'app ou commander via WhatsApp.'**
  String get checkoutRecapFooter;

  /// No description provided for @orderViaWhatsApp.
  ///
  /// In fr, this message translates to:
  /// **'Commander via WhatsApp'**
  String get orderViaWhatsApp;

  /// No description provided for @orderReceiptSeeDetails.
  ///
  /// In fr, this message translates to:
  /// **'Voir les détails'**
  String get orderReceiptSeeDetails;

  /// No description provided for @shippingAddressLabel.
  ///
  /// In fr, this message translates to:
  /// **'Adresse de livraison'**
  String get shippingAddressLabel;

  /// No description provided for @orderItems.
  ///
  /// In fr, this message translates to:
  /// **'Articles'**
  String get orderItems;

  /// No description provided for @quantity.
  ///
  /// In fr, this message translates to:
  /// **'Qté : {count}'**
  String quantity(int count);

  /// No description provided for @size.
  ///
  /// In fr, this message translates to:
  /// **'Taille : {value}'**
  String size(String value);

  /// No description provided for @noShippingAddress.
  ///
  /// In fr, this message translates to:
  /// **'Pas d\'adresse de livraison'**
  String get noShippingAddress;

  /// No description provided for @deleteCard.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la carte'**
  String get deleteCard;

  /// No description provided for @deleteCardConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cette carte ?'**
  String get deleteCardConfirm;

  /// No description provided for @connectionCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Connexion annulée'**
  String get connectionCancelled;

  /// No description provided for @orContinueWith.
  ///
  /// In fr, this message translates to:
  /// **'ou continuer avec'**
  String get orContinueWith;

  /// No description provided for @continueWithGoogle.
  ///
  /// In fr, this message translates to:
  /// **'Continuer avec Google'**
  String get continueWithGoogle;

  /// No description provided for @continueWithApple.
  ///
  /// In fr, this message translates to:
  /// **'Continuer avec Apple'**
  String get continueWithApple;

  /// No description provided for @forgotPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié ?'**
  String get forgotPassword;

  /// No description provided for @sendResetLink.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le code'**
  String get sendResetLink;

  /// No description provided for @resetPasswordSent.
  ///
  /// In fr, this message translates to:
  /// **'Un code à 6 chiffres a été envoyé à votre e-mail'**
  String get resetPasswordSent;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In fr, this message translates to:
  /// **'Réinitialiser le mot de passe'**
  String get resetPasswordTitle;

  /// No description provided for @resetPasswordSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez le code à 6 chiffres reçu par e-mail, puis définissez votre nouveau mot de passe.'**
  String get resetPasswordSubtitle;

  /// No description provided for @resetTokenLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code de réinitialisation'**
  String get resetTokenLabel;

  /// No description provided for @resetTokenHint.
  ///
  /// In fr, this message translates to:
  /// **'Code à 6 chiffres reçu par e-mail'**
  String get resetTokenHint;

  /// No description provided for @resetTokenRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez saisir le code'**
  String get resetTokenRequired;

  /// No description provided for @resetTokenInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Le code doit comporter au moins 6 chiffres'**
  String get resetTokenInvalid;

  /// No description provided for @resetPasswordButton.
  ///
  /// In fr, this message translates to:
  /// **'Mettre à jour le mot de passe'**
  String get resetPasswordButton;

  /// No description provided for @newPassword.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau mot de passe'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le mot de passe'**
  String get confirmPassword;

  /// No description provided for @confirmPasswordRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez confirmer votre mot de passe'**
  String get confirmPasswordRequired;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In fr, this message translates to:
  /// **'Les mots de passe ne correspondent pas'**
  String get passwordsDoNotMatch;

  /// No description provided for @passwordUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe mis à jour avec succès'**
  String get passwordUpdated;

  /// No description provided for @backToLogin.
  ///
  /// In fr, this message translates to:
  /// **'Retour à la connexion'**
  String get backToLogin;

  /// No description provided for @termsPrefix.
  ///
  /// In fr, this message translates to:
  /// **'En continuant, vous acceptez nos '**
  String get termsPrefix;

  /// No description provided for @termsOfService.
  ///
  /// In fr, this message translates to:
  /// **'Conditions d\'utilisation'**
  String get termsOfService;

  /// No description provided for @andText.
  ///
  /// In fr, this message translates to:
  /// **' et '**
  String get andText;

  /// No description provided for @privacyPolicy.
  ///
  /// In fr, this message translates to:
  /// **'Politique de confidentialité'**
  String get privacyPolicy;

  /// No description provided for @faqSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Trouvez rapidement des réponses aux questions les plus fréquentes.'**
  String get faqSubtitle;

  /// No description provided for @faqQ1.
  ///
  /// In fr, this message translates to:
  /// **'Comment suivre ma commande ?'**
  String get faqQ1;

  /// No description provided for @faqA1.
  ///
  /// In fr, this message translates to:
  /// **'Une fois votre commande expédiée, vous recevrez un e-mail avec un lien de suivi. Vous pouvez aussi consulter l\'historique des commandes dans votre profil.'**
  String get faqA1;

  /// No description provided for @faqQ2.
  ///
  /// In fr, this message translates to:
  /// **'Quels sont les délais de livraison ?'**
  String get faqQ2;

  /// No description provided for @faqA2.
  ///
  /// In fr, this message translates to:
  /// **'La livraison standard prend 3 à 5 jours ouvrés. La livraison express (si disponible) est livrée sous 24 à 48 h.'**
  String get faqA2;

  /// No description provided for @faqQ3.
  ///
  /// In fr, this message translates to:
  /// **'Comment effectuer un retour ?'**
  String get faqQ3;

  /// No description provided for @faqA3.
  ///
  /// In fr, this message translates to:
  /// **'Les articles peuvent être retournés sous 14 jours dans leur état d\'origine. Contactez notre support pour obtenir une étiquette de retour.'**
  String get faqA3;

  /// No description provided for @faqQ4.
  ///
  /// In fr, this message translates to:
  /// **'Quels moyens de paiement acceptez-vous ?'**
  String get faqQ4;

  /// No description provided for @faqA4.
  ///
  /// In fr, this message translates to:
  /// **'Nous acceptons les cartes bancaires (Visa, Mastercard), le paiement à la livraison et Mobile Money selon les disponibilités.'**
  String get faqA4;

  /// No description provided for @faqQ5.
  ///
  /// In fr, this message translates to:
  /// **'Comment modifier mon adresse de livraison ?'**
  String get faqQ5;

  /// No description provided for @faqA5.
  ///
  /// In fr, this message translates to:
  /// **'Rendez-vous dans Profil > Adresses pour ajouter ou modifier vos adresses. Vous pouvez choisir l\'adresse au moment du paiement.'**
  String get faqA5;

  /// No description provided for @helpCenterSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Nous sommes là pour vous aider. Choisissez une option ci-dessous.'**
  String get helpCenterSubtitle;

  /// No description provided for @helpCenterSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher une réponse…'**
  String get helpCenterSearchHint;

  /// No description provided for @helpCenterFaqDesc.
  ///
  /// In fr, this message translates to:
  /// **'Consultez les réponses aux questions fréquentes'**
  String get helpCenterFaqDesc;

  /// No description provided for @helpCenterContactTitle.
  ///
  /// In fr, this message translates to:
  /// **'Contacter le support'**
  String get helpCenterContactTitle;

  /// No description provided for @helpCenterCallTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nous appeler'**
  String get helpCenterCallTitle;

  /// No description provided for @helpCenterCallDesc.
  ///
  /// In fr, this message translates to:
  /// **'Parler à notre équipe support'**
  String get helpCenterCallDesc;

  /// No description provided for @helpCenterWhatsAppTitle.
  ///
  /// In fr, this message translates to:
  /// **'WhatsApp'**
  String get helpCenterWhatsAppTitle;

  /// No description provided for @helpCenterWhatsAppDesc.
  ///
  /// In fr, this message translates to:
  /// **'Discutez avec nous sur WhatsApp'**
  String get helpCenterWhatsAppDesc;

  /// No description provided for @helpCenterChatTitle.
  ///
  /// In fr, this message translates to:
  /// **'Assistant chat'**
  String get helpCenterChatTitle;

  /// No description provided for @helpCenterChatDesc.
  ///
  /// In fr, this message translates to:
  /// **'Assistant virtuel 24/7 pour vos questions'**
  String get helpCenterChatDesc;

  /// No description provided for @chatWelcome.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour ! Je suis l\'assistant IMASITI. Posez-moi vos questions sur la livraison, les retours, les paiements ou votre compte. Comment puis-je vous aider ?'**
  String get chatWelcome;

  /// No description provided for @chatFallback.
  ///
  /// In fr, this message translates to:
  /// **'Je n\'ai pas bien compris. Essayez de demander sur les délais de livraison, les retours, les moyens de paiement ou comment modifier votre adresse. Vous pouvez aussi nous appeler ou nous contacter sur WhatsApp !'**
  String get chatFallback;

  /// No description provided for @chatPlaceholder.
  ///
  /// In fr, this message translates to:
  /// **'Tapez votre question…'**
  String get chatPlaceholder;

  /// No description provided for @chatSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get chatSend;

  /// No description provided for @helpCenterHoursTitle.
  ///
  /// In fr, this message translates to:
  /// **'Horaires du support'**
  String get helpCenterHoursTitle;

  /// No description provided for @helpCenterHours.
  ///
  /// In fr, this message translates to:
  /// **'Support disponible 24h/24, 7j/7. Nous sommes là pour vous à tout moment.'**
  String get helpCenterHours;

  /// No description provided for @privacyPolicyLastUpdate.
  ///
  /// In fr, this message translates to:
  /// **'Dernière mise à jour : mars 2026'**
  String get privacyPolicyLastUpdate;

  /// No description provided for @privacyIntro.
  ///
  /// In fr, this message translates to:
  /// **'IMASITI s\'engage à protéger votre vie privée. Cette politique décrit comment nous collectons, utilisons et protégeons vos données personnelles.'**
  String get privacyIntro;

  /// No description provided for @privacySection1Title.
  ///
  /// In fr, this message translates to:
  /// **'1. Données que nous collectons'**
  String get privacySection1Title;

  /// No description provided for @privacySection1Content.
  ///
  /// In fr, this message translates to:
  /// **'Nous collectons les données que vous nous fournissez directement : identifiant et mot de passe, nom, adresse e-mail, numéro de téléphone, date de naissance (optionnel), photo de profil (optionnel) ; adresses de livraison (nom, adresse postale, ville, code postal, pays, téléphone) ; données de commande (articles, montants, statut). Si vous utilisez la connexion Google ou Apple, nous recevons votre nom et e-mail associés. Pour les notifications push, nous enregistrons un identifiant technique (token FCM). L\'application stocke localement vos préférences (thème, langue, devise) sur votre appareil.'**
  String get privacySection1Content;

  /// No description provided for @privacySection2Title.
  ///
  /// In fr, this message translates to:
  /// **'2. Finalités du traitement'**
  String get privacySection2Title;

  /// No description provided for @privacySection2Content.
  ///
  /// In fr, this message translates to:
  /// **'Vos données sont utilisées pour : créer et gérer votre compte ; traiter vos commandes et paiements ; gérer vos adresses de livraison ; vous envoyer des notifications (confirmation de commande, livraison, promotions si vous y avez consenti) ; personnaliser l\'application (devise, langue) ; assurer la sécurité et prévenir les fraudes. Nous ne vendons jamais vos données à des tiers.'**
  String get privacySection2Content;

  /// No description provided for @privacySection3Title.
  ///
  /// In fr, this message translates to:
  /// **'3. Sous-traitants et partenaires'**
  String get privacySection3Title;

  /// No description provided for @privacySection3Content.
  ///
  /// In fr, this message translates to:
  /// **'Nous nous appuyons sur des prestataires techniques de confiance : Supabase (hébergement, base de données, authentification) ; Firebase / Google (notifications push) ; Google et Apple (connexion sociale, si vous l\'utilisez) ; Exchange Rate API (taux de change pour l\'affichage des prix). Ces prestataires traitent vos données conformément à nos instructions et aux exigences légales.'**
  String get privacySection3Content;

  /// No description provided for @privacySection4Title.
  ///
  /// In fr, this message translates to:
  /// **'4. Durée de conservation'**
  String get privacySection4Title;

  /// No description provided for @privacySection4Content.
  ///
  /// In fr, this message translates to:
  /// **'Les données de compte et de profil sont conservées tant que votre compte est actif. Les données de commande sont conservées pour les obligations légales et comptables (généralement 5 à 10 ans selon la réglementation). Les tokens de notification sont supprimés à la déconnexion. Vous pouvez demander la suppression de votre compte à tout moment.'**
  String get privacySection4Content;

  /// No description provided for @privacySection5Title.
  ///
  /// In fr, this message translates to:
  /// **'5. Vos droits (RGPD)'**
  String get privacySection5Title;

  /// No description provided for @privacySection5Content.
  ///
  /// In fr, this message translates to:
  /// **'Conformément au Règlement général sur la protection des données (RGPD), vous disposez des droits suivants : accès à vos données ; rectification des données inexactes ; suppression (« droit à l\'oubli ») ; limitation du traitement ; portabilité des données ; opposition au traitement ; retirer votre consentement. Pour exercer ces droits, contactez-nous à moustaphandiayedev221@gmail.com. Vous pouvez également introduire une réclamation auprès de l\'autorité de contrôle de votre pays.'**
  String get privacySection5Content;

  /// No description provided for @privacySection6Title.
  ///
  /// In fr, this message translates to:
  /// **'6. Sécurité'**
  String get privacySection6Title;

  /// No description provided for @privacySection6Content.
  ///
  /// In fr, this message translates to:
  /// **'Nous mettons en œuvre des mesures techniques et organisationnelles appropriées : chiffrement HTTPS pour toutes les communications ; authentification sécurisée ; stockage des données sensibles sur des infrastructures sécurisées. Les paiements s\'effectuent à la livraison (espèces ou carte à la réception).'**
  String get privacySection6Content;

  /// No description provided for @privacySection7Title.
  ///
  /// In fr, this message translates to:
  /// **'7. Stockage local et préférences'**
  String get privacySection7Title;

  /// No description provided for @privacySection7Content.
  ///
  /// In fr, this message translates to:
  /// **'L\'application utilise le stockage local de votre appareil pour vos préférences (thème clair/sombre, langue, devise), votre panier et vos favoris. Ces données restent sur votre appareil et ne sont pas transmises à des tiers, sauf pour la synchronisation de votre compte si vous êtes connecté. Les taux de change sont mis en cache localement pour améliorer les performances.'**
  String get privacySection7Content;

  /// No description provided for @privacySection8Title.
  ///
  /// In fr, this message translates to:
  /// **'8. Modifications et contact'**
  String get privacySection8Title;

  /// No description provided for @privacySection8Content.
  ///
  /// In fr, this message translates to:
  /// **'Nous pouvons mettre à jour cette politique pour refléter des changements de nos pratiques ou de la réglementation. La date de dernière mise à jour est indiquée en tête de document. Pour toute question relative à vos données personnelles, contactez-nous : moustaphandiayedev221@gmail.com ou via le Centre d\'aide de l\'application.'**
  String get privacySection8Content;

  /// No description provided for @sessionExpired.
  ///
  /// In fr, this message translates to:
  /// **'Session expirée'**
  String get sessionExpired;

  /// No description provided for @sessionExpiredMessage.
  ///
  /// In fr, this message translates to:
  /// **'Votre session a expiré. Veuillez vous reconnecter.'**
  String get sessionExpiredMessage;

  /// No description provided for @reconnect.
  ///
  /// In fr, this message translates to:
  /// **'Se reconnecter'**
  String get reconnect;

  /// No description provided for @reviews.
  ///
  /// In fr, this message translates to:
  /// **'Avis'**
  String get reviews;

  /// No description provided for @reviewsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} avis'**
  String reviewsCount(int count);

  /// No description provided for @noReviews.
  ///
  /// In fr, this message translates to:
  /// **'Aucun avis pour le moment'**
  String get noReviews;

  /// No description provided for @beFirstToReview.
  ///
  /// In fr, this message translates to:
  /// **'Soyez le premier à donner votre avis sur ce produit'**
  String get beFirstToReview;

  /// No description provided for @writeReview.
  ///
  /// In fr, this message translates to:
  /// **'Donner mon avis'**
  String get writeReview;

  /// No description provided for @editReview.
  ///
  /// In fr, this message translates to:
  /// **'Modifier mon avis'**
  String get editReview;

  /// No description provided for @yourRating.
  ///
  /// In fr, this message translates to:
  /// **'Votre note'**
  String get yourRating;

  /// No description provided for @yourComment.
  ///
  /// In fr, this message translates to:
  /// **'Votre commentaire (optionnel)'**
  String get yourComment;

  /// No description provided for @submitReview.
  ///
  /// In fr, this message translates to:
  /// **'Publier'**
  String get submitReview;

  /// No description provided for @reviewSubmitted.
  ///
  /// In fr, this message translates to:
  /// **'Avis publié'**
  String get reviewSubmitted;

  /// No description provided for @reviewUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Avis modifié'**
  String get reviewUpdated;

  /// No description provided for @reviewDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Avis supprimé'**
  String get reviewDeleted;

  /// No description provided for @deleteReview.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer l\'avis'**
  String get deleteReview;

  /// No description provided for @deleteReviewConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cet avis ?'**
  String get deleteReviewConfirm;

  /// No description provided for @loginToReview.
  ///
  /// In fr, this message translates to:
  /// **'Connectez-vous pour laisser un avis'**
  String get loginToReview;

  /// No description provided for @verifiedPurchase.
  ///
  /// In fr, this message translates to:
  /// **'Achat vérifié'**
  String get verifiedPurchase;

  /// No description provided for @helpful.
  ///
  /// In fr, this message translates to:
  /// **'Utile'**
  String get helpful;

  /// No description provided for @notHelpful.
  ///
  /// In fr, this message translates to:
  /// **'Pas utile'**
  String get notHelpful;

  /// No description provided for @peopleFoundHelpful.
  ///
  /// In fr, this message translates to:
  /// **'{count} personne(s) ont trouvé cet avis utile'**
  String peopleFoundHelpful(int count);

  /// No description provided for @sortBy.
  ///
  /// In fr, this message translates to:
  /// **'Trier par'**
  String get sortBy;

  /// No description provided for @sortRecent.
  ///
  /// In fr, this message translates to:
  /// **'Plus récents'**
  String get sortRecent;

  /// No description provided for @sortHighest.
  ///
  /// In fr, this message translates to:
  /// **'Mieux notés'**
  String get sortHighest;

  /// No description provided for @sortLowest.
  ///
  /// In fr, this message translates to:
  /// **'Moins bien notés'**
  String get sortLowest;

  /// No description provided for @sortHelpful.
  ///
  /// In fr, this message translates to:
  /// **'Plus utiles'**
  String get sortHelpful;

  /// No description provided for @seeAllReviews.
  ///
  /// In fr, this message translates to:
  /// **'Voir tous les avis'**
  String get seeAllReviews;

  /// No description provided for @seeMoreReviews.
  ///
  /// In fr, this message translates to:
  /// **'Voir plus ({count} restant)'**
  String seeMoreReviews(int count);

  /// No description provided for @reviewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Titre de l\'avis'**
  String get reviewTitle;

  /// No description provided for @reviewTitleHint.
  ///
  /// In fr, this message translates to:
  /// **'Résumez votre expérience en quelques mots'**
  String get reviewTitleHint;

  /// No description provided for @pros.
  ///
  /// In fr, this message translates to:
  /// **'Points positifs'**
  String get pros;

  /// No description provided for @prosHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous avez aimé...'**
  String get prosHint;

  /// No description provided for @cons.
  ///
  /// In fr, this message translates to:
  /// **'Points à améliorer'**
  String get cons;

  /// No description provided for @consHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui pourrait être mieux...'**
  String get consHint;

  /// No description provided for @starExcellent.
  ///
  /// In fr, this message translates to:
  /// **'Excellent'**
  String get starExcellent;

  /// No description provided for @starGood.
  ///
  /// In fr, this message translates to:
  /// **'Bien'**
  String get starGood;

  /// No description provided for @starAverage.
  ///
  /// In fr, this message translates to:
  /// **'Correct'**
  String get starAverage;

  /// No description provided for @starPoor.
  ///
  /// In fr, this message translates to:
  /// **'Médiocre'**
  String get starPoor;

  /// No description provided for @starBad.
  ///
  /// In fr, this message translates to:
  /// **'Mauvais'**
  String get starBad;

  /// No description provided for @today.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In fr, this message translates to:
  /// **'Hier'**
  String get yesterday;

  /// No description provided for @daysAgo.
  ///
  /// In fr, this message translates to:
  /// **'jours'**
  String get daysAgo;

  /// No description provided for @promoCodePlaceholder.
  ///
  /// In fr, this message translates to:
  /// **'Entrez un code promo'**
  String get promoCodePlaceholder;

  /// No description provided for @promoApplied.
  ///
  /// In fr, this message translates to:
  /// **'Code promo appliqué : -{amount}'**
  String promoApplied(String amount);

  /// No description provided for @promoMinOrder.
  ///
  /// In fr, this message translates to:
  /// **'Commande minimum non atteinte'**
  String get promoMinOrder;

  /// No description provided for @promoExpired.
  ///
  /// In fr, this message translates to:
  /// **'Ce code promo a expiré'**
  String get promoExpired;

  /// No description provided for @promoMaxUsed.
  ///
  /// In fr, this message translates to:
  /// **'Ce code promo n\'est plus disponible'**
  String get promoMaxUsed;

  /// No description provided for @promoNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Code promo introuvable'**
  String get promoNotFound;

  /// No description provided for @discountLabel.
  ///
  /// In fr, this message translates to:
  /// **'Réduction'**
  String get discountLabel;

  /// No description provided for @removePromo.
  ///
  /// In fr, this message translates to:
  /// **'Retirer'**
  String get removePromo;

  /// No description provided for @orderTracking.
  ///
  /// In fr, this message translates to:
  /// **'Suivi de commande'**
  String get orderTracking;

  /// No description provided for @trackingOrdered.
  ///
  /// In fr, this message translates to:
  /// **'Commandé'**
  String get trackingOrdered;

  /// No description provided for @trackingConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Confirmé'**
  String get trackingConfirmed;

  /// No description provided for @trackingPreparing.
  ///
  /// In fr, this message translates to:
  /// **'En préparation'**
  String get trackingPreparing;

  /// No description provided for @trackingShipped.
  ///
  /// In fr, this message translates to:
  /// **'Expédié'**
  String get trackingShipped;

  /// No description provided for @trackingInDelivery.
  ///
  /// In fr, this message translates to:
  /// **'En livraison'**
  String get trackingInDelivery;

  /// No description provided for @trackingDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Livré'**
  String get trackingDelivered;

  /// No description provided for @noTrackingInfo.
  ///
  /// In fr, this message translates to:
  /// **'Aucune information de suivi disponible'**
  String get noTrackingInfo;

  /// No description provided for @whyChooseIMASITI.
  ///
  /// In fr, this message translates to:
  /// **'Pourquoi choisir IMASITI ?'**
  String get whyChooseIMASITI;

  /// No description provided for @dataProtection.
  ///
  /// In fr, this message translates to:
  /// **'Protection des données'**
  String get dataProtection;

  /// No description provided for @securePayment.
  ///
  /// In fr, this message translates to:
  /// **'Paiement sécurisé'**
  String get securePayment;

  /// No description provided for @deliveryWorldwide.
  ///
  /// In fr, this message translates to:
  /// **'Livraison partout au monde'**
  String get deliveryWorldwide;

  /// No description provided for @qualityMaterialsLine1.
  ///
  /// In fr, this message translates to:
  /// **'HAUTE'**
  String get qualityMaterialsLine1;

  /// No description provided for @qualityMaterialsLine2.
  ///
  /// In fr, this message translates to:
  /// **'QUALITÉ'**
  String get qualityMaterialsLine2;

  /// No description provided for @qualityMaterialsLine3.
  ///
  /// In fr, this message translates to:
  /// **'MATÉRIAUX'**
  String get qualityMaterialsLine3;

  /// No description provided for @searchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un produit…'**
  String get searchHint;

  /// No description provided for @noNewArrivals.
  ///
  /// In fr, this message translates to:
  /// **'Aucune publicité'**
  String get noNewArrivals;

  /// No description provided for @newArrivals.
  ///
  /// In fr, this message translates to:
  /// **'Publicité'**
  String get newArrivals;

  /// No description provided for @currency.
  ///
  /// In fr, this message translates to:
  /// **'Devise'**
  String get currency;

  /// No description provided for @currentCurrency.
  ///
  /// In fr, this message translates to:
  /// **'Devise actuelle'**
  String get currentCurrency;

  /// No description provided for @chooseCurrency.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une devise'**
  String get chooseCurrency;

  /// No description provided for @currencyInfoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Information'**
  String get currencyInfoTitle;

  /// No description provided for @currencyInfoBody.
  ///
  /// In fr, this message translates to:
  /// **'La devise sélectionnée sera utilisée pour afficher tous les prix dans l\'application. Les taux de conversion seront appliqués automatiquement.'**
  String get currencyInfoBody;

  /// No description provided for @currencyInfoNote.
  ///
  /// In fr, this message translates to:
  /// **'Note : Les conversions sont basées sur les taux de change en temps réel.'**
  String get currencyInfoNote;

  /// No description provided for @currencyXof.
  ///
  /// In fr, this message translates to:
  /// **'Franc CFA BCEAO'**
  String get currencyXof;

  /// No description provided for @currencyUsd.
  ///
  /// In fr, this message translates to:
  /// **'Dollar américain'**
  String get currencyUsd;

  /// No description provided for @currencyEur.
  ///
  /// In fr, this message translates to:
  /// **'Euro'**
  String get currencyEur;

  /// No description provided for @imageUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Image indisponible'**
  String get imageUnavailable;

  /// No description provided for @notificationChannelName.
  ///
  /// In fr, this message translates to:
  /// **'Notifications IMASITI'**
  String get notificationChannelName;

  /// No description provided for @notificationChannelDesc.
  ///
  /// In fr, this message translates to:
  /// **'Notifications de l\'application IMASITI'**
  String get notificationChannelDesc;

  /// No description provided for @orderConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Commande confirmée'**
  String get orderConfirmed;

  /// No description provided for @orderConfirmedBodyMultiple.
  ///
  /// In fr, this message translates to:
  /// **'Votre commande #{shortId} a été enregistrée. {count} articles, total {total}.'**
  String orderConfirmedBodyMultiple(String shortId, int count, String total);

  /// No description provided for @orderConfirmedBodySingle.
  ///
  /// In fr, this message translates to:
  /// **'Votre commande #{shortId} a été enregistrée. Total {total}.'**
  String orderConfirmedBodySingle(String shortId, String total);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
