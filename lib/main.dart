import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/main_screen.dart';
import 'screens/news_blog_screen.dart';
import 'screens/reel_screen.dart';
import 'screens/meme_studio_screen.dart';
import 'screens/messages_screen.dart';
import 'screens/stats_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/about_screen.dart';
import 'utils/app_localizations.dart';
import 'providers/auth_provider.dart';
import 'providers/kural_provider.dart';
import 'services/local_storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // Initialize local storage
  await LocalStorageService().init();
  
  runApp(const ThirukuralApp());
}

class ThirukuralApp extends StatefulWidget {
  const ThirukuralApp({super.key});

  @override
  State<ThirukuralApp> createState() => _ThirukuralAppState();

  static _ThirukuralAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_ThirukuralAppState>();
}

class _ThirukuralAppState extends State<ThirukuralApp> {
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('en');

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  void changeLanguage(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => KuralProvider()),
      ],
      child: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          // Initialize auth on first build
          if (!authProvider.isLoading && authProvider.user == null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              authProvider.initializeAuth();
            });
          }

          return MaterialApp(
            title: 'Thirukural',
            debugShowCheckedModeBanner: false,
            themeMode: _themeMode,
            locale: _locale,
            supportedLocales: const [
              Locale('en'),
              Locale('hi'),
              Locale('kn'),
              Locale('ta'),
            ],
            localizationsDelegates: const [
              AppLocalizationsDelegate(),
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              scaffoldBackgroundColor: const Color(0xFF1A1A1A),
              primaryColor: const Color(0xFFD4AF37),
              colorScheme: const ColorScheme.dark(
                primary: Color(0xFFD4AF37),
                secondary: Color(0xFFCDDC39),
                background: Color(0xFF1A1A1A),
                surface: Color(0xFF2A2A2A),
              ),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF1A1A1A),
                elevation: 0,
              ),
              cardTheme: CardThemeData(
                color: const Color(0xFF2A2A2A),
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
            theme: ThemeData(
              brightness: Brightness.light,
              scaffoldBackgroundColor: const Color(0xFFFFFBF0),
              primaryColor: const Color(0xFFD4AF37),
              colorScheme: const ColorScheme.light(
                primary: Color(0xFFD4AF37),
                secondary: Color(0xFFCDDC39),
                background: Color(0xFFFFFBF0),
                surface: Colors.white,
              ),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFFFFFBF0),
                elevation: 0,
                iconTheme: IconThemeData(color: Color(0xFFD4AF37)),
              ),
              cardTheme: CardThemeData(
                color: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
            initialRoute: '/',
            routes: {
              '/': (context) => const SplashScreen(),
              '/login': (context) => const LoginScreen(),
              '/signup': (context) => const SignupScreen(),
              '/main': (context) => const MainScreen(),
              '/news': (context) => const NewsBlogScreen(),
              '/reels': (context) => const ReelScreen(),
              '/memes': (context) => const MemeStudioScreen(),
              '/messages': (context) => const MessagesScreen(),
              '/stats': (context) => const StatsScreen(),
              '/favorites': (context) => const FavoritesScreen(),
              '/edit_profile': (context) => const EditProfileScreen(),
              '/about': (context) => const AboutScreen(),
            },
          );
        },
      ),
    );
  }
}
