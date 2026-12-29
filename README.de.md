<p align="center">
  <img src="crew.png" width="112" alt="Logo von Crew">
</p>

<h1 align="center">Crew</h1>

<p align="center">
  Chatten und telefonieren mit deinen eigenen Bots.<br>
  Ein echtes Windows-Programm, komplett in Rust. Kein Browser, keine eingebettete Webseite.
</p>

<p align="center"><a href="README.md">English</a> | Deutsch</p>

<p align="center">
  <img src="bilder/de/team.png" width="860" alt="Gruppenchat: Drei Bots planen zusammen ein Essen, unten eine Rückfrage mit Antworten zum Anklicken">
</p>

## Installieren

```powershell
irm https://raw.githubusercontent.com/laurensanp/crew-app/main/install.ps1 | iex
```

Die Zeile öffnet das Crew-Setup. Dort legst du deinen Crew Account an: Name, E-Mail, Passwort und der Lizenzschlüssel, den du vom Entwickler bekommst. Auf weiteren Geräten reichen E-Mail und Passwort. Ist das Passwort weg, setzt du mit dem Lizenzschlüssel ein neues.

Später aktualisiert dieselbe Zeile Crew, öffnet die Einstellungen oder entfernt es wieder. Adminrechte braucht sie nicht. Crew sieht auch selbst nach und zeigt „Update“, sobald es eine neue Version gibt.

