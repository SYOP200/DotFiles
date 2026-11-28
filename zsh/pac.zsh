# pac: pacman-style frontend for Homebrew
# colors come from the ghostty palette

typeset -gA _pc=(
  blue  $'\e[1;38;2;127;184;217m'
  green $'\e[1;38;2;62;212;156m'
  gold  $'\e[1;38;2;224;182;74m'
  gray  $'\e[38;2;107;119;111m'
  bold  $'\e[1m'
  reset $'\e[0m'
)

_pac_msg() { print -r -- "${_pc[blue]}::${_pc[reset]} ${_pc[bold]}$*${_pc[reset]}"; }
_pac_sub() { print -r -- "${_pc[green]} ->${_pc[reset]} $*"; }
_pac_err() { print -r -- "${_pc[gold]}error:${_pc[reset]} $*" >&2; }

_pac_help() {
  print -r -- "${_pc[bold]}usage:${_pc[reset]}  pac <operation> [targets]"
  print -r -- ""
  print -r -- "${_pc[blue]}sync${_pc[reset]}"
  print -r -- "  -S   <pkg>     install"
  print -r -- "  -Sy            update package databases"
  print -r -- "  -Su            upgrade installed packages"
  print -r -- "  -Syu           update databases and upgrade everything"
  print -r -- "  -Ss  <query>   search"
  print -r -- "  -Si  <pkg>     package info"
  print -r -- "  -Sc            clean the cache"
  print -r -- "  -Scc           clean the cache completely"
  print -r -- "${_pc[blue]}remove${_pc[reset]}"
  print -r -- "  -R   <pkg>     remove"
  print -r -- "  -Rs  <pkg>     remove and clean up unused dependencies"
  print -r -- "  -Rns <pkg>     same as -Rs"
  print -r -- "${_pc[blue]}query${_pc[reset]}"
  print -r -- "  -Q             list installed packages with versions"
  print -r -- "  -Qe            list explicitly installed packages"
  print -r -- "  -Qs  <query>   search installed packages"
  print -r -- "  -Qi  <pkg>     package info"
  print -r -- "  -Ql  <pkg>     list files installed by a package"
  print -r -- "  -Qu            list outdated packages"
  print -r -- "  -Qdt           list orphaned dependencies"
}

pac() {
  local op="$1"
  if [[ -z "$op" || "$op" == "-h" || "$op" == "--help" ]]; then
    _pac_help
    return 0
  fi
  shift

  case "$op" in
    -S)
      (( $# )) || { _pac_err "no targets specified"; return 1 }
      _pac_msg "Installing $*..."
      brew install "$@"
      ;;
    -Sy|-Syy)
      _pac_msg "Synchronizing package databases..."
      brew update
      ;;
    -Su)
      _pac_msg "Starting full system upgrade..."
      brew upgrade "$@"
      ;;
    -Syu|-Syyu)
      _pac_msg "Synchronizing package databases..."
      brew update || return
      _pac_msg "Starting full system upgrade..."
      brew upgrade "$@"
      ;;
    -Ss)
      (( $# )) || { _pac_err "no search term specified"; return 1 }
      brew search "$@"
      ;;
    -Si|-Qi)
      (( $# )) || { _pac_err "no targets specified"; return 1 }
      brew info "$@"
      ;;
    -Sc)
      _pac_msg "Cleaning package cache..."
      brew cleanup
      ;;
    -Scc)
      _pac_msg "Removing all cached packages..."
      brew cleanup --prune=all
      ;;
    -R)
      (( $# )) || { _pac_err "no targets specified"; return 1 }
      _pac_msg "Removing $*..."
      brew uninstall "$@"
      ;;
    -Rs|-Rns|-Rn)
      (( $# )) || { _pac_err "no targets specified"; return 1 }
      _pac_msg "Removing $*..."
      brew uninstall "$@" || return
      _pac_msg "Removing unused dependencies..."
      brew autoremove
      ;;
    -Q)
      brew list --versions "$@"
      ;;
    -Qe)
      brew leaves
      ;;
    -Qs)
      (( $# )) || { _pac_err "no search term specified"; return 1 }
      brew list --versions | grep -i --color=auto -- "$1"
      ;;
    -Ql)
      (( $# )) || { _pac_err "no targets specified"; return 1 }
      brew list "$@"
      ;;
    -Qu)
      brew outdated
      ;;
    -Qdt)
      _pac_msg "Orphaned dependencies:"
      brew autoremove --dry-run
      ;;
    *)
      _pac_err "invalid option '$op' (use pac -h for help)"
      return 1
      ;;
  esac
}
