#!/usr/bin/env bash
# Script de comprobación de resolución DNS directa e inversa

SERVIDOR="192.168.57.5"
DOMINIO="enrique.test"

echo "=== 1. Comprobando registros directos (A y CNAME) ==="
dig @$SERVIDOR dns.$DOMINIO +short
dig @$SERVIDOR negocio.$DOMINIO +short
dig @$SERVIDOR www.$DOMINIO +short
dig @$SERVIDOR ftp.$DOMINIO +short

echo "=== 2. Comprobando registros inversos (PTR) ==="
dig @$SERVIDOR -x 192.168.57.5 +short
dig @$SERVIDOR -x 192.168.57.7 +short