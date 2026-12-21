# Aggiornamenti

SigmaOS e i tuoi pacchetti vengono mantenuti aggiornati tramite _Update > SigmaOS_ nel menu di SigmaOS (`Super + Space`).

SigmaOS stesso è installato come normali pacchetti pacman dal [Repository dei pacchetti di SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-pkgs), quindi un aggiornamento installa [l'ultima release di SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases), esegue eventuali migrazioni in sospeso per sincronizzare il sistema con l'ultima versione e aggiorna tutti i pacchetti di sistema dal [Mirror Arch di SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) e da [AUR](https://aur.mirror.sigmaos.org/) (se hai installato pacchetti AUR).

Quando vengono pubblicate nuove release, a destra dell'orologio apparirà un'icona con una freccia circolare. Cliccala e il processo di aggiornamento si avvierà.

![update-available](../images/update-available.webp)

### Quattro canali

SigmaOS viene aggiornato attraverso quattro canali: stable, RC, edge e dev. Le nuove installazioni partono dal canale stable, che segue le [release ufficiali](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases/), oltre al [mirror Arch stabile di SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) che resta un mese indietro rispetto all'ultima versione, in modo da poter intercettare eventuali nuove incompatibilità che richiedono modifiche alla configurazione prima che causino problemi alle persone.

Ma se vuoi aiutare a individuare quei potenziali problemi, puoi usare il canale edge. In questo modo i tuoi pacchetti SigmaOS seguiranno le build di sviluppo più recenti e potrai aggiornare ai pacchetti Arch più recenti non appena saranno disponibili. Dovresti farlo solo se hai esperienza con Linux e sai come ripristinare un sistema che presenta problemi.

Prima di ogni nuova major release, faremo la validazione finale utilizzando il canale RC. Se ti interessa aiutare con le rifiniture finali, vieni a trovarci in #sigmaos-release-candidates su Discord.

Infine, c'è il canale dev, che collega SigmaOS direttamente a un checkout git del codice sorgente in `~/sigmaos`, combinato con i pacchetti edge. Dovresti usare questo canale solo se sei un utente Linux esperto, lavori direttamente su SigmaOS e sei disposto a tollerare malfunzionamenti.

Puoi passare da un canale all'altro utilizzando _Update > Channel_ nel menu di SigmaOS (oppure `sigmaos channel set <stable|rc|edge|dev>` nel terminale, con `sigmaos channel current` per vedere dove ti trovi).

### Cambiare kernel

SigmaOS avvia il proprio kernel `linux-sigmaos`, ma puoi tenerne altri installati accanto, come il kernel `linux` standard di Arch o una build sperimentale che stai testando. Quando ne è presente più di uno, _Update > Kernel_ nel menu di SigmaOS li elenca con un segno di spunta accanto a quello che viene avviato per impostazione predefinita. Scegline un altro, inserisci la password una volta e verrà avviato dopo il prossimo riavvio. Gli altri kernel rimangono nel menu di avvio, quindi puoi comunque sceglierne uno manualmente se il nuovo predefinito ti crea problemi. Nel terminale, usa `sigmaos kernel` per vedere il predefinito attuale, `sigmaos kernel list` per vedere cosa è installato e `sigmaos kernel set <kernel>` per cambiarlo.

### Aggiornamenti firmware

I tuoi pacchetti non sono l'unica cosa che diventa obsoleta. Molti laptop e periferiche distribuiscono firmware per BIOS, SSD e dock tramite il Linux Vendor Firmware Service, e _Update > Firmware_ nel menu di SigmaOS scaricherà e installerà tutto ciò che è in attesa per il tuo hardware. La prima volta che lo esegui installa `fwupd`. Molti firmware possono essere scritti solo durante un riavvio, quindi non sorprenderti se te ne viene chiesto uno.

Quando devi modificare un'impostazione nel BIOS stesso, tieni premuto `Alt` nel menu di sistema (`Super + Escape`) e _Reboot_ si trasformerà in _Reboot to BIOS_, che riavvia direttamente nella configurazione del firmware senza dover premere il tasto giusto al momento dell'avvio. Dal terminale, usa `sigmaos system firmware`.

### Avvertenza sugli aggiornamenti diretti con pacman/yay

Se hai già familiarità con Arch, potresti essere tentato di eseguire semplicemente `pacman -Syu` o `yay -Syu` da solo, ma se lo fai perderai lo snapshot, le migrazioni e gli aggiornamenti di configurazione che SigmaOS esegue insieme ai nuovi pacchetti. È per questo che SigmaOS bloccherà effettivamente un aggiornamento di sistema diretto e ti indirizzerà invece a `sigmaos update`. (Se sai davvero quello che stai facendo, la protezione ti indicherà come aggirarla per una singola operazione.)

### Ripristino in caso di aggiornamenti problematici

Se dopo un aggiornamento dovessi mai avere un problema, puoi ripristinare il sistema allo snapshot creato prima dell'aggiornamento. Basta riavviare e selezionare nel menu di avvio lo snapshot precedente all'inizio dell'aggiornamento.

![bootloader](../images/bootloader.webp)

Se in qualche modo i tuoi file di configurazione sono stati danneggiati, puoi anche eseguire una reinstallazione di SigmaOS utilizzando `sigmaos reinstall` nel terminale. Questo reinstallerà tutti i pacchetti predefiniti di SigmaOS, ti riporterà su stable (edge su Apple Silicon), effettuerà il downgrade di eventuali pacchetti troppo recenti e reimposterà tutti i file di configurazione. Tieni presente che, così facendo, tutte le modifiche apportate alla configurazione utente rispetto ai valori predefiniti di SigmaOS verranno sovrascritte!
