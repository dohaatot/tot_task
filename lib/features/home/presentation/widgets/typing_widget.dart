import 'package:flutter/material.dart';
import 'package:typing_text/typing_text.dart';

class TypingTextAnimation extends StatefulWidget {
  const TypingTextAnimation({super.key});

  @override
  State<TypingTextAnimation> createState() => _TypingTextAnimationState();
}

class _TypingTextAnimationState extends State<TypingTextAnimation> {
  final List<String> _words = ['basbosa!', "konafa!", 'gatohh!'];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return TypingText(
      words: _words,
      letterSpeed: const Duration(milliseconds: 100),
      wordSpeed: const Duration(milliseconds: 300),
      style: textTheme.bodySmall,
    );
  }
}

