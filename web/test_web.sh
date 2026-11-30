#!/usr/bin/env bash
# Script de comprobación del servidor web Apache2

URL="http://www.enrique.test"

echo "=== 1. Comprobando cabeceras HTTP de $URL ==="
curl -I --resolve www.enrique.test:80:192.168.57.7 $URL

echo "=== 2. Comprobando contenido de la página web ==="
curl -s --resolve www.enrique.test:80:192.168.57.7 $URL