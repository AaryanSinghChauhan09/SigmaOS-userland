# Atnaujinimai

SigmaOS ir jūsų paketai atnaujinami per _Atnaujinti > SigmaOS_ SigmaOS meniu (`Super + Space`).

SigmaOS pati įdiegiama kaip įprasti pacman paketai iš [SigmaOS paketų saugyklos](https://github.com/AaryanSinghChauhan09/SigmaOS-pkgs), todėl atnaujinimas įdiegia [naujausią SigmaOS leidimą](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases), paleidžia visas laukiančias migracijas, kad jūsų sistema atitiktų naujausią versiją, ir atnaujina visus sistemos paketus iš [SigmaOS Arch Mirror](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) ir [AUR](https://aur.mirror.sigmaos.org/) (jei esate įdiegę kokių nors AUR paketų).

Kai pasirodo nauji leidimai, laikrodžio dešinėje atsiras apskritos rodyklės piktograma. Spustelėkite ją ir atnaujinimo procesas prasidės.

![update-available](../images/update-available.webp)

### Keturi kanalai

SigmaOS atnaujinama keturiais kanalais: stable, RC, edge ir dev. Nauji diegimai prasideda stable kanale, kuris seka [oficialius leidimus](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases/), taip pat stabilų [SigmaOS Arch Mirror](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror), kuris veikia vienu mėnesiu atsilikęs nuo naujausios versijos, kad galėtume pastebėti visus naujus nesuderinamumus, kuriems reikia konfigūracijos pakeitimų, kol jie dar nesukėlė problemų žmonėms.

Bet jei norite padėti pastebėti tas galimas problemas, galite naudoti edge kanalą. Tada jūsų SigmaOS paketai seks naujausias kūrimo versijas ir galėsite atnaujinti į naujausius Arch paketus, vos tik jie pasirodys. Tai darykite tik jei esate patyrę su Linux ir mokate atkurti problemų turinčią sistemą.

Prieš kiekvieną naują stambų leidimą atliksime galutinį patikrinimą naudodami RC kanalą. Jei norite padėti su galutiniu šlifavimu, užsukite į #sigmaos-release-candidates Discord platformoje.

Galiausiai yra dev kanalas, kuris susieja SigmaOS tiesiogiai su šaltinio kodo git kopija `~/sigmaos`, kartu su edge paketais. Šį kanalą naudokite tik jei esate patyręs Linux naudotojas, tiesiogiai dirbate su SigmaOS ir esate pasirengęs taikstytis su gedimais.

Kanalus galite perjungti SigmaOS meniu pasirinkę _Atnaujinti > Kanalas_ (arba terminale `sigmaos channel set <stable|rc|edge|dev>`, o `sigmaos channel current` parodys, kuriame esate).

### Branduolio keitimas

SigmaOS paleidžia savo `linux-sigmaos` branduolį, bet šalia jo galite laikyti įdiegtus kitus, pavyzdžiui, standartinį Arch `linux` branduolį arba eksperimentinę versiją, kurią testuojate. Kai jų yra daugiau nei vienas, _Atnaujinti > Branduolys_ SigmaOS meniu išvardija juos su varnele prie to, kuris paleidžiamas pagal numatytuosius nustatymus. Pasirinkite kitą, vieną kartą įveskite slaptažodį ir jis bus paleistas po kito perkrovimo. Kiti branduoliai liks įkrovos meniu, todėl vis tiek galėsite pasirinkti vieną rankiniu būdu, jei naujasis numatytasis sukels problemų. Terminale `sigmaos kernel` parodo dabartinį numatytąjį, `sigmaos kernel list` – kas įdiegta, o `sigmaos kernel set <kernel>` – perjungia.

### Programinės aparatinės įrangos atnaujinimai

Jūsų paketai nėra vienintelis dalykas, kuris pasensta. Daugelis nešiojamųjų kompiuterių ir išorinių įrenginių gauna BIOS, SSD ir doko programinę aparatinę įrangą per Linux Vendor Firmware Service, o _Atnaujinti > Programinė aparatinė įranga_ SigmaOS meniu atsisiųs ir įdiegs viską, kas laukia jūsų aparatinei įrangai. Pirmą kartą paleidus, bus įdiegtas `fwupd`. Daug programinės aparatinės įrangos galima įrašyti tik perkraunant, todėl nenustebkite, jei jūsų paprašys tai padaryti.

Kai reikia pakeisti nustatymą pačiame BIOS, sistemos meniu (`Super + Escape`) laikykite `Alt` ir _Paleisti iš naujo_ virs _Paleisti iš naujo į BIOS_ – taip sistema perkraus tiesiai į programinės aparatinės įrangos sąranką, nereikės įkrovos metu gaudyti reikiamo klavišo. Iš terminalo tai yra `sigmaos system firmware`.

### Įspėjimas dėl tiesioginių pacman/yay atnaujinimų

Jei jau pažįstate Arch, gali kilti pagunda tiesiog pačiam paleisti `pacman -Syu` arba `yay -Syu`, bet jei taip padarysite, praleisite momentinę kopiją, migracijas ir konfigūracijos atnaujinimus, kuriuos SigmaOS paleidžia kartu su naujais paketais. Todėl SigmaOS iš tikrųjų sustabdys tiesioginį sistemos atnaujinimą ir vietoj to nukreips jus į `sigmaos update`. (Jei tikrai žinote, ką darote, apsauga pasakys, kaip ją apeiti vienai operacijai.)

### Blogų atnaujinimų atšaukimas

Jei po atnaujinimo kada nors kils problemų, galite grąžinti sistemą į momentinę kopiją, padarytą prieš atnaujinimą. Tiesiog perkraukite ir įkrovos meniu pasirinkite momentinę kopiją iš laikotarpio prieš pradedant atnaujinimą.

![bootloader](../images/bootloader.webp)

Jei jūsų konfigūracijos failai kaip nors buvo sugadinti, taip pat galite iš naujo įdiegti SigmaOS terminale naudodami `sigmaos reinstall`. Tai iš naujo įdiegs visus numatytuosius SigmaOS paketus, perjungs jus į stable (Apple Silicon atveju – edge), pažemins visus per naujus paketus ir atkirs visus konfigūracijos failus į pradinę būseną. Atkreipkite dėmesį, kad tai atlikus visi jūsų padaryti SigmaOS numatytųjų nustatymų pakeitimai bus perrašyti!
