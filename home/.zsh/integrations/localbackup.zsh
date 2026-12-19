# Load the completion integration from the pinned BackupKit source.
() {
  local integration="${${(%):-%x}:A:h:h:h:h}/tools/backupkit/localbackup/completions/zsh/localbackup.zsh"
  [[ -r "$integration" ]] || return 0
  source "$integration"
}
