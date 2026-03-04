import 'package:flutter/material.dart';

class GuessInput extends StatefulWidget {
  final Function(String) onSubmitGuess;
  final bool enabled;

  const GuessInput({
    super.key,
    required this.onSubmitGuess,
    this.enabled = true,
  });

  @override
  State<GuessInput> createState() => _GuessInputState();
}

class _GuessInputState extends State<GuessInput> {
  final TextEditingController _controller = TextEditingController();

  void _submit() {
    final text = _controller.text.trim().toLowerCase();

    if (text.length == 5) {
      widget.onSubmitGuess(text);
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              maxLength: 5,
              enabled: widget.enabled,
              decoration: const InputDecoration(
                hintText: 'Entrez un mot de 5 lettres',
                counterText: '',
              ),
              onSubmitted: (_) => _submit(),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: widget.enabled ? _submit : null,
          ),
        ],
      ),
    );
  }
}