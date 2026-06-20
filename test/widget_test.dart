import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex/data/models/pokemon_list_response.dart';
import 'package:pokedex/ui/theme/theme.dart';
import 'package:pokedex/ui/widgets/pokemon_card.dart';
import 'package:pokedex/ui/widgets/stat_bar.dart';
import 'package:pokedex/ui/widgets/type_chip.dart';

// Envolve o widget com MaterialApp para ter tema e contexto correto
Widget _wrap(Widget child) {
  return MaterialApp(
    theme: createTheme(),
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  // Teste de Widget 1 — PokemonCard exibe nome e número nacional
  testWidgets('PokemonCard exibe o nome formatado e o número do Pokémon',
      (tester) async {
    const entry = PokemonEntry(
      name: 'pikachu',
      url: 'https://pokeapi.co/api/v2/pokemon/25/',
    );

    await tester.pumpWidget(_wrap(
      PokemonCard(pokemon: entry, onTap: () {}),
    ));
    await tester.pump();

    expect(find.text('#025'),    findsOneWidget);
    expect(find.text('Pikachu'), findsOneWidget);
  });

  testWidgets('PokemonCard dispara onTap ao ser tocado', (tester) async {
    bool tapped = false;
    const entry = PokemonEntry(
      name: 'charmander',
      url: 'https://pokeapi.co/api/v2/pokemon/4/',
    );

    await tester.pumpWidget(_wrap(
      PokemonCard(pokemon: entry, onTap: () => tapped = true),
    ));
    await tester.pump();

    await tester.tap(find.byType(GestureDetector).first);
    await tester.pump();

    expect(tapped, isTrue);
  });

  // Teste de Widget 2 — TypeChip responde ao toque e alterna estado
  testWidgets('TypeChip exibe o nome do tipo e dispara onTap', (tester) async {
    bool tapped = false;

    await tester.pumpWidget(_wrap(
      TypeChip(
        typeName: 'fire',
        isSelected: false,
        onTap: () => tapped = true,
      ),
    ));

    expect(find.text('Fire'), findsOneWidget);

    await tester.tap(find.text('Fire'));
    await tester.pump();

    expect(tapped, isTrue);
  });

  testWidgets('TypeChip selecionado usa cor opaca como fundo', (tester) async {
    await tester.pumpWidget(_wrap(
      const TypeChip(typeName: 'water', isSelected: true),
    ));

    final container = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer),
    );
    final decoration = container.decoration as BoxDecoration;
    // Quando selecionado, opacity == 1.0 (cor cheia)
    expect(decoration.color?.opacity, equals(1.0));
  });

  // Teste de Widget 3 — StatBar renderiza label traduzido, valor e barra
  testWidgets('StatBar exibe label, valor e LinearProgressIndicator',
      (tester) async {
    await tester.pumpWidget(_wrap(
      const StatBar(label: 'hp', value: 80),
    ));

    expect(find.text('HP'),  findsOneWidget);
    expect(find.text('80'),  findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
  });

  testWidgets('StatBar traduz special-attack para Sp.Atk', (tester) async {
    await tester.pumpWidget(_wrap(
      const StatBar(label: 'special-attack', value: 55),
    ));

    expect(find.text('Sp.Atk'), findsOneWidget);
    expect(find.text('55'),     findsOneWidget);
  });
}
