# Atjauninājumi

SigmaOS un jūsu pakotnes tiek uzturētas aktuālas, izmantojot _Atjaunināšana > SigmaOS_ SigmaOS izvēlnē (`Super + Space`).

SigmaOS pats ir instalēts kā parastas pacman pakotnes no [SigmaOS pakotņu repozitorija](https://github.com/AaryanSinghChauhan09/SigmaOS-pkgs), tāpēc atjauninājums instalē [jaunāko SigmaOS laidienu](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases), palaiž visas neizpildītās migrācijas, lai jūsu sistēmu saskaņotu ar jaunāko versiju, un atjaunina visas sistēmas pakotnes no [SigmaOS Arch spoguļa](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) un [AUR](https://aur.mirror.sigmaos.org/) (ja esat instalējis kādas AUR pakotnes).

Kad tiek izlaisti jauni laidieni, pulksteņa labajā pusē parādīsies apļa bultiņas ikona. Noklikšķiniet uz tās, un sāksies atjaunināšanas process.

![update-available](../images/update-available.webp)

### Četri kanāli

SigmaOS tiek atjaunināts četros kanālos: stable, RC, edge un dev. Jaunas instalācijas sākas stable kanālā, kas seko [oficiālajiem laidieniem](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases/), kā arī [stabilajam SigmaOS Arch spogulim](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror), kas atpaliek par vienu mēnesi no jaunākā, lai mēs varētu pamanīt visas jaunās nesaderības, kurām nepieciešamas konfigurācijas izmaiņas, pirms tās sagādā problēmas cilvēkiem.

Bet, ja vēlaties palīdzēt pamanīt šīs iespējamās problēmas, varat darboties edge kanālā. Tas nodrošinās, ka jūsu SigmaOS pakotnes seko jaunākajām izstrādes versijām, un ļaus jums atjaunināt uz jaunākajām Arch pakotnēm, tiklīdz tās kļūst pieejamas. Jums to vajadzētu darīt tikai tad, ja jums ir pieredze ar Linux un jūs zināt, kā atjaunot sistēmu, kurai radušās problēmas.

Pirms katra jauna lielā laidiena mēs veiksim galīgo pārbaudi, izmantojot RC kanālu. Ja jūs interesē palīdzēt ar pēdējo pulēšanu, nāciet pievienoties #sigmaos-release-candidates kanālam Discord.

Visbeidzot, ir dev kanāls, kas saista SigmaOS tieši ar avota koda git izrakstu `~/sigmaos`, apvienojumā ar edge pakotnēm. Šo kanālu vajadzētu izmantot tikai tad, ja esat pieredzējis Linux lietotājs, strādājat tieši pie SigmaOS un esat gatavs samierināties ar sabojāšanos.

Jūs varat pārslēgties starp kanāliem, izmantojot _Atjaunināšana > Kanāls_ SigmaOS izvēlnē (vai `sigmaos channel set <stable|rc|edge|dev>` terminālī, ar `sigmaos channel current`, lai redzētu, kur atrodaties).

### Kodolu pārslēgšana

SigmaOS palaiž savu `linux-sigmaos` kodolu, bet jūs varat turēt citus instalētus līdzās tam, piemēram, standarta Arch `linux` kodolu vai eksperimentālu būvējumu, kuru testējat. Kad ir vairāk nekā viens, _Atjaunināšana > Kodols_ SigmaOS izvēlnē uzskaita tos ar atzīmi blakus tam, kurš tiek palaists pēc noklusējuma. Izvēlieties citu, vienreiz ievadiet savu paroli, un tas tiks palaists pēc nākamās restartēšanas. Pārējie kodoli paliek palaišanas izvēlnē, tāpēc jūs joprojām varat izvēlēties kādu manuāli, ja jaunais noklusējums sagādā jums problēmas. Terminālī `sigmaos kernel` parāda pašreizējo noklusējumu, `sigmaos kernel list` parāda to, kas ir instalēts, un `sigmaos kernel set <kernel>` pārslēdz.

### Aparātprogrammatūras atjauninājumi

Jūsu pakotnes nav vienīgais, kas noveco. Daudzi klēpjdatori un perifērijas ierīces nodrošina BIOS, SSD un dokstaciju aparātprogrammatūru, izmantojot Linux Vendor Firmware Service, un _Atjaunināšana > Aparātprogrammatūra_ SigmaOS izvēlnē iegūs un instalēs visu, ko jūsu aparatūra gaida. Pirmajā palaišanas reizē tas instalē `fwupd`. Lielu daļu aparātprogrammatūras var ierakstīt tikai restartēšanas laikā, tāpēc nebrīnieties, ja jums tiks lūgts restartēt.

Kad jums nepieciešams mainīt iestatījumu pašā BIOS, turiet nospiestu `Alt` sistēmas izvēlnē (`Super + Escape`), un _Restartēt_ pārvēršas par _Restartēt uz BIOS_, kas restartē tieši uz aparātprogrammatūras iestatīšanu, bez nepieciešamības noķert pareizo taustiņu palaišanas laikā. Terminālī tas ir `sigmaos system firmware`.

### Brīdinājums par tiešiem pacman/yay atjauninājumiem

Ja jūs jau pārzināt Arch, jums varētu rasties kārdinājums vienkārši pašam palaist `pacman -Syu` vai `yay -Syu`, bet, ja jūs to darīsiet, jūs palaidīsiet garām momentuzņēmumu, migrācijas un konfigurācijas atjauninājumus, ko SigmaOS palaiž kopā ar jaunajām pakotnēm. Tāpēc SigmaOS faktiski apturēs tiešu sistēmas jaunināšanu un norādīs jums uz `sigmaos update`. (Ja jūs patiešām zināt, ko darāt, aizsargs jums pateiks, kā to apiet vienai transakcijai.)

### Sliktu atjauninājumu atcelšana

Ja pēc atjaunināšanas jums kādreiz rodas problēma, jūs varat atcelt sistēmu uz momentuzņēmumu, kas uzņemts pirms atjaunināšanas. Vienkārši restartējiet un palaišanas ielādes izvēlnē izvēlieties momentuzņēmumu no laika pirms atjaunināšanas sākšanas.

![bootloader](../images/bootloader.webp)

Ja jūsu konfigurācijas faili kaut kā ir sabojāti, jūs varat arī veikt SigmaOS pārinstalēšanu, izmantojot `sigmaos reinstall` terminālī. Tas pārinstalēs visas noklusējuma SigmaOS pakotnes, novietos jūs stable kanālā (edge Apple Silicon) un pazeminās visas pakotnes, kas ir pārāk jaunas, kā arī atiestatīs visus konfigurācijas failus. Ņemiet vērā, ka, to darot, visas jūsu lietotāja konfigurācijas izmaiņas SigmaOS noklusējumos tiks pārrakstītas!
