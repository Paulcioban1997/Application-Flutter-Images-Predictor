import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: '/',
    routes: {
      '/': (context) => const ConnectionPage(),
      '/produitlist': (context) => const ProduitListPage(),
      '/cartsummary': (context) => const CartSummaryPage(),
    },
  ));
}

class Produit {
  String nom;
  double prix;
  String categorie;
  String image;
  bool estSelectionne;
  int quantite;

  Produit({
    required this.nom,
    required this.prix,
    required this.categorie,
    required this.image,
    this.estSelectionne = false,
    this.quantite = 1,
  });
}

class ConnectionPage extends StatefulWidget {
  const ConnectionPage({Key? key}) : super(key: key);

  @override
  State<ConnectionPage> createState() => _ConnectionPageState();
}

class _ConnectionPageState extends State<ConnectionPage> {
  final TextEditingController userController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  String user = "";
  String pass = "";
  String message = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion de panier d\'achat'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16.0),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Profil',
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16.0),
                TextField(
                  controller: userController,
                  decoration: const InputDecoration(
                    labelText: 'Nom d\'utilisateur',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16.0),
                TextField(
                  controller: passController,
                  decoration: const InputDecoration(
                    labelText: 'Mot de passe',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                  obscureText: true,
                  keyboardType: TextInputType.visiblePassword,
                ),
                const SizedBox(height: 16.0),
                ElevatedButton(
                  child: const Text('Se connecter'),
                  onPressed: () {
                    setState(() {
                      user = userController.text;
                      pass = passController.text;
                    });
                    Navigator.pushNamed(context, '/produitlist');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    userController.dispose();
    passController.dispose();
    super.dispose();
  }
}

class ProduitListPage extends StatefulWidget {
  const ProduitListPage({Key? key}) : super(key: key);

  @override
  State<ProduitListPage> createState() => _ProduitListPageState();
}

class _ProduitListPageState extends State<ProduitListPage> {
  List<Produit> produits = [
    Produit(
        nom: 'Samsung Galaxy S26 Ultra 5G',
        prix: 1920.99,
        categorie: 'Electronique',
        image:
            'https://encrypted-tbn1.gstatic.com/shopping?q=tbn:ANd9GcQuUTE9RmmXyahwT5dzmtuJJq-tp53EJ-LV1WqkEJDWThX31LAuC03eHZBj6cOr3RprnYcDsguzzXDgYizUtdx4P3_nMRyLxaRCQoII_KVN&usqp=CAc'),
    Produit(
        nom: 'Alienware M18 R2',
        prix: 1999.99,
        categorie: 'Electronique',
        image:
            'https://encrypted-tbn1.gstatic.com/shopping?q=tbn:ANd9GcRNYhmH1B5JNlf4moccA7YdTgzPB1lhR8ePJgK7DwcWgM8rW1NOB031MM_z7Suwg0aD1vc7Tt40IGXpnQIoy3OabRnLWoBMj9Ex1NjwuwaN91w6UvoXwu11x-2l&usqp=CAc'),
    Produit(
        nom: 'Lamborghini URUS Mansory 2026',
        prix: 279999.99,
        categorie: 'Automobile',
        image:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQgZaWWmOAIt4Xi7YgaNcenFYrXPxR07tuQ60JnxsBTa9_PBOG07FqJCe8vbvxhL-hWx4rxmDQyiidgJJAzh6hckCKI-sG9VeGvX7nEdDMzD2lKgrE76FxGQK2x&s=3'),
    Produit(
        nom: 'Boeing 747-8 Intercontinental',
        prix: 18000000.0,
        categorie: 'Avion',
        image:
            'https://thetravelersclub.boardingarea.com/wp-content/uploads/2018/08/te%CC%81le%CC%81chargement.jpeg'),
    Produit(
        nom: 'Meta AI Glasses',
        prix: 369.99,
        categorie: 'Electronique',
        image:
            'https://encrypted-tbn3.gstatic.com/shopping?q=tbn:ANd9GcRvWTfwjkKpYEZIN915oKrE9gbNsw-c99JCDkrxnLqWtnKMrhlwAsoT2AR9d49iXvEVSEbPdsNudZCoJ7DjERADtMGwSdVhRnePmT8M8NHLTslsODtbBrFdnzGZNmhZtuhIsOXZpA&usqp=CAc'),
    Produit(
        nom: 'Bugatti Chiron Ultra Sport 2026',
        prix: 3900000.0,
        categorie: 'Automobile',
        image:
            'https://bmshop.com.au/wp-content/uploads/2026/01/Bugatti-Chiron-Super-Sport-2026.webp'),
    Produit(
        nom: 'Apple Vision Pro 2',
        prix: 1599.99,
        categorie: 'Electronique',
        image:
            'https://www.apple.com/v/apple-vision-pro/i/images/specs/hero__cvgr5aj1ttsi_large_2x.jpg'),
    Produit(
        nom: 'Ferrari SF90 Stradale',
        prix: 507000.0,
        categorie: 'Automobile',
        image:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKNtyuz0PPa0ordfqmgMhBDi11U4Jh1gYCLNzO6H2gsgpxY3aaZ6tlu3nr_wZ0ZAK0LYlI8oz8ZDQRXAbhp-Ocwu9h2biwcO0ySQBEXosyXVvFKxceop6uzg&s=3'),
    Produit(
        nom: 'Airbus A380',
        prix: 445600000.0,
        categorie: 'Avion',
        image:
            'https://upload.wikimedia.org/wikipedia/commons/thumb/0/09/A6-EDY_A380_Emirates_31_jan_2013_jfk_%288442269364%29_%28cropped%29.jpg/500px-A6-EDY_A380_Emirates_31_jan_2013_jfk_%288442269364%29_%28cropped%29.jpg'),
    Produit(
        nom: 'PlayStation 6',
        prix: 599.99,
        categorie: 'Electronique',
        image:
            'https://scontent.fymq2-1.fna.fbcdn.net/v/t39.30808-6/505471578_122179381538322859_6532285672614418383_n.jpg?stp=dst-jpg_s640x640_tt6&_nc_cat=108&ccb=1-7&_nc_sid=833d8c&_nc_ohc=CWsB6IqtFmQQ7kNvwHVQru-&_nc_oc=AdmKkOTtUgTG2TmDs7FVGrzjW1cOcCSa84D1xzroEtHU1uW09DmpuJ-4WNSMnoK98Lk&_nc_zt=23&_nc_ht=scontent.fymq2-1.fna&_nc_gid=GDVtcf86ekxpwmbWf5u1Zg&oh=00_Afq5iCduX1Jpwone0x_9tn5a883RrleCoFsXKY5z2rb-3Q&oe=6971A848'),
    Produit(
        nom: 'Porsche 911 GT3 RS',
        prix: 223800.0,
        categorie: 'Automobile',
        image:
            'https://www.manthey-racing.com/sites/default/files/styles/header/public/2024-11/100991_Manthey-Porsche-992-GT3RSMR_32.jpg.webp?itok=kzTC4lXL'),
    Produit(
        nom: 'Boeing 777X',
        prix: 442000000.0,
        categorie: 'Avion',
        image:
            'https://www.ainonline.com/cdn-cgi/image/width=3840,format=webp,quality=95/https://backend.ainonline.com/sites/default/files/styles/fpsc_1200x630/public/2025-11/r6dm3956.jpg?h=ec041e41&itok=HTf2t3-Q'),
    Produit(
        nom: 'Hoodie Crew Neck',
        prix: 20.99,
        categorie: 'Vetements',
        image:
            'https://encrypted-tbn2.gstatic.com/shopping?q=tbn:ANd9GcTQFI2oT5uTfdsTph-wyts3aLOglwxRL5gsx1FVSbmQoKyoyjDj3hEzF1OfFsR-Xqy6mHPh1BF0ydTd1OEOSJAGTr6v6IFKQ7PGT_ZsNs3GX8rYM7Cp48psOm-qzbrZEQ_LXMZnbBXrGw&usqp=CAc'),
    Produit(
        nom: 'Blue Jeans',
        prix: 40.99,
        categorie: 'Vetements',
        image:
            'https://xcdn.next.co.uk/common/items/default/default/itemimages/3_4Ratio/product/lge/206781s.jpg?im=Resize,width=750'),
    Produit(
        nom: 'T-Shirt',
        prix: 10.99,
        categorie: 'Vetements',
        image:
            'https://gabryelle.ca/cdn/shop/files/t_shirt_homme_noir_7.jpg?v=1730926758&width=1200'),
    Produit(
        nom: 'Yeezy 450',
        prix: 450.99,
        categorie: 'Chaussures',
        image:
            'https://preview.redd.it/key52j65ctl61.jpg?width=1080&crop=smart&auto=webp&s=587129e716c0583830fd603b667981d26c64a4d5'),
    Produit(
        nom: 'Sandales Louis Vuitton',
        prix: 549.99,
        categorie: 'Chaussures',
        image:
            'https://images.vestiairecollective.com/images/resized/w=768,q=75,f=auto,/produit/sandales-louis-vuitton-en-toile-noir-43729633-1_4.jpg'),
    Produit(
        nom: 'Bottes Timberland',
        prix: 80.99,
        categorie: 'Chaussures',
        image:
            'https://assets.brownsshoes.com/2400x2181/filters:no_upscale(1):format(webp)/images/catalog2024/214866_1.jpg'),
    Produit(
        nom: 'Talons Haut Femmes Christian Louboutin',
        prix: 699.99,
        categorie: 'Chaussures',
        image:
            'https://us.christianlouboutin.com/media/catalog/product/cache/c8e9b72c512eaa31cd76a11d9f425a9e/3/1/3191411bk01-3191411bk01-main_image-ecommerce-christianlouboutin-kate-3191411_bk01_1_1200x1200.jpg'),
    Produit(
        nom: 'Mocassins Minelli',
        prix: 65.99,
        categorie: 'Chaussures',
        image: 'https://i.ebayimg.com/images/g/~cUAAOSw~9xlu3wo/s-l1600.webp'),
    Produit(
        nom: 'Pantoufles: La Vie En Rose',
        prix: 55.99,
        categorie: 'Chaussures',
        image:
            'https://www.lavieenrose.com/cdn-cgi/image/width=85,height=117,format=auto,fit=crop/globalassets/4---pictures/pictures-23s1/beachwear--accessories/40700249_60024_camp.jpg'),
    Produit(
        nom: 'Lunettes de Soleil New Look',
        prix: 150.99,
        categorie: 'Accessoires',
        image:
            'https://www.newlook.ca/cdn/shop/files/3070101070_2.jpg?v=1754600268&width=1400'),
    Produit(
        nom: 'Sac à main Prada en Cuir Saffiano',
        prix: 4000.99,
        categorie: 'Accessoires',
        image:
            'https://encrypted-tbn3.gstatic.com/shopping?q=tbn:ANd9GcT1sUdn_Z69o9ns6xZRZq_NSg6MDgzJ42uzNQb5AKLN6Oh87hEc6Oy1cxCcP8Ty7kFnglHv23Gfr5uKAwVaTLisJB5IUYgxbLLekedxbQGDAY28htovgN-IJEFlPHALILDuqnSt2Xs&usqp=CAc'),
    Produit(
        nom: 'Ceinture Trendhim',
        prix: 50.99,
        categorie: 'Accessoires',
        image:
            'https://eu-images.contentstack.com/v3/assets/blt7dcd2cfbc90d45de/blt06bef9cde24543cd/60dc0b720bc1b20fa6bac693/Bosswik_6-1_copy_5.jpg?format=pjpg&auto=webp&quality=75%2C90&width=750'),
    Produit(
        nom: 'Chapeau Le Chapelier',
        prix: 30.99,
        categorie: 'Accessoires',
        image:
            'https://lechapelier.ca/cdn/shop/files/Evolve_rouille-4.jpg?v=1747597867&width=600'),
    Produit(
        nom: 'Foulard Burberry',
        prix: 795.99,
        categorie: 'Accessoires',
        image:
            'https://www.net-a-porter.com/variants/images/1647597326566585/in/w2000_q60.jpg'),
    Produit(
        nom: 'Gants Ice Trax',
        prix: 35.99,
        categorie: 'Accessoires',
        image:
            'https://icetrax.ca/cdn/shop/files/81p0dnilpIL._AC_SL1500_1200x.jpg?v=1699240620'),
    Produit(
        nom: 'Montre Philippe Patek',
        prix: 150000.99,
        categorie: 'Accessoires',
        image:
            'https://cdn.shopify.com/s/files/1/0278/9723/3501/files/Patek-Philippe-Titanium-OW-2_679b0032-ddf3-4a05-9f2e-bcb99e7b3f8b_2048x2048.jpg?v=1714589311'),
    Produit(
        nom: 'Bijoux: Chaine Versace',
        prix: 1450.00,
        categorie: 'Accessoires',
        image:
            'https://www.versace.com/dw/image/v2/BGWN_PRD/on/demandware.static/-/Sites-ver-master-catalog/default/dwc2baaf55/original/90_1016378-1A00620_4J390_22_IconNecklace-Necklaces-Versace-online-store_0_3.jpg?sw=850&q=85&strip=true'),
    Produit(
        nom: 'Sac à dos Prada',
        prix: 315.99,
        categorie: 'Accessoires',
        image:
            'https://encrypted-tbn3.gstatic.com/shopping?q=tbn:ANd9GcSK9sEEj7IkPSgu7ShGY1IuKrETKvXvNyK6CRYnzakfysuwV7rTjMQAoncDgaOW-w9317UKeFYTSVbS15jXo9biFxyG2Jtt9N6I3frBW-k95iyoHtEhCWpPw6nCfPVYFArAQJeGDg&usqp=CAc'),
    Produit(
        nom: 'Valise',
        prix: 150.99,
        categorie: 'Accessoires',
        image:
            'https://media-www.canadiantire.ca/product/playing/camping/backpacks-luggage-accessories/0760860/outbound-3-piecea-hard-spinnera-luggage-set-grey-and-blue-32f5f93b-9ed0-4f16-b296-82fb7def7c83-jpgrendition.jpg?imdensity=1&imwidth=1244&impolicy=gZoom'),
    Produit(
        nom: 'Billet avion',
        prix: 950.00,
        categorie: 'Partir du CANADA',
        image:
            'https://i.etsystatic.com/42396914/r/il/f00419/5677200659/il_fullxfull.5677200659_bt3x.jpg'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            'Inventaire (${produits.where((p) => p.estSelectionne).fold(0, (sum, p) => sum + p.quantite)})',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.teal,
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Text(
                'Total: \$${produits.where((p) => p.estSelectionne).fold(0.0, (sum, p) => sum + (p.prix * p.quantite)).toStringAsFixed(2)}',
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Liste des produits disponibles',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: produits.length,
              itemBuilder: (context, index) {
                final produit = produits[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        CheckboxListTile(
                          title: Text(produit.nom,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text(
                              '${produit.categorie} - €${produit.prix.toStringAsFixed(2)}'),
                          value: produit.estSelectionne,
                          onChanged: (bool? value) {
                            setState(() {
                              produit.estSelectionne = value ?? false;
                            });
                          },
                          secondary: SizedBox(
                            width: 60,
                            height: 60,
                            child: Image.network(
                              produit.image,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.broken_image,
                                    size: 40, color: Colors.grey);
                              },
                            ),
                          ),
                        ),
                        if (produit.estSelectionne)
                          Column(
                            children: [
                              Row(
                                children: [
                                  const Text('Quantité: '),
                                  Text(
                                    produit.quantite.toString(),
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Expanded(
                                    child: Slider(
                                      value: produit.quantite.toDouble(),
                                      min: 1,
                                      max: 10,
                                      divisions: 9,
                                      label: produit.quantite.toString(),
                                      onChanged: (double value) {
                                        setState(() {
                                          produit.quantite = value.toInt();
                                        });
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                padding:
                    const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              ),
              onPressed: () {
                if (produits.any((p) => p.estSelectionne)) {
                  Navigator.pushNamed(
                    context,
                    '/cartsummary',
                    arguments: produits.where((p) => p.estSelectionne).toList(),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          'Veuillez sélectionner au moins un produit pour continuer.'),
                    ),
                  );
                }
              },
              child: const Text('Continuer vers le panier',
                  style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}

class CartSummaryPage extends StatefulWidget {
  const CartSummaryPage({super.key});

  @override
  State<CartSummaryPage> createState() => _CartSummaryPageState();
}

class _CartSummaryPageState extends State<CartSummaryPage> {
  bool livraisonExpress = false;

  @override
  Widget build(BuildContext context) {
    final cartItems =
        ModalRoute.of(context)!.settings.arguments as List<Produit>;

    double total = cartItems.fold(0.0, (somme, item) {
      return somme + (item.prix * item.quantite);
    });

    if (livraisonExpress) {
      total += 5;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Panier',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return ListTile(
                  title: Text(item.nom),
                  subtitle: Text(
                    'Quantité : ${item.quantite} - ${item.prix} €',
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          SwitchListTile(
            title: const Text('Livraison Express (+5€)'),
            value: livraisonExpress,
            onChanged: (value) {
              setState(() {
                livraisonExpress = value;
              });
            },
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Total : ${total.toStringAsFixed(2)} €',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/',
                  (route) => false,
                );
              },
              child: const Text('Confirmer'),
            ),
          ),
        ],
      ),
    );
  }
}
