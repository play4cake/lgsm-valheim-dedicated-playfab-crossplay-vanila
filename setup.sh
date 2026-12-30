#!/usr/bin/env bash
# EN: Prepares everything the Valheim container needs:
#     - data folders owned by uid 1000 (the "linuxgsm" user inside the image)
#     - LinuxGSM config  <DATA_DIR>/config-lgsm/vhserver/vhserver.cfg  from config/vhserver.cfg.template + .env
#     - optional: Podman Quadlet unit in /etc/containers/systemd/
#
#   Usage:
#     sudo ./setup.sh             # render config, then start with:  docker compose up -d
#     sudo ./setup.sh --podman    # same + install the Quadlet unit, then:  systemctl start lgsm-valheim
#     ./setup.sh --dry-run        # show what would be written, change nothing
# RU: Готовит всё, что нужно контейнеру Valheim:
#     - папки данных с владельцем uid 1000 (пользователь "linuxgsm" внутри образа)
#     - конфиг LinuxGSM  <DATA_DIR>/config-lgsm/vhserver/vhserver.cfg  из config/vhserver.cfg.template + .env
#     - по желанию: юнит Podman Quadlet в /etc/containers/systemd/
#
#   Запуск:
#     sudo ./setup.sh             # создать конфиг, затем запустить:  docker compose up -d
#     sudo ./setup.sh --podman    # то же + установить юнит Quadlet, затем:  systemctl start lgsm-valheim
#     ./setup.sh --dry-run        # показать, что будет записано, ничего не менять
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
cd "$HERE"

DRY_RUN=0
PODMAN=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1 ;;
    --podman)  PODMAN=1 ;;
    -h|--help)
      case ${LC_ALL:-${LC_MESSAGES:-${LANG:-}}} in ru*) l=RU ;; *) l=EN ;; esac
      awk -v l="$l:" 'NR > 1 && !/^#/ {exit} /^# (EN|RU): / {on = $2 == l; sub(/(EN|RU): /, "")} on {sub(/^# ?/, ""); print}' "$0"
      exit 0 ;;
    *) echo "Unknown option: $arg" >&2; exit 2 ;;
  esac
done

say()  { printf '\033[1;32m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[!]\033[0m %s\n' "$*" >&2; }
die()  { printf '\033[1;31m[x]\033[0m %s\n' "$*" >&2; exit 1; }

# --- settings · настройки -------------------------------------------------
if [[ ! -f .env ]]; then
  [[ "$DRY_RUN" == 1 ]] || { cp .env.example .env; say "Created .env from .env.example - check it, then run setup.sh again"; exit 0; }
  ENV_FILE=.env.example
else
  ENV_FILE=.env
fi
set -a
# shellcheck disable=SC1090
source "$ENV_FILE"
set +a

for v in SERVER_NAME SERVER_PASSWORD WORLD_NAME PUBLIC CROSSPLAY SAVE_INTERVAL BACKUPS BACKUP_SHORT \
         BACKUP_LONG PORT PORT_LAST LOG_DAYS QUERY_DELAY DATA_DIR CONTAINER_NAME IMAGE; do
  [[ -n "${!v:-}" ]] || die "$v is empty in $ENV_FILE"
done
WORLD_MODIFIERS="${WORLD_MODIFIERS:-}"
[[ "$CROSSPLAY" == 0 || "$CROSSPLAY" == 1 ]] || die "CROSSPLAY must be 0 or 1"
# EN: Valheim only checks that -crossplay is present (any value means on)
# RU: Valheim проверяет только наличие -crossplay (любое значение означает «включено»)
# shellcheck disable=SC2034  # render() reads it by name · render() читает её по имени
if [[ "$CROSSPLAY" == 1 ]]; then CROSSPLAY_FLAG="-crossplay"; else CROSSPLAY_FLAG=""; fi

