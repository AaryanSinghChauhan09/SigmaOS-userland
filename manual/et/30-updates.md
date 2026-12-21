# Uuendused

SigmaOS ja sinu paketid hoitakse ajakohasena SigmaOS menüü valiku _Uuendus > SigmaOS_ kaudu (`Super + Space`).

SigmaOS ise on paigaldatud tavaliste pacman pakettidena [SigmaOS pakettide hoidlast](https://github.com/AaryanSinghChauhan09/SigmaOS-pkgs), nii et uuendus paigaldab [uusima SigmaOS väljaande](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases), käivitab kõik ootel migratsioonid, et sinu süsteem uusimaga sünkroonis hoida, ja uuendab kõik süsteemipaketid [SigmaOS Archi peeglist](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) ja [AUR](https://aur.mirror.sigmaos.org/)-ist (kui oled mõne AUR paketi paigaldanud).

Kui uued väljaanded ilmuvad, ilmub sinu kellast paremale ringikujulise noole ikoon. Klõpsa seda ja uuendusprotsess käivitub.

![update-available](../images/update-available.webp)

### Neli kanalit

SigmaOSt uuendatakse nelja kanali kaudu: stable, RC, edge ja dev. Uued paigaldused alustavad stable kanalil, mis järgib [ametlikke väljaandeid](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases/), samuti [stabiilset SigmaOS Archi peeglit](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror), mis on uusimast ühe kuu võrra maas, et saaksime kinni püüda kõik uued ühildumatused, mis nõuavad konfiguratsioonimuudatusi, enne kui need inimestele probleeme tekitavad.

Aga kui soovid aidata neid võimalikke probleeme märgata, võid kasutada edge kanalit. See hoiab sinu SigmaOS paketid uusimate arendusversioonide jälil ja laseb sul uuendada uusimatele Arch pakettidele kohe, kui need saadaval on. Peaksid seda tegema ainult siis, kui oled Linuxiga kogenud ja tead, kuidas probleemidega süsteemi taastada.

Enne iga uut suuremat väljaannet teeme lõplikku valideerimist RC kanali abil. Kui oled huvitatud lõpliku lihvimisega aitamisest, tule veeda aega Discordi kanalis #sigmaos-release-candidates.

Lõpuks on dev kanal, mis seob SigmaOS otse lähtekoodi git väljavõttega kaustas `~/sigmaos`, koos edge pakettidega. Peaksid seda kanalit kasutama ainult siis, kui oled kogenud Linuxi kasutaja, töötad otse SigmaOS kallal ja oled valmis purunemist taluma.

Kanalite vahel saad vahetada SigmaOS menüü valiku _Uuendus > Kanal_ abil (või terminalis käsuga `sigmaos channel set <stable|rc|edge|dev>`, kusjuures `sigmaos channel current` näitab, kus sa oled).

### Kernelite vahetamine

SigmaOS käivitab oma `linux-sigmaos` kerneli, aga võid selle kõrvale paigaldatuna hoida teisi, nagu Archi standardse `linux` kerneli või katsetatava eksperimentaalse versiooni. Kui neid on rohkem kui üks, loetleb SigmaOS menüü valik _Uuendus > Kernel_ need üles koos linnukesega selle kõrval, mis vaikimisi käivitub. Vali teine, sisesta üks kord oma parool ja see käivitub pärast järgmist taaskäivitust. Teised kernelid jäävad alglaadimismenüüsse, nii et saad ikka käsitsi ühe valida, kui uus vaikesäte sulle probleeme tekitab. Terminalis on `sigmaos kernel` praeguse vaikesätte nägemiseks, `sigmaos kernel list` selleks, mis on paigaldatud, ja `sigmaos kernel set <kernel>` vahetamiseks.

### Püsivara uuendused

Sinu paketid pole ainsad asjad, mis aeguvad. Paljud sülearvutid ja välisseadmed edastavad BIOS-i, SSD ja doki püsivara Linux Vendor Firmware Service kaudu ning SigmaOS menüü valik _Uuendus > Püsivara_ toob ja paigaldab ära kõik, mis sinu riistvara ootab. See paigaldab `fwupd` esimesel korral, kui seda käivitad. Palju püsivara saab kirjutada ainult taaskäivituse ajal, nii et ära imesta, kui sinult üht küsitakse.

Kui pead BIOS-is endas mõnda sätet muutma, hoia süsteemimenüüs (`Super + Escape`) all klahvi `Alt` ja _Taaskäivita_ muutub valikuks _Taaskäivita BIOS-i_, mis taaskäivitub otse püsivara häälestusse, ilma et peaksid alglaadimisel õiget klahvi tabama. Terminalist on see `sigmaos system firmware`.

### Hoiatus otseste pacman/yay uuenduste kohta

Kui oled Archiga juba tuttav, võib sul tekkida kiusatus käivitada lihtsalt ise `pacman -Syu` või `yay -Syu`, aga kui sa seda teed, jääd ilma hetktõmmisest, migratsioonidest ja konfiguratsiooniuuendustest, mida SigmaOS koos uute pakettidega käivitab. Seepärast peatab SigmaOS tegelikult otsese süsteemiuuenduse ja suunab sind hoopis käsu `sigmaos update` juurde. (Kui sa tõesti tead, mida teed, ütleb valve sulle, kuidas sellest ühe tehingu korral mööda pääseda.)

### Vigaste uuenduste tagasivõtmine

Kui sul kunagi pärast uuendamist probleem tekib, saad oma süsteemi taastada uuenduse eel tehtud hetktõmmisele. Lihtsalt taaskäivita ja vali alglaadimismenüüst hetktõmmis ajast enne uuenduse alustamist.

![bootloader](../images/bootloader.webp)

Kui sinu konfiguratsioonifailid on kuidagi rikutud, saad terminalis käsuga `sigmaos reinstall` teha ka SigmaOS uuesti paigaldamise. See paigaldab uuesti kõik SigmaOS vaikepaketid, paneb sind stable kanalile (Apple Siliconil edge kanalile) ja alandab kõik liiga uued paketid ning lähtestab kõik konfiguratsioonifailid. Pane tähele, et kõik sinu kasutaja konfiguratsioonimuudatused SigmaOS vaikesätetele kirjutatakse seda tehes üle!
