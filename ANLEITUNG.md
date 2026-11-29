# Wachmacher – Wecker, der dich aus dem Bett zwingt

Ein Wecker mit deiner eigenen Musik, der erst still ist, wenn du
- das Handy **X-mal schüttelst** (Standard: 20), oder
- **Liegestütze** machst, die eine KI über die Kamera zählt (Standard: 10).

Mit einem **Konto (E-Mail + Passwort)** werden deine Wecker und deine Musik online gespeichert. Am PC hochladen, auf dem Handy benutzen. Wer sich einmal angemeldet hat, bleibt auf dem Gerät angemeldet, bis er auf „Abmelden" tippt.

## Dateien

| Datei | Wofür |
|---|---|
| `index.html` | die ganze App |
| `config.js` | Verbindung zu deinem Supabase-Projekt (hier trägst du 2 Werte ein) |
| `supabase-setup.sql` | richtet die Datenbank ein (einmal in Supabase ausführen) |
| `sw.js` | macht die App offline-fähig |
| `manifest.webmanifest`, `icon-*.png` | Name und Icon auf dem Startbildschirm |

---

## Teil 1: Konten-Server einrichten (Supabase, kostenlos)

Supabase speichert die Konten, die Wecker und die Musik. Der kostenlose Plan reicht: 1 GB für Musik, also ungefähr 200 Lieder.

1. Auf **supabase.com** ein kostenloses Konto anlegen.
2. **New project** → Name z. B. `wachmacher`, ein Datenbank-Passwort ausdenken (brauchst du später nicht), Region **Central EU (Frankfurt)** → **Create new project**. Kurz warten, bis das Projekt bereit ist.
3. Links auf **SQL Editor** → **New query**. Den kompletten Inhalt der Datei `supabase-setup.sql` hineinkopieren → **Run**. Unten sollte „Success" stehen.
4. Links auf **Project Settings** (Zahnrad) → **API** bzw. **API Keys**. Dort kopierst du:
   - die **Project URL** (sieht aus wie `https://abcdefgh.supabase.co`)
   - den **anon public** bzw. **publishable** Schlüssel
5. Die Datei `config.js` mit dem Editor öffnen und beides zwischen die Anführungszeichen eintragen:
   ```js
   supabaseUrl: 'https://abcdefgh.supabase.co',
   supabaseAnonKey: 'eyJhbGciOi...'
   ```
   ⚠️ Nur den **anon/publishable** Schlüssel nehmen, **niemals** den „service_role"/„secret" Schlüssel. Der anon-Schlüssel darf öffentlich sein: Die Datenbank-Regeln sorgen dafür, dass jeder nur seine eigenen Daten sieht.

## Teil 2: Online stellen (GitHub Pages)

1. Auf **github.com** ein kostenloses Konto anlegen.
2. Oben rechts **+** → **New repository** → Name `wachmacher` → **Public** → **Create repository**.
3. Auf **„uploading an existing file"** klicken und **alle Dateien** aus dem Ordner hineinziehen (auch die ausgefüllte `config.js`) → **Commit changes**.
4. **Settings** → **Pages** → Branch `main`, Ordner `/ (root)` → **Save**.
5. Nach 1–2 Minuten läuft die App unter `https://DEIN-NAME.github.io/wachmacher/`.

## Teil 3: Supabase den Link mitteilen

Damit die Links in den Bestätigungs- und Passwort-E-Mails zur App führen:

1. In Supabase links **Authentication** → **URL Configuration**.
2. **Site URL** = dein GitHub-Pages-Link, z. B. `https://DEIN-NAME.github.io/wachmacher/` → Save.
3. Unter **Redirect URLs** denselben Link hinzufügen.

**Optional:** Unter **Authentication → Sign In / Providers → Email** kannst du **„Confirm email"** ausschalten. Dann kann man sich sofort nach dem Registrieren anmelden, ohne erst die E-Mail zu bestätigen. Für eine App nur für dich ist das bequemer.

## Teil 4: Aufs Handy

- **Android (Chrome):** Link öffnen → Menü ⋮ → „App installieren" bzw. „Zum Startbildschirm hinzufügen".
- **iPhone (Safari):** Link öffnen → Teilen-Symbol → „Zum Home-Bildschirm".

Dann mit demselben Konto anmelden wie am PC. Wecker und Musik werden automatisch geladen.

---

## Wichtig beim Benutzen

- **Die App muss offen bleiben.** Eine Web-App kann nicht klingeln, wenn sie geschlossen oder das Handy gesperrt ist. Abends den **Nachtmodus** starten: Der Bildschirm bleibt an (gedimmte Uhr).
- **Ladekabel dran** und Lautstärke hoch.
- Musik wird zusätzlich auf dem Handy gespeichert. So klingelt der Wecker auch ohne Internet.
- Einmal jeden Wecker mit **„Jetzt testen"** ausprobieren. Dann hast du Kamera und Bewegungssensor schon erlaubt.
- **Liegestütze:** Handy seitlich auf den Boden stellen, ca. 1,5 m weg, sodass Schultern, Arme und Hüfte im Bild sind. Gezählt wird nur ganz runter (Ellbogen unter ca. 90°) und wieder ganz hoch, mit waagrechtem Körper.
- Klappt die Kamera nicht, kann man stattdessen schütteln (4× so oft).
- **Abmelden** löscht nur die Kopien auf dem Gerät. Im Konto bleibt alles gespeichert.
- Supabase pausiert kostenlose Projekte, wenn sie **eine Woche gar nicht benutzt** werden. Dann im Supabase-Dashboard auf „Restore" klicken. Die Wecker auf dem Handy klingeln trotzdem weiter.
