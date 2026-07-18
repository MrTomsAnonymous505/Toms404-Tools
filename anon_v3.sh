#!/bin/bash
clear
RED='\033[1;31m'
NC='\033[0m'
echo -e "${RED}"
toilet -f big -F border "Toms404"
echo -e "TOOLS V3.3 PRO"
echo "================================="
echo " Coded By Toms404"
echo " FOR TERMUX...."
echo "================================="
echo ""
echo "┌──────────────────────────────────┐"
echo "│ [1] Info Sistem HP │"
echo "│ [2] Cek IP Web │"
echo "│ [3] Info Cuaca │"
echo "│ [4] Web IP - Domain ke IP │"
echo "│ [5] IP Address - Cek Info IP │"
echo "│ [6] Cek Baterai + Suhu │"
echo "│ [7] Cek IP Publik Kita │"
echo "│ [8] Cek Website Hidup/Mati │"
echo "│ [9] Download File dari Link │"
echo "│ [10] Catatan Pribadi │"
echo "│ [0] Exit │"
echo "└──────────────────────────────────┘"
echo -e "${NC}"
echo ""
read -p "root@Toms404~# " pil
if [ "$pil" = "1" ]; then getprop ro.product.model; free -h
elif [ "$pil" = "2" ]; then read -p "Web: " web; curl ipinfo.io/$web
elif [ "$pil" = "3" ]; then read -p "Kota: " kota; curl wttr.in/$kota
elif [ "$pil" = "4" ]; then read -p "Domain: " domain; nslookup $domain
elif [ "$pil" = "5" ]; then read -p "IP: " ip; curl ipinfo.io/$ip
elif [ "$pil" = "6" ]; then termux-battery-status
elif [ "$pil" = "7" ]; then curl ifconfig.me
elif [ "$pil" = "8" ]; then read -p "Web: " web; curl -I https://$web | head -1
elif [ "$pil" = "9" ]; then read -p "Link: " link; read -p "Nama: " nama; curl -L $link -o $nama
elif [ "$pil" = "10" ]; then read -p "Catatan: " catat; echo "$(date) - $catat" >> catatan.txt
elif [ "$pil" = "0" ]; then exit
else echo "Pilihan salah!"
fi
read -p "Enter untuk kembali"
bash $0
