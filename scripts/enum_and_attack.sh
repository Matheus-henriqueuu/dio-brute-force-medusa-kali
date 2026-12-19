#!/bin/bash
# Script educacional para laboratório isolado (Host-Only)
# Uso: ./enum_and_attack.sh <IP_ALVO>

TARGET=${1:-"192.168.56.102"}

echo "[*] Iniciando varredura Nmap em $TARGET..."
nmap -sV -p 21,80,139,445 "$TARGET"

echo "[*] Enumerando usuarios SMB..."
enum4linux -U "$TARGET"

echo "[*] Concluido. Execute os comandos do Medusa conforme documentado no README.md."
