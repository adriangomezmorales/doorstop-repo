# REPO BepInEx Loader for Linux with Proton (Steam)

Automatic script to load BepInEx from r2modman (native or Flatpak) using winhttp.dll + Doorstop under Proton.

Features:
- Automatically detects the active r2modman profile
- Syncs BepInEx and mods every time you launch the game
- Uses winhttp.dll injection on Proton
- Runs the game with mods directly from Steam
- Stores logs in the game directory

------------------------------------------------------------
## Features
------------------------------------------------------------

- Works with r2modman native or Flatpak installations
- Correctly reads activeProfile.json
- Automatically syncs BepInEx and mods from the active profile
- Fully configures Doorstop for Proton
- Compatible with Proton Experimental / Proton 9.x+ (others may also work)

------------------------------------------------------------
## Installation
------------------------------------------------------------

1. Open the game directory through Steam:
 Steam -> Library -> Right click game -> Manage -> Browse local files

2. Copy `doorstop.sh` from this repository into the game folder (the one containing REPO.exe).

3. Make the script executable:
```console
chmod +x doorstop.sh
```

------------------------------------------------------------
## Steam Setup
------------------------------------------------------------

1. Steam -> Right click the game -> Properties
2. In "Launch options", enter:

 ./doorstop.sh %command% > doorstop.log 2>&1

This:
- Runs the loader
- Launches the game normally
- Saves the log to: ./doorstop.log inside the game directory

------------------------------------------------------------
## (Optional) Recommended Proton Version
------------------------------------------------------------

Steam -> Right click game -> Properties -> Compatibility
Enable “Force use of a specific Steam Play compatibility tool”

Choose:
- Proton Experimental
or
- Proton 9.0-4

------------------------------------------------------------
## Expected r2modman Profile Structure
------------------------------------------------------------

### Flatpak installation:
~/.var/app/com.r2modman.r2modmanplus/config/r2modmanPlus-local/REPO/

### Native installation:
~/.config/r2modmanPlus-local/REPO/

A valid profile contains:

profiles/<active_profile>/BepInEx/
profiles/<active_profile>/winhttp.dll
activeProfile.json

------------------------------------------------------------
## Logs
------------------------------------------------------------

The script creates a log inside the game directory:

doorstop.log

------------------------------------------------------------
## Optional Environment Variables
------------------------------------------------------------

To force a specific profile:

R2PROFILE=MyProfileName ./doorstop.sh %command%

------------------------------------------------------------
## Troubleshooting
------------------------------------------------------------

### Mods are not loading
- Ensure the profile contains BepInEx/core/* and winhttp.dll
- Ensure the game uses Proton 9.x or newer

### Game starts without BepInEx
- Check doorstop.log
DOORSTOP_ENABLE=TRUE
WINEDLLOVERRIDES=winhttp=n,b

### Profile is not detected
- Verify that activeProfile.json exists in the correct folder.

------------------------------------------------------------
## Credits
------------------------------------------------------------

This script is conceptually inspired by:

- Damglador, author of the “doorstop.sh” script for native Linux games
- Naomi Calabretta, author of the script that the above originally relied on

This project does not reuse any code from those scripts.
It is a complete reimplementation designed specifically for Proton, winhttp.dll and r2modman.

------------------------------------------------------------
## License
------------------------------------------------------------

MIT License.



============================================================
============================================================
============================================================



# REPO BepInEx Loader para Linux con Proton (Steam)

Script automático para cargar BepInEx desde r2modman (nativo o Flatpak) usando winhttp.dll + Doorstop bajo Proton.

Permite:
- Detectar automáticamente el perfil activo de r2modman
- Sincronizar BepInEx y mods cada vez que inicias el juego
- Usar winhttp.dll
- Ejecutar el juego con mods desde Steam
- Registrar logs de ejecución en el directorio del juego

------------------------------------------------------------
## Características
------------------------------------------------------------

- Funciona con r2modman nativo o Flatpak
- Detecta correctamente activeProfile.json
- Sincroniza automáticamente BepInEx y mods del perfil activo
- Configura Doorstop para Proton
- Compatible con Proton Experimental / 9.x+ (posiblemente con otros también)

------------------------------------------------------------
## Instalación
------------------------------------------------------------

1. Abre la carpeta del juego en Steam:
 Steam -> Botón derecho -> Administrar -> Ver archivos locales

2. Copia el archivo `doorstop.sh` a la raíz del juego (donde está REPO.exe).

3. Dale permisos de ejecución:
```console
chmod +x doorstop.sh
```

------------------------------------------------------------
## Configuración en Steam
------------------------------------------------------------

1. Steam -> Biblioteca -> Botón derecho en el juego -> Propiedades
2. En "Opciones de lanzamiento", pega:

 ./doorstop.sh %command% > doorstop.log 2>&1

Esto:
- Ejecuta el script
- Ejecuta el juego normalmente
- Guarda el log en: ./doorstop.log dentro de la carpeta del juego

------------------------------------------------------------
## Recomendaciones (Opcional)
------------------------------------------------------------

1. Steam -> Botón derecho -> Propiedades -> Compatibilidad
2. Marca:
 Forzar el uso de una herramienta de compatibilidad específica…

Selecciona:
- Proton Experimental
o
- Proton 9.0-4

------------------------------------------------------------
## Estructura esperada del perfil de r2modman
------------------------------------------------------------

Instalación Flatpak:
~/.var/app/com.r2modman.r2modmanplus/config/r2modmanPlus-local/REPO/

Instalación nativa:
~/.config/r2modmanPlus-local/REPO/

Debe contener:

profiles/<perfil_activo>/BepInEx/
profiles/<perfil_activo>/winhttp.dll
activeProfile.json

------------------------------------------------------------
## Logs de depuración
------------------------------------------------------------

El log se guardará en el directorio del juego como:

doorstop.log

------------------------------------------------------------
## Variables opcionales
------------------------------------------------------------

Para forzar un perfil específico:

R2PROFILE=MiPerfil ./doorstop.sh %command%

------------------------------------------------------------
## Solución de problemas
------------------------------------------------------------

### No se cargan los mods
- Verifica que el perfil contenga BepInEx/core/* y winhttp.dll
- Asegúrate de usar Proton 9.x o superior

### El juego inicia sin BepInEx
- Revisa doorstop.log
DOORSTOP_ENABLE=TRUE
WINEDLLOVERRIDES=winhttp=n,b

### No detecta el perfil
- Comprueba que activeProfile.json exista en su ubicación correspondiente.

------------------------------------------------------------
## Créditos
------------------------------------------------------------

Este script está inspirado conceptualmente en:

- Damglador, autor del script “doorstop.sh” para juegos Linux nativos
- Naomi Calabretta, autora del script original en el que aquel se basaba

Este proyecto no reutiliza código de esos scripts.
Es una reimplementación desde cero diseñada específicamente para Proton, winhttp.dll y r2modman.

------------------------------------------------------------
## Licencia
------------------------------------------------------------

MIT License.
