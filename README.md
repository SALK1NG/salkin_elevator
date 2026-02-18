# salkin_elevator

Ein modernes und effizientes Fahrstuhl-System für FiveM (ESX). Nutzt `ox_target` für die Interaktion und `ox_lib` für ein sauberes Kontext-Menü.

## 🛗 Features
*   **Multi-Fahrstuhl System:** Erstelle unendlich viele Fahrstühle mit beliebig vielen Stockwerken.
*   **Modernes UI:** Nutzt das `ox_lib` Context-Menu für die Auswahl der Stockwerke.
*   **ox_target Integration:** Keine 3D-Texte notwendig – einfach den Fahrstuhl-Knopf "anvisieren".
*   **Flüssige Übergänge:** Cinematic Screen-Fade während der Teleportation.
*   **Performance:** 0.00ms im Idle, da alles über Zonen-Interaktionen läuft.

<img width="905" height="737" alt="image" src="https://github.com/user-attachments/assets/be611049-31a9-4e16-ab8c-ef0b06619fbf" />

## 🛠 Anforderungen
*   [es_extended](https://github.com/esx-framework/es_extended)
*   [ox_target](https://github.com/overextended/ox_target)
*   [ox_lib](https://github.com/overextended/ox_lib)

## 📖 Installation
1. Kopiere den Ordner `salkin_elevator` in dein `resources` Verzeichnis.
2. Füge `ensure salkin_elevator` in deine `server.cfg` ein.
3. Konfiguriere deine Standorte in der `config.lua`.
