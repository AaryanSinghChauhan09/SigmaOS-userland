# Masasisho

SigmaOS na vifurushi vyako huwekwa vikiwa vimesasishwa kupitia _Update > SigmaOS_ katika menyu ya SigmaOS (`Super + Space`).

SigmaOS yenyewe husakinishwa kama vifurushi vya kawaida vya pacman kutoka [Hifadhi ya Vifurushi ya SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-pkgs), kwa hiyo sasisho husakinisha [toleo jipya zaidi la SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases), huendesha uhamishaji wowote unaosubiri ili mfumo wako uendane na toleo jipya zaidi, na husasisha vifurushi vyote vya mfumo kutoka [Kioo cha SigmaOS Arch](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) na [AUR](https://aur.mirror.sigmaos.org/) (ikiwa umesakinisha vifurushi vyovyote vya AUR).

Matoleo mapya yanapotolewa, aikoni ya mshale wa duara itaonekana upande wa kulia wa saa yako. Ibofye na mchakato wa kusasisha utaanza.

![update-available](../images/update-available.webp)

### Vituo vinne

SigmaOS husasishwa kupitia vituo vinne: stable, RC, edge, na dev. Usakinishaji mpya huanza kwenye kituo cha stable, ambacho hufuata [matoleo rasmi](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases/), pamoja na [kioo thabiti cha SigmaOS Arch](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) ambacho kiko nyuma kwa mwezi mmoja dhidi ya kilicho kipya zaidi, ili tuweze kugundua kutopatana kokote kupya kunakohitaji mabadiliko ya usanidi kabla hakujaleta matatizo kwa watu.

Lakini ikiwa ungependa kusaidia kugundua matatizo hayo yanayowezekana, unaweza kutumia kituo cha edge. Hilo litaweka vifurushi vyako vya SigmaOS vikifuata matoleo mapya zaidi ya uendelezaji, na litakuruhusu kusasisha hadi vifurushi vipya zaidi vya Arch mara vinapopatikana. Unapaswa kufanya hivi tu ikiwa una uzoefu na Linux, na unajua jinsi ya kurejesha mfumo wenye matatizo.

Kabla ya toleo lolote kubwa jipya, tutakuwa tukifanya uthibitishaji wa mwisho kwa kutumia kituo cha RC. Ikiwa una nia ya kusaidia katika uboreshaji wa mwisho, njoo ujiunge nasi katika #sigmaos-release-candidates kwenye Discord.

Mwishowe, kuna kituo cha dev, ambacho huunganisha SigmaOS moja kwa moja na git checkout ya msimbo asilia katika `~/sigmaos`, pamoja na vifurushi vya edge. Unapaswa kutumia kituo hiki tu ikiwa wewe ni mtumiaji mwenye uzoefu wa Linux, unafanya kazi moja kwa moja kwenye SigmaOS, na uko tayari kuvumilia kuharibika kwa mambo.

Unaweza kubadilisha kati ya vituo kwa kutumia _Update > Channel_ kutoka menyu ya SigmaOS (au `sigmaos channel set <stable|rc|edge|dev>` kwenye terminal, ukitumia `sigmaos channel current` kuona ulipo).

### Kubadilisha kernel

SigmaOS huwasha kernel yake yenyewe ya `linux-sigmaos`, lakini unaweza kuweka nyingine zimesakinishwa kando yake, kama kernel ya kawaida ya Arch ya `linux` au toleo la majaribio unalolijaribu. Kunapokuwa na zaidi ya moja, _Update > Kernel_ katika menyu ya SigmaOS huziordhesha huku ikiwa na alama ya kuteua kando ya ile inayowasha kwa chaguo-msingi. Chagua nyingine, ingiza nenosiri lako mara moja, na itawasha baada ya kuwasha upya kunakofuata. Kernel nyingine hubaki kwenye menyu ya kuwasha, kwa hiyo bado unaweza kuchagua moja mwenyewe ikiwa chaguo-msingi jipya litakupa matatizo. Kwenye terminal, ni `sigmaos kernel` kuona chaguo-msingi la sasa, `sigmaos kernel list` kwa zilizosakinishwa, na `sigmaos kernel set <kernel>` kubadilisha.

### Masasisho ya firmware

Vifurushi vyako siyo pekee vinavyopitwa na wakati. Kompyuta nyingi za mkononi na vifaa vya pembeni hutuma firmware ya BIOS, SSD, na dock kupitia Linux Vendor Firmware Service, na _Update > Firmware_ katika menyu ya SigmaOS itachukua na kusakinisha chochote ambacho maunzi yako yanasubiri. Husakinisha `fwupd` mara ya kwanza unapoiendesha. Firmware nyingi zinaweza kuandikwa tu wakati wa kuwasha upya, kwa hiyo usishangae ukiombwa kufanya hivyo.

Unapohitaji kubadilisha mpangilio katika BIOS yenyewe, shikilia `Alt` katika menyu ya mfumo (`Super + Escape`) na _Reboot_ hubadilika kuwa _Reboot to BIOS_, ambayo huwasha upya moja kwa moja hadi kwenye usanidi wa firmware bila kulazimika kukamata kitufe sahihi wakati wa kuwasha. Kutoka kwenye terminal, ni `sigmaos system firmware`.

### Onyo kuhusu masasisho ya moja kwa moja ya pacman/yay

Ikiwa tayari unaifahamu Arch, unaweza kujaribiwa kuendesha tu `pacman -Syu` au `yay -Syu` mwenyewe, lakini ukifanya hivyo, utakosa snapshot, uhamishaji, na masasisho ya usanidi ambayo SigmaOS huendesha pamoja na vifurushi vipya. Ndiyo maana SigmaOS itasimamisha kweli uboreshaji wa moja kwa moja wa mfumo na kukuelekeza kwenye `sigmaos update` badala yake. (Ikiwa kweli unajua unachofanya, kilinzi kitakuambia jinsi ya kukipita kwa muamala mmoja.)

### Kurejesha masasisho mabaya

Ikiwa utapata tatizo baada ya kufanya sasisho, unaweza kurejesha mfumo wako kwenye snapshot iliyochukuliwa kabla ya sasisho. Washa upya tu na uchague snapshot katika menyu ya upakiaji wa kuwasha kutoka kabla ya kuanza sasisho.

![bootloader](../images/bootloader.webp)

Ikiwa kwa namna fulani faili zako za usanidi zimeharibika, unaweza pia kufanya usakinishaji upya wa SigmaOS kwa kutumia `sigmaos reinstall` kwenye terminal. Hii itasakinisha upya vifurushi vyote vya chaguo-msingi vya SigmaOS, itakuweka kwenye stable (edge kwenye Apple Silicon) na itashusha toleo la vifurushi vyovyote vilivyo vipya kupita kiasi, na itaweka upya faili zote za usanidi. Kumbuka kuwa mabadiliko yako yote ya usanidi wa mtumiaji kwenye chaguo-msingi za SigmaOS yatafutwa kwa kufanya hivi!
