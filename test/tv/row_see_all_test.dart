import 'package:Bloomee/tv/ui/tv_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pumpRow(WidgetTester tester, {VoidCallback? onTitleTap}) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(MaterialApp(
        home: Scaffold(
            body: TvRow(
                title: 'Album',
                onTitleTap: onTitleTap,
                itemCount: 10,
                itemBuilder: (_, i) => TvCard(
                    title: 'Album $i', autofocus: i == 0, onTap: () {})))));
    await tester.pumpAndSettle();
  }

  testWidgets('a row with a full list ends with a "Vedi tutti" card',
      (tester) async {
    var opened = 0;
    await pumpRow(tester, onTitleTap: () => opened++);
    // Dal primo album, dieci volte a destra con il telecomando: si arriva a
    // "Vedi tutti" e OK apre l'elenco completo.
    for (var i = 0; i < 10; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
    }
    expect(find.text('Vedi tutti'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(opened, 1);
  });

  testWidgets('a row without a full list has no "Vedi tutti" card',
      (tester) async {
    await pumpRow(tester);
    await tester.scrollUntilVisible(find.text('Album 9'), 300,
        scrollable: find.byType(Scrollable));
    expect(find.text('Vedi tutti'), findsNothing);
  });
}
