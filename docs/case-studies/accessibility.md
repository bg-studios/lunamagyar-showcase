# Zugängliche und responsive Mobile UI

## Problem

Eine Lern-App muss auf kleinen Geräten und bei stark vergrößerter Schrift
bedienbar bleiben. Reine Standard-Screenshots decken Überläufe, verdeckte
Aktionen und fehlende Screenreader-Semantik nicht zuverlässig auf.

## Entscheidung

- Schmale Displays und große Textskalierung sind feste Testfälle.
- Sekundäre Beschriftungen werden in engen Layouts reduziert, ohne die
  eigentliche Aufgabe oder Interaktion zu verlieren.
- Dynamische Zustände erhalten Semantics und Live-Regionen.
- Systemseitig reduzierte Bewegung schaltet dekorative Animationen ab.
- Breakpoints werden direkt an ihren Grenzwerten getestet.

## Beispielhafte Nachweise

```dart
tester.view.physicalSize = const Size(320, 568);

await tester.pumpWidget(
  MaterialApp(
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: const TextScaler.linear(2),
      ),
      child: child!,
    ),
    home: const SpeedRunScreen(...),
  ),
);

expect(find.byKey(const Key('speed_run_time_rail')), findsOneWidget);
expect(find.text('Haus'), findsOneWidget);
expect(tester.takeException(), isNull);
```

Ein weiterer Test öffnet ein Freischaltungs-Overlay bei 320 x 480 Pixeln und
dreifacher Textskalierung, prüft dessen Screenreader-Ankündigung und scrollt
bis zur weiterhin erreichbaren Aktion.

## Ergebnis

Accessibility wird damit zu einem wiederholbaren Produktkriterium und nicht zu
einer Sichtprüfung kurz vor dem Release.
