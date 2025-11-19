#!/bin/sh

log() {
    printf "[doorstop.sh] %s\n" "$@"
}

########################################
# DETECTAR GAME PATH
########################################

GAME_EXE="REPO.exe"
GAMEDIR="$(dirname "$0")"

########################################
# DETECTAR PERFIL r2modman (Flatpak o nativo)
########################################

# Comprobar instalación Flatpak
if [ -d "$HOME/.var/app/com.r2modman.r2modmanplus/config/r2modmanPlus-local/REPO/profiles" ]; then
    PROFILE_BASE="$HOME/.var/app/com.r2modman.r2modmanplus/config/r2modmanPlus-local/REPO/profiles"
    ACTIVE_FILE="$(dirname "$PROFILE_BASE")/activeProfile.json"
# Si no es Flatpak, asumimos instalación nativa
elif [ -d "$HOME/.config/r2modmanPlus-local/REPO/profiles" ]; then
    PROFILE_BASE="$HOME/.config/r2modmanPlus-local/REPO/profiles"
    ACTIVE_FILE="$(dirname "$PROFILE_BASE")/activeProfile.json"
else
    log "ERROR: No se encontró la carpeta de perfiles de r2modman."
    exit 1
fi

# Perfil definido por variable de entorno (opcional)
R2PROFILE="${R2PROFILE:-}"

# Detectar perfil activo desde activeProfile.json
if [ -z "$R2PROFILE" ] && [ -f "$ACTIVE_FILE" ]; then
    R2PROFILE=$(grep -Po '(?<="selectedProfile": ")[^"]*' "$ACTIVE_FILE")
    log "Perfil activo detectado en r2modman: $R2PROFILE"
fi

# Si falla, usar el primer perfil disponible
if [ -z "$R2PROFILE" ]; then
    R2PROFILE=$(find "$PROFILE_BASE" -mindepth 1 -maxdepth 1 -type d | head -n 1 | xargs -n1 basename)
    log "No se encontró activeProfile.json, usando primer perfil disponible: $R2PROFILE"
fi

PROFILEDIR="$PROFILE_BASE/$R2PROFILE"
if [ ! -d "$PROFILEDIR" ]; then
    log "ERROR: El perfil activo no existe: $PROFILEDIR"
    exit 1
fi

log "Usando perfil: $PROFILEDIR"

########################################
# Loader
########################################

log "Sincronizando BepInEx con el perfil activo..."

if [ ! -d "$PROFILEDIR/BepInEx" ]; then
    log "ERROR: El perfil no tiene carpeta BepInEx: $PROFILEDIR/BepInEx"
    exit 1
fi

# Sincronizar
rsync -a --delete "$PROFILEDIR/BepInEx/" "$GAMEDIR/BepInEx/"

# Copiar winhttp.dll al directorio del juego
if [ -f "$PROFILEDIR/winhttp.dll" ]; then
    log "Sincronizando winhttp.dll..."
    cp "$PROFILEDIR/winhttp.dll" "$GAMEDIR/winhttp.dll"
else
    log "ADVERTENCIA: El perfil no tiene winhttp.dll"
fi

########################################
# VERIFICAR EL EJECUTABLE DEL JUEGO
########################################

GAME_PATH="$GAMEDIR/$GAME_EXE"

if [ ! -f "$GAME_PATH" ]; then
    log "ERROR: No se encontró el ejecutable del juego: $GAME_PATH"
    exit 1
fi

########################################
# CONFIGURAR DOORSTOP
########################################

export DOORSTOP_ENABLE=TRUE
export DOORSTOP_INVOKE_DLL_PATH="$GAMEDIR/BepInEx/core/BepInEx.Preloader.dll"
export DOORSTOP_CORLIB_OVERRIDE_PATH=""
export WINEDLLOVERRIDES="winhttp=n,b"

########################################
# LANZAR EL JUEGO
########################################

log "Lanzando REPO con BepInEx + mods desde perfil: $PROFILEDIR..."
exec "$@"
