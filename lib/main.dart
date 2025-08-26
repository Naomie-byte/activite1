//import "package:activite1/main.dart";
//wait tester.pumpwidget(const MonAppli());
import "package:flutter/material.dart"; 
void main() {
  runApp(const MonAppli()); //lance le widget principal
}
//premier statelesswidget : MonAppli
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Magazine",
      debugShowCheckedModeBanner: false, // on supprime la bannière de debug
      home: PageAccueil(),
      );
      }
      }
      // deuxième statelesswidget: PageAccueil
      class PageAccueil extends StatelessWidget {
        const PageAccueil({super.key});
        @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Magazine Infos"),
        centerTitle: true, //titre centré
        backgroundColor: Colors.pink, // couleur rose
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {}
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image(image: AssetImage("assets/images/ben-masora-8hLjTQCNbNY-unsplash.jpg"),
            width: double.infinity,
            height: 100.0,
            fit: BoxFit.cover,
            ),
            SizedBox(height: 15),
            PartieTitre(),
            SizedBox(height: 12),
            PartieTexte(),
            SizedBox(height: 12),
            PartieIcone(),
            SizedBox(height: 12),
            PartieRubrique(),
            SizedBox(height: 12),
            ],
       ),
      ),
      bottomNavigationBar: NavigationBar(
        destinations: [
          NavigationDestination(icon: Icon(Icons.home), label: "Home"),
          NavigationDestination(icon: Icon(Icons.favorite), label:"Favorites"),
          NavigationDestination(icon: Icon(Icons.share), label: "Partager"),
        ],
      ),
      //bouton floottant
      backgroundColor: Color.fromARGB(244, 154, 183, 240),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Tu as cliqué dessus!")),
          );
        },
        child: const Text(
          "click",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
    }
      }
      // classe PartieTitre
      class PartieTitre extends StatelessWidget {
        const PartieTitre({super.key});
        @override
        Widget build(BuildContext context) {
          return Container(
            width: double.infinity, // toute la largeur
            padding: const EdgeInsets.all(20), //marge interieure
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Bienvenue au Magazine Infos",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black, //couleur du texte 
                  ),
                ),
                SizedBox(height: 10), //espace entre les deux titres
                Text(
                  "Votre magazine numérique votre source d'inspiration",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500, // poids intermeediaire
                    color: Colors.grey
                  ),
                ),
              ], 
            ),
          );
        }
      }
// classe PartieTexte
class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: const Text(
        "Magazines Infos est un magazine numérique qui offre à ses lecteurs des articles variés sur l'actualité, la culture, la mode et bien plus encore. Découvrez chaque semaine des contenus exclusifs et conseils pratiques pour rester informé et inspiré.",
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal, // poids normal pour un paragraphe 
        color: Colors.black87,
        height: 1.5,
      ),
      ),
    );
  }  
}
//classe PartieIcone
class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding (
      padding: const EdgeInsets.only(bottom: 10), // marge interieure en bas
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // action téléphone
          Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.phone,
                  color: Colors.pink,
                  size: 30,
                ),
               const SizedBox(height: 8.5),
               const Text(
                  "TEL",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                ),
              ],
            ),
          //action email
         Column(
               mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(
            Icons.email,
            color: Colors.pink,
            size: 30,
          ),
          SizedBox(height: 8.5),
          Text(
            "EMAIL",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.pink,
            ),
          ),
        ],
      ),
    // action partage
        Column (
            mainAxisSize: MainAxisSize.min,
             children: const [
          Icon(
            Icons.share,
            color: Colors.pink,
            size: 30,
          ),
         SizedBox(height: 8.5),
         Text(
            "PARTAGE",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.pink,
            ),
          ),
        ],
        ),
        ],
      )
    );
      }
      }
// classe PartieRubrique 
class PartieRubrique extends StatelessWidget {
  const PartieRubrique ({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),   //marge au tour
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly, //espace équilibré
        children: [
          //première image
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              "assets/images/image1.jpg",
              width: 150,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width:20),
          // deuxième image
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              "assets/images/image2.jpg",
              width: 150,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
  }