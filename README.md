# Lab Dasar Jaringan dan Keamanan

Catatan latihan mandiri terbimbing: jaringan di Cisco Packet Tracer, lalu Linux (Ubuntu di WSL). Desember 2026.

## 1. Jaringan warnet mini (Packet Tracer)

Satu switch 2960, satu router 2911, empat PC, dan satu server.

| Bagian | VLAN | Jaringan | Gateway | Port switch |
|---|---|---|---|---|
| Admin (PC0, PC1, server) | 10 | 192.168.1.0/24 | 192.168.1.254 | Fa0/1-2, Fa0/5, Fa0/7 |
| Tamu (PC2, PC3) | 20 | 192.168.2.0/24 | 192.168.2.254 | Fa0/3-4, Fa0/6 |

Yang dikerjakan:

- Memisahkan admin dan tamu dengan VLAN
- Routing antar-VLAN lewat dua interface router
- DHCP di router untuk kedua jaringan
- DNS: `warnet.local` mengarah ke server 192.168.1.10
- ACL: tamu boleh bertanya ke DNS dan membalas ping admin, tetapi akses lain ke jaringan admin diblokir

```
access-list 100 permit icmp 192.168.2.0 0.0.0.255 192.168.1.0 0.0.0.255 echo-reply
access-list 100 permit udp 192.168.2.0 0.0.0.255 host 192.168.1.10 eq domain
access-list 100 deny ip 192.168.2.0 0.0.0.255 192.168.1.0 0.0.0.255
access-list 100 permit ip any any
```

ACL dipasang arah masuk (`in`) di Gig0/1.

## 2. Studi kasus troubleshooting (kerusakan sengaja dibuat)

- **Gejala:** PC tamu gagal mendapat IP (`DHCP request failed`)
- **Penyebab:** port Fa0/6 tidak berada di VLAN 20
- **Pemeriksaan:** `show vlan brief`
- **Solusi:** memindahkan Fa0/6 kembali ke VLAN 20

## 3. Linux

- Perintah dasar: `mkdir`, `cd`, `cat`, `mv`, `grep -c` untuk menghitung baris log
- Hak akses: `chmod 640` pada file log; uji `chmod 600` dengan akun tamu menghasilkan `Permission denied`
- Jaringan: `ip a`, `ip route`, `ping`, `ss -tuln`
- Web server lokal dengan `python3 -m http.server` dan membaca log permintaannya

## 4. Analisis paket

- Menangkap ping dengan `tcpdump`: 4 ping menghasilkan 8 paket (request dan reply)
- Membandingkan HTTP dan HTTPS: isi halaman HTTP terbaca sebagai teks, isi HTTPS terenkripsi
- Catatan: alamat IP tujuan dan port tetap terlihat walaupun memakai HTTPS

Penyadapan hanya dilakukan pada lalu lintas komputer sendiri.

## Konsep yang dipelajari

Subnetting (/16 sampai /28 dan /20), hash, salt, dan alasan memakai bcrypt atau Argon2 untuk menyimpan password.

## Script penghitung login gagal
`./cek.sh namafile` menghitung baris "failed" dan memberi peringatan jika ada 3 atau lebih.
Script menolak berjalan jika file tidak ada, supaya tidak salah melaporkan "Aman".
