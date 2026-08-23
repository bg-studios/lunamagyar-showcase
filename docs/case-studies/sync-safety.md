# Offline-first und konfliktbewusste Synchronisierung

## Problem

Ein Lernfortschritt kann sich lokal verändern, während bereits ein
Synchronisierungsvorgang läuft. Wird danach ein globales `dirty`-Flag blind
gelöscht, kann die jüngere lokale Änderung verloren gehen.

## Entscheidung

Der automatische Sync merkt sich beim Start eine lokale Änderungsnummer:

```dart
final syncChangeVersion = _changeVersion;
final outcome = await synchronize();

// Nur Änderungen, die beim Start bereits bekannt waren, wurden synchronisiert.
// Neuere lokale Änderungen bleiben pending und lösen den nächsten Lauf aus.
final clearDirty = syncChangeVersion == _changeVersion;
_dirty = !clearDirty;
```

Zusätzlich gelten folgende Regeln:

- Automatischer Sync ist opt-in und in reinen Offline-Builds nicht verfügbar.
- Temporäre Netzwerkfehler bleiben sichtbar und werden erneut versucht.
- Reconnect und App-Resume können einen Lauf auslösen.
- Bootstrap-Probleme oder Merge-Konflikte pausieren den Automatismus, statt
  Daten still zu überschreiben.
- Der Zustand wird lokal persistiert und nach einem Neustart wiederhergestellt.

## Teststrategie

Fokussierte Service-Tests decken parallele Sync-Aufrufe, Änderungen während
eines laufenden Syncs, Offline/Online-Wechsel, App-Neustart, Bootstrap und
Merge-Konflikte ab.
