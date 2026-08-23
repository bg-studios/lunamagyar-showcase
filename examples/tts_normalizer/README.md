# Speech-only TTS normalization

Dieses isolierte Dart-Beispiel stammt aus LunaMagyar. Es zeigt eine bewusste
Produktgrenze: Aussprachekorrekturen gelten nur für die Sprachausgabe und
verändern niemals den sichtbaren Lerntext.

```sh
dart pub get
dart test
```

Die Tests prüfen unter anderem Wortgrenzen, Satzzeichen, Großschreibung und
gezielt bekannte iOS-Ausspracheprobleme.
