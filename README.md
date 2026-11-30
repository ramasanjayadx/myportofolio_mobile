# MyPortfolio Mobile

[![CI](https://github.com/ramasanjayadx/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/ramasanjayadx/myportofolio_mobile/actions/workflows/main.yaml)

Aplikasi mobile multiplatform berbasis Flutter untuk portofolio pribadi (PBP Gasal 2026/2027).

**Identitas Pengembang:**
- Nama: Rama Sanjaya
- NPM: 2506604421
- Kelas: PBP B

---

## Deskripsi Proyek

`myportofolio_mobile` adalah aplikasi klien mobile untuk ekosistem portofolio pribadi [`myportofolio`](https://github.com/ramasanjayadx/myportofolio) (API deploy: `https://rama-sanjaya-myportofolio.pws.cs.ui.ac.id`). Aplikasi ini menampilkan informasi profil pengembang, daftar dan detail proyek serta pengalaman dari backend Django REST Framework, serta formulir terautentikasi token menggunakan desain Material 3.

### Fitur Saat Ini
- Halaman utama (`lib/screens/menu.dart`) dengan `Scaffold`, `AppBar`, dan `LeftDrawer`.
- Kartu informasi profil (`InfoCard`) yang menampilkan NPM, Nama, dan Kelas secara responsif.
- Kartu tombol aksi (`ItemCard` di `lib/widgets/project_card.dart`) dengan warna latar berbeda untuk melihat daftar maupun membuka formulir terproteksi login.
- Daftar & detail publik untuk Proyek (`ProjectListScreen`, `ProjectDetailScreen`) dan Pengalaman (`ExperienceListScreen`, `ExperienceDetailScreen`) menggunakan `FutureBuilder` dan `RefreshIndicator`.
- Autentikasi berbasis token DRF (`AuthState`, `LoginScreen`, dan `ensureLoggedIn` di `lib/widgets/auth_guard.dart`) serta formulir `POST` terautentikasi untuk Proyek (`lib/screens/project_form.dart`) dan Pengalaman (`lib/screens/experience_form.dart`).
- Menu navigasi samping (`LeftDrawer` di `lib/widgets/left_drawer.dart`) dengan opsi `Home`, `Projects`, `Add Project`, `Experiences`, `Add Experience`, serta `Login`/`Logout` reaktif.

---

## Instruksi Setup & Menjalankan Proyek

### Prasyarat
- Flutter SDK (Channel stable)
- Dart SDK (sudah terbundel dalam Flutter SDK)
- Google Chrome atau Android Emulator / Perangkat Fisik

### Langkah Instalasi
1. Clone repositori ini:
   ```bash
   git clone https://github.com/ramasanjayadx/myportofolio_mobile.git
   cd myportofolio_mobile
   ```
2. Unduh dependensi proyek:
   ```bash
   flutter pub get
   ```
3. Hasilkan kode serialisasi JSON (`*.g.dart`):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
4. Pastikan tidak ada isu format dan analisis statis:
   ```bash
   dart format --output=none --set-exit-if-changed .
   flutter analyze
   flutter test
   ```
5. Jalankan aplikasi terhadap backend Django (`myportofolio`):
   ```bash
   # Android Emulator (default mengarah ke http://10.0.2.2:8000)
   flutter run

   # Chrome / Web lokal
   flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000

   # Menggunakan API yang sudah di-deploy
   flutter run -d chrome --dart-define=API_BASE_URL=https://rama-sanjaya-myportofolio.pws.cs.ui.ac.id
   ```

---

## Progres Mingguan

- **Minggu 1 (Tutorial 08 - Basic Flutter):** Inisialisasi proyek `myportofolio_mobile`, pemisahan `lib/menu.dart` dari `lib/main.dart`, konfigurasi tema Material 3 (`Colors.indigo` & `Colors.amber`), serta implementasi `InfoCard` dan `ItemCard`.
- **Minggu 2 (Tugas 7 - Basic Flutter):** Mengganti data identitas menjadi data pribadi, menambahkan atribut `color` pada model `ItemHomepage` untuk membedakan warna tiap tombol aksi, serta mendokumentasikan jawaban reflektif di `README.md`.
- **Minggu 3 (Tutorial 09 - Navigation, Layouts, Forms, & Input Elements):** Migrasi impor ke `material_ui`, penambahan `LeftDrawer`, pembuatan halaman `ProjectFormPage` dengan validasi dan `AlertDialog`, navigasi `ItemCard`, serta refactoring direktori ke `lib/screens/` dan `lib/widgets/`.
- **Minggu 4 (Tugas 8 - Navigation, Layouts, Forms, & Input Elements):** Pembuatan halaman `ExperienceFormPage` (`lib/screens/experience_form.dart`) dengan input teks, dropdown, `showDatePicker()`, validasi lengkap (kosong/spasi, panjang karakter, dan urutan tanggal), penambahan kartu aksi `"Tambah Pengalaman"` dan opsi drawer `"Add Experience"`, serta dokumentasi jawaban reflektif Tugas 8.
- **Minggu 5 (Tutorial 10 & Assignment 9 - Backend Integration, Authentication, & CI/CD):** Integrasi model `@JsonSerializable` (`Project` dan `Experience`) dengan `build_runner`, pembuatan `ApiClient`, `AuthState`, `LoginScreen`, dan `ensureLoggedIn`, implementasi daftar & detail publik (`FutureBuilder` + `RefreshIndicator`), refactor formulir `POST` terautentikasi dengan penanganan error `401`, penambahan unit test `MockClient`, serta setup pipeline GitHub Actions CI/CD (`.github/workflows/main.yaml`).

---

## AI Disclosure

### Tools yang Digunakan
- **Antigravity (Asisten AI berbasis Gemini):** Digunakan sebagai pendamping pengkodean di IDE untuk membaca panduan tugas dan menyusun kerangka dokumentasi.
- **Gemini AI:** Digunakan sebagai alat bantu selama pengerjaan tugas.

### Strategi Prompting
- **Review Before Edit:** Meminta AI menjelaskan terlebih dahulu bagian mana saja yang harus diubah berdasarkan dokumen PDF tugas sebelum mengizinkannya menyunting berkas proyek.
- **Minimal & Clean Code:** Menginstruksikan AI agar tetap mengikuti struktur kode tutorial dan mengurangi komentar yang tidak perlu.
- **Iterative Refinement:** Meminta penyederhanaan format teks pada draf jawaban agar sesuai dengan preferensi penulisan di `README.md`.

### Bagian Spesifik yang Dibantu
- Penyesuaian `lib/menu.dart` untuk menambahkan properti `final Color color` pada `ItemHomepage` dan menghubungkannya ke `ItemCard` (Tugas 7).
- Pembuatan halaman `lib/screens/experience_form.dart` beserta validasi panjang teks, spasi kosong, dan urutan tanggal dengan `showDatePicker()` (Tugas 8).
- Penambahan navigasi kartu aksi di `lib/screens/menu.dart` & `lib/widgets/project_card.dart` serta opsi `"Add Experience"` di `lib/widgets/left_drawer.dart` (Tugas 8).
- Pembuatan model `@JsonSerializable` `Experience` (`lib/models/experience.dart`), perluasan `ApiClient` (`getExperiences` & `createExperience`), layar `ExperienceListScreen` & `ExperienceDetailScreen`, refactor `ExperienceFormPage` sesuai pilihan kategori `EXPERIENCE_CHOICES` Django, serta unit test `MockClient` di `test/widget_test.dart` (Assignment 9).
- Penyusunan poin-poin awal jawaban pertanyaan reflektif dan panduan perintah Git bertahap.

### Analisis Kritis Keterbatasan AI & Perbaikan Manual
- **Konteks Data Pribadi:** AI tidak mengetahui identitas pribadi (NPM, kelas, dan preferensi penamaan) maupun konteks riwayat tugas web sebelumnya secara otomatis, sehingga data tersebut harus diisikan dan diverifikasi secara manual.
- **Gaya Penulisan & Komentar:** Pada respons awal, AI cenderung menyertakan komentar kode yang terlalu panjang dan format markdown (bold/italic/backtick) yang terlalu ramai pada jawaban reflektif. Perbaikan dilakukan dengan mengarahkan ulang format agar lebih ringkas dan melakukan penyuntingan manual pada `README.md`.
- **Eksekusi Git & Pengujian:** Seluruh proses `git commit` bertahap, `git push` ke GitHub, serta pengecekan tampilan langsung di peramban/emulator dijalankan dan diverifikasi secara manual oleh pengembang.

### Ringkasan Log Prompting
- 1. Tugas 7 : https://share.gemini.google/BYJeh9dH3nZj
- 2. Tugas 8 : https://share.gemini.google/oiwTNpNZVC28
- 3. Tugas 9 : https://share.gemini.google/cX99eKZr7egt

---
### Tugas 7

1. **Apa yang dimaksud dengan *widget tree* pada Flutter dan bagaimana hubungan induk-anak (*parent-child*) bekerja antar-widget?**
    Widget tree adalah semacam struktur hierarki yang berbentuk seperti pohon yang merepresentasikan susunan seluruh komponen antarmuka (UI) di dalam aplikasi Flutter. Hubungan parent-child bekerja melalui aliran batasan ukuran (constraints) dan pewarisan konteks yaitu parent mengirimkan batasan ukuran ke child, child menentukan ukurannya sesuai batasan tersebut, lalu parent mengatur posisi child di layar serta meneruskan konfigurasi seperti tema.

2. **Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya masing-masing!**
    - MyApp: Custom StatelessWidget yang menjadi titik awal aplikasi.
    - MaterialApp: Root widget yang menyediakan konfigurasi Material Design, judul aplikasi, tema, dan halaman utama.
    - MyHomePage: Custom StatelessWidget yang menampilkan halaman menu utama.
    - Scaffold: Kerangka dasar tata letak halaman Material Design (AppBar, body, dan dukungan SnackBar).
    - AppBar: Bilah judul di bagian atas halaman.
    - Text: Menampilkan teks di layar beserta pengaturannya.
    - Padding: Memberikan jarak ruang kosong di sekeliling widget anaknya.
    - Column: Menyusun widget anak secara vertikal.
    - Row: Menyusun widget anak secara horizontal (untuk mensejajarkan 3 InfoCard).
    - SizedBox: Memberikan jarak kosong dengan ukuran tetap antar-widget.
    - Center: Memosisikan widget anaknya di tengah area yang tersedia.
    - GridView.count: Menampilkan daftar widget anak dalam tata letak kisi (3 kolom).
    - InfoCard: Custom StatelessWidget untuk menampilkan kartu identitas pemilik (NPM, Name, Class).
    - Card: Kontainer bergaya kartu Material dengan sudut membulat dan bayangan (elevation).
    - Container: Pembungkus serbaguna untuk mengatur lebar, padding, dan tata letak.
    - ItemCard: Custom StatelessWidget untuk menampilkan kartu tombol aksi beserta ikon dan labelnya.
    - Material: Memberikan permukaan visual Material Design seperti warna latar dan sudut melengkung.
    - InkWell: Memberikan respons sentuhan (onTap) beserta efek riak (ripple effect).
    - Icon: Menampilkan ikon grafis dari pustaka Material Icons.
    - SnackBar: Menampilkan pesan notifikasi sementara di bagian bawah layar melalui ScaffoldMessenger.

3. **Apa fungsi dari widget `MaterialApp`? Jelaskan mengapa widget ini umumnya digunakan sebagai *root widget* pada aplikasi Flutter!**
   MaterialApp berfungsi sebagai pembungkus tingkat atas yang menyediakan konfigurasi dasar aplikasi bergaya Material Design, seperti pengaturan tema global (ThemeData dan ColorScheme), navigasi antarhalaman (Navigator), lokalisasi, serta akses ke ScaffoldMessenger dan MediaQuery. Widget ini digunakan sebagai root widget karena hampir seluruh widget UI bawaan Flutter (seperti Scaffold, AppBar, Card, dan SnackBar) bergantung pada tema dan konteks Material yang disediakan oleh MaterialApp.

4. **Jelaskan perbedaan antara `StatelessWidget` dan `StatefulWidget`! Kapan kita sebaiknya memilih `StatelessWidget` dan kapan harus menggunakan `StatefulWidget`?**
   StatelessWidget adalah widget statis yang tidak memiliki state internal yang berubah setelah dibangun; tampilannya hanya bergantung pada data awal dari konstruktor. Sebaliknya, StatefulWidget memiliki objek State yang dapat menyimpan data dinamis dan memperbarui tampilan melalui setState() saat aplikasi berjalan.
   StatelessWidget dipilih untuk antarmuka yang tetap dan tidak berubah secara lokal (seperti MyHomePage, InfoCard, dan ItemCard), sedangkan StatefulWidget dipilih jika UI perlu berubah secara dinamis akibat interaksi pengguna atau data asinkron (seperti input form, counter, atau data dari API).

5. **Apa itu `BuildContext` dan mengapa penting di Flutter? Bagaimana penggunaannya di dalam metode `build`?**
   BuildContext adalah objek alamat yang bisa menunjukkan lokasi spesifik suatu widget di dalam widget tree. BuildContext penting karena memungkinkan sebuah widget mengakses informasi dari widget leluhur (ancestor) di atasnya. Di dalam metode build pada proyek ini, context digunakan pada pemanggilan Theme.of(context) untuk mengambil warna tema, MediaQuery.of(context) untuk membaca lebar layar, dan ScaffoldMessenger.of(context) untuk menampilkan SnackBar.

6. **Jelaskan konsep *hot reload* di Flutter dan apa perbedaannya dengan *hot restart*! Kapan kita tidak bisa hanya mengandalkan *hot reload* dan harus melakukan *hot restart* atau *full restart*?**
   Hot reload memasukkan perubahan kode Dart langsung ke Dart VM yang sedang berjalan dan membangun ulang widget tree dengan cepat tanpa mereset state aplikasi. Sedangkan hot restart mengompilasi ulang kode Dart dan memulai ulang aplikasi dari fungsi main(), sehingga seluruh state direset ke awal.
   Hot reload tidak bisa diandalkan dan harus diganti dengan hot restart saat mengubah variabel global, properti static, fungsi main(), mengubah StatelessWidget menjadi StatefulWidget (atau sebaliknya), serta mengubah initState(). Sementara itu, full restart diperlukan saat menambah package/aset baru di pubspec.yaml atau mengubah kode native Android/iOS.

---
### Tugas 8

1. **Jelaskan perbedaan antara `Navigator.push()`, `Navigator.pushReplacement()`, dan `Navigator.pop()`. Metode apa yang digunakan untuk membuka formulir dari kartu aksi? Jelaskan juga bagaimana opsi `Home` di drawer membawa pengguna kembali ke halaman utama.**
* Navigator.push() menambahkan route baru di atas stack navigasi sehingga halaman sebelumnya tetap tersimpan di bawahnya dan pengguna dapat kembali dengan tombol Back. Sedangkan Navigator.pushReplacement() menggantikan route yang sedang aktif di puncak stack dengan route baru tanpa menumpuk halaman lama. Navigator.pop() menghapus route paling atas dari stack untuk kembali ke route sebelumnya.
* Untuk membuka formulir dari kartu aksi, digunakan Navigator.push() agar pengguna bisa kembali lagi ke halaman utama dengan tombol Back. Sementara itu, opsi Home di LeftDrawer menggunakan Navigator.pushReplacement() ke MyHomePage() untuk menggantikan halaman formulir yang sedang dibuka dengan halaman utama.

2. **Bagaimana susunan `Scaffold`, `AppBar`, dan `Drawer` membantu menjaga struktur halaman tetap konsisten? Berikan satu contoh penggunaan warna tema portofolio di lebih dari satu halaman.**
* Scaffold menyediakan template yang menempatkan AppBar di bagian atas, drawer di sisi kiri, dan konten utama pada body sehingga setiap halaman memiliki posisi bilah judul dan akses menu navigasi yang seragam dengan menggunakan komponen LeftDrawer.
* Contoh penggunaan warna tema portofolio di lebih dari satu halaman adalah `Theme.of(context).colorScheme.primary` (yang berasal dari `seedColor: Colors.indigo` pada `ThemeData` di `lib/main.dart`) yang dipakai pada `backgroundColor` milik `AppBar` di halaman utama (`lib/screens/menu.dart`) maupun pada `AppBar` dan `ElevatedButton` di halaman formulir pengalaman (`lib/screens/experience_form.dart`).

3. **Mengapa tata letak tersebut dipilih untuk formulir? Jelaskan peran widget pengatur jarak dan widget penggulir ketika ruang layar terbatas.**
* Tata letak Form yang membungkus SingleChildScrollView dan Column dipilih agar seluruh kolom input tersusun rapi secara vertikal dari atas ke bawah sekaligus dapat digulir saat melebihi tinggi layar.
* Widget pengatur jarak memberi ruang napas di sekeliling setiap input dan tombol agar elemen tidak saling menempel dan nyaman disentuh. Sementara itu, widget penggulir mencegah error overflow saat ruang layar sempit (seperti layar selebar ponsel) atau ketika papan ketik muncul menutupi sebagian layar, sehingga seluruh input dan tombol simpan tetap dapat dijangkau dengan menggulir layar.

4. **Apa peran `GlobalKey<FormState>`, `validator`, dan `validate()` saat tombol `Simpan` ditekan? Berikan satu contoh nilai yang ditolak oleh validasi dan jelaskan mengapa memilih jenis input atau papan ketik saja belum cukup.**
* GlobalKey<FormState> menjadi penghubung untuk mengakses dan mengendalikan state Form dari luar widget Form. Ketika tombol Simpan ditekan, `_formKey.currentState!.validate()` memicu fungsi `validator` pada setiap field di dalam form. Jika ada `validator` yang mengembalikan string pesan error, validasi gagal dan pesan kesalahan langsung ditampilkan di bawah kolom terkait.
* Contoh nilai yang ditolak oleh validasi adalah input yang hanya berisi spasi atau pemilihan tanggal selesai yang lebih awal daripada mulai. Memilih jenis input atau tipe papan ketik saja belum cukup karena hanya membantu kemudahan pengetikan atau membatasi karakter awal, tetapi tidak dapat menjamin aturan bisnis seperti isian wajib tidak kosong, batas panjang teks, maupun hubungan logis antar-field seperti urutan tanggal.

---
### Assignment 9

1. **Mengapa kita menggunakan `@JsonSerializable(fieldRename: FieldRename.snake)` dan `@JsonKey(includeToJson: false)` alih-alih mengirim objek `Map<String, dynamic>` mentah langsung dari widget? Jelaskan satu bug yang dicegah atau dapat dicegah oleh pendekatan ini pada model bagianmu.**
* JsonSerializable dengan FieldRename.snake memetakan properti camelCase di Dart (seperti startedAt, endedAt, isOngoing, starCount) secara otomatis ke kunci JSON snake_case milik Django (seperti started_at, ended_at, is_ongoing, star_count), sekaligus memberi type safety saat kompilasi dibandingkan menyusun Map mentah di widget. Sedangkan, JsonKey dengan includeToJson false mengecualikan field yang ditetapkan atau dihitung oleh server (seperti id, started_at, is_ongoing, dan star_count) dari body POST. 
* Salah satu bug yang dicegah pada model Experience adalah salah ketik kunci endedAt alih-alih ended_at saat mengirim data, yang akan membuat Django mengabaikan tanggal selesai dan menganggap pengalaman tersebut masih berlangsung.

2. **Mengapa `Future` yang diteruskan ke `FutureBuilder` harus diinisialisasi di dalam `initState()` alih-alih langsung di dalam `build()`, dan mengapa `ApiClient` sebaiknya melempar `ApiException` daripada mengembalikan `null` pada respons HTTP non-2xx?**
* Metode build() dapat dipanggil berulang kali setiap kali widget dibangun ulang (misalnya saat setState, perubahan ukuran layar, atau kemunculan keyboard), sehingga menaruh pemanggilan API langsung di dalam build() akan mengirim ulang permintaan HTTP terus-menerus dan memicu loading berulang. Menginisialisasi Future di dalam initState() memastikan permintaan jaringan hanya dijalankan sekali saat layar pertama kali dibuat sampai dimuat ulang secara eksplisit. 
* Sementara itu, ApiClient melempar ApiException alih-alih mengembalikan null pada respons non-2xx agar kode status HTTP dan pesan galat tetap tersedia untuk ditangani UI, seperti membedakan error 401 untuk logout dan meminta login ulang dari error lainnya, sedangkan mengembalikan null akan menyamarkan kegagalan jaringan sebagai data kosong.


3. **Bandingkan `SessionAuthentication` milik Django (dari Tutorial 04/07) dengan `TokenAuthentication` milik DRF (dari Tutorial 10). Mengapa `myportfolio_mobile` menggunakan `TokenAuthentication` sementara `SessionAuthentication` tetap diaktifkan pada backend Django?**
* SessionAuthentication adalah mekanisme autentikasi stateful yang bergantung pada cookie sesi dan token CSRF yang dikelola otomatis oleh peramban web. Sebaliknya, TokenAuthentication bersifat stateless dengan mengirimkan kredensial langsung melalui header HTTP Authorization berupa Token diikuti kunci token tanpa memerlukan cookie maupun CSRF. 
* Aplikasi myportofolio_mobile menggunakan TokenAuthentication karena klien mobile tidak mengelola cookie dan token CSRF seperti browser, sementara SessionAuthentication tetap diaktifkan di backend Django agar aplikasi web dari tugas sebelumnya tetap dapat berjalan normal menggunakan sesi browser.


4. **Jelaskan peran job `build` (`very_good_workflows`) dan `build_apk` dalam pipeline `.github/workflows/main.yaml` milikmu (termasuk pemeriksaan apa saja yang dijalankan `very_good_workflows` di balik layar). Mengapa berkas `*.g.dart` dimasukkan ke `.gitignore` meskipun CI membutuhkannya untuk menganalisis dan membangun aplikasi?**
* Job build menggunakan workflow very_good_workflows untuk menjalankan perintah setup (build_runner), memeriksa pemformatan kode (dart format), melakukan analisis statis (flutter analyze), menjalankan seluruh pengujian beserta cakupan kode (flutter test dengan coverage), dan mengecek batas min_coverage. 
* Job build_apk berperan sebagai tahap CD yang hanya berjalan setelah job build sukses (needs build) untuk mengompilasi APK rilis Android dan mengunggah app-release.apk sebagai artefak yang dapat diunduh. Berkas hasil generasi .g.dart dimasukkan ke .gitignore karena isinya bersifat deterministik dan sepenuhnya diturunkan dari model Dart; mengecualikannya mencegah konflik merge serta diff Git yang berantakan, sementara CI tetap dapat membuatnya ulang secara otomatis melalui build_runner sebelum analisis dan build dijalankan.
