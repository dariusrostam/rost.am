This is the code for the website of Darius Rostam.

## Server (mbp)

Die Arbeitskopie liegt auf dem Server unter `~/projects/website`. Änderungen werden dort gemacht, committet und nach GitHub gepusht; der Push löst den Build aus.

Täglicher Bluesky-Rebuild: Cron auf dem Server, 7:00 Uhr (Europe/Berlin), ruft `scripts/daily-rebuild.sh` auf. Das Skript legt per GitHub-API einen leeren Commit auf `main` an. Log: `~/.local/state/website-rebuild.log`. Trockenlauf: `scripts/daily-rebuild.sh --dry-run`.
