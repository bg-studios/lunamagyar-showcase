# Ungarische TTS-Qualität auf iOS

## Problem

System-TTS spricht einzelne ungarische Wörter und Lautfolgen auf iOS trotz
korrekter Schreibweise missverständlich aus. Eine Änderung des sichtbaren
Lerntexts wäre fachlich falsch.

## Entscheidung

LunaMagyar trennt deshalb sichtbaren Inhalt und gesprochenen Text. Eine kleine,
deterministische Normalisierung wird ausschließlich unmittelbar vor der
Sprachausgabe angewendet.

- Ersetzungen erfolgen nur wortweise oder für gezielt bekannte Phrasen.
- Groß- und Kleinschreibung bleiben erhalten.
- Satzzeichen und nicht betroffene Wörter bleiben unverändert.
- Jede Aussprachekorrektur besitzt einen fokussierten Regressionstest.

## Code und Tests

Das isolierte Beispiel befindet sich unter
[`examples/tts_normalizer`](../../examples/tts_normalizer). Der zentrale
Kommentar erklärt bewusst das **Warum** der Anpassung; Methoden- und
Variablennamen erklären das **Was**.

## Grenze

Automatisierte Tests beweisen die Transformation des Speech-Strings, nicht die
tatsächliche Klangqualität. Diese benötigt weiterhin einen iOS-Gerätecheck und
eine sprachkundige menschliche Bewertung.
