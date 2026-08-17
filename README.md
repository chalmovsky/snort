# snort

One line and this Mac does not sleep — lid open or closed — until you hit
Ctrl-C.

```
$ snort
snort: ID please (sudo). the good stuff is behind the counter.
Password:
snort: oooooh yeah, that's the good stuff...
snort: (Ctrl-C when you've had enough)
  (o_O)  wired for 04:12:37
```

Asks for your password once, then holds the machine awake and prints a running
timer. Ctrl-C (or closing the terminal window) sobers it up and puts everything
back.

```
^C
snort: aaand it's gone. comedown initiated.
snort:   sober: disablesleep=0, displaysleep: battery=2 ac=10
```

## What it changes

| setting | while running | on exit |
| --- | --- | --- |
| `disablesleep` | `1` — lid close no longer sleeps the machine | back to whatever it was (normally `0`) |
| `displaysleep` | `0` — screen never blanks on its own | back to the per-source values it read at launch |
| `caffeinate -dimsu` | running as a child process | killed |

The greeting and the comedown line are picked at random from a small stash in
the script — add your own to the `hits` / `comedowns` arrays up top.

Originals are read from `pmset` at launch rather than hardcoded, so changing
your Energy Saver prefs later doesn't break the restore.

Sudo credentials are kept warm in a background loop. Without that, Ctrl-C after
a few hours would stall on a password prompt at exactly the wrong moment.

Traps `INT`, `TERM`, `HUP` and `EXIT` — so closing the terminal cleans up too.

## Install

```
./install.sh
```

Symlinks `/usr/local/bin/snort` here, so edits to this file take effect
immediately with no re-copy.

## Caveats

- **The built-in screen is physically dark with the lid shut.** Nothing can
  change that. The Mac stays awake and running; you just can't see it without
  an external display.
- **Heat and battery.** A closed laptop has no airflow, and with sleep disabled
  it will snort the whole battery down to 0% and faceplant rather than sleeping.
  It warns you if you start on battery. Stay on AC for long sessions.
- A hard kill (`kill -9`, power loss, panic) skips the trap — no comedown, and
  the settings stay applied. Sober it up by hand:

  ```
  sudo pmset -a disablesleep 0 && sudo pmset -b displaysleep 2 && sudo pmset -c displaysleep 10
  ```
