import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:colways/gen_l10n/app_localizations.dart';
import 'core/config/supabase_config.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'core/providers/theme_mode_provider.dart';
import 'core/utils/app_logger.dart';
import 'features/notifications/data/local_notification_service.dart';
import 'features/auth/presentation/widgets/session_expiration_listener.dart';
import 'features/notifications/presentation/widgets/in_app_notification_banner.dart';
import 'features/notifications/presentation/widgets/notification_realtime_listener.dart';
import 'core/realtime/catalog_realtime_listener.dart';
import 'core/widgets/connectivity_gate.dart';
import 'firebase_options.dart';

/// Push reçu en arrière-plan ou app tuée : le système affiche la notification
/// automatiquement (payload FCM avec "notification"). On initialise Firebase pour le SDK.
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Verrouiller l'app en mode portrait uniquement
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  // Gestion globale des erreurs Flutter (crash non capturés)
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    if (!kDebugMode) {
      AppLogger.error(
        'FlutterError',
        details.exceptionAsString(),
        details.exception,
        details.stack ?? StackTrace.current,
      );
    }
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    if (!kDebugMode) {
      AppLogger.error('Zone', error.toString(), error, stack);
    }
    return false; // laisser l'erreur se propager
  };

  // Initialisation Firebase — non bloquante si indisponible (ex. simulateur sans GoogleServices)
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    await LocalNotificationService.initialize();
  } catch (e, st) {
    // Firebase est optionnel (notifications push). L'app reste fonctionnelle sans lui.
    // L'erreur est remontée en debug pour faciliter le diagnostic.
    if (kDebugMode) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: e,
          stack: st,
          library: 'Firebase',
          context: ErrorDescription('Initialisation Firebase échouée — notifications push désactivées'),
        ),
      );
    }
  }

  await Supabase.initialize(
    url: SupabaseConfig.urlSafe,
    anonKey: SupabaseConfig.anonKeySafe,
  );
  runApp(
    const ProviderScope(
      child: ColwaysApp(),
    ),
  );
}

class ColwaysApp extends ConsumerStatefulWidget {
  const ColwaysApp({super.key});

  @override
  ConsumerState<ColwaysApp> createState() => _ColwaysAppState();
}

class _ColwaysAppState extends ConsumerState<ColwaysApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(themeModeProvider.notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final router = ref.watch(goRouterProvider);
    return MaterialApp.router(
      title: 'IMASITI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      locale: const Locale('fr'),
      localizationsDelegates: [
        ...AppLocalizations.localizationsDelegates,
        CountryLocalizations.delegate,
      ],
      supportedLocales: const [Locale('fr')],
      routerConfig: router,
      builder: (context, child) {
        final theme = Theme.of(context);
        final textStyle = theme.textTheme.bodyLarge ??
            theme.textTheme.bodyMedium ??
            const TextStyle(fontSize: 16);
        return DefaultTextStyle(
          style: textStyle,
          child: ConnectivityGate(
            child: SessionExpirationListener(
              child: NotificationRealtimeListener(
                child: CatalogRealtimeListener(
                  child: InAppNotificationBanner(
                    child: child ?? const SizedBox.shrink(),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
