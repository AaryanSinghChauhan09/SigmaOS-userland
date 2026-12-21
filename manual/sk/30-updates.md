# Aktualizácie

SigmaOS a svoje balíčky udržiavate aktuálne cez _Update > SigmaOS_ v ponuke SigmaOS (`Super + Space`).

Samotné SigmaOS sa inštaluje ako bežné balíčky pacman z [SigmaOS Package Repository](https://github.com/AaryanSinghChauhan09/SigmaOS-pkgs), takže aktualizácia nainštaluje [najnovšie vydanie SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases), spustí všetky čakajúce migrácie, aby bol váš systém zosúladený s najnovšou verziou, a aktualizuje všetky systémové balíčky z [SigmaOS Arch Mirror](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) a [AUR](https://aur.mirror.sigmaos.org/) (ak máte nainštalované nejaké balíčky z AUR).

Keď vyjdú nové vydania, napravo od vašich hodín sa objaví ikona kruhovej šípky. Kliknite na ňu a proces aktualizácie sa spustí.

![update-available](../images/update-available.webp)

### Štyri kanály

SigmaOS sa aktualizuje v štyroch kanáloch: stable, RC, edge a dev. Nové inštalácie začínajú na kanáli stable, ktorý sleduje [oficiálne vydania](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases/), ako aj [stable SigmaOS Arch mirror](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror), ktorý beží s mesačným oneskorením za najnovším, aby sme mohli zachytiť všetky nové nekompatibility, ktoré si vyžadujú zmeny konfigurácie, skôr než ľuďom spôsobia problémy.

Ak by ste však chceli pomôcť odhaliť tieto potenciálne problémy, môžete bežať na kanáli edge. Vaše balíčky SigmaOS tak budú sledovať najnovšie vývojové zostavy a budete môcť aktualizovať na najnovšie balíčky Arch hneď, ako budú k dispozícii. Mali by ste to robiť iba vtedy, ak máte skúsenosti s Linuxom a viete, ako obnoviť systém, ktorý má problémy.

Pred každým novým hlavným vydaním budeme vykonávať finálne overovanie pomocou kanála RC. Ak máte záujem pomôcť s finálnym dolaďovaním, príďte posedieť do #sigmaos-release-candidates na Discorde.

Nakoniec je tu kanál dev, ktorý prepája SigmaOS priamo s git checkoutom zdrojového kódu v `~/sigmaos` v kombinácii s balíčkami edge. Tento kanál by ste mali používať iba vtedy, ak ste skúsený používateľ Linuxu, pracujete priamo na SigmaOS a ste ochotní znášať rozbitie systému.

Medzi kanálmi môžete prepínať pomocou _Update > Channel_ v ponuke SigmaOS (alebo `sigmaos channel set <stable|rc|edge|dev>` v termináli, pričom pomocou `sigmaos channel current` zistíte, kde sa nachádzate).

### Prepínanie kernelov

SigmaOS bootuje svoj vlastný kernel `linux-sigmaos`, ale popri ňom môžete mať nainštalované aj ďalšie, napríklad štandardný kernel Arch `linux` alebo experimentálnu zostavu, ktorú testujete. Keď ich je viac ako jeden, _Update > Kernel_ v ponuke SigmaOS ich vypíše s fajkou vedľa toho, ktorý sa bootuje predvolene. Vyberte iný, raz zadajte svoje heslo a po ďalšom reštarte sa nabootuje ten. Ostatné kernely zostanú v ponuke bootovania, takže si stále môžete jeden vybrať ručne, ak vám nový predvolený robí problémy. V termináli slúži `sigmaos kernel` na zobrazenie aktuálneho predvoleného, `sigmaos kernel list` na to, čo je nainštalované, a `sigmaos kernel set <kernel>` na prepnutie.

### Aktualizácie firmvéru

Nielen vaše balíčky zastarávajú. Mnoho notebookov a periférií dodáva firmvér BIOS, SSD a dokov cez Linux Vendor Firmware Service a _Update > Firmware_ v ponuke SigmaOS stiahne a nainštaluje všetko, čo má váš hardvér pripravené. Pri prvom spustení nainštaluje `fwupd`. Veľa firmvéru sa dá zapísať iba počas reštartu, takže sa nečudujte, ak vás o jeden požiada.

Keď potrebujete zmeniť nastavenie v samotnom BIOSe, podržte `Alt` v systémovej ponuke (`Super + Escape`) a _Reboot_ sa zmení na _Reboot to BIOS_, čo reštartuje priamo do nastavenia firmvéru bez toho, aby ste museli pri bootovaní zachytiť ten správny kláves. Z terminálu je to `sigmaos system firmware`.

### Varovanie pred priamymi aktualizáciami cez pacman/yay

Ak už Arch poznáte, možno vás bude lákať jednoducho si sami spustiť `pacman -Syu` alebo `yay -Syu`, ale ak to urobíte, prídete o snapshot, migrácie a aktualizácie konfigurácie, ktoré SigmaOS spúšťa spolu s novými balíčkami. Preto SigmaOS priamu aktualizáciu systému skutočne zastaví a namiesto toho vás nasmeruje na `sigmaos update`. (Ak naozaj viete, čo robíte, táto ochrana vám povie, ako ju obísť pre jednu transakciu.)

### Vrátenie zlých aktualizácií

Ak budete mať po vykonaní aktualizácie niekedy problém, môžete svoj systém vrátiť späť na snapshot vytvorený pred aktualizáciou. Stačí reštartovať a v ponuke zavádzača vybrať snapshot spred spustenia aktualizácie.

![bootloader](../images/bootloader.webp)

Ak sa vaše konfiguračné súbory nejakým spôsobom poškodili, môžete pomocou `sigmaos reinstall` v termináli vykonať aj preinštalovanie SigmaOS. Tým sa preinštalujú všetky predvolené balíčky SigmaOS, prepne vás na stable (edge na Apple Silicon), downgradujú sa všetky balíčky, ktoré sú príliš nové, a obnovia sa všetky konfiguračné súbory. Upozorňujeme, že týmto sa prepíšu všetky vaše používateľské zmeny konfigurácie voči predvoleným nastaveniam SigmaOS!
