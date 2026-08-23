<p align="center">
  <img src="docs/luna_brand.png" width="132" alt="LunaMagyar logo">
</p>

# LunaMagyar

LunaMagyar ist eine mit Flutter entwickelte Sprachlern-App für deutschsprachige
Menschen, die alltagsnah Ungarisch lernen möchten. Das Produkt verbindet
strukturierte Lernpfade, adaptive Wiederholung, Sprach- und Hörübungen sowie
spielerische Motivation mit einer offline-first ausgelegten Architektur.

> **Status:** Aktive Produktentwicklung und interne Verteilung auf iOS und
> Android. Keine öffentliche Store-Veröffentlichung.

## Einblick in die App

<table>
  <tr>
    <th>Persönlicher Einstieg</th>
    <th>Strukturierter Lernpfad</th>
    <th>Spielerisches Üben</th>
  </tr>
  <tr>
    <td><img src="docs/screenshots/home.jpg" alt="LunaMagyar Home mit Tageszielen"></td>
    <td><img src="docs/screenshots/learning.jpg" alt="LunaMagyar Lernpfad mit Kapitelfortschritt"></td>
    <td><img src="docs/screenshots/arcade.jpg" alt="LunaMagyar Arcade mit Solo- und Multiplayer-Modi"></td>
  </tr>
</table>

Die Aufnahmen stammen aus einem lokalen iOS-Simulator mit synthetischem
Development-Profil. Sie enthalten keine realen Konto- oder Nutzerdaten.

## Mein Beitrag

Ich entwickle LunaMagyar eigenverantwortlich als Produkt und technische
Plattform. Dazu gehören:

- Produktkonzeption und Priorisierung von Lern-, Motivations- und Social-Features
- UI/UX für kleine Displays, große Schrift und klare Interaktionen
- Flutter-Entwicklung für iOS und Android
- Offline-Persistenz, Backup-, Sync- und Migrationskonzepte
- Supabase Auth, PostgreSQL/RLS und getrennte Laufzeitumgebungen
- Unit-, Widget-, Service-, Struktur- und Content-Health-Tests
- Auswertung von Nutzerfeedback bis zur verifizierten Produktverbesserung
- reproduzierbare Build-, Validierungs- und interne Releaseabläufe

AI-Coding-Werkzeuge wie Codex nutze ich intensiv für Exploration,
Implementierung, Reviews und wiederholbare Prüfungen. Produktentscheidungen,
Sicherheitsgrenzen und die finale Qualitätsbewertung bleiben explizite
menschliche Verantwortung.

## Technischer Überblick

| Bereich | Umsetzung |
| --- | --- |
| Plattformen | Eine Flutter-Codebasis für iOS und Android |
| UI/UX | Responsive Layouts, große Schrift, Semantics und reduzierte Bewegung |
| Sprache & Audio | TTS, Hörübungen und plattformspezifische Aussprachebehandlung |
| Daten | Offline-first, optionale Konten, Backup und Synchronisierung |
| Backend | Supabase Auth, PostgreSQL/RLS, Edge Functions und private Storage-Flows |
| Qualität | Analyzer, Unit-, Widget-, Service-, Struktur- und Content-Health-Tests |
| Delivery | Getrennte Development-/Production-Konfiguration und interne iOS-Releases |

## Ausgewählte Fallstudien

- [Zugängliche und responsive Mobile UI](docs/case-studies/accessibility.md)
- [Ungarische TTS-Qualität auf iOS](docs/case-studies/speech-quality.md)
- [Offline-first und konfliktbewusste Synchronisierung](docs/case-studies/sync-safety.md)
- [Nutzerfeedback, QA und Releasegrenzen](docs/case-studies/quality-and-feedback.md)
- [Architekturübersicht](docs/architecture.md)

## Ausführbares Codebeispiel

Das Verzeichnis [`examples/tts_normalizer`](examples/tts_normalizer) enthält
einen aus dem Produkt isolierten Dart-Service samt Tests. Er korrigiert
plattformspezifische TTS-Aussprache ausschließlich im gesprochenen Text; der
sichtbare Lerninhalt bleibt unverändert.

```sh
cd examples/tts_normalizer
dart pub get
dart test
```

## Warum ein Showcase-Repository?

Das vollständige Produktrepository bleibt privat, weil es kuratierte
Lerninhalte, lizenzierte bzw. produktspezifische Assets und interne
Infrastrukturdetails enthält. Dieses Repository zeigt deshalb bewusst
repräsentative Produktentscheidungen, Architektur und ausgewählte Codebeispiele
ohne Secrets, Production-Zugänge oder reale Nutzerdaten.

Der vollständige Code kann im Rahmen eines Bewerbungs- oder Fachgesprächs
gezielt vorgestellt werden.
