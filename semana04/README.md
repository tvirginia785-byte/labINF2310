# Semana 04 - Procesamiento de texto y pipes

## Que hace
'analizar-logs.sh' procesa 'acceso.log' (20 lineas de formato, generadas
en esta misma carpeta) y produce un reporte con cuatro secciones:
conteo por codigo de estado, lineas con error 500 y hora piso.

## Archivos
-'analizar-logs.sh' - script principal (4 tuberias)
-'acceso.log' - registro de entrada de 20 lineas
-'resporte-ejemplo.txt' - reporte guardado con '>'
-'README.md' - este archivo

## Como se ejecuta
'''
cd semana04
chmod +x analizar-log.sh
./analizar-logs.sh
./analizar-logs.sh > resporte-ejemplo.txt

## Que se aprendio
-Tuberias 'awk | sort | uniq -c | sort -nr | head 'para contear y ranquear
-Que 'uniq -c' exige que la entrada venga ordenada
