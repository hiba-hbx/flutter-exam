import 'package:flutter/material.dart';

class CommandesPage extends StatelessWidget {
  const CommandesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFF8FAFF), Color(0xFFE8EAF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.shopping_cart,
                  color: Colors.deepPurple,
                  size: 32,
                ),
                const SizedBox(width: 10),
                Text(
                  'Commandes',
                  style:
                      Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.bold,
                      ) ??
                      const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Expanded(
              child: ListView(
                children: const [
                  _CommandeCard(
                    num: '#001',
                    client: 'Client 1',
                    montant: '120,00 €',
                  ),
                  _CommandeCard(
                    num: '#002',
                    client: 'Client 2',
                    montant: '75,00 €',
                  ),
                  _CommandeCard(
                    num: '#003',
                    client: 'Client 3',
                    montant: '210,00 €',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CommandeCard extends StatelessWidget {
  final String num;
  final String client;
  final String montant;
  const _CommandeCard({
    required this.num,
    required this.client,
    required this.montant,
  });
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.deepPurple,
          child: Icon(Icons.receipt, color: Colors.white),
        ),
        title: Text(
          'Commande $num',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('$client - $montant'),
        trailing: IconButton(
          icon: const Icon(Icons.more_vert),
          onPressed: () {},
        ),
      ),
    );
  }
}
