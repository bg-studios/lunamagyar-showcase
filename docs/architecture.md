# Architekturübersicht

LunaMagyar startet ohne Online-Konfiguration vollständig offline. Optionale
Konten, Backups und Social-Funktionen werden hinter expliziten
Umgebungsgrenzen aktiviert.

```mermaid
flowchart LR
    UI[Flutter UI<br/>Lernen · Arcade · Social] --> DOMAIN[Produktlogik<br/>Fortschritt · Aufgaben · Wiederholung]
    DOMAIN --> LOCAL[Lokale Daten<br/>Offline-Nutzung · Migration]
    DOMAIN --> DEVICE[Gerätefunktionen<br/>TTS · Audio · Notifications]
    LOCAL <--> SYNC[Geschützter Sync- und Backup-Layer]
    SYNC <--> BACKEND[Supabase<br/>Auth · Postgres/RLS · Storage]
    QA[Analyzer · Tests · Content Health] -. prüft .-> UI
    QA -. prüft .-> DOMAIN
    QA -. prüft .-> SYNC
```

## Leitentscheidungen

- **Offline zuerst:** Lernen darf nicht von Netzwerk oder Konto abhängen.
- **Explizites Opt-in:** Online-Funktionen werden bewusst aktiviert.
- **Lokaler Fortschritt ist schützenswert:** Migration und Sync dürfen
  vorhandene Daten nicht still überschreiben.
- **Getrennte Umgebungen:** Development und Production besitzen getrennte
  Ziele, Fähigkeiten und Feedbackwege.
- **Testbare Produktqualität:** Responsive Layouts, Accessibility, Sync und
  Inhaltsstruktur sind automatisierte Prüffälle.
