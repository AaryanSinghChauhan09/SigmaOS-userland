# Güncellemeler

SigmaOS ve paketleriniz, SigmaOS menüsündeki (`Super + Space`) _Update > SigmaOS_ üzerinden güncel tutulur.

SigmaOS'nin kendisi, [SigmaOS Paket Deposu](https://github.com/AaryanSinghChauhan09/SigmaOS-pkgs) üzerinden normal pacman paketleri olarak kurulur; bu yüzden bir güncelleme [en son SigmaOS sürümünü](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases) kurar, sisteminizi en son sürümle senkronize etmek için bekleyen tüm geçişleri çalıştırır ve [SigmaOS Arch Yansısı](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) ile [AUR](https://aur.mirror.sigmaos.org/) üzerinden tüm sistem paketlerini günceller (herhangi bir AUR paketi kurduysanız).

Yeni sürümler çıktığında, saatinizin sağında bir dairesel ok simgesi belirecektir. Ona tıklayın, güncelleme süreci başlayacaktır.

![update-available](../images/update-available.webp)

### Dört kanal

SigmaOS dört kanal üzerinden güncellenir: stable, RC, edge ve dev. Yeni kurulumlar, [resmi sürümleri](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases/) takip eden stable kanalıyla başlar; ayrıca en son sürümün bir ay gerisinden gelen [stable SigmaOS Arch yansısını](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) kullanır, böylece yapılandırma değişiklikleri gerektiren yeni uyumsuzlukları, insanlara sorun çıkarmadan önce yakalayabiliriz.

Ama bu olası sorunları tespit etmeye yardımcı olmak isterseniz, edge kanalında çalışabilirsiniz. Bu, SigmaOS paketlerinizin en son geliştirme derlemelerini takip etmesini sağlar ve en son Arch paketlerine çıkar çıkmaz güncellemenize olanak tanır. Bunu yalnızca Linux konusunda deneyimliyseniz ve sorun yaşayan bir sistemi nasıl kurtaracağınızı biliyorsanız yapmalısınız.

Her yeni büyük sürümden önce, RC kanalını kullanarak son doğrulamayı yapacağız. Son rötuşlara yardımcı olmakla ilgileniyorsanız, Discord'daki #sigmaos-release-candidates kanalına takılmaya gelin.

Son olarak, SigmaOS'yi edge paketleriyle birlikte `~/sigmaos` içindeki kaynak kodun bir git kopyasına doğrudan bağlayan dev kanalı var. Bu kanalı yalnızca deneyimli bir Linux kullanıcısıysanız, doğrudan SigmaOS üzerinde çalışıyorsanız ve bozulmalara katlanmaya razıysanız kullanmalısınız.

Kanallar arasında SigmaOS menüsünden _Update > Channel_ kullanarak (veya terminalde `sigmaos channel set <stable|rc|edge|dev>`, nerede olduğunuzu görmek için de `sigmaos channel current`) geçiş yapabilirsiniz.

### Çekirdek değiştirme

SigmaOS kendi `linux-sigmaos` çekirdeğiyle önyüklenir, ancak stok Arch `linux` çekirdeği veya test ettiğiniz deneysel bir derleme gibi başkalarını da yanına kurulu tutabilirsiniz. Birden fazla olduğunda, SigmaOS menüsündeki _Update > Kernel_, varsayılan olarak önyüklenenin yanında bir onay işaretiyle bunları listeler. Başka birini seçin, parolanızı bir kez girin, bir sonraki yeniden başlatmadan sonra onunla önyüklenecektir. Diğer çekirdekler önyükleme menüsünde kalır, bu yüzden yeni varsayılan size sorun çıkarırsa yine de elle birini seçebilirsiniz. Terminalde, mevcut varsayılanı görmek için `sigmaos kernel`, neyin kurulu olduğunu görmek için `sigmaos kernel list` ve geçiş yapmak için `sigmaos kernel set <kernel>` kullanılır.

### Firmware güncellemeleri

Eskiyen tek şey paketleriniz değildir. Birçok dizüstü bilgisayar ve çevre birimi, BIOS, SSD ve dock firmware'ini Linux Vendor Firmware Service üzerinden sunar ve SigmaOS menüsündeki _Update > Firmware_, donanımınız için bekleyen ne varsa getirip kuracaktır. İlk çalıştırdığınızda `fwupd` kurar. Pek çok firmware yalnızca yeniden başlatma sırasında yazılabilir, bu yüzden sizden yeniden başlatma istenirse şaşırmayın.

BIOS'un kendisinde bir ayarı değiştirmeniz gerektiğinde, sistem menüsünde (`Super + Escape`) `Alt` tuşunu basılı tutun; _Reboot_, _Reboot to BIOS_ hâline dönüşür ve önyükleme sırasında doğru tuşu yakalamak zorunda kalmadan doğrudan firmware kurulumuna yeniden başlatır. Terminalden ise `sigmaos system firmware` komutunu kullanın.

### Doğrudan pacman/yay güncellemeleri hakkında uyarı

Arch'e zaten aşinaysanız, kendiniz `pacman -Syu` veya `yay -Syu` çalıştırmak cazip gelebilir, ancak bunu yaparsanız SigmaOS'nin yeni paketlerle birlikte çalıştırdığı anlık görüntüyü, geçişleri ve yapılandırma güncellemelerini kaçırırsınız. İşte bu yüzden SigmaOS, doğrudan bir sistem yükseltmesini aslında durduracak ve sizi bunun yerine `sigmaos update` komutuna yönlendirecektir. (Gerçekten ne yaptığınızı biliyorsanız, koruma size bunu tek bir işlem için nasıl aşacağınızı söyleyecektir.)

### Kötü güncellemeleri geri alma

Bir güncelleme yaptıktan sonra hiç sorun yaşarsanız, sisteminizi güncellemeden önce alınan anlık görüntüye geri alabilirsiniz. Tek yapmanız gereken yeniden başlatmak ve önyükleme menüsünde güncellemeyi başlatmadan önceye ait anlık görüntüyü seçmektir.

![bootloader](../images/bootloader.webp)

Yapılandırma dosyalarınız bir şekilde bozulduysa, terminalde `sigmaos reinstall` kullanarak bir SigmaOS yeniden kurulumu da gerçekleştirebilirsiniz. Bu, tüm varsayılan SigmaOS paketlerini yeniden kuracak, sizi stable kanalına alacak (Apple Silicon'da edge) ve çok yeni olan tüm paketleri eski sürüme düşürecek ve tüm yapılandırma dosyalarını sıfırlayacaktır. Bunu yapmanın, SigmaOS varsayılanlarında yaptığınız tüm kullanıcı yapılandırma değişikliklerinin üzerine yazacağını unutmayın!
