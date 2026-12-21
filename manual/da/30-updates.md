# Opdateringer

SigmaOS og dine pakker holdes opdaterede via _Update > SigmaOS_ i SigmaOS-menuen (`Super + Space`).

SigmaOS selv installeres som almindelige pacman-pakker fra [SigmaOS Package Repository](https://github.com/AaryanSinghChauhan09/SigmaOS-pkgs), så en opdatering installerer [den nyeste SigmaOS-udgivelse](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases), kører eventuelle ventende migrationer for at få dit system i overensstemmelse med den nyeste version og opdaterer alle systempakker fra [SigmaOS Arch Mirror](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) og [AUR](https://aur.mirror.sigmaos.org/) (hvis du har installeret nogen AUR-pakker).

Når der kommer nye udgivelser, vises et ikon med en cirkelpil til højre for dit ur. Klik på det, så starter opdateringsprocessen.

![update-available](../images/update-available.webp)

### Fire kanaler

SigmaOS opdateres via fire kanaler: stable, RC, edge og dev. Nye installationer starter på stable-kanalen, som følger de [officielle udgivelser](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases/), samt det [stabile SigmaOS Arch mirror](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror), der ligger en måned bag det nyeste, så vi kan fange eventuelle nye inkompatibiliteter, der kræver konfigurationsændringer, før de skaber problemer for folk.

Men hvis du gerne vil hjælpe med at opdage de potentielle problemer, kan du køre på edge-kanalen. Det får dine SigmaOS-pakker til at følge de nyeste udviklingsbuilds og lader dig opdatere til de nyeste Arch-pakker, så snart de er tilgængelige. Det bør du kun gøre, hvis du har erfaring med Linux og ved, hvordan man redder et system, der har problemer.

Før enhver ny større udgivelse laver vi den endelige validering på RC-kanalen. Hvis du er interesseret i at hjælpe med den sidste finpudsning, så kom og hæng ud i #sigmaos-release-candidates på Discord.

Til sidst er der dev-kanalen, som forbinder SigmaOS direkte til en git-checkout af kildekoden i `~/sigmaos`, kombineret med edge-pakkerne. Du bør kun bruge denne kanal, hvis du er en erfaren Linux-bruger, arbejder direkte på SigmaOS og er villig til at leve med, at ting går i stykker.

Du kan skifte mellem kanalerne med _Update > Channel_ i SigmaOS-menuen (eller `sigmaos channel set <stable|rc|edge|dev>` i terminalen, med `sigmaos channel current` for at se, hvor du er).

### Skift af kerner

SigmaOS starter med sin egen `linux-sigmaos`-kerne, men du kan have andre installeret ved siden af den, som standard-Arch-kernen `linux` eller et eksperimentelt build, du tester. Når der er mere end én, oplister _Update > Kernel_ i SigmaOS-menuen dem med et flueben ved siden af den, der starter som standard. Vælg en anden, indtast din adgangskode én gang, så starter den efter næste genstart. De andre kerner bliver i opstartsmenuen, så du stadig kan vælge en manuelt, hvis den nye standard giver dig problemer. I terminalen er det `sigmaos kernel` for at se den aktuelle standard, `sigmaos kernel list` for, hvad der er installeret, og `sigmaos kernel set <kernel>` for at skifte.

### Firmwareopdateringer

Dine pakker er ikke det eneste, der bliver forældet. Mange bærbare computere og perifere enheder leverer BIOS-, SSD- og dock-firmware via Linux Vendor Firmware Service, og _Update > Firmware_ i SigmaOS-menuen henter og installerer, hvad din hardware end har ventende. Den installerer `fwupd`, første gang du kører den. Masser af firmware kan kun skrives under en genstart, så bliv ikke overrasket, hvis du bliver bedt om en.

Når du skal ændre en indstilling i selve BIOS'en, holder du `Alt` nede i systemmenuen (`Super + Escape`), og _Reboot_ bliver til _Reboot to BIOS_, som genstarter direkte til firmwareopsætningen, uden at du skal ramme den rigtige tast ved opstart. Fra terminalen er det `sigmaos system firmware`.

### Advarsel om direkte pacman/yay-opdateringer

Hvis du allerede kender Arch, fristes du måske til bare at køre `pacman -Syu` eller `yay -Syu` selv, men gør du det, går du glip af det snapshot, de migrationer og de konfigurationsopdateringer, som SigmaOS kører sammen med nye pakker. Derfor stopper SigmaOS faktisk en direkte systemopgradering og henviser dig til `sigmaos update` i stedet. (Hvis du virkelig ved, hvad du laver, fortæller vagten dig, hvordan du omgår den for en enkelt transaktion.)

### Tilbagerulning af dårlige opdateringer

Hvis du nogensinde får et problem efter en opdatering, kan du rulle dit system tilbage til det snapshot, der blev taget før opdateringen. Genstart blot, og vælg snapshotet fra før, du startede opdateringen, i opstartsmenuen.

![bootloader](../images/bootloader.webp)

Hvis dine konfigurationsfiler på en eller anden måde er blevet beskadiget, kan du også geninstallere SigmaOS med `sigmaos reinstall` i terminalen. Det geninstallerer alle standardpakkerne fra SigmaOS, sætter dig på stable (edge på Apple Silicon) og nedgraderer eventuelle pakker, der er for nye, og nulstiller alle konfigurationsfilerne. Bemærk, at alle dine brugerændringer af SigmaOSs standardkonfiguration bliver overskrevet, når du gør dette!
