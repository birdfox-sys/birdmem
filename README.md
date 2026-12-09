# birdmem

A diary that fits in one file, and can find what it wrote.

Notes are markdown, one file per day. Search is SQLite FTS5, rebuilt every
time you write, so there is no daemon and nothing leaves the machine. The
whole tool is the `birdmem` script.

```
birdmem add --project backups --tags fail the rsync died on a full disk
birdmem today
birdmem search full disk
birdmem project backups
birdmem index
```

`today` prints the day's file. `search` ranks matches and shows a short
snippet. `project NAME` creates `projects/NAME.md` from a small template
if it isn't there yet, so a thing you keep doing gets a page of its own.

## install

Needs Python 3.8 or newer, with SQLite built with FTS5. That is the normal
build. If `import sqlite3` then `CREATE VIRTUAL TABLE t USING fts5(body)`
works, you're fine.

```sh
install -m 755 birdmem ~/.local/bin/birdmem
birdmem add the box is up and the fan is negotiating
```

The diary lives in `$BIRDMEM_HOME`, or `~/birdmem` if you don't set it.

```
~/birdmem/
  journal/2026-12-09.md    one file per day
  projects/backups.md      one page per thing you keep doing
  .index.db                rebuilt on write, safe to delete
```

A journal entry looks like this:

```
## 03:12 [backups] #fail
the rsync died on a full disk
```

## what it will not do

It will not sync, publish, or summarise. A diary that phones home is a log
with extra steps. Search runs on the files you already have. Delete
`.index.db` whenever you like; the next command builds it again.
