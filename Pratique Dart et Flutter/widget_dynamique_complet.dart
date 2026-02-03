import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/* =========================
   MODÈLE DE DONNÉES
========================= */
class Produit {
  final String nom;
  final double prix;
  final String categorie;
  final bool enStock;
  final int quantite;

  Produit({
    required this.nom,
    required this.prix,
    required this.categorie,
    required this.enStock,
    required this.quantite,
  });
}

/* =========================
   APPLICATION
========================= */
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestion Produits',
      home: GestionProduits(),
    );
  }
}

/* =========================
   ÉCRAN PRINCIPAL
========================= */
class GestionProduits extends StatefulWidget {
  const GestionProduits({super.key});

  @override
  State<GestionProduits> createState() => _GestionProduitsState();
}

class _GestionProduitsState extends State<GestionProduits> {
  // Liste des produits
  final List<Produit> _produits = [];

  // Contrôleurs
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prixController = TextEditingController();

  // Champs formulaire
  String _categorie = 'Électronique';
  bool _enStock = true;
  double _quantite = 0;

  /* =========================
     AJOUT PRODUIT
  ========================= */
  void _ajouterProduit() {
    if (_nomController.text.isEmpty || _prixController.text.isEmpty) {
      return;
    }

    final double? prix = double.tryParse(_prixController.text);
    if (prix == null) return;

    setState(() {
      _produits.add(
        Produit(
          nom: _nomController.text,
          prix: prix,
          categorie: _categorie,
          enStock: _enStock,
          quantite: _quantite.toInt(),
        ),
      );

      // Reset formulaire
      _nomController.clear();
      _prixController.clear();
      _categorie = 'Électronique';
      _enStock = true;
      _quantite = 0;
    });
  }

  void _supprimerProduit(int index) {
    setState(() {
      _produits.removeAt(index);
    });
  }

  /* =========================
     STATISTIQUES
  ========================= */
  int get totalProduits => _produits.length;

  int get produitsEnStock => _produits.where((p) => p.enStock).length;

  double get valeurInventaire =>
      _produits.fold(0, (sum, p) => sum + (p.prix * p.quantite));

  /* =========================
     UI
  ========================= */
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion de produits'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          // STATISTIQUES
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text('Total produits : $totalProduits'),
                const SizedBox(width: 20),
                Text('En stock : $produitsEnStock'),
                const SizedBox(width: 20),
                Text(
                  'Valeur inventaire : ${valeurInventaire.toStringAsFixed(2)} \$',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const Divider(),

          // FORMULAIRE
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  controller: _nomController,
                  decoration: const InputDecoration(
                    labelText: 'Nom du produit',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _prixController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Prix',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  key: ValueKey(_categorie),
                  initialValue: _categorie,
                  items: ['Électronique', 'Vêtements', 'Alimentation']
                      .map(
                        (c) => DropdownMenuItem(
                          value: c,
                          child: Text(c),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _categorie = value!;
                    });
                  },
                  decoration: const InputDecoration(
                    labelText: 'Catégorie',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                SwitchListTile(
                  title: const Text('En stock'),
                  value: _enStock,
                  onChanged: (value) {
                    setState(() {
                      _enStock = value;
                    });
                  },
                ),
                Text('Quantité : ${_quantite.toInt()}'),
                Slider(
                  min: 0,
                  max: 100,
                  divisions: 100,
                  value: _quantite,
                  onChanged: (value) {
                    setState(() {
                      _quantite = value;
                    });
                  },
                ),
                ElevatedButton(
                  onPressed: _ajouterProduit,
                  child: const Text('Ajouter le produit'),
                ),
              ],
            ),
          ),

          const Divider(),

          // LISTE DES PRODUITS
          Expanded(
            child: ListView.builder(
              itemCount: _produits.length,
              itemBuilder: (context, index) {
                final produit = _produits[index];

                return Card(
                  child: ListTile(
                    leading: Icon(
                      Icons.circle,
                      color: produit.enStock ? Colors.green : Colors.red,
                    ),
                    title: Text(produit.nom),
                    subtitle: Text(
                      '${produit.categorie} | ${produit.prix} \$ | Qté : ${produit.quantite}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _supprimerProduit(index),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nomController.dispose();
    _prixController.dispose();
    super.dispose();
  }
}
