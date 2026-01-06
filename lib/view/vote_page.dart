import 'package:flutter/material.dart';

class VotePage extends StatefulWidget {
  const VotePage({super.key});

  @override
  _VotePageState createState() => _VotePageState();
}

class _VotePageState extends State<VotePage> {
  String? selectedCandidate;
  List<Map<String, String>> candidates = [
    {'name': 'L\'art subtil de s\'en foutre', 'image': 'Couverture A'},
    {'name': 'Système 1, Système 2 - Les deux vitesses de pensée', 'image': 'Couverture B'},
    {'name': 'Les 48 lois du pouvoir', 'image': 'Couverture C'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vote'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () {
              Navigator.pushNamed(context, '/stats');
            },
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 768;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Choisissez votre livre préféré',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: isMobile ? 18 : 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 30),
                isMobile
                    ? Column(
                        children: candidates.map((candidate) => 
                          Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(bottom: 20),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedCandidate = candidate['name'];
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: selectedCandidate == candidate['name'] 
                                      ? const Color(0xFFF59E0B) 
                                      : const Color(0xFF8B5CF6),
                                    width: 3,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 80,
                                      width: 60,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        image: DecorationImage(
                                          image: AssetImage('assets/images/${candidate['image']!.toLowerCase().replaceAll(' ', '_')}.jpeg'),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 15),
                                    Expanded(
                                      child: Text(
                                        candidate['name']!,
                                        style: const TextStyle(
                                          color: Color(0xFF1F2937),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ).toList(),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: candidates.map((candidate) => 
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedCandidate = candidate['name'];
                              });
                            },
                            child: Container(
                              width: 150,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: selectedCandidate == candidate['name'] 
                                    ? const Color(0xFFF59E0B) 
                                    : const Color(0xFF8B5CF6),
                                  width: 3,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    height: 150,
                                    width: 120,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      image: DecorationImage(
                                        image: AssetImage('assets/images/${candidate['image']!.toLowerCase().replaceAll(' ', '_')}.jpeg'),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    candidate['name']!,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Color(0xFF1F2937),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ).toList(),
                      ),
                const SizedBox(height: 30),
                SizedBox(
                  width: isMobile ? double.infinity : 200,
                  child: ElevatedButton(
                    onPressed: selectedCandidate != null ? () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text(
                            'Vote enregistré',
                            style: TextStyle(color: Color(0xFF1F2937)),
                          ),
                          content: Text(
                            'Votre vote pour $selectedCandidate a été enregistré',
                            style: const TextStyle(color: Color(0xFF1F2937)),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                                Navigator.pushNamed(context, '/fermeture');
                              },
                              child: const Text(
                                'OK',
                                style: TextStyle(color: Color(0xFFF59E0B)),
                              ),
                            ),
                          ],
                        ),
                      );
                    } : null,
                    child: const Text('Voter'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}