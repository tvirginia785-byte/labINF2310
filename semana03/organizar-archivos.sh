#!/bin/bash
#organizar-archivos.sh - Clasifica por extension y aplica permisos
#Autor: Teran Alcocer Virginia Daniela
#Fecha: 2026-11-30
#Uso: ./organizar-archivos.sh


#Carpetas de trabajo y de destino
mkdir -p trabajo
mkdir -p organized/scripts organized/documentos organized/imagenes
mkdir -p organized/registros organized/otros
#Generacion local de los 50 archivos de entrada 
touch trabajo/archivo{1..10}.sh
touch trabajo/doc{1..10}.txt
touch trabajo/foto{1..10}.jpg
touch trabajo/red{1..10}.log
touch trabajo/nota{1..10}.md

echo -n "Archivos generados: "
ls -l trabajo | wc -l

#Clasificacion: el shell expande *.ext antes de ejecutar mv
mv trabajo/*.sh organized/scripts/
mv trabajo/*.txt organized/documentos/
mv trabajo/*.md organized/documentos/
mv trabajo/*.jpg organized/imagenes/
mv trabajo/*.log organized/resgistros/
