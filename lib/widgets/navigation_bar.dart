import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class CustomNavigationBar extends StatelessWidget {
  final String currentRoute;

  const CustomNavigationBar({super.key, required this.currentRoute});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, auth, _) {
        final isLoggedIn = auth.user != null;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: const BoxDecoration(
            color: Color(0xFF8B5CF6),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildNavItem(context, 'Accueil', '/', Icons.home),
              _buildNavItem(context, 'Articles', '/articles', Icons.book),
              if (isLoggedIn) _buildNavItem(context, 'Mes Livres', '/books', Icons.library_books),
              if (isLoggedIn) _buildNavItem(context, 'Panier', '/cart', Icons.shopping_cart),
              if (isLoggedIn) _buildNavItem(context, 'Commandes', '/orders', Icons.receipt),
              if (!isLoggedIn) ...[
                _buildNavItem(context, 'Inscription', '/inscription', Icons.person_add),
                _buildNavItem(context, 'Connexion', '/connexion', Icons.login),
              ] else ...[
                _buildLogoutItem(context),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildNavItem(BuildContext context, String title, String route, IconData icon) {
    bool isActive = currentRoute == route;
    return GestureDetector(
      onTap: () {
        if (currentRoute != route) {
          Navigator.pushNamed(context, route);
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? const Color(0xFFF59E0B) : Colors.white,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              color: isActive ? const Color(0xFFF59E0B) : Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutItem(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final auth = Provider.of<AuthProvider>(context, listen: false);
        await auth.logout();
        Navigator.pushReplacementNamed(context, '/connexion');
      },
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.logout,
            color: Colors.white,
            size: 24,
          ),
          SizedBox(height: 4),
          Text(
            'Déconnexion',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
