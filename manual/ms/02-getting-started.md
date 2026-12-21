# Bermula

SigmaOS dipasang menggunakan ISO. Anda boleh memilih antara pemasangan cakera penuh, yang mengambil alih keseluruhan pemacu, atau pemasangan ruang kosong, yang meletakkan SigmaOS dalam ruang yang belum diperuntukkan pada pemacu — begitulah cara anda melakukan dwi-but bersama Windows atau OS lain (lihat [pemasangan dwi-but](50-dual-boot-install.md) — ambil perhatian bahawa anda perlu mematikan BitLocker dalam Windows terlebih dahulu). Walau apa pun, pemasangan secara lalai menggunakan penyulitan penuh, dan pilihan cakera penuh akan memadam pemacu yang dipilih, jadi pastikan anda membuat sandaran sebelum menggunakan pemacu sedia ada!

Pada Mac Apple Silicon, anda memasangnya dari macOS pula, tanpa ISO atau pemacu USB. Lihat [SigmaOS untuk Apple Silicon](44-mac-support.md#sigmaos-for-apple-silicon).

[Muat turun ISO SigmaOS](https://omarchy.org/) terlebih dahulu, letakkannya pada pemacu USB (gunakan [Rufus](https://rufus.ie/) pada Windows, [balenaEtcher](https://etcher.balena.io/) pada Mac, atau [caligula](https://github.com/ifd3f/caligula) pada Linux), dan but daripadanya.

_Anda mesti mematikan Secure Boot dan/atau TPM dalam BIOS. Anda perlu mematikannya untuk dapat memasang SigmaOS. Ia adalah skim keselamatan Microsoft yang dimaksudkan untuk Windows dan pengedaran Linux yang bersekutu dengan Microsoft._

Kemudian jawab soalan konfigurasi, dan sahkannya seperti ini:

 ![install-config](../images/install-config.webp)

Kemudian pilih pemacu untuk pemasangan anda, dan berehat sambil menonton pertunjukan pemasangan berlangsung. Ia boleh selesai dalam masa kurang daripada seminit pada mesin moden terpantas, tetapi tidak sepatutnya mengambil masa lebih daripada 5 minit walaupun pada komputer yang lebih lama.

 ![install-done](../images/install-done.webp)

Kini anda bersedia untuk menggunakan SigmaOS!

### Gunakan papan kekunci berwayar atau 2.4ghz!

Penyulitan cakera penuh tidak akan membenarkan anda memasukkan kata laluan daripada papan kekunci Bluetooth semasa permulaan. Sama seperti anda tidak boleh menggunakan papan kekunci Bluetooth untuk memasuki BIOS pada PC. Anda memerlukan papan kekunci yang sama ada menggunakan dongle 2.4ghz atau kabel (yang jauh lebih baik untuk kependaman juga!). Saya sendiri amat menyukai [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Memasang untuk pemilik lain

Jika anda menyediakan mesin untuk orang lain — ahli keluarga, pekerja baharu, pembeli — anda tidak sepatutnya menjawab soalan peribadi bagi pihak mereka. Tekan `Ctrl + C` pada skrin pertama pemasang (pemilihan papan kekunci), dan SigmaOS akan menawarkan untuk menyediakan mesin untuk pemilik lain pula. Sistem dipasang serta-merta, tetapi semua persediaan peribadi — susun atur papan kekunci, nama pengguna, kata laluan — ditangguhkan sehingga mesin dibut buat kali pertama. Pemacu masih disulitkan secara lalai, dan kata laluan yang dipilih oleh pemilik baharu pada but pertama itu juga menjadi kata laluan penyulitan. (Mesin yang telah anda gunakan juga boleh diserahkan tanpa pemasangan semula — lihat [menetapkan semula komputer](48-security.md).)

### Pemasangan tanpa pengawasan

ISO juga boleh dipasang sepenuhnya dengan sendiri — tanpa papan kekunci, tanpa wizard — apabila konfigurasinya diberikan pada pemacu kedua. Itulah cara untuk melayan SigmaOS sebagai imej asas untuk VMs dan mesin armada. Lihat [pemasangan tanpa pengawasan](51-unattended-installs.md).

### Pemasangan tanpa penyulitan

SigmaOS dipasang dengan penyulitan secara lalai. Ia adalah pilihan yang selamat dan bertanggungjawab untuk mana-mana komputer yang mungkin hilang atau dicuri. Anda tidak mahu sesiapa yang mempunyai akses kepada perkakasan anda dapat mendapatkan data anda!

Tetapi dalam keadaan khas, seperti pemasangan SigmaOS jauh pada komputer yang dilindungi atau untuk pemasangan pakai buang tanpa data sensitif, anda mungkin mahu memasang tanpa penyulitan. Anda boleh menekan `Ctrl + C` pada pengesahan pemformatan cakera untuk bertukar kepada pemasangan tanpa penyulitan.

### Bahasa

SigmaOS bertutur dalam 50 bahasa — set yang sama seperti omarchy.org — dan bahasa Inggeris adalah lalai. Untuk bertukar, buka menu SigmaOS dan pergi ke _Persediaan > Rantau > Bahasa_, atau jalankan `sigmaos language <code>` dalam terminal (`sigmaos language list` menunjukkan kod-kodnya). Menu, desktop, dan pemberitahuan SigmaOS sendiri bertukar bahasa serta-merta, dan setiap aplikasi yang anda buka selepas itu turut mengikutinya. Aplikasi yang sudah dibuka akan bertukar sebaik sahaja anda memulakannya semula.

Untuk mengekalkan bahasa tetapi menulis tarikh, masa, nombor, wang, unit dan saiz kertas mengikut cara rantau lain (bahasa Inggeris dengan tarikh Eropah dan jam 24 jam, contohnya), pilih rantau di bawah _Persediaan > Rantau > Format_, di mana setiap pilihan menunjukkan sampel, atau jalankan `sigmaos region formats <code>` (`sigmaos region formats list` menunjukkan kod-kodnya). _Sama seperti bahasa_ kembali kepada format bahasa itu sendiri. Seperti pertukaran bahasa, ia sampai kepada aplikasi yang anda buka selepas itu.

### Bantuan jika anda tersekat

Jika anda tersekat, anda biasanya boleh menemui seseorang yang sedia membantu dalam saluran _#sigmaos-help_ di [Discord komuniti](https://omarchy.org/discord).
