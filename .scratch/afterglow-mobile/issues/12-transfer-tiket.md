# 12: Transfer tiket

**What to build:** Dari detail tiket, customer dapat mentransfer tiket ke pengguna lain. Setelah transfer sukses, tiket hilang dari daftar pemberi dan muncul di penerima. Kesalahan (target tidak valid) menampilkan pesan yang jelas.

**Blocked by:** 11 (E-tiket — daftar + QR code).

**Status:** done

- [x] Form transfer tiket dengan input tujuan
- [x] Transfer sukses memindahkan kepemilikan tiket
- [x] Tiket hilang dari daftar pemberi setelah transfer
- [x] Pesan error jelas untuk target tidak valid
- [x] Test alur transfer (sukses & gagal) lewat seam HTTP
