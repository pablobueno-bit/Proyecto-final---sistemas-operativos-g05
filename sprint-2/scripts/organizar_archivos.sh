#!/bin/bash
# Script: organizar_archivos.sh | Autor: Pablo - Grupo 05
# Organiza archivos de ~/pruebas_script en subcarpetas segun su extension.

CARPETA="$HOME/pruebas_script"

mostrar_encabezado() {
    echo "============================================="
    echo "   ORGANIZADOR DE ARCHIVOS - GRUPO 05"
    echo "============================================="
    echo "Usuario: $(whoami) | Equipo: $(hostname)"
    echo "Fecha:   $(date)"
    echo "---------------------------------------------"
}

mostrar_encabezado

if [ ! -d "$CARPETA" ]; then
    echo "Creando carpeta de prueba en $CARPETA..."
    mkdir -p "$CARPETA"
    touch "$CARPETA/notas.txt" "$CARPETA/tarea.pdf" "$CARPETA/foto.jpg" "$CARPETA/datos.csv"
fi

mkdir -p "$CARPETA/Documentos" "$CARPETA/Imagenes" "$CARPETA/Otros"
contador=0

for archivo in "$CARPETA"/*; do
    if [ -f "$archivo" ]; then
        nombre=$(basename "$archivo")
        if [[ "$nombre" == *.txt || "$nombre" == *.pdf ]]; then
            mv "$archivo" "$CARPETA/Documentos/"
            echo "[Documentos] -> $nombre"
        elif [[ "$nombre" == *.jpg || "$nombre" == *.png ]]; then
            mv "$archivo" "$CARPETA/Imagenes/"
            echo "[Imagenes]   -> $nombre"
        else
            mv "$archivo" "$CARPETA/Otros/"
            echo "[Otros]      -> $nombre"
        fi
        contador=$((contador + 1))
    fi
done

echo "---------------------------------------------"
echo "Archivos organizados: $contador"
ls -R "$CARPETA"
echo "============================================="
read -p "Presione Enter para salir..."
