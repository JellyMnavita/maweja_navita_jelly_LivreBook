import 'package:bookhub/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import '../widgets/navigation_bar.dart';
import 'package:provider/provider.dart';

class AccueilPage extends StatelessWidget {
  const AccueilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BookHub'),
        backgroundColor: const Color(0xFF4b1d8f),
      ),
      bottomNavigationBar: const CustomNavigationBar(currentRoute: '/'),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/connexion.jpeg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.8),
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                bool isMobile = constraints.maxWidth < 768;
                return Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Container(
                      constraints: BoxConstraints(maxWidth: isMobile ? 500 : 1200),
                      child: Column(
                        children: [
                          Consumer<AuthProvider>(
                            builder: (context, auth, _) {
                              if (auth.user != null) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 20),
                                  child: Text(
                                    'Bienvenue ${auth.user!.fullName} !',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: isMobile ? 24 : 32,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFFF59E0B),
                                    ),
                                  ),
                                );
                              }
                              return const SizedBox.shrink();
                            },
                          ),
                          isMobile
                              ? Column(
                                  children: [
                                    // Logo de l'app
                                    Container(
                                      height: 150,
                                      padding: const EdgeInsets.symmetric(vertical: 20),
                                      child: Image.asset(
                                        'assets/icon/app_icon.png',
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    Container(
                                      height: 300,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        image: const DecorationImage(
                                          image: AssetImage('assets/images/accueil.jpeg'),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 30),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Explore, apprends et grandis grâce à des livres faits pour toi ici sur BookHub',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: isMobile ? 24 : 32,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 20),
                                        Text(
                                          'Découvrez notre sélection de livres et commandez en ligne.',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: isMobile ? 16 : 18,
                                            fontWeight: FontWeight.w400,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 40),
                                        SizedBox(
                                          width: double.infinity,
                                          child: ElevatedButton(
                                            onPressed: () {
                                              Navigator.pushNamed(context, '/articles');
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: const Color(0xFF9b5de5),
                                              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                                            ),
                                            child: const Text(
                                              'Acheter un livre',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w500,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 30),
                                        Text(
                                          'Lire des livres, Lire délivre',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: isMobile ? 14 : 16,
                                            fontWeight: FontWeight.w500,
                                            fontStyle: FontStyle.italic,
                                            color: const Color(0xFF9b5de5),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 40),
                                    Consumer<AuthProvider>(
                                      builder: (context, auth, _) {
                                        if (auth.user != null) {
                                          return const SizedBox.shrink();
                                        }
                                        return Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Expanded(
                                                  child: ElevatedButton(
                                                    onPressed: () {
                                                      Navigator.pushNamed(context, '/connexion');
                                                    },
                                                    style: ElevatedButton.styleFrom(
                                                      backgroundColor: const Color(0xFF4b1d8f),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(12),
                                                      ),
                                                      elevation: 5,
                                                    ),
                                                    child: const Text(
                                                      'Se connecter',
                                                      style: TextStyle(
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: 16,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                Expanded(
                                                  child: ElevatedButton(
                                                    onPressed: () {
                                                      Navigator.pushNamed(context, '/inscription');
                                                    },
                                                    style: ElevatedButton.styleFrom(
                                                      backgroundColor: const Color(0xFF9b5de5),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(12),
                                                      ),
                                                      elevation: 5,
                                                    ),
                                                    child: const Text(
                                                      'S\'inscrire',
                                                      style: TextStyle(
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: 16,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 20),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                const Text(
                                                  'Pas encore de compte ? ',
                                                  style: TextStyle(color: Colors.white),
                                                ),
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.pushNamed(context, '/inscription');
                                                  },
                                                  child: const Text(
                                                    'S\'inscrire',
                                                    style: TextStyle(
                                                      color: Color(0xFF9b5de5),
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                                  ],
                                )
                              : Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Column(
                                        children: [
                                          // Logo de l'app
                                          Container(
                                            height: 150,
                                            padding: const EdgeInsets.symmetric(vertical: 20),
                                            child: Image.asset(
                                              'assets/icon/app_icon.png',
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                          const SizedBox(height: 20),
                                          Container(
                                            height: 400,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(10),
                                              image: const DecorationImage(
                                                image: AssetImage('assets/images/accueil.jpeg'),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 30),
                                    Expanded(
                                      flex: 1,
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Explore, apprends et grandis grâce à des livres faits pour toi ici sur BookHub',
                                            style: TextStyle(
                                              fontSize: 32,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.white,
                                            ),
                                          ),
                                          const SizedBox(height: 20),
                                          const Text(
                                            'Découvrez notre sélection de livres et commandez en ligne.',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w400,
                                              color: Colors.white,
                                            ),
                                          ),
                                          const SizedBox(height: 40),
                                          ElevatedButton(
                                            onPressed: () {
                                              Navigator.pushNamed(context, '/articles');
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: const Color(0xFF9b5de5),
                                              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                                            ),
                                            child: const Text(
                                              'Acheter un ou plusieurs livres',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w500,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 30),
                                          const Text(
                                            'Lire des livres, Lire délivre',
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              fontStyle: FontStyle.italic,
                                              color: Color(0xFF8B5CF6),
                                            ),
                                          ),
                                          const SizedBox(height: 40),
                                          Consumer<AuthProvider>(
                                            builder: (context, auth, _) {
                                              if (auth.user != null) {
                                                return const SizedBox.shrink();
                                              }
                                              return Column(
                                                children: [
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Expanded(
                                                        child: ElevatedButton(
                                                          onPressed: () {
                                                            Navigator.pushNamed(context, '/connexion');
                                                          },
                                                          style: ElevatedButton.styleFrom(
                                                            backgroundColor: const Color(0xFF4b1d8f),
                                                            shape: RoundedRectangleBorder(
                                                              borderRadius: BorderRadius.circular(12),
                                                            ),
                                                            elevation: 5,
                                                          ),
                                                          child: const Text(
                                                            'Se connecter',
                                                            style: TextStyle(
                                                              fontWeight: FontWeight.bold,
                                                              fontSize: 16,
                                                              color: Colors.white,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox(width: 10),
                                                      Expanded(
                                                        child: ElevatedButton(
                                                          onPressed: () {
                                                            Navigator.pushNamed(context, '/inscription');
                                                          },
                                                          style: ElevatedButton.styleFrom(
                                                            backgroundColor: const Color(0xFF9b5de5),
                                                            shape: RoundedRectangleBorder(
                                                              borderRadius: BorderRadius.circular(12),
                                                            ),
                                                            elevation: 5,
                                                          ),
                                                          child: const Text(
                                                            'S\'inscrire',
                                                            style: TextStyle(
                                                              fontWeight: FontWeight.bold,
                                                              fontSize: 16,
                                                              color: Colors.white,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 20),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      const Text(
                                                        'Pas encore de compte ? ',
                                                        style: TextStyle(color: Colors.white),
                                                      ),
                                                      TextButton(
                                                        onPressed: () {
                                                          Navigator.pushNamed(context, '/inscription');
                                                        },
                                                        child: const Text(
                                                          'S\'inscrire',
                                                          style: TextStyle(
                                                            color: Color(0xFF9b5de5),
                                                            fontWeight: FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
