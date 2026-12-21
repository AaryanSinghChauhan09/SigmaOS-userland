# Cập nhật

SigmaOS và các gói của bạn được cập nhật qua _Cập nhật > SigmaOS_ trong menu SigmaOS (`Super + Space`).

SigmaOS tự thân được cài đặt dưới dạng các gói pacman thông thường từ [Kho gói SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-pkgs), vì vậy một lần cập nhật sẽ cài đặt [bản phát hành SigmaOS mới nhất](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases), chạy mọi quá trình di chuyển đang chờ để đồng bộ hệ thống của bạn với bản mới nhất, và cập nhật tất cả các gói hệ thống từ [SigmaOS Arch Mirror](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) và [AUR](https://aur.mirror.sigmaos.org/) (nếu bạn đã cài bất kỳ gói AUR nào).

Khi có bản phát hành mới, một biểu tượng mũi tên vòng tròn sẽ xuất hiện ở phía bên phải đồng hồ của bạn. Nhấp vào đó và quá trình cập nhật sẽ bắt đầu.

![update-available](../images/update-available.webp)

### Bốn kênh

SigmaOS được cập nhật theo bốn kênh: stable, RC, edge và dev. Các bản cài đặt mới bắt đầu trên kênh stable, kênh này theo dõi [các bản phát hành chính thức](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases/), cũng như [SigmaOS Arch mirror ổn định](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) chạy chậm hơn bản mới nhất một tháng, để chúng tôi có thể phát hiện bất kỳ sự không tương thích mới nào đòi hỏi thay đổi cấu hình trước khi chúng gây ra sự cố cho mọi người.

Nhưng nếu bạn muốn giúp phát hiện những vấn đề tiềm ẩn đó, bạn có thể chạy trên kênh edge. Điều đó sẽ giữ cho các gói SigmaOS của bạn luôn theo dõi các bản dựng phát triển mới nhất, và cho phép bạn cập nhật lên các gói Arch mới nhất ngay khi chúng có sẵn. Bạn chỉ nên làm điều này nếu bạn đã có kinh nghiệm với Linux và biết cách khôi phục một hệ thống gặp sự cố.

Trước bất kỳ bản phát hành chính mới nào, chúng tôi sẽ thực hiện khâu kiểm tra cuối cùng bằng kênh RC. Nếu bạn quan tâm đến việc giúp hoàn thiện ở giai đoạn cuối, hãy ghé qua #sigmaos-release-candidates trên Discord.

Cuối cùng, có kênh dev, kênh này liên kết SigmaOS trực tiếp tới một bản checkout git của mã nguồn trong `~/sigmaos`, kết hợp với các gói edge. Bạn chỉ nên dùng kênh này nếu bạn là người dùng Linux có kinh nghiệm, đang làm việc trực tiếp trên SigmaOS và sẵn sàng chấp nhận hỏng hóc.

Bạn có thể chuyển đổi giữa các kênh bằng _Cập nhật > Kênh_ từ menu SigmaOS (hoặc `sigmaos channel set <stable|rc|edge|dev>` trong terminal, với `sigmaos channel current` để xem bạn đang ở đâu).

### Chuyển đổi kernel

SigmaOS khởi động bằng kernel `linux-sigmaos` của riêng nó, nhưng bạn có thể giữ các kernel khác được cài đặt bên cạnh nó, như kernel `linux` gốc của Arch hoặc một bản dựng thử nghiệm mà bạn đang kiểm tra. Khi có nhiều hơn một kernel, _Cập nhật > Kernel_ trong menu SigmaOS sẽ liệt kê chúng với một dấu kiểm bên cạnh kernel khởi động theo mặc định. Chọn một kernel khác, nhập mật khẩu của bạn một lần, và nó sẽ khởi động sau lần khởi động lại tiếp theo. Các kernel còn lại vẫn nằm trong menu khởi động, vì vậy bạn vẫn có thể tự tay chọn một kernel nếu kernel mặc định mới gây ra sự cố cho bạn. Trong terminal, đó là `sigmaos kernel` để xem kernel mặc định hiện tại, `sigmaos kernel list` để xem những gì đã được cài đặt, và `sigmaos kernel set <kernel>` để chuyển đổi.

### Cập nhật firmware

Các gói của bạn không phải là thứ duy nhất trở nên lỗi thời. Nhiều laptop và thiết bị ngoại vi cung cấp firmware BIOS, SSD và dock thông qua Linux Vendor Firmware Service, và _Cập nhật > Firmware_ trong menu SigmaOS sẽ tải về và cài đặt bất cứ thứ gì phần cứng của bạn đang chờ. Nó sẽ cài đặt `fwupd` trong lần đầu tiên bạn chạy nó. Rất nhiều firmware chỉ có thể được ghi trong lúc khởi động lại, vì vậy đừng ngạc nhiên khi bạn được yêu cầu khởi động lại.

Khi bạn cần thay đổi một cài đặt trong chính BIOS, hãy giữ `Alt` trong menu hệ thống (`Super + Escape`) và _Khởi động lại_ sẽ biến thành _Khởi động lại vào BIOS_, mục này sẽ khởi động lại thẳng vào phần thiết lập firmware mà không cần phải canh đúng phím khi khởi động. Từ terminal, đó là `sigmaos system firmware`.

### Cảnh báo về việc cập nhật trực tiếp bằng pacman/yay

Nếu bạn đã quen với Arch, bạn có thể bị cám dỗ chỉ tự mình chạy `pacman -Syu` hoặc `yay -Syu`, nhưng nếu làm vậy, bạn sẽ bỏ lỡ snapshot, các quá trình di chuyển và các bản cập nhật cấu hình mà SigmaOS chạy cùng với các gói mới. Đó là lý do SigmaOS thực sự sẽ chặn một lần nâng cấp hệ thống trực tiếp và thay vào đó hướng bạn tới `sigmaos update`. (Nếu bạn thực sự biết mình đang làm gì, cơ chế bảo vệ này sẽ cho bạn biết cách bỏ qua nó cho một giao dịch duy nhất.)

### Khôi phục sau một bản cập nhật lỗi

Nếu bạn từng gặp sự cố sau khi thực hiện một bản cập nhật, bạn có thể khôi phục hệ thống của mình về snapshot được chụp trước khi cập nhật. Chỉ cần khởi động lại và chọn snapshot trong menu tải khởi động từ trước khi bạn bắt đầu cập nhật.

![bootloader](../images/bootloader.webp)

Nếu bằng cách nào đó các tệp cấu hình của bạn đã bị hỏng, bạn cũng có thể thực hiện cài đặt lại SigmaOS bằng `sigmaos reinstall` trong terminal. Thao tác này sẽ cài đặt lại tất cả các gói SigmaOS mặc định, đưa bạn về stable (edge trên Apple Silicon) và hạ cấp bất kỳ gói nào quá mới, đồng thời đặt lại tất cả các tệp cấu hình. Lưu ý rằng làm như vậy sẽ ghi đè lên tất cả các thay đổi cấu hình người dùng của bạn đối với các mặc định của SigmaOS!
