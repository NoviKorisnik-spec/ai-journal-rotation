#!/bin/bash
# copy-to-obsidian.sh - Sačuvaj ChatGPT/Claude odgovor u Obsidian
# Korišćenje: ./copy-to-obsidian.sh "ovde_lez_text" "naziv_datum"

if [ $# -lt 1 ]; then
    echo "Koristan oblik upotrebe:"
    echo "./copy-to-obsidian.sh \"ovde_lez_text\" \"ChatGPT-2024-12-26\""
    echo ""
    echo "Prvi parametar: tekst koji želite da sačuvate"
    echo "Drugi parametar: naziv fajla/datum (opciono)"
    exit 1
fi

# Tekst koji želimo da sačuvamo
TEXT="$*"
echo "$TEXT" > "${2:-$(date +%Y-%m-%d)_chat.txt}"

echo "Tekst sačuvan kao: $(date +%Y-%m-%d)_chat.txt"
echo "Sada možete otvoriti ovaj fajl u Obsidian-u i ručno ga premestiti."
echo "Ili koristite Obsidian Web Clipper ekstenziju za direktno kopiranje."
