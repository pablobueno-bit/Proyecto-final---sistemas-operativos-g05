#!/bin/bash
# ============================================================
# Script: backup_proyecto.sh
# Grupo 05 - Sistemas Operativos (Fedora Server)
# Descripcion: Crea un respaldo comprimido de /srv/proyecto
#              en la carpeta destino pasada como argumento.
# ============================================================

ORIGEN="/srv/proyecto"
DESTINO="$1"

# Validacion 1: Comprobar que el usuario paso un argumento
if [ -z "$DESTINO" ]; then
    echo "ERROR: Debes indicar la carpeta de destino."
    echo "Uso correcto: $0 /ruta/destino"
    exit 1
fi

# Validacion 2: Comprobar que la carpeta destino existe
if [ ! -d "$DESTINO" ]; then
    echo "ERROR: La carpeta destino '$DESTINO' no existe."
    exit 2
fi

# Validacion 3: Comprobar que /srv/proyecto existe y se puede leer
if [ ! -d "$ORIGEN" ] || [ ! -r "$ORIGEN" ]; then
    echo "ERROR: No se puede leer '$ORIGEN'. Verifica permisos o si existe."
    exit 3
fi

# Crear el respaldo comprimido con fecha y hora en el nombre
FECHA=$(date +%Y%m%d_%H%M%S)
ARCHIVO="$DESTINO/respaldo_proyecto_$FECHA.tar.gz"

echo "Iniciando respaldo de $ORIGEN..."
tar -czf "$ARCHIVO" -C /srv proyecto

# Verificar si tar termino bien
if [ $? -eq 0 ]; then
    echo "EXITO: Respaldo creado correctamente en $ARCHIVO"
    ls -lh "$ARCHIVO"
    exit 0
else
    echo "ERROR: Fallo al comprimir los archivos."
    exit 4
fi
