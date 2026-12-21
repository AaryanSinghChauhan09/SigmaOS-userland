# Kemas Kini

SigmaOS dan pakej anda dikekalkan terkini melalui _Kemas Kini > SigmaOS_ dalam menu SigmaOS (`Super + Space`).

SigmaOS itu sendiri dipasang sebagai pakej pacman biasa daripada [Repositori Pakej SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-pkgs), jadi kemas kini akan memasang [keluaran SigmaOS terkini](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases), menjalankan sebarang migrasi yang belum selesai untuk menyegerakkan sistem anda dengan versi terkini, dan mengemas kini semua pakej sistem daripada [Cermin Arch SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) dan [AUR](https://aur.mirror.sigmaos.org/) (jika anda telah memasang sebarang pakej AUR).

Apabila keluaran baharu dibuat, ikon anak panah bulat akan muncul di sebelah kanan jam anda. Klik ikon tersebut dan proses kemas kini akan bermula.

![update-available](../images/update-available.webp)

### Empat saluran

SigmaOS dikemas kini melalui empat saluran: stable, RC, edge, dan dev. Pemasangan baharu bermula pada saluran stable, yang menjejaki [keluaran rasmi](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases/), serta [cermin Arch SigmaOS stable](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) yang ketinggalan sebulan di belakang versi terkini, supaya kami dapat mengesan sebarang ketidakserasian baharu yang memerlukan perubahan konfigurasi sebelum ia menimbulkan masalah kepada pengguna.

Tetapi jika anda ingin membantu mengesan isu-isu yang berpotensi itu, anda boleh menggunakan saluran edge. Saluran itu akan memastikan pakej SigmaOS anda menjejaki binaan pembangunan terkini, dan membolehkan anda mengemas kini kepada pakej Arch terkini sebaik sahaja ia tersedia. Anda patut melakukan ini hanya jika anda berpengalaman dengan Linux, dan tahu cara memulihkan sistem yang bermasalah.

Sebelum sebarang keluaran utama baharu, kami akan melakukan pengesahan akhir menggunakan saluran RC. Jika anda berminat untuk membantu dengan sentuhan akhir, mari sertai kami di #sigmaos-release-candidates di Discord.

Akhir sekali, terdapat saluran dev, yang menghubungkan SigmaOS terus kepada checkout git bagi kod sumber dalam `~/sigmaos`, digabungkan dengan pakej edge. Anda patut menggunakan saluran ini hanya jika anda pengguna Linux yang berpengalaman, bekerja secara langsung pada SigmaOS, dan sanggup menerima kerosakan.

Anda boleh bertukar antara saluran menggunakan _Kemas Kini > Saluran_ daripada menu SigmaOS (atau `sigmaos channel set <stable|rc|edge|dev>` dalam terminal, dengan `sigmaos channel current` untuk melihat saluran semasa anda).

### Bertukar kernel

SigmaOS membut kernel `linux-sigmaos` miliknya sendiri, tetapi anda boleh mengekalkan kernel lain yang dipasang bersebelahan dengannya, seperti kernel `linux` Arch stok atau binaan eksperimen yang sedang anda uji. Apabila terdapat lebih daripada satu, _Kemas Kini > Kernel_ dalam menu SigmaOS menyenaraikannya dengan tanda semak di sebelah kernel yang membut secara lalai. Pilih yang lain, masukkan kata laluan anda sekali, dan ia akan membut selepas but semula yang seterusnya. Kernel lain kekal dalam menu but, jadi anda masih boleh memilih satu secara manual jika lalai baharu itu menyusahkan anda. Dalam terminal, gunakan `sigmaos kernel` untuk melihat lalai semasa, `sigmaos kernel list` untuk melihat apa yang dipasang, dan `sigmaos kernel set <kernel>` untuk bertukar.

### Kemas kini perisian tegar

Pakej anda bukan satu-satunya perkara yang menjadi lapuk. Banyak komputer riba dan peranti tambahan menghantar perisian tegar BIOS, SSD, dan dok melalui Linux Vendor Firmware Service, dan _Kemas Kini > Perisian Tegar_ dalam menu SigmaOS akan mengambil dan memasang apa sahaja yang telah menunggu untuk perkakasan anda. Ia memasang `fwupd` pada kali pertama anda menjalankannya. Banyak perisian tegar hanya boleh ditulis semasa but semula, jadi jangan terkejut jika anda diminta untuk melakukannya.

Apabila anda perlu menukar tetapan dalam BIOS itu sendiri, tahan `Alt` dalam menu sistem (`Super + Escape`) dan _But Semula_ bertukar menjadi _But Semula ke BIOS_, yang memulakan semula terus ke dalam persediaan perisian tegar tanpa perlu menekan kekunci yang betul pada masa but. Daripada terminal, gunakan `sigmaos system firmware`.

### Amaran tentang kemas kini pacman/yay secara langsung

Jika anda sudah biasa dengan Arch, anda mungkin tergoda untuk hanya menjalankan `pacman -Syu` atau `yay -Syu` sendiri, tetapi jika anda berbuat demikian, anda akan terlepas snapshot, migrasi, dan kemas kini konfigurasi yang dijalankan oleh SigmaOS bersama-sama pakej baharu. Itulah sebabnya SigmaOS sebenarnya akan menghentikan naik taraf sistem secara langsung dan mengarahkan anda kepada `sigmaos update` sebaliknya. (Jika anda benar-benar tahu apa yang anda lakukan, pengawal itu akan memberitahu anda cara memintasnya untuk satu transaksi.)

### Mengundur kemas kini yang bermasalah

Jika anda pernah menghadapi masalah selepas melakukan kemas kini, anda boleh mengundurkan sistem anda kepada snapshot yang diambil sebelum kemas kini. Hanya mulakan semula dan pilih snapshot dalam menu pemuatan but dari sebelum anda memulakan kemas kini.

![bootloader](../images/bootloader.webp)

Jika entah bagaimana fail konfigurasi anda telah rosak, anda juga boleh melakukan pemasangan semula SigmaOS menggunakan `sigmaos reinstall` dalam terminal. Ini akan memasang semula semua pakej SigmaOS lalai, meletakkan anda pada stable (edge pada Apple Silicon) dan menurunkan taraf sebarang pakej yang terlalu baharu, serta menetapkan semula semua fail konfigurasi. Ambil perhatian bahawa semua perubahan konfigurasi pengguna anda terhadap lalai SigmaOS akan ditulis ganti apabila anda melakukan ini!
