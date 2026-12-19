# macbackup nei dotfiles

Il repository [kevinmuka/macbackup](https://github.com/kevinmuka/macbackup) contiene il codice e la documentazione. Consulta il [manuale in inglese](https://github.com/kevinmuka/macbackup/blob/main/README.md) o il [manuale in italiano](https://github.com/kevinmuka/macbackup/blob/main/README.it.md). In un checkout dei dotfiles, il codice Python è in `tools/backupkit/macbackup/app/`.

I dotfiles fissano un commit di BackupKit, che a sua volta fissa la revisione di
macbackup usata da `~/.config/scripts/macbackup`. Per scaricarla dopo un clone o
un aggiornamento dei dotfiles, esegui dalla radice del repository:

```sh
git submodule update --init --recursive -- tools/backupkit
macbackup --version
```

Per aggiornare macbackup, integra una revisione pubblicata e verificata
nel submodule della suite BackupKit. Dopo aver pubblicato il commit della
suite, aggiorna il puntatore `tools/backupkit` dei dotfiles alla revisione
che lo contiene.

Il launcher dei dotfiles usa Python 3.11 o successivo e rclone nel `PATH`.
L'integrazione Zsh carica il completamento dalla stessa revisione del comando.
