# Mini-Games

Kleine, modern gestaltete Spiele mit Godot 4.7 (GDScript) für Linux, Windows und Web (HTML5).
Sprachen: Deutsch und Englisch (erweiterbar).

Arbeitsanweisungen (auch für KI-Agenten): [AGENTS.md](AGENTS.md)

Pläne und Entscheidungen: [plans/](plans/00_README_Engine_und_Uebersicht.md)

🏠 **Hauptseite (ChobitsChii Hub):** [https://chobitschii.github.io/](https://chobitschii.github.io/)  
🌐 **Web-Portal / Im Browser spielen:** [https://chobitschii.github.io/games/](https://chobitschii.github.io/games/)

## Spiele
| Spiel | Version | Stand | Web (Browser) | Downloads / Releases |
|---|---|---|---|---|
| [Block Stack](block_stack/README.md) | `v1.2.2` | Vollständig spielbar (Marathon, Sprint, Ultra, CPU-Duell), M0–M7 fertig | [▶ Spielen](https://chobitschii.github.io/games/block_stack/) | [Release & Downloads](../../releases/tag/block_stack-latest) |
| [Lane Defenders](lane_defenders/README.md) | `v1.6.0` | Vollständig spielbar (20 Level in 4 Welten, 4 Bosskämpfe, Lexikon), M0–M7+ fertig | [▶ Spielen](https://chobitschii.github.io/games/lane_defenders/) | [Release & Downloads](../../releases/tag/lane_defenders-latest) |
| [Connect Four Deluxe](vier_gewinnt/README.md) | `v1.2.2` | Vollständig spielbar (vs. KI Leicht/Mittel/Schwer, Hotseat, Bitboard-Engine), M0–M6 fertig | [▶ Spielen](https://chobitschii.github.io/games/vier_gewinnt/) | [Release & Downloads](../../releases/tag/vier_gewinnt-latest) |
| [Asteroid Drift](asteroid_drift/README.md) | `v1.0.9` | Vollständig spielbar (10+ Wellen, Trägheitsphysik, Upgrades, UFOs, Minen), M0–M7 fertig | [▶ Spielen](https://chobitschii.github.io/games/asteroid_drift/) | [Release & Downloads](../../releases/tag/asteroid_drift-latest) |
| [Crypt Dash](crypt_dash/README.md) | `v1.3.2` | Vollständig spielbar (Top-Down Roguelite, Prozedurale Krypta, 15 Relikte, Multi-Phasen Bosse), M0–M7 fertig | [▶ Spielen](https://chobitschii.github.io/games/crypt_dash/) | [Release & Downloads](../../releases/tag/crypt_dash-latest) |
| [Neon Breakout](neon_breakout/README.md) | `v1.1.3` | Vollständig spielbar (10 Level, 6 Power-Ups, 7 Modi inkl. Bosskampf, Zeitangriff, Endlos, Chaos, Zen & Demo), M0–M8 fertig | [▶ Spielen](https://chobitschii.github.io/games/neon_breakout/) | [Release & Downloads](../../releases/tag/neon_breakout-latest) |
| [Lumaria: The Prismatic Odyssey](lumaria/README.md) | `v1.1.0` | Vollständig spielbar (Zelda-artiges RPG, 3 Dungeons, 3 Gadgets, 4 Bosse, Finale im Turm des Ewigen Prismas), M0–M8 fertig | [▶ Spielen](https://chobitschii.github.io/games/lumaria/) | [Release & Downloads](../../releases/tag/lumaria-latest) |

## Werkzeuge
```bash
tools/sync_shared.sh                  # shared/ in alle Spiele kopieren
tools/run_tests.sh                    # Tests aller Spiele
tools/build_all.sh [spiel]            # Linux-, Windows- und Web-Export nach build/
tools/serve_web.sh <spiel> [port]     # Web-Build lokal testen
tools/build_web_portal.sh [ziel]      # GitHub Pages Web-Portal lokal bauen
tools/package_release.sh <spiel> <v>  # Release-Archive (Linux .tar.gz, Windows/Web .zip) packen
```

Voraussetzung: Godot 4.7.2 mit Export-Templates (Linux, Windows, Web).
