# Nutzerfeedback, QA und Releasegrenzen

## Vom Problem zur Änderung

Probleme können direkt aus einer Übung gemeldet werden. Der Bearbeitungsweg
trennt dabei:

1. Development- und Production-Feedback,
2. sprachliche, UX-bezogene und technische Verantwortung,
3. Diagnose, Implementierung und überprüfbaren Abschluss.

Eine Änderung wird zunächst durch einen fokussierten Test abgesichert. Vor
einem repositoryweiten Abschluss läuft anschließend ein gemeinsames QA-Gate:

```sh
flutter analyze
flutter test
dart run tool/content_health_check.dart
```

## Warum diese Grenze wichtig ist

- Ein grüner Test ersetzt keine sprachkundige Freigabe ungarischer Inhalte.
- Cloud-QA ersetzt keine Prüfung nativer TTS-, Audio- oder iOS-Gerätepfade.
- Ein erfolgreicher Build ist noch keine Store-Veröffentlichung.
- AI beschleunigt Exploration, Implementierung und Reviews, übernimmt aber
  weder Produkt- noch Releaseverantwortung.

Diese Trennung macht schnelle Iteration möglich, ohne unterschiedliche Arten
von Qualität zu vermischen.
