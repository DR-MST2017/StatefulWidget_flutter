# StatefulWidget_flutter
COMPTE RENDU
Flutter — TP StatefulWidget et setState
IAM1 — 2025/2026
________________________________________
1️⃣ Objectifs du TP
Ce TP avait pour objectifs de :
•	Comprendre la différence entre StatelessWidget et StatefulWidget
•	Expliquer le rôle de l’objet State
•	Décrire le cycle de vie d’un StatefulWidget
•	Utiliser correctement setState()
•	Rendre l’application Birdle interactive
________________________________________
2️⃣ Partie Théorique
2.1 StatelessWidget vs StatefulWidget
En Flutter, tous les widgets sont soit stateless, soit stateful.
🔹 StatelessWidget
Un StatelessWidget est immuable :
•	Ses propriétés ne changent pas après sa création.
•	Il ne possède pas d’état interne modifiable.
•	La méthode build() est appelée uniquement lors de l’instanciation ou si son parent se reconstruit.
Exemples :
•	Tile
•	Text
•	AppBar
•	Bouton statique
________________________________________
🔹 StatefulWidget
Un StatefulWidget possède un état interne mutable.
Il est composé de deux classes :
1.	Le widget (immuable)
2.	L’objet State (mutable)
La méthode build() est rappelée à chaque appel de setState().
Exemples :
•	GamePage
•	Un compteur
•	Un formulaire
•	Une liste dynamique
________________________________________
2.2 Anatomie d’un StatefulWidget
Un StatefulWidget est structuré comme suit :
class ExampleWidget extends StatefulWidget {
  const ExampleWidget({super.key});

  @override
  State<ExampleWidget> createState() => _ExampleWidgetState();
}

class _ExampleWidgetState extends State<ExampleWidget> {

  int _counter = 0; // état mutable

  @override
  Widget build(BuildContext context) {
    return Text('$_counter');
  }
}
📌 Règle importante
•	Dans le StatefulWidget → propriétés immuables (final)
•	Dans le State → propriétés qui changent
•	La méthode build() doit toujours être dans le State
________________________________________
3️⃣ Cycle de vie d’un StatefulWidget
Un objet State traverse plusieurs phases :
Méthode	Rôle
createState()	Création de l’objet State
initState()	Initialisation avant le premier build
build()	Construction de l’interface
didUpdateWidget()	Réagit aux changements du parent
setState()	Déclenche une reconstruction
dispose()	Libération des ressources
________________________________________
🔄 Cycle simplifié dans Birdle
1.	createState() → création de _GamePageState
2.	build() → affichage de la grille vide
3.	L’utilisateur entre un mot
4.	setState() est appelé
5.	build() est rappelé
6.	La grille se met à jour
7.	Le cycle continue jusqu’à victoire ou défaite
________________________________________
4️⃣ setState() — Déclencheur de reconstruction
setState() est la méthode centrale du système réactif de Flutter.
Syntaxe correcte :
setState(() {
  _game.guess(guess);
});
⚙️ Ce qui se passe en interne :
1.	Le callback modifie l’état
2.	Flutter marque le widget comme “dirty”
3.	build() est rappelé
4.	Flutter compare l’ancien et le nouvel arbre
5.	Seuls les widgets modifiés sont redessinés
________________________________________
❌ Erreur classique
Modifier une variable sans setState() :
_counter++;
L’état change en mémoire,
mais l’interface ne se met pas à jour.
________________________________________
5️⃣ Conversion de GamePage
Situation initiale
GamePage était un StatelessWidget.
Problème :
Après _game.guess(guess), la grille ne se mettait pas à jour.
Flutter ne savait pas qu’il fallait reconstruire l’UI.
________________________________________
Étapes réalisées
1️⃣ Changement de classe
class GamePage extends StatefulWidget
________________________________________
2️⃣ Ajout de createState()
@override
State<GamePage> createState() => _GamePageState();
________________________________________
3️⃣ Création du State
class _GamePageState extends State<GamePage> {
  final Game _game = Game();
________________________________________
4️⃣ Ajout de setState()
onSubmitGuess: (String guess) {
  setState(() {
    _game.guess(guess);
  });
}
________________________________________
6️⃣ Résultat obtenu
Après la conversion :
•	Chaque devinette met à jour la grille
•	Les tuiles changent de couleur
•	L’interface est reconstruite automatiquement
•	Le jeu devient pleinement interactif
________________________________________
7️⃣ Observation avec Flutter DevTools
En activant Highlight Repaints, on observe :
•	Column, Row et Tile se reconstruisent
•	GuessInput ne clignote pas
Cela prouve que Flutter utilise un algorithme de diffing performant.
setState() ne reconstruit pas tout l’arbre, uniquement les widgets réellement modifiés.
________________________________________
8️⃣ Extension : Message de fin de partie
Ajout d’un affichage conditionnel :
if (_game.didWin || _game.didLose)
  Text(
    _game.didWin
      ? 'Bravo ! Vous avez trouvé le mot !'
      : 'Perdu ! Le mot était : ${_game.hiddenWord}',
  );
Ce widget n’apparaît pas au premier build()
car la condition est fausse.
Il apparaît uniquement après modification de l’état via setState().
________________________________________
9️⃣ Conclusion
Dans ce TP, nous avons :
•	Compris la différence entre StatelessWidget et StatefulWidget
•	Étudié le cycle de vie d’un State
•	Converti GamePage en StatefulWidget
•	Utilisé correctement setState()
•	Observé la reconstruction de l’interface
•	Rendu Birdle interactif
Flutter repose sur un modèle déclaratif où l’interface est reconstruite automatiquement à chaque changement d’état.
[video_tuto.webm](https://github.com/user-attachments/assets/7817628b-17ef-4156-85a8-ba7f51aa72a1)


Ce TP permet de comprendre le fondement du système réactif de Flutter.

