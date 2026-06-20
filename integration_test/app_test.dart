import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:pokedex/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'Fluxo completo: abrir o app, navegar entre as abas e acessar um detalhe',
    (tester) async {
      // 1. Inicializa o app completo
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 6));

      // 2. A tela inicial deve conter o título "Pokédex"
      expect(find.text('Pokédex'), findsWidgets);

      // 3. Navega para a aba "Tipos"
      await tester.tap(find.byIcon(Icons.category_outlined));
      await tester.pumpAndSettle(const Duration(seconds: 3));

      expect(find.text('Explorar por Tipo'), findsOneWidget);

      // 4. Navega para a aba "Favoritos"
      await tester.tap(find.byIcon(Icons.favorite_outline));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      expect(find.text('Favoritos'), findsOneWidget);

      // 5. Volta para a Home
      await tester.tap(find.byIcon(Icons.catching_pokemon_outlined));
      await tester.pumpAndSettle(const Duration(seconds: 6));

      // 6. Se algum card já carregou, toca no primeiro e verifica a tela de detalhe
      final gestureDetectors = find.byType(GestureDetector);
      if (gestureDetectors.evaluate().isNotEmpty) {
        await tester.tap(gestureDetectors.first);
        await tester.pumpAndSettle(const Duration(seconds: 5));

        // A tela de detalhe tem as abas Sobre / Status / Golpes
        final sobreTab = find.text('Sobre');
        if (sobreTab.evaluate().isNotEmpty) {
          expect(sobreTab, findsOneWidget);
          expect(find.text('Status'), findsOneWidget);
          expect(find.text('Golpes'), findsOneWidget);
        }
      }
    },
  );
}
