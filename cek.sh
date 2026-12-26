 #!/bin/bash
if [ ! -f "$1" ]; then
echo "File tidak ada. Cara pakai: ./cek.sh namafile"
exit 1
fi

gagal=$(grep -c "failed" "$1")
echo "Login gagal: $gagal"

if [ "$gagal" -ge 3 ]; then
echo "PERINGATAN: ada yang nyoba-nyoba!"
else
echo "Aman."
fi
