# Catatan Belajar Flutter di Sekolah (29 April 2026)

Halo! Ini adalah repositori pribadiku yang berisi hasil belajar dasar-dasar pengembangan aplikasi mobile menggunakan framework **Flutter** di sekolah. 🚀

## 📚 Apa saja yang sudah aku pelajari di sini?

Projek ini adalah tempat aku bereksperimen dan mempraktekkan beberapa konsep dasar Flutter, yaitu:

1. **Membuat Tampilan Dasar (UI)**
   - Menggunakan widget dasar seperti `Scaffold`, `AppBar`, `Column`, dan `Padding`.
   - Menampilkan teks dan ikon menggunakan widget `Text` dan `Icon`.
   - Membuat tombol aksi dengan `FloatingActionButton`.

2. **Menangani State (StatefulWidget & setState)**
   - Memahami perbedaan antara `StatelessWidget` dan `StatefulWidget`.
   - Menggunakan fungsi `setState` untuk memperbarui tampilan ketika ada perubahan data (seperti saat aku mencoba menghapus item dari list).

3. **Bekerja dengan List & Data**
   - Menampilkan daftar data (contohnya daftar chat) menggunakan `ListView.builder` dan `ListTile`.
   - Memakai tipe data `List` dan `Map` di Dart untuk menyimpan data yang terstruktur (seperti menyimpan nama *pengirim*, *penerima*, dan *isi pesan*).

4. **Interaksi Pengguna (Gestures)**
   - Menambahkan interaksi ketuk (`onTap`) untuk pindah halaman.
   - Menambahkan interaksi tekan tahan (`onLongPress`) untuk menghapus item dari list dengan bantuan widget `InkWell`.

5. **Navigasi Antar Halaman (Routing & Passing Data)**
   - Berpindah dari satu layar ke layar lain menggunakan `Navigator.push` dan `MaterialPageRoute`.
   - Latihan membawa data (passing data) dari halaman utama ke halaman tujuan (seperti mengirim data chat spesifik dari `main.dart` agar bisa dibaca di `page2.dart`).

6. **Input Pengguna (TextField) - Eksperimen**
   - Aku juga sempat mencoba cara mengambil input teks menggunakan `TextField` dan `TextEditingController` (kodenya masih kusimpan sebagai *comment* buat pengingat kalau nanti butuh).

## 🗂️ Struktur File di `lib/`

- `main.dart` - Halaman utamanya. Di sini aku bikin *dummy data* daftar chat, nyobain fitur tekan-tahan buat hapus, dan klik buat lihat detail.
- `page2.dart` - Ini halaman detailnya. Teks yang muncul di sini datanya dikirim dari `main.dart` pas salah satu chat diklik.
- `delete_contact.dart` - Halaman tambahan yang sedang aku siapin.
