
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minha_agenda/main.dart';

void main() {
  testWidgets(
    'Aplicativo inicia e abre a tela de Login',
        (WidgetTester tester) async {
      // Define o tamanho da tela.
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1;

      // Restaura as configurações ao finalizar.
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      // Inicia o aplicativo.
      await tester.pumpWidget(const MinhaAgendaApp());
      await tester.pumpAndSettle();

      // Confere os elementos principais do Login.
      expect(find.text('Minha Agenda ✨'), findsOneWidget);
      expect(find.text('Bem-vindo(a) de volta!'), findsOneWidget);
      expect(find.text('E-mail'), findsOneWidget);
      expect(find.text('Senha'), findsOneWidget);
      expect(find.text('Entrar'), findsOneWidget);
    },
  );

  testWidgets(
    'Login direciona para a agenda',
        (WidgetTester tester) async {
      // Define o tamanho da tela.
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1;

      // Restaura as configurações ao finalizar.
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      // Inicia o aplicativo.
      await tester.pumpWidget(const MinhaAgendaApp());
      await tester.pumpAndSettle();

      // Preenche os campos de acesso.
      await tester.enterText(
        find.byType(TextField).at(0),
        'teste@email.com',
      );

      await tester.enterText(
        find.byType(TextField).at(1),
        '123456',
      );

      // Garante que o botão esteja visível.
      await tester.ensureVisible(find.text('Entrar'));
      await tester.pumpAndSettle();

      // Realiza o acesso demonstrativo.
      await tester.tap(find.text('Entrar'));
      await tester.pumpAndSettle();

      // Confere se a agenda foi aberta.
      expect(
        find.text('Olá, viajante cósmico! 🌙'),
        findsOneWidget,
      );

      expect(find.text('Nova missão 🌙'), findsOneWidget);
    },
  );
}
