import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    // Le AuthProvider charge déjà l'utilisateur localement dans son constructeur ou via _checkCurrentUser
    // On attend un peu pour l'effet splash, et on s'assure que le user est bien chargé dans le state
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    
    // On donne un délai minimum pour le splash screen
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    // isUserLoggedIn vérifie les prefs, mais AuthProvider met aussi à jour son état 'user'
    // On peut utiliser authProvider.user pour savoir si on est connecté (car il a été restauré)
    // Cependant, AuthProvider.isUserLoggedIn() retourne juste le booléen des prefs.
    // Pour être sûr que l'objet user est prêt pour la page d'accueil (pour afficher "Bonjour X"),
    // on peut re-vérifier isUserLoggedIn via le provider qui a déjà fait le travail de restauration.
    
    // Note: Dans AuthProvider, le constructeur lance _checkCurrentUser qui fait:
    // if (isLoggedIn) user = ...; notifyListeners();
    // Donc si on est connecté, user ne devrait pas être null à ce stade (après 3s).
    
    final isLoggedIn = await authProvider.isUserLoggedIn();

    if (mounted) {
      if (isLoggedIn) {
        Navigator.of(context).pushReplacementNamed('/');
      } else {
        Navigator.of(context).pushReplacementNamed('/connexion');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo de l'app
            Image.asset(
              'assets/icon/app_icon_bg.png',
              width: 200,
              height: 200,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 30),
            // Indicateur de chargement
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF4b1d8f)),
            ),
          ],
        ),
      ),
    );
  }
}
