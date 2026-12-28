# SSH Akun Generator

Generator akun SSH berbasis GitHub Actions.

## Status saat ini

Versi pertama adalah **simulator generator**. Workflow memvalidasi username, menghitung tanggal kedaluwarsa, dan menampilkan ringkasan hasil pada halaman run GitHub Actions.

**Workflow ini belum membuat akun SSH sungguhan dan tidak menyediakan endpoint SSH.** GitHub-hosted runners bersifat sementara, sehingga tidak cocok dijadikan server SSH permanen.

## Fitur MVP

- Jalankan generator secara manual melalui GitHub Actions.
- Validasi username: 3–16 karakter, diawali huruf kecil, hanya huruf kecil, angka, dan underscore.
- Masa aktif 1–90 hari.
- Hitung tanggal kedaluwarsa dalam UTC.
- Tampilkan ringkasan hasil tanpa membuat atau mencetak password.

## Menjalankan

1. Buka tab **Actions** pada repository.
2. Pilih **SSH Account Generator**.
3. Tekan **Run workflow**.
4. Masukkan username dan masa aktif.
5. Jalankan workflow, lalu buka bagian **Summary**.

Contoh input:
- Username: `syarif123`
- Masa aktif: `7`

## Struktur

```text
.
├── .github/
│   └── workflows/
│       └── generator.yml
├── scripts/
│   └── generate-demo.sh
├── tests/
│   └── test-generator.sh
└── README.md
```

## Tahap berikutnya

Untuk membuat akun SSH nyata, dibutuhkan server Linux permanen milik sendiri dengan OpenSSH dan akses administratif yang sah. Setelah server tersedia, integrasi dapat dibuat melalui GitHub Actions menggunakan GitHub Secrets untuk menyimpan kredensial deployment. Jangan menyimpan private key, password, atau token di source code.

## Keamanan

- Jangan gunakan runner GitHub sebagai proxy atau server SSH publik.
- Jangan masukkan kredensial ke workflow input atau log.
- Gunakan server yang kamu miliki atau memiliki izin untuk dikelola.
