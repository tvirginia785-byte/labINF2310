#!/bin/bash
#analizar-logs.sh - Procesa acceso.log y genera un reporte de 4 secciones
#Autor: Teran Alcocer Virginia Daniela
#Fecha: 2026-11-30
#Uso: ./organizar-archivos.sh
#Descripcion: lee acceso.log (en esta misma carpeta) y resume IPs estados
#            errores 500 y hora pico usando tuberias

LOG="acceso.log"

echo "=== Top 5 IP con mas peticiones ==="
# La IP es el campo 1 de cada linea
awk '{print $1}' | sort | uniq -c | sort -nr | head -n 5

echo "=== Conteo por codigo de estado ==="
#El estado es el campo 9 en el formato Apache usado aqui
awk '{print $9}' "$LOG" | sort | uniq -c | sort -n

echo "=== Lineas con error 500 ==="
#Los espacios alrededor de 500 ecitan coincidir con tamanos o rutas
awk " 500 " "$LOG" || echo "(ninguna)"
