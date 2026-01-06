import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'view/splash_screen_page.dart';
import 'view/accueil_page.dart';
import 'view/mode_connexion_page.dart';
import 'view/inscription_page.dart';
import 'view/connexion_page.dart';
import 'view/articles_page.dart';
import 'view/book_crud_page.dart';
import 'view/cart_page.dart';
import 'view/orders_page.dart';
import 'view/stats_page.dart';
import 'view/fermeture_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: MaterialApp(
        title: 'BookHub',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: const Color(0xFF4b1d8f), // Violet foncé
          scaffoldBackgroundColor: Colors.white, // Blanc
          fontFamily: GoogleFonts.poppins().fontFamily,
          appBarTheme: AppBarTheme(
            backgroundColor: const Color(0xFF4b1d8f),
            foregroundColor: Colors.white,
            titleTextStyle: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF9b5de5), // Violet clair
              foregroundColor: Colors.white,
              textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
            ),
          ),
          textTheme: GoogleFonts.poppinsTextTheme().copyWith(
            bodyLarge: GoogleFonts.poppins(color: const Color(0xFF1F2937), fontWeight: FontWeight.w400),
            bodyMedium: GoogleFonts.poppins(color: const Color(0xFF1F2937), fontWeight: FontWeight.w400),
            headlineLarge: GoogleFonts.poppins(color: const Color(0xFF1F2937), fontWeight: FontWeight.w700),
            headlineMedium: GoogleFonts.poppins(color: const Color(0xFF1F2937), fontWeight: FontWeight.w600),
          ),
        ),
        initialRoute: '/splash',
        routes: {
          '/splash': (context) => const SplashScreenPage(),
          '/': (context) => AccueilPage(),
          '/mode-connexion': (context) => ModeConnexionPage(),
          '/inscription': (context) => InscriptionPage(),
          '/connexion': (context) => ConnexionPage(),
          '/articles': (context) => ArticlesPage(),
          '/books': (context) => BookCrudPage(),
          '/cart': (context) => CartPage(),
          '/orders': (context) => OrdersPage(),
          '/stats': (context) => StatsPage(),
          '/fermeture': (context) => FermeturePage(),
        },
      ),
    );
  }
}