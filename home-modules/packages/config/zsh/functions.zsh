zstyle ':completion:*' menu select
setopt auto_menu
bindkey -v

notify_done() {
    local status_code=$?
    local cmd="${history[$HISTCMD]%% NT*}"
    if [[ $status_code -eq 0 ]]; then
        notify-send -i dialog-ok "Done: $cmd" "Finished successfully."
    else
        notify-send -u critical -i dialog-error "Failed: $cmd" "Exit status: $status_code"
    fi
    return $status_code
}

_nh-os() {
  local subcmd="$1"; shift
  git -C ~/nixos add -A
  nh os "$subcmd" --ask ~/nixos "$@"
}

ns()  { _nh-os switch "$@" }
nst() { _nh-os test "$@" }
nsb() { _nh-os build "$@" }

nsr() { nh os rollback --ask "$@" }
nsi() { nh os info }

# Running system vs newest generation (e.g. what autoUpgrade built for next boot)
nsd()  { dix diff /run/current-system /nix/var/nix/profiles/system }
# Booted system vs running system (what changed since the last reboot)
nsdb() { dix diff /run/booted-system /run/current-system }
