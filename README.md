# LauteFlaute

Eine plattformübergreifende Flutter-App zur Messung und Auswertung von Umgebungslautstärke.

## Über das Projekt

LauteFlaute misst den Geräuschpegel in Echtzeit über das Mikrofon des Geräts und stellt die erfassten Werte übersichtlich dar. Die App eignet sich zum Beispiel zur Lärmpegel-Überwachung in Klassenräumen, Büros oder anderen Räumen, in denen ein bestimmter Lautstärkepegel eingehalten werden soll.

## Funktionen

- **Echtzeit-Lautstärkemessung** über das Mikrofon (`noise_meter`)
- **Statistische Auswertung** der gemessenen Werte als Kreisdiagramm (`pie_chart`)
- **Lokale Datenspeicherung** von Messreihen (`sqflite`)
- **Anpassbare Einstellungen**, gespeichert über `shared_preferences`
- **Berechtigungsverwaltung** für Mikrofonzugriff (`permission_handler`)
- **Audio-Feedback** bei Grenzwertüberschreitung (`audioplayers`)
- **Bildschirm bleibt aktiv** während einer laufenden Messung (`keep_screen_on`)
- **Individuelle Icons** für Kategorien/Räume (`flutter_iconpicker`)

## Unterstützte Plattformen

Die App ist als plattformübergreifendes Flutter-Projekt angelegt und unterstützt:

- Android
- iOS
- Web
- Windows
- macOS
- Linux

## Voraussetzungen

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK `>=3.4.3 <4.0.0`)
- Ein konfiguriertes Gerät oder Emulator/Simulator für die Zielplattform

## Installation

```bash
# Repository klonen
git clone https://github.com/jadika19/LauteFlaute.git
cd LauteFlaute

# Abhängigkeiten installieren
flutter pub get

# App starten (verfügbares Zielgerät wird automatisch erkannt)
flutter run
```

## Projektstruktur

```
LauteFlaute/
├── lib/            # Dart-Quellcode der App
├── assets/         # Bilder, Icons und weitere Ressourcen
├── android/        # Android-spezifische Konfiguration
├── ios/            # iOS-spezifische Konfiguration
├── web/            # Web-spezifische Konfiguration
├── windows/        # Windows-spezifische Konfiguration
├── macos/          # macOS-spezifische Konfiguration
├── linux/          # Linux-spezifische Konfiguration
└── pubspec.yaml    # Projektabhängigkeiten und Metadaten
```

## Verwendete Pakete

| Paket | Zweck |
|---|---|
| `noise_meter` | Erfassung des Geräuschpegels über das Mikrofon |
| `sqflite` | Lokale Datenbank zur Speicherung von Messdaten |
| `shared_preferences` | Persistente Speicherung von App-Einstellungen |
| `permission_handler` | Verwaltung von Laufzeitberechtigungen |
| `audioplayers` | Wiedergabe von Audio-Feedback |
| `pie_chart` | Visualisierung von Auswertungen |
| `flutter_iconpicker` | Auswahl individueller Icons |
| `google_fonts` | Typografie |
| `keep_screen_on` | Bildschirm während der Messung aktiv halten |
| `uuid` | Generierung eindeutiger IDs |
| `intl` | Internationalisierung/Formatierung |

## Lizenz

Bisher wurde keine Lizenz für dieses Projekt festgelegt.
