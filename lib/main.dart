import 'package:flutter/material.dart';
import 'game.dart'; 

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Align(
            alignment: Alignment.centerLeft,
            child: Text('Birdle'),
          ),
        ),
        body: const Center(
          child: GamePage(),
        ),
      ),
    );
  }
}

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final Game _game = Game();
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          // Grille de guesses
          for (var guess in _game.guesses)
            if (guess.isNotEmpty)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var letter in guess)
                    Tile(letter.char, letter.type),
                ],
              ),
          const SizedBox(height: 16),

          // Input pour deviner
          GuessInput(
            enabled: !_game.didWin && !_game.didLose,
            controller: _controller,
            onSubmitGuess: (String guess) {
              if (!_game.isLegalGuess(guess)) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Mot invalide !')),
                );
                return;
              }
              setState(() {
                _game.guess(guess);
                _controller.clear();
              });
            },
          ),

          const SizedBox(height: 16),

          // Message de fin de partie
          if (_game.didWin || _game.didLose)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                _game.didWin
                    ? 'Bravo ! Vous avez trouvé le mot !'
                    : 'Perdu ! Le mot était : ${_game.hiddenWord}',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _game.didWin ? Colors.green : Colors.red,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// Widget Tile pour chaque lettre
class Tile extends StatelessWidget {
  const Tile(this.letter, this.hitType, {super.key});

  final String letter;
  final HitType hitType;

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    switch (hitType) {
      case HitType.hit:
        bgColor = Colors.green;
        break;
      case HitType.partial:
        bgColor = Colors.yellow;
        break;
      case HitType.miss:
        bgColor = Colors.grey;
        break;
      default:
        bgColor = Colors.white;
    }

    return Container(
      width: 60,
      height: 60,
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Center(
        child: Text(
          letter.toUpperCase(),
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// Input pour deviner un mot
class GuessInput extends StatelessWidget {
  const GuessInput({
    super.key,
    required this.onSubmitGuess,
    required this.controller,
    this.enabled = true,
  });

  final void Function(String) onSubmitGuess;
  final TextEditingController controller;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 200,
          child: TextField(
            controller: controller,
            enabled: enabled,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Entrez un mot',
            ),
            onSubmitted: enabled ? onSubmitGuess : null,
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          onPressed: enabled
              ? () => onSubmitGuess(controller.text)
              : null,
          child: const Text('Valider'),
        ),
      ],
    );
  }
}