// drug_zaslon.dart
import 'package:flutter/material.dart';

class DrugZaslon extends StatefulWidget {
  const DrugZaslon({super.key});

  @override
  State<DrugZaslon> createState() => _DrugZaslonState();
}

class _DrugZaslonState extends State<DrugZaslon> {
  // Stanje, ki določa, kateri seznam je prikazan
  bool pokaziPrebrane = true;

  // Seznam knjig, ki se trenutno premikajo (za animacijo kljukice)
  final Set<Map<String, String>> _knjigeVPremikanju = {};

  // Podatki za oba seznama
  List<Map<String, String>> prebraneKnjige = [
    {'naslov': 'Mali princ', 'avtor': 'Antoine de Saint-Exupéry', 'žanr': 'Otroška literatura'},
    {'naslov': 'Harry Potter in kamen modrosti', 'avtor': 'J.K. Rowling', 'žanr': 'Fantastika'},
    {'naslov': 'Alkimist', 'avtor': 'Paulo Coelho', 'žanr': 'Filozofski roman'},
  ];

  List<Map<String, String>> seznamZelja = [
    {'naslov': '1984', 'avtor': 'George Orwell', 'žanr': 'Distopični roman'},
    {'naslov': 'Don Kihot', 'avtor': 'Miguel de Cervantes', 'žanr': 'Klasični roman'},
    {'naslov': 'Sapiens: Kratka zgodovina človeštva', 'avtor': 'Yuval Noah Harari', 'žanr': 'Zgodovina/Poljudna znanost'},
  ];

  @override
  Widget build(BuildContext context) {
    // Izbira trenutnega seznama glede na stanje
    final trenutniSeznam = pokaziPrebrane ? prebraneKnjige : seznamZelja;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Moj seznam knjig'),
      ),
      body: Column(
        children: [
          // Gumba za preklapljanje med seznami
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      pokaziPrebrane = true;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: pokaziPrebrane ? Theme.of(context).colorScheme.primaryContainer : null,
                    foregroundColor: pokaziPrebrane ? Theme.of(context).colorScheme.onPrimaryContainer : null,
                  ),
                  child: const Text('Prebrane knjige'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      pokaziPrebrane = false;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: !pokaziPrebrane ? Theme.of(context).colorScheme.primaryContainer : null,
                    foregroundColor: !pokaziPrebrane ? Theme.of(context).colorScheme.onPrimaryContainer : null,
                  ),
                  child: const Text('Seznam želja'),
                ),
              ],
            ),
          ),
          // Prikaz seznama
          Expanded(
            child: ListView.builder(
              itemCount: trenutniSeznam.length,
              itemBuilder: (context, index) {
                final bool sePremika = _knjigeVPremikanju.contains(trenutniSeznam[index]);

                return ListTile(
                  leading: Icon(pokaziPrebrane ? Icons.check_circle : Icons.favorite),
                  title: Text(trenutniSeznam[index]['naslov']!),
                  subtitle: Text('${trenutniSeznam[index]['avtor']!} | ${trenutniSeznam[index]['žanr']!}'),
                  trailing: !pokaziPrebrane
                      ? (sePremika
                          ? const SizedBox(
                              width: 48,
                              height: 48,
                              child: Icon(Icons.check_circle, color: Colors.green),
                            )
                          : IconButton(
                              onPressed: () async {
                                final knjiga = trenutniSeznam[index];
                                setState(() {
                                  _knjigeVPremikanju.add(knjiga);
                                });

                                // Kratek premor, da se pokaže zelena kljukica
                                await Future.delayed(const Duration(milliseconds: 600));

                                if (mounted) {
                                  setState(() {
                                    _knjigeVPremikanju.remove(knjiga);
                                    seznamZelja.remove(knjiga);
                                    prebraneKnjige.add(knjiga);
                                  });
                                }
                              },
                              icon: const Icon(Icons.check_circle, color: Colors.grey),
                              tooltip: 'Označi kot prebrano',
                            ))
                      : null,
                );
              },
            ),
          ),
          // Spodnja vrstica z gumbi
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton.filledTonal(
                  onPressed: () {
                    // Tu bo prišlo iskanje
                  },
                  icon: const Icon(Icons.search),
                  tooltip: 'Išči',
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Nazaj'),
                ),
                IconButton.filledTonal(
                  onPressed: () {
                    // Tu bo prišlo dodajanje
                  },
                  icon: const Icon(Icons.add),
                  tooltip: 'Dodaj knjigo',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
