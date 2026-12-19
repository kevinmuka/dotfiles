# localbackup nei dotfiles

Il codice, il [manuale](https://github.com/kevinmuka/backupkit/blob/main/localbackup/README.md),
la [guida ai moduli](https://github.com/kevinmuka/backupkit/blob/main/localbackup/docs/APP_MODULE_GUIDE.md)
e il [changelog](https://github.com/kevinmuka/backupkit/blob/main/localbackup/docs/CHANGELOG.md)
sono nella repo BackupKit. In un checkout inizializzato i documenti si trovano
in `tools/backupkit/localbackup/`.

Dalla radice dei dotfiles, anche quando aggiorni un checkout esistente:

```sh
git submodule update --init --recursive -- tools/backupkit
~/.config/scripts/localbackup list
```

Il comando nei dotfiles rimane `~/.config/scripts/localbackup`. I LaunchAgent
che già lo usano e il workflow Alfred continuano a raggiungerlo da quel
percorso. Il TOML personale resta in `~/.config/localbackup/config.toml`.
Inizializzare il submodule non modifica gli archivi o avvia pianificazioni.

Apri una nuova shell Zsh dopo l'aggiornamento. Puoi anche eseguire
`source ~/.zsh/integrations/localbackup.zsh` nella shell corrente per
registrare il completamento della copia fissata nel submodule.
