import 'package:flutter/material.dart';

import '../../gen_l10n/app_localizations.dart';

/// Retourne un message d'erreur professionnel et lisible pour l'utilisateur.
/// Jamais de messages techniques (ex: AuthApiException, stack traces).
String userFriendlyErrorMessage(BuildContext context, Object error) {
  final l10n = AppLocalizations.of(context)!;
  final s = error.toString().toLowerCase();

  // Connexion annulée (géré séparément dans les catch)
  if (s.contains('usercanceledauth') || s.contains('connexion annulée')) {
    return l10n.connectionCancelled;
  }

  // Erreurs d'authentification Supabase
  if (s.contains('invalid') && (s.contains('credential') || s.contains('login'))) {
    return l10n.errorInvalidCredentials;
  }
  if (s.contains('email_not_confirmed') || s.contains('email not confirmed')) {
    return l10n.errorEmailNotConfirmed;
  }
  if (s.contains('user_already_registered') ||
      s.contains('already registered') ||
      s.contains('already exists') ||
      s.contains('duplicate')) {
    return l10n.errorEmailAlreadyRegistered;
  }
  if (s.contains('invalid') && (s.contains('token') || s.contains('otp') || s.contains('recovery'))) {
    return l10n.errorInvalidResetToken;
  }
  if (s.contains('password') && (s.contains('weak') || s.contains('short') || s.contains('minimum'))) {
    return l10n.errorWeakPassword;
  }
  if (s.contains('invalid') && s.contains('email')) {
    return l10n.errorInvalidEmail;
  }

  // Erreurs réseau
  if (s.contains('timed out') || s.contains('operation timed out')) {
    return l10n.errorTimeout;
  }
  if (s.contains('socketexception') ||
      s.contains('connection refused') ||
      s.contains('network') ||
      s.contains('connection')) {
    return l10n.errorConnection;
  }

  // Erreur serveur
  if (s.contains('500') || s.contains('server')) {
    return l10n.errorGeneric;
  }

  // Par défaut : message générique professionnel
  return l10n.errorGeneric;
}
