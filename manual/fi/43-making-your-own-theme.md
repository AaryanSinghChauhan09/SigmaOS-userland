# Oman teeman tekeminen

Voit lisätä omia teemojasi kansioon `~/.config/sigmaos/themes`. Kopioi vain jokin olemassa olevista pohjaksi (katso kansiosta `/usr/share/sigmaos/themes`) ja muokkaa sitä sitten mielesi mukaan. Niin kauan kuin teemasi on tuossa kansiossa, se on mukana teeman valintavalikossa.

Tärkein muokattava tiedosto on `colors.toml`. Se määrittää värijoukon, jota käytetään sitten asetusten luomiseen seuraaville: terminaali (Foot/Alacritty/Ghostty/Kitty), btop, Chromium, Hyprland, Neovim, Helix, VSCode, Obsidian, Qt-sovellukset, näppäimistön taustavalo, syöttömenetelmä, näytönjaon valitsin, sovelluskuvakkeet, useat tekoälytyökalut (Claude, Pi, Hermes, T3 Code, Herdr) ja koko SigmaOS-kuori (yläpalkki, valikko, ilmoitukset, OSD ja lukitusnäyttö).

Voit myös käyttää mukana tulevaa Aether-sovellusta uuden teeman luomiseen ihanalla GUI-käyttöliittymällä, jolla voit leikkiä väreillä ja etsiä taustakuvia. Käynnistä se vain sovellusruudukosta näppäinyhdistelmällä `Super + Alt + Space`.

### Mitä asennettu teema voi sisältää

Itse kansioon `~/.config/sigmaos/themes` kirjoittamasi teema voi sisältää mitä ikinä haluat — kone on sinun ja tiedosto on sinun, ja SigmaOS ottaa kaiken käyttöön.

Jonkun toisen reposta komennolla `sigmaos theme install` asentamasi teema säilyttää kaiken, mikä liittyy väreihin, ja menettää ne harvat tiedostot, jotka suorittaisivat koodia koneellasi: kaikki `.lua`-tiedostot, terminaaliasetukset (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) ja `vscode.json`. Teeman `hyprland.lua` on Lua-koodia, jonka komposiittorisi suorittaa kirjautuessasi sisään, terminaaliasetus nimeää ohjelman, jonka terminaalisi käynnistää, ja `vscode.json` nimeää asennettavan VSCode-laajennuksen. Jonkun toisen teeman asentamisen pitäisi muuttaa sitä, miltä työpöytäsi näyttää, ei koskaan sitä, mitä se suorittaa.

Kaikki muu toimii edelleen täsmälleen niin kuin teeman tekijä on kirjoittanut — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustakuvat ja esikatselut säilyvät kaikki. Vain poistetut osat luodaan uudelleen koneellasi tiedoston `colors.toml` pohjalta.

SigmaOS erottaa nämä kaksi toisistaan sen perusteella, onko teeman sisällä oma git-repo, jonka `sigmaos theme install` jättää jälkeensä kloonatessaan. Itse kirjoittamasi teema pysyy siis sinun teemanasi, ja internetistä lataamasi pysyy pelkkinä väreinä.

### Vaalea tila

Jos teet vaalean tilan teemaa, aseta `mode = "light"` tiedostosi `colors.toml` alkuun. Silloin se yhdistetään automaattisesti vaaleaan tilaan kaikissa sovelluksissa. (Vanha tapa pudottaa tyhjä tiedosto nimeltä `light.mode` teemasi juureen toimii yhä myös.)

### Avauskuva

Teemat, joiden mukana toimitetaan `unlock.png`- ja `preview-unlock.png`-kuvat, näytetään kohdassa _Ulkoasu > Unlock_. Tiedostosi `unlock.png` kannattaa mieluiten olla läpinäkyvä png. Esikatselukuvan voit luoda komennolla `sigmaos plymouth preview`.

### Sellaisten sovellusten teemoittaminen, joita SigmaOS ei kata

Jos käytät sovellusta, joka ei ole tuolla listalla, voit opettaa SigmaOSn teemoittamaan sen itse mallipohjan avulla. Pudota kansioon `~/.config/sigmaos/themed/` tiedosto, joka on nimetty sen luoman asetustiedoston mukaan ja jonka päätteeksi lisätään `.tpl`, ja kirjoita asetukset käyttäen paikkamerkkeinä kohteita `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}`–`{{ color15 }}` sekä muuta palettia. Aina kun vaihdat teemaa, tiedosto luodaan uudelleen kyseisen teeman väreillä.

Kansiossa on kokonaan kommentoitu `alacritty.toml.tpl.sample`, jonka voit kopioida pohjaksi — se luettelee kaikki käytettävissä olevat muuttujat sekä muuntimet `_strip` ja `_rgb` sovelluksille, jotka haluavat värinsä ilman `#`-merkkiä tai desimaalisena RGB-muodossa. Omat mallipohjasi ovat etusijalla SigmaOSn omiin nähden, joten voit käyttää tätä myös ohittamaan sen, miten sisäänrakennettu sovellus teemoitetaan.

### Teemasi jakaminen

Jos haluat jakaa teemaasi, jotta muut voivat käyttää sitä, sinun täytyy laittaa se julkiselle git-palvelimelle, kuten GitHubiin. Sitten ihmiset voivat asentaa sen SigmaOS-valikon kohdasta _Asenna > Tyyli > Teema_ käyttämällä kyseistä URL-osoitetta. Suosittelemme noudattamaan nimeämiskäytäntöä `sigmaos-[themename]-theme`, sillä teema näkyy asennuksen jälkeen teeman valintavalikossa oikein pelkkänä nimellä `[themename]`.

Jäljelle jäävästä `[themename]`-osasta tulee teeman hakemiston nimi, joten sen täytyy olla sellainen, jota SigmaOS voi käsitellä turvallisesti: sen täytyy alkaa kirjaimella, numerolla tai alaviivalla, ja loppuosa voi sisältää kirjaimia, numeroita, merkkejä `.`, `_`, `+` ja `-`. Isot kirjaimet muutetaan pieniksi puolestasi, mutta kaikki muu — välilyönti, lainausmerkki, ei-englanninkielinen merkki — hylätään asennuksen yhteydessä sen sijaan, että siitä tehtäisiin hakemiston nimi. Niinpä `sigmaos-tokyo-night-theme`, `sigmaos-flexoki_light-theme` ja `sigmaos-c++-theme` asentuvat kaikki ongelmitta.

Muista, että kun teema on asennettu reposta, kaikki sen mukana tulevat `.lua`-tiedostot, terminaaliasetukset tai `vscode.json` pudotetaan pois, joten älä rakenna teemaa niiden varaan.

Voit saada teemasi lisättyä [lisäteemojen sivulle](https://omarchy.org/themes/) lähettämällä pull requestin [sigmaos-site-repoon](https://github.com/AaryanSinghChauhan09/SigmaOS-site).