# EN: Valheim refuses to start with a short password or a password that is part of the name
# RU: Valheim не запускается с коротким паролем или с паролем, который входит в имя сервера
(( ${#SERVER_PASSWORD} >= 5 )) || die "SERVER_PASSWORD must be 5 characters or more"
[[ "$SERVER_NAME" != *"$SERVER_PASSWORD"* ]] || die "SERVER_PASSWORD must not be part of SERVER_NAME"
[[ "$WORLD_NAME" =~ ^[A-Za-z0-9_-]+$ ]] || die "WORLD_NAME: use letters, digits, _ or - (no spaces)"
(( PORT_LAST == PORT + 2 )) || die "PORT_LAST must be PORT+2 (now PORT=$PORT, PORT_LAST=$PORT_LAST)"

# EN: absolute data path (Quadlet needs it, Docker is fine either way)
# RU: абсолютный путь к данным (нужен для Quadlet, Docker подходит любой)
case "$DATA_DIR" in /*) ;; *) DATA_DIR="$HERE/${DATA_DIR#./}" ;; esac

# --- render helpers · функции подстановки ---------------------------------
# EN: Escape a value for a double-quoted bash string (LinuxGSM config is sourced by bash)
# RU: Экранирует значение для строки bash в двойных кавычках (конфиг LinuxGSM читает bash)
esc() { local s="$1"; s="${s//\\/\\\\}"; s="${s//\"/\\\"}"; s="${s//\$/\\\$}"; s="${s//\`/\\\`}"; printf '%s' "$s"; }

# EN: render <template>  -> stdout, replaces @VAR@ with escaped values
# RU: render <шаблон>  -> stdout, заменяет @VAR@ экранированными значениями
render() {
  local line v
  while IFS= read -r line || [[ -n "$line" ]]; do
    for v in SERVER_NAME SERVER_PASSWORD WORLD_NAME PUBLIC CROSSPLAY CROSSPLAY_FLAG WORLD_MODIFIERS SAVE_INTERVAL \
             BACKUPS BACKUP_SHORT BACKUP_LONG PORT PORT_LAST LOG_DAYS QUERY_DELAY DATA_DIR CONTAINER_NAME IMAGE; do
      line="${line//@$v@/$(esc "${!v}")}"
    done
    printf '%s\n' "$line"
  done < "$1"
}

put() {  # put <path> <mode>  (content from stdin) · put <путь> <режим>  (содержимое из stdin)
  local path="$1" mode="$2" tmp
  if [[ "$DRY_RUN" == 1 ]]; then
    echo "----- $path ($mode)"; cat; echo "-----"; return
  fi
  tmp="$(mktemp)"; cat > "$tmp"
  install -m "$mode" "$tmp" "$path"; rm -f "$tmp"
}

# --- folders · папки ------------------------------------------------------
CFG_DIR="$DATA_DIR/config-lgsm/vhserver"
WORLDS_DIR="$DATA_DIR/.config/unity3d/IronGate/Valheim/worlds_local"
if [[ "$DRY_RUN" == 1 ]]; then
  say "[dry-run] would create $CFG_DIR, $WORLDS_DIR, $DATA_DIR/log (owner 1000:1000)"
else
  [[ $EUID -eq 0 ]] || warn "Not root: folders may end up with the wrong owner (needs 1000:1000). Use sudo."
  mkdir -p "$CFG_DIR" "$WORLDS_DIR" "$DATA_DIR/log/console" "$DATA_DIR/log/script"
fi

# --- LinuxGSM config · конфиг LinuxGSM ------------------------------------
say "LinuxGSM config -> $CFG_DIR/vhserver.cfg"
render config/vhserver.cfg.template | put "$CFG_DIR/vhserver.cfg" 0640

if [[ "$DRY_RUN" != 1 && $EUID -eq 0 ]]; then
  chown -R 1000:1000 "$DATA_DIR"
fi

# --- Podman Quadlet (optional) · Podman Quadlet (по желанию) --------------
if [[ "$PODMAN" == 1 ]]; then
  QDIR=/etc/containers/systemd
  say "Podman Quadlet -> $QDIR/$CONTAINER_NAME.container"
  [[ "$DRY_RUN" == 1 ]] || { [[ $EUID -eq 0 ]] || die "--podman needs root"; mkdir -p "$QDIR"; }
  render podman/lgsm-valheim.container.template | put "$QDIR/$CONTAINER_NAME.container" 0644
  if [[ "$DRY_RUN" != 1 ]]; then
    systemctl daemon-reload
    say "Start it:  systemctl start $CONTAINER_NAME   (first start downloads ~2 GB, give it a few minutes)"
  fi
else
  say "Start it:  docker compose up -d   (first start downloads ~2 GB, give it a few minutes)"
fi

cat <<EOF

  Ports to open (UDP): $PORT-$PORT_LAST
  Server name:         $SERVER_NAME
  World:               $WORLD_NAME (a new one is created on first start)
  Join code (crossplay) shows up in the log after start:
    grep -h "join code" "$DATA_DIR"/log/console/vhserver-console.log | tail -1
EOF
