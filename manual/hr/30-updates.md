# Ažuriranja

SigmaOS i vaši paketi održavaju se ažurnima putem _Ažuriranje > SigmaOS_ u izborniku SigmaOS (`Super + Space`).

Sam SigmaOS instaliran je kao obični pacman paketi iz [SigmaOS Package Repository](https://github.com/AaryanSinghChauhan09/SigmaOS-pkgs), pa ažuriranje instalira [najnovije izdanje SigmaOSja](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases), pokreće sve migracije na čekanju kako bi vaš sustav uskladio s najnovijim, i ažurira sve sistemske pakete iz [SigmaOS Arch Mirror](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) i [AUR](https://aur.mirror.sigmaos.org/) (ako ste instalirali bilo kakve AUR pakete).

Kada budu objavljena nova izdanja, desno od vašeg sata pojavit će se ikona kružne strelice. Kliknite je i postupak ažuriranja će započeti.

![update-available](../images/update-available.webp)

### Četiri kanala

SigmaOS se ažurira kroz četiri kanala: stable, RC, edge i dev. Nove instalacije započinju na kanalu stable, koji prati [službena izdanja](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases/), kao i [stabilni SigmaOS Arch mirror](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) koji kasni jedan mjesec za najnovijim, kako bismo mogli uhvatiti sve nove nekompatibilnosti koje zahtijevaju promjene konfiguracije prije nego što ljudima prouzroče probleme.

Ali ako želite pomoći u uočavanju tih potencijalnih problema, možete koristiti kanal edge. To će vaše SigmaOS pakete održavati na najnovijim razvojnim buildovima i omogućuje vam ažuriranje na najnovije Arch pakete čim postanu dostupni. To biste trebali činiti samo ako ste iskusni s Linuxom i znate kako oporaviti sustav koji ima problema.

Prije svakog novog većeg izdanja, završnu ćemo validaciju provoditi pomoću kanala RC. Ako ste zainteresirani pomoći u završnom dotjerivanju, dođite družiti se u #sigmaos-release-candidates na Discordu.

Na kraju, tu je kanal dev, koji SigmaOS povezuje izravno s git checkoutom izvornog koda u `~/sigmaos`, u kombinaciji s paketima edge. Ovaj kanal trebali biste koristiti samo ako ste iskusan korisnik Linuxa, radite izravno na SigmaOSju i spremni ste tolerirati lomove.

Između kanala možete se prebacivati pomoću _Ažuriranje > Kanal_ iz izbornika SigmaOS (ili `sigmaos channel set <stable|rc|edge|dev>` u terminalu, uz `sigmaos channel current` da vidite gdje ste).

### Prebacivanje kernela

SigmaOS podiže vlastiti kernel `linux-sigmaos`, ali uz njega možete imati instalirane i druge, poput standardnog Arch kernela `linux` ili eksperimentalnog builda koji testirate. Kada ih ima više od jednog, _Ažuriranje > Kernel_ u izborniku SigmaOS navodi ih s kvačicom pored onoga koji se podiže prema zadanim postavkama. Odaberite drugi, jednom unesite lozinku i on će se podići nakon sljedećeg ponovnog pokretanja. Ostali kerneli ostaju u izborniku za podizanje sustava, pa i dalje možete ručno odabrati jedan ako vam novi zadani stvara probleme. U terminalu, `sigmaos kernel` prikazuje trenutni zadani, `sigmaos kernel list` što je instalirano, a `sigmaos kernel set <kernel>` služi za prebacivanje.

### Ažuriranja firmwarea

Nisu samo vaši paketi ono što zastarijeva. Mnogi prijenosnici i periferni uređaji isporučuju BIOS, SSD i firmware za dock putem Linux Vendor Firmware Service, a _Ažuriranje > Firmware_ u izborniku SigmaOS dohvatit će i instalirati sve što vaš hardver čeka. Pri prvom pokretanju instalira `fwupd`. Dosta firmwarea može se zapisati samo tijekom ponovnog pokretanja, pa se nemojte iznenaditi ako vas zatraži jedno.

Kada trebate promijeniti postavku u samom BIOS-u, držite `Alt` u izborniku sustava (`Super + Escape`) i _Ponovno pokretanje_ pretvara se u _Ponovno pokretanje u BIOS_, što ponovno pokreće izravno u postavke firmwarea bez potrebe da hvatate pravu tipku pri podizanju sustava. Iz terminala, to je `sigmaos system firmware`.

### Upozorenje o izravnim pacman/yay ažuriranjima

Ako ste već upoznati s Archom, možda ćete doći u iskušenje da sami samo pokrenete `pacman -Syu` ili `yay -Syu`, ali ako to učinite, propustit ćete snapshot, migracije i ažuriranja konfiguracije koje SigmaOS pokreće zajedno s novim paketima. Zato će SigmaOS zapravo zaustaviti izravnu nadogradnju sustava i uputiti vas na `sigmaos update`. (Ako doista znate što radite, zaštita će vam reći kako je zaobići za jednu transakciju.)

### Vraćanje loših ažuriranja

Ako ikada imate problem nakon što napravite ažuriranje, možete vratiti sustav na snapshot snimljen prije ažuriranja. Samo ponovno pokrenite i odaberite snapshot u izborniku za podizanje sustava iz vremena prije nego što ste započeli ažuriranje.

![bootloader](../images/bootloader.webp)

Ako su vaše konfiguracijske datoteke nekako oštećene, možete također izvršiti ponovnu instalaciju SigmaOSja pomoću `sigmaos reinstall` u terminalu. To će ponovno instalirati sve zadane SigmaOS pakete, staviti vas na stable (edge na Apple Silicon) i vratiti na stariju verziju sve pakete koji su previše novi, te resetirati sve konfiguracijske datoteke. Imajte na umu da će sve vaše korisničke promjene konfiguracije zadanih postavki SigmaOSja pri tome biti prepisane!
