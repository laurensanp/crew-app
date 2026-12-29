# Datenschutz

[English](PRIVACY.md)

Stand: 29. Dezember 2026. Gilt für Crew für Windows und den Server, den Crew auf deinem PC einrichtet.

**Kurz:** Deine Chats, Bots und Dateien bekommt der Entwickler nie. Ab Version 1.0.0 braucht Crew einen Crew Account. Dafür speichert der Lizenzserver die Angaben, die unter „Crew Account“ stehen. Es gibt keine Werbung und keine Statistik.

## Was auf deinem PC bleibt

- Chats, Bots, ihr Gedächtnis, deine Dateien und die Werke vom Whiteboard samt deinen Eingaben darin liegen auf dem Server, mit dem du Crew verbindest. Richtest du ihn mit Crew ein, ist das eine abgeschottete Linux-Umgebung auf deinem PC.
- Deine Einstellungen und ein kurzes Protokoll mit technischen Meldungen liegen im Ordner von Crew.
- Der Zugang zum Server liegt in der Anmeldeinformationsverwaltung von Windows, dein Zugang zu Claude auf dem Server.

## Crew Account

Ab Version 1.0.0. Der Lizenzserver des Entwicklers läuft bei Cloudflare, die Datenbank liegt in der EU. Er speichert:

- Vorname, Name und E-Mail, damit der Entwickler weiß, wem eine Lizenz gehört
- je Gerät den Namen des PCs, eine Kennung, die nur Crew benutzt, und wann es sich zuletzt gemeldet hat
- vom Lizenzschlüssel, vom Passwort und vom Zugang der Geräte nur Prüfsummen. Dein Passwort verlässt den PC nicht, nur ein daraus berechneter Wert

Falsche Anmeldungen landen für ein paar Tage im Protokoll des Servers, ohne E-Mail und IP-Adresse. Meldet sich ein Gerät 90 Tage lang nicht, muss es sich neu anmelden.

Crew meldet sich dort beim Start und alle sechs Stunden, um Lizenz und Updates zu prüfen. Cloudflare sieht dabei deine IP-Adresse, dort gelten die [Datenschutzhinweise von Cloudflare](https://www.cloudflare.com/privacypolicy/). Der Zugang liegt in der Anmeldeinformationsverwaltung von Windows. Ein Gerät meldest du unter Einstellungen, Allgemein ab. Willst du dein Konto löschen oder wissen, was darin steht, melde dich bei dem, von dem du den Lizenzschlüssel hast. Das Konto bleibt, bis es gelöscht wird.

## Was deinen PC verlässt

- **Crew Account:** siehe oben.

- **Anthropic (Claude):** Schreibst du einem Bot, gehen deine Nachricht, der nötige Verlauf und Dateien, die der Bot dafür liest, über deinen eigenen Zugang an Claude. Dort gelten die [Datenschutzhinweise von Anthropic](https://www.anthropic.com/legal/privacy).
- **Dein Server:** Läuft er nicht auf diesem PC, gehen die Chats verschlüsselt dorthin.
- **Konnektoren:** Verbindest du Gmail, einen Kalender oder einen anderen Dienst, tauscht der Bot mit ihm die Daten aus, die er für deine Aufgabe braucht. Das geschieht erst, wenn du es erlaubst. Du kannst es je Bot wieder abschalten.
- **Whiteboard:** Was du dort bestellst, deine Bilder dazu und die Stelle, die du anklickst, gehen an Claude. Will ein Bot an einem Werk weiterbauen, kann er auch lesen, was du darin eingetragen hast. Ein Werk selbst kommt erst ins Internet, wenn du es ihm erlaubst. Du kannst das im Menü des Werks wieder abschalten.
- **Webseiten:** Nutzt ein Bot den Browser, ruft er die Seiten von deinem Anschluss aus auf.
- **Downloads:** Beim Einrichten kommen Linux, Claude Code und Plugins von ihren Herstellern, zum Beispiel Microsoft, Canonical, Anthropic und Hugging Face. Kommt Crew nicht aus dem Microsoft Store, fragt sie außerdem beim Lizenzserver und im Microsoft Store nach neuen Versionen. Dein Server holt sich von GitHub alle paar Stunden den neuesten Marktplatz und schickt dabei nichts von dir mit. Diese Anbieter sehen dabei deine IP-Adresse.

## Mikrofon und Bildschirm

- Das Mikrofon ist nur an, wenn du mit einem Bot telefonierst oder dir deinen PC live ansiehst. Deine Sprache wird auf deinem Server in Text umgewandelt, der Text geht an Claude.
- Beim Live-Bild deines PCs laufen Bild, PC-Ton und Mikrofon über deinen Server. Schreibst du dabei dem Bot, dem du den Bildschirm zeigst, kann er das Bild von diesem Moment und zwei aus den Sekunden davor öffnen. Tut er das, gehen sie an Claude. Ton und Mikrofon bekommt nur, wer mit deinem Konto zuschaut, kein Bot. Ton gibt es nur im Vollbild, das Mikrofon hat dort einen eigenen Knopf zum Ausschalten. Der PC meldet je Übertragung, wenn sie beginnt und wenn das Mikrofon zum ersten Mal angeht. Sind andere im Raum oder im Gespräch, sag ihnen vorher Bescheid.
- Bildschirmfotos entstehen nur, wenn du sie auslöst, beim Vormachen oder wenn du einem Bot ein Programm freigibst. Crew fragt vorher, für welche. Mit Esc hältst du es sofort an. Was der Bot dabei sieht, geht an Claude.

## Löschen

- Einzelne Bots und Chats löschst du in Crew.
- Den Server löschst du mit allem darin über das Crew-Setup, in der Version aus dem Microsoft Store unter Einstellungen, Server.
- Crew selbst entfernst du in den Einstellungen von Windows.
- Was schon bei Anthropic oder einem verbundenen Dienst liegt, löschst du dort.

## Künstliche Intelligenz

Antworten der Bots erzeugt eine künstliche Intelligenz. Sie können falsch sein. Unangemessene Inhalte meldest du in Crew unter Einstellungen, Allgemein, „Etwas melden“.

## Kontakt

Fragen und Meldungen: [github.com/laurensanp/crew-app/issues](https://github.com/laurensanp/crew-app/issues). Schreib dort nichts Vertrauliches hinein, die Seite ist öffentlich.
