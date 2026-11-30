#!/usr/bin/env bash
# Script de comprobación del servidor FTPS (vsftpd)

HOST="ftp.enrique.test"
IP="192.168.57.7"
PASS_JUAN="HASH_SHA512_COMPLETO_DE_JUAN"
PASS_ANA="HASH_SHA512_COMPLETO_DE_ANA"

echo "=== 1. Comprobando rechazo de acceso anónimo ==="
curl -s --ftp-ssl -k --resolve $HOST:21:$IP -u "anonymous:test@test.com" ftp://$HOST/ && echo "ERROR: Permitió anónimo" || echo "OK: Acceso anónimo denegado"

echo "=== 2. Comprobando acceso FTPS de juan (enjaulado en su home) ==="
curl -s --ftp-ssl -k --resolve $HOST:21:$IP -u "juan:$PASS_JUAN" ftp://$HOST/ && echo "OK: juan conectado por FTPS"

echo "=== 3. Comprobando subida de página web por ana (/var/www/html/prueba_ana.html) ==="
echo "<h1>Subido por Ana via FTPS</h1>" > /tmp/prueba_ana.html
curl -s --ftp-ssl -k --resolve $HOST:21:$IP -u "ana:$PASS_ANA" -T /tmp/prueba_ana.html ftp://$HOST//var/www/html/prueba_ana.html && echo "OK: Archivo subido por ana"

echo "=== 4. Comprobando que Apache sirve la página subida por ana ==="
curl -s --resolve www.enrique.test:80:$IP http://www.enrique.test/prueba_ana.html