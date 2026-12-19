# Load the completion integration from the pinned macbackup source.
() {
  local integration="${${(%):-%x}:A:h:h:h:h}/tools/backupkit/macbackup/completions/zsh/macbackup.zsh"
  [[ -r "$integration" ]] || return 0
  source "$integration"
}
