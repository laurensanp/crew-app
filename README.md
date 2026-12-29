<p align="center">
  <img src="crew.png" width="112" alt="Crew logo">
</p>

<h1 align="center">Crew</h1>

<p align="center">
  Chat and call with your own bots.<br>
  A real Windows program, written entirely in Rust. No browser, no embedded web page.
</p>

<p align="center">English | <a href="README.de.md">Deutsch</a></p>

<p align="center">
  <img src="bilder/team.png" width="860" alt="Group chat: three bots plan a dinner together, with a question and clickable answers at the bottom">
</p>

## Install

```powershell
irm https://raw.githubusercontent.com/laurensanp/crew-app/main/install.ps1 | iex
```

This line opens the Crew setup. There you create your Crew account: name, email, password and the license key you get from the developer. On further devices, email and password are enough. If you lose the password, you set a new one with the license key.

Later, the same line updates Crew, opens the settings or removes it. It needs no admin rights. Crew also checks by itself and shows “Update” as soon as there is a new version.

Crew is also available in the [Microsoft Store](https://apps.microsoft.com/detail/9P1VPTLJLWDP). The Store keeps it up to date, and you create the account on first start.

The bots run on a server. Connect Crew to one that already exists, or have your own set up on this PC: Settings, Server.

### Your own server

The assistant checks your PC, creates an isolated Linux environment (WSL) and finally opens Claude's sign-in page. There are no black console windows. The bots can't see your files from in there. It needs about 4 GB, Windows 10 (2004) or newer, an Intel or AMD processor and your own access to Claude: a subscription or an API key that is billed by usage. If WSL is missing, Windows asks once for admin rights and restarts.

| Plugin | What it does | Space | Needs |
| --- | --- | --- | --- |
| Browser | open, read and use web pages | 1.2 GB | |
| Bot computers | a small Linux PC of its own for each bot | 3 GB | virtualization |
| Listening | understands you on calls | 2 GB | |
| Voice | bots speak with their own voice | 8 GB | NVIDIA card |
| Singing | whole songs | 20 GB | NVIDIA card with 6 GB or more |

Plugins can be added and removed one by one at any time. On the same page you stop the server, back up chats and bots to a file and restore them. It is updated together with Crew.

## What it does

**Your language.** English, German, Spanish, French, Italian, Portuguese, Dutch, Polish and Turkish. You switch under Settings, General, and it applies to all your devices. The bots answer in the language you write in.

**Chats the way you know them.** One on one or in groups, with quotes, reactions, files and screenshots. If a bot works longer, every interim result arrives as a finished message of its own.

**Pinning.** Bots and groups you need often stay at the top, the same on PC and iPhone: right-click, or press and hold on iPhone.

**Calls.** You talk, the bot answers with a voice, and you can interrupt it. The text runs along. With the “Voice” plugin every bot sounds different.

**Whiteboard.** Say what you need: a small app, a plan, a mind map, a game. You watch it take shape live, chime in halfway through and then use it right in Crew, in the full window if you like. Click a spot and say what should change there. Every version can be restored.

<p align="center">
  <img src="bilder/whiteboard.png" width="860" alt="Whiteboard: a packing list for a badminton tournament built by a bot, with a shuttlecock that grows feathers as you pack">
</p>

**You decide.** If a bot wants to run something on your PC, it asks first. Only a click on the button allows it, never a sentence in the chat.

**Show your screen.** One button next to the text field, and with every question the bot sees what is on your screen. You end it at any time.

**Documents.** Bots create, read and edit PDF and Word files and send them to the chat.

**Commands.** Type a `/` in a chat with a bot and Crew suggests commands such as `/context` or `/compact`.

### Connectors

If a bot needs your emails or calendar, it sends a card. One click, and it continues by itself. You sign in only once, then you decide for each bot what it may use.

<p align="center">
  <img src="bilder/konnektor.png" width="860" alt="Harper asks for access to Gmail, with a card and the button to allow it below">
</p>
<p align="center">
  <img src="bilder/konnektoren.png" width="860" alt="Settings, Connectors: Gmail and family calendar with a switch for each bot">
</p>

### Marketplace and templates

Ready-made bots, skills, connectors and plugins to choose from. A connector links to your account with another service, a plugin runs on your own server and needs none. Or build your own: character, color, name, done. You pass on a good bot as a code or file. The server removes private details first, and you see what is left. A template from someone else shows you everything inside first and comes with no permissions.

### Skills and demonstrating

A skill is a guide the bot looks up when it fits. You write it yourself, or you demonstrate something once, on your PC or on the bot's computer, and the bot writes it down. It only takes effect once you save it.

While you demonstrate, a red indicator is always on the screen. Your keystrokes are not recorded, only how many characters there were. Afterwards you see every step and picture and delete whatever shouldn't go along.

### A computer for every bot

Next to the chat you see live what the bot is doing on its Linux computer. One click on the picture and you control it yourself. Below it are its routines: tasks it does on a schedule, at several times if you like, with a test run and history.

<p align="center">
  <img src="bilder/rechner.png" width="860" alt="Chat with Mason, on the right his Linux computer with a spreadsheet and two routines below it">
</p>

### And also

- Almost every button also works with Tab and Enter
- Right-click messages, chats, creations, routines and the text field to see what you can do there
- Light and dark, four text sizes, smooth animations at your monitor's refresh rate
- Keeps running in the system tray and notifies you of new messages
- Without a connection, messages wait and are sent by themselves as long as Crew is running
- Read on the PC means read on the iPhone

## Security

The access is stored only in Windows Credential Manager. From outside, Crew only connects over https. You sign in new devices with a QR code or eight digits and can sign them out at any time. Passkeys with Windows Hello are available if you want them.

What leaves your PC and what doesn't is described in [PRIVACY.md](PRIVACY.md).