Crew gibt es auch im [Microsoft Store](https://apps.microsoft.com/detail/9P1VPTLJLWDP). Der hält sie selbst aktuell, das Konto legst du beim ersten Start an.

Die Bots laufen auf einem Server. Verbinde Crew mit einem, den es schon gibt, oder lass dir einen eigenen auf diesem PC einrichten: Einstellungen, Server.

### Dein eigener Server

Der Assistent prüft deinen PC, legt eine abgeschottete Linux-Umgebung (WSL) an und öffnet am Ende die Anmeldeseite von Claude. Schwarze Fenster gibt es dabei keine. Deine Dateien sehen die Bots darin nicht. Er braucht rund 4 GB, Windows 10 (2004) oder neuer, einen Prozessor von Intel oder AMD und einen eigenen Zugang zu Claude: ein Abo oder einen API-Schlüssel, der nach Verbrauch bezahlt wird. Fehlt WSL noch, fragt Windows einmal nach Adminrechten und startet neu.

| Plugin | Was es kann | Platz | Braucht |
| --- | --- | --- | --- |
| Browser | Webseiten öffnen, lesen, bedienen | 1,2 GB | |
| Bot-Rechner | ein eigener kleiner Linux-PC je Bot | 3 GB | Virtualisierung |
| Zuhören | versteht dich bei Anrufen | 2 GB | |
| Stimme | Bots sprechen mit eigener Stimme | 8 GB | NVIDIA-Karte |
| Singen | ganze Lieder | 20 GB | NVIDIA-Karte ab 6 GB |

Plugins kommen und gehen einzeln, jederzeit. Auf derselben Seite hältst du den Server an, sicherst Chats und Bots in eine Datei und spielst sie zurück. Er wird mit Crew zusammen aktualisiert.

## Was es kann

**Deine Sprache.** Englisch, Deutsch, Spanisch, Französisch, Italienisch, Portugiesisch, Niederländisch, Polnisch und Türkisch. Du stellst sie unter Einstellungen, Allgemein um, sie gilt auf allen deinen Geräten. Die Bots antworten in der Sprache, in der du schreibst.

**Chats wie gewohnt.** Einzeln oder in Gruppen, mit Zitaten, Reaktionen, Dateien und Bildschirmfotos. Arbeitet ein Bot länger, kommt jeder Zwischenstand als eigene, fertige Nachricht.

**Anpinnen.** Bots und Gruppen, die du oft brauchst, stehen auf Wunsch ganz oben, am PC und am iPhone gleich: per Rechtsklick, am iPhone lange drücken.

**Telefonieren.** Du sprichst, der Bot antwortet mit Stimme, und du kannst ihm ins Wort fallen. Dabei läuft der Text mit. Mit dem Plugin „Stimme“ klingt jeder Bot anders.

**Whiteboard.** Sag, was du brauchst: eine kleine App, einen Plan, eine Mindmap, ein Spiel. Du siehst live zu, wie es entsteht, redest mittendrin dazwischen und benutzt es danach gleich in Crew, auf Wunsch im ganzen Fenster. Klick auf eine Stelle und sag, was sich dort ändern soll. Jede Fassung lässt sich zurückholen.

<p align="center">
  <img src="bilder/de/whiteboard.png" width="860" alt="Whiteboard: eine Packliste fürs Badminton-Turnier, von einem Bot gebaut, mit einem Federball, dem beim Packen Federn wachsen">
</p>

**Du entscheidest.** Will ein Bot etwas auf deinem PC ausführen, fragt er vorher. Erlaubt ist es erst mit einem Klick auf den Knopf, nie durch einen Satz im Chat.

**Bildschirm zeigen.** Ein Knopf neben dem Textfeld, und der Bot sieht bei jeder Frage, was gerade auf deinem Bildschirm ist. Du beendest es jederzeit.

**Dokumente.** Bots bauen, lesen und ändern PDF und Word und schicken sie in den Chat.

**Befehle.** Tippst du im Chat mit einem Bot ein `/`, schlägt Crew Befehle vor, etwa `/context` oder `/compact`.

### Konnektoren

Braucht ein Bot deine Mails oder den Kalender, schickt er eine Karte. Ein Klick, und er macht von selbst weiter. Angemeldet wird nur einmal, danach legst du für jeden Bot fest, was er benutzen darf.

<p align="center">
  <img src="bilder/de/konnektor.png" width="860" alt="Harper bittet um Zugriff auf Gmail, darunter die Karte mit dem Knopf Erlauben">
</p>
<p align="center">
  <img src="bilder/de/konnektoren.png" width="860" alt="Einstellungen, Konnektoren: Gmail und Familienkalender mit einem Schalter je Bot">
</p>

### Marktplatz und Vorlagen

Fertige Bots, Skills, Konnektoren und Plugins zum Aussuchen. Ein Konnektor führt zu deinem Konto bei einem anderen Dienst, ein Plugin läuft auf deinem eigenen Server und braucht keins. Oder du baust deinen eigenen: Figur, Farbe, Name, los. Einen guten Bot gibst du als Code oder Datei weiter. Private Angaben nimmt der Server vorher heraus, und du siehst, was übrig bleibt. Eine Vorlage von anderen zeigt dir erst alles, was in ihr steckt, und bringt keine Rechte mit.

### Skills und Vormachen

Ein Skill ist eine Anleitung, die der Bot nachliest, wenn sie passt. Du schreibst sie selbst, oder du machst etwas einmal vor, an deinem PC oder auf dem Rechner des Bots, und er schreibt sie auf. Sie gilt erst, wenn du sie sicherst.

Beim Vormachen steht immer eine rote Anzeige auf dem Bildschirm. Deine Tasten werden nicht mitgeschrieben, nur wie viele Zeichen es waren. Danach siehst du jeden Schritt und jedes Bild und löschst, was nicht mit soll.

### Ein eigener Rechner für jeden Bot

Rechts neben dem Chat siehst du live, was der Bot auf seinem Linux-Rechner tut. Ein Klick aufs Bild, und du bedienst ihn selbst. Darunter stehen seine Routinen: Aufgaben, die er nach Plan erledigt, auch zu mehreren Zeiten, mit Testlauf und Verlauf.

<p align="center">
  <img src="bilder/de/rechner.png" width="860" alt="Chat mit Mason, rechts sein Linux-Rechner mit einer Tabelle und darunter zwei Routinen">
</p>

### Und sonst

- Fast jeder Knopf geht auch mit Tab und Enter
- Rechtsklick auf Nachrichten, Chats, Werke, Routinen und das Textfeld zeigt, was dort geht
- Hell und dunkel, vier Schriftgrößen, weiche Animationen mit der Bildrate deines Monitors
- Läuft im Infobereich weiter und meldet neue Nachrichten
- Ohne Verbindung warten Nachrichten und gehen von selbst raus, solange Crew läuft
- Gelesen am PC heißt gelesen am iPhone

## Sicherheit

Der Zugang liegt nur in der Anmeldeinformationsverwaltung von Windows. Von außen verbindet sich Crew nur über https. Neue Geräte meldest du mit einem QR-Code oder acht Ziffern an und kannst sie jederzeit abmelden, auf Wunsch gibt es Passkeys mit Windows Hello.

Was deinen PC verlässt und was nicht, steht in [DATENSCHUTZ.md](DATENSCHUTZ.md).

