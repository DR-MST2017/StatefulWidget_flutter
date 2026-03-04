import 'dart:collection';
import 'dart:math';

const defaultNumGuesses = 5;

enum HitType { none, hit, partial, miss, removed }

typedef Letter = ({String char, HitType type});

const legalWords = <String>["aback", "abase", "abate", "abbey", "abbot"];

const legalGuesses = <String>[
  "aback",
  "abase",
  "abate",
  "abbey",
  "abbot",
  "abhor",
  "abide",
  "abled",
  "abode",
  "abort",
];

const List<String> allLegalGuesses = [...legalGuesses];

class Game {
  Game({this.numAllowedGuesses = defaultNumGuesses}) {
    _wordToGuess = Word.random();
    _guesses = List<Word>.filled(numAllowedGuesses, Word.empty());
  }

  final int numAllowedGuesses;
  late List<Word> _guesses;
  late Word _wordToGuess;

  UnmodifiableListView<Word> get guesses => UnmodifiableListView(_guesses);

  Word get hiddenWord => _wordToGuess;

  bool get didWin {
    final last = previousGuess;
    if (last.isEmpty) return false;
    return last.every((letter) => letter.type == HitType.hit);
  }

  bool get didLose => guessesRemaining == 0 && !didWin;

  int get activeIndex => _guesses.indexWhere((word) => word.isEmpty);

  int get guessesRemaining =>
      activeIndex == -1 ? 0 : numAllowedGuesses - activeIndex;

  Word get previousGuess {
    final index = _guesses.lastIndexWhere((word) => word.isNotEmpty);
    return index == -1 ? Word.empty() : _guesses[index];
  }

  bool isLegalGuess(String guess) {
    return allLegalGuesses.contains(guess.toLowerCase());
  }

  Word guess(String guess) {
    final result = matchGuessOnly(guess);
    addGuessToList(result);
    return result;
  }

  Word matchGuessOnly(String guess) {
    var hiddenCopy = Word.fromString(_wordToGuess.toString());
    return Word.fromString(guess).evaluateGuess(hiddenCopy);
  }

  void addGuessToList(Word guess) {
    final i = _guesses.indexWhere((word) => word.isEmpty);
    if (i != -1) {
      _guesses[i] = guess;
    }
  }
}

class Word with IterableMixin<Letter> {
  Word(this._letters);

  factory Word.empty() {
    return Word(List.filled(5, (char: '', type: HitType.none)));
  }

  factory Word.fromString(String guess) {
    var list = guess.toLowerCase().split('');
    var letters =
        list.map((char) => (char: char, type: HitType.none)).toList();
    return Word(letters);
  }

  factory Word.random() {
    var rand = Random();
    var nextWord = legalWords[rand.nextInt(legalWords.length)];
    return Word.fromString(nextWord);
  }

  final List<Letter> _letters;

  @override
  Iterator<Letter> get iterator => _letters.iterator;

  @override
  bool get isEmpty => every((letter) => letter.char.isEmpty);

  @override
  bool get isNotEmpty => !isEmpty;

  Letter operator [](int i) => _letters[i];
  operator []=(int i, Letter value) => _letters[i] = value;

  @override
  String toString() {
    return _letters.map((c) => c.char).join().trim();
  }
}

extension WordUtils on Word {
  Word evaluateGuess(Word other) {
    for (var i = 0; i < length; i++) {
      if (other[i].char == this[i].char) {
        this[i] = (char: this[i].char, type: HitType.hit);
        other[i] = (char: other[i].char, type: HitType.removed);
      }
    }

    for (var i = 0; i < other.length; i++) {
      if (other[i].type != HitType.none) continue;

      for (var j = 0; j < length; j++) {
        if (this[j].type != HitType.none) continue;

        if (this[j].char == other[i].char) {
          this[j] = (char: this[j].char, type: HitType.partial);
          other[i] = (char: other[i].char, type: HitType.removed);
          break;
        }
      }
    }

    for (var i = 0; i < length; i++) {
      if (this[i].type == HitType.none) {
        this[i] = (char: this[i].char, type: HitType.miss);
      }
    }

    return this;
  }
}