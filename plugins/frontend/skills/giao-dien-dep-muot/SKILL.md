---
name: "giao-dien-dep-muot"
description: "Quy tắc làm giao diện đẹp và mượt cho mọi loại màn hình (app làm việc, shop dạng lưới, Kanban, dashboard, landing, form, mobile), trọng tâm là chuyển động: có nên animate không, thời lượng và đường cong, mức chuyển cảnh, mẫu chuyển màn hình, xuất hiện lần đầu theo từng thành phần, chọn header theo loại trang (bộ header ưu tiên 1, 3, 4, 5), co giãn từng thành phần theo màn hình, biên đạo, ngắt giữa chừng, FLIP, ô chọn trượt, cử chỉ, lò xo, hiệu năng, giảm chuyển động. Giữ design system có sẵn. Dùng khi viết hoặc review code giao diện."
---

# Giao diện đẹp và mượt

Dùng skill này mỗi khi viết, sửa hoặc review code giao diện, cho **mọi loại màn hình**: app làm việc nhiều dữ liệu, shop dạng lưới, Kanban, dashboard, landing page, form nhiều bước, app mobile. **Trọng tâm của skill là chuyển động** (Mục 4). Phần nào chỉ dành cho một loại màn hình thì có ghi rõ.

Nếu có skill `ux-nen-tang` thì dùng kèm: tooltip, bàn phím, lớp z, responsive theo `ux-nen-tang`.

Ví dụ trong skill chỉ để minh họa. **Không** bê bố cục, tên trường hay dữ liệu của ví dụ sang dự án khác.

---

## 0. Trước khi viết: trả lời 3 câu

Ghi 3 câu trả lời này vào đầu báo cáo.

**Câu 1. Dự án đã có design system chưa?** (brand guide, theme Tailwind, thư viện component, file tokens, Figma)
- **Có rồi:** giữ nguyên màu, font, bo góc, bóng, mật độ. **Không** áp Mục 2. Chỉ áp phần chuyển động, hiệu năng, accessibility. Thiếu tokens chuyển động thì thêm vào đúng chỗ dự án khai báo tokens, theo cách đặt tên của dự án.
- **Chưa có, chủ dự án không chỉ định:** dùng Mục 2 làm mặc định.
- **Chủ dự án chỉ định phong cách khác:** làm theo chủ dự án, bỏ Mục 2.

**Câu 2. Loại màn hình nào?** Tra bảng Mục 3. Một màn hình có thể pha hai loại. **Không** ép về bố cục 3 cột kiểu Outlook, bento hay bảng nếu loại màn hình không cần.

**Câu 3. Màn hình thật sự có tính năng nào?** (chọn mục, danh sách thêm/xóa, kéo thả, tải dữ liệu, tìm kiếm, cuộn dài, chuyển màn hình...) Chỉ áp các mục tương ứng. **Không** thêm tính năng (kéo thả, skeleton giả, nút tải lại, bento) chỉ để đủ checklist.

---

## Ba nguyên tắc gốc

1. **Chuyển động phải có mục đích.** Mục đích hợp lệ: cho biết cái gì đi đâu (định hướng), cho biết trạng thái đổi, phản hồi thao tác, giải thích cách hoạt động, tránh thay đổi đột ngột. "Trông đẹp" không phải mục đích.
2. **Không có gì hiện ra, biến mất, đổi chỗ hay đổi số "cái bụp".** Thay đổi mà người dùng cần theo dõi thì phải có chuyển tiếp ngắn để mắt theo kịp.
3. **Chỉ cái đổi mới được nhúc nhích.** Cái giống nhau trước và sau (khung, nhãn, viền ô nhập, nút, đầu bảng, thanh điều hướng) đứng yên tuyệt đối. Giống bảng tỉ số ở sân bóng: bảng đứng yên, chỉ con số lật.

**Khi các luật vênh nhau**, ưu tiên từ trên xuống:
1. An toàn và accessibility (giảm chuyển động, nhấp nháy).
2. Tần suất (Mục 4.1): thao tác dùng hàng trăm lần mỗi ngày hoặc bằng phím tắt thì đổi ngay, thắng nguyên tắc 2.
3. Nguyên tắc 3 và luật neo cố định, thắng mọi luật "thêm hiệu ứng". Ví dụ sai: đổi bản ghi mà cho cả khung mờ đi rồi hiện lại, trông như tải lại trang.
4. Design system của dự án, thắng phong cách mặc định ở Mục 2.

---

## 1. Design tokens (mọi giao diện)

Khai báo ở **một chỗ duy nhất** (CSS variables hoặc Tailwind theme). Không viết mã màu, thời lượng, đường cong cứng rải rác.

- **Màu:** nền, bề mặt, viền, chữ, chữ phụ, màu chính và các mức của nó. Màu trạng thái (tốt, cảnh báo, lỗi) tách riêng. Cần dark mode thì khai báo cả hai bộ ngay từ đầu.
- **Bo góc lồng nhau:** khung ngoài lớn hơn khối bên trong. App làm việc bo vừa (nút 8–10px, thẻ 12–16px). Landing, trang trưng bày bo lớn hơn được (24–32px).
- **Bóng:** mềm, nhiều lớp, ám màu nền, không dùng đen tuyền.
- **Chuyển động:** thời lượng và đường cong theo Mục 4.2. Chuỗi lò xo có sẵn ở Phụ lục A.
- **Chữ:** font hỗ trợ tiếng Việt nếu giao diện có tiếng Việt. **Mọi con số** dùng `font-variant-numeric: tabular-nums` để cột thẳng hàng và số đang chạy không rung.

---

## 2. Phong cách mặc định khi chưa có design system: ấm mềm

**Chỉ dùng khi Câu 1 ở Mục 0 là "chưa có".**

- Nền be hoặc kem (ví dụ `#F3EDE4`). Thẻ trắng ngà nổi lên bằng bóng mềm thay cho viền đậm, ví dụ `0 1px 2px rgba(60,45,30,.06), 0 8px 24px rgba(60,45,30,.07)`.
- Một màu chính (ví dụ sage `#2F6F5E`) và một màu phụ (ví dụ peach). Màu phụ phải **có nghĩa** và dùng thống nhất ở nhãn, chấm màu, biểu đồ. Ví dụ: dashboard tài chính thì peach là chi, sage là thu; shop thì peach là đang giảm giá; app báo giá thì peach là vật tư, sage là nhân công.
- **Clay nhẹ:** `inset 0 1px 0 rgba(255,255,255,.45), inset 0 -2px 0 rgba(30,20,10,.14)`. Chỉ cho vài điểm nhấn: nút chính, viên thuốc đang chọn, ô số quan trọng nhất, huy hiệu.
- Font tiêu đề tròn và ấm, font nội dung dễ đọc (ví dụ Nunito và Be Vietnam Pro).
- **Hạt giấy (grain):** ảnh noise khoảng 140px, dưới 20KB, lặp lại làm nền. Chưa có file thì sinh **một lần** bằng `<canvas>` (Phụ lục B). **Không** dùng `feTurbulence`, blur hay `backdrop-filter` để tạo hạt.
- Chữ đạt tương phản 4.5:1, kể cả chữ xám nhỏ. Chữ trên nền pastel dùng màu đậm cùng tông (ví dụ nâu `#8A3B12` trên peach nhạt).
- Dark mode: không đảo ngược pastel. Dùng nền nâu than ấm (ví dụ `#1F1B17`), giảm độ bão hòa màu phụ, bóng thay bằng viền sáng mờ.

---

## 3. Bố cục theo loại màn hình

| Loại màn hình | Bố cục hợp | Chế độ chuyển động (4.2) | Chuyển động chính | Tránh |
|---|---|---|---|---|
| App làm việc nhiều dữ liệu (email, báo giá, CRM, đơn hàng) | App shell + master–detail, bảng | Gọn | Ô chọn trượt, FLIP, đổi giá trị mức 1 | Trang trí, nảy mạnh, bo góc quá to |
| Shop, thư viện ảnh dạng lưới | Lưới thẻ, bộ lọc | Gọn, biểu cảm ở thẻ → chi tiết | FLIP lưới khi lọc, container transform thẻ → trang chi tiết, ảnh mờ vào | Lưới đổi "cái bụp", ảnh làm nhảy bố cục |
| Kanban | Các cột cố định, thẻ | Gọn, lò xo ở kéo thả | Kéo thả giữa cột, FLIP | Kéo thả không có cách bằng bàn phím |
| Dashboard | Bento: ô số lớn, biểu đồ | Gọn | Xuất hiện lần đầu theo từng thành phần (4.18), số chạy, biểu đồ chuyển dữ liệu, mức 1 khi đổi kỳ | Hiện lần lượt cả trang khi chỉ đổi tháng |
| Landing, trang giới thiệu | Section dọc, hero | Biểu cảm | Hiện khi cuộn (một lần), minh họa động giải thích sản phẩm | Chiếm thanh cuộn, parallax nặng, chữ chỉ hiện khi có JS |
| Form, wizard | Một cột, thanh bước | Gọn | Shared axis X theo hướng tiến/lùi, lỗi hiện tại chỗ | Rung lắc mạnh khi lỗi |
| App mobile | Tab bar dưới, bottom sheet | Biểu cảm vừa, cử chỉ là chính | Fade through giữa tab, sheet kéo được, vuốt có quán tính | Dựa vào hover, vùng chạm nhỏ |

Các mẫu bố cục (chỉ dùng khi loại màn hình cần):

- **App shell + neo cố định:** thanh trên, thanh lệnh, tab bar đứng yên, chỉ nội dung chuyển động. Nút ẩn/hiện sidebar ghim một chỗ. Sidebar thu lại thì nội dung bên trong mờ và trượt ra trước, khung co lại sau. Luật neo áp dụng **cả khi đổi nội dung** (nguyên tắc 3).
- **Master–detail:** nhóm, danh sách, khung chi tiết. Hợp với email, báo giá, ticket, CRM. Trên mobile thành hai màn hình nối tiếp (shared axis X hoặc container transform).
- **Lưới thẻ:** ảnh có `aspect-ratio` hoặc `width`/`height` để giữ chỗ. Chỉ cho thẻ nhấc khi rê chuột nếu **cả thẻ** bấm được.
- **Kanban:** cột rộng cố định, cuộn ngang được. Thẻ có id ổn định để FLIP khi chuyển cột.
- **Bento tóm tắt:** ô lớn nhất cho con số quan trọng nhất, ô nhỏ cho số phụ. Ô không bấm được thì **không** nhấc khi rê chuột.
- **Landing:** mỗi section một ý, hero có một lời kêu gọi chính, không ẩn nội dung sau hiệu ứng.
- **Wizard:** thanh bước cho biết đang ở bước mấy, nút Tiếp/Lùi neo cố định.
- **Mobile:** tab bar dưới, bottom sheet thay cho popup giữa màn hình, vùng chạm ít nhất 44×44px, thao tác vuốt luôn có nút thay thế.
- **Tìm kiếm và gợi ý nổi lên trên (popover)**, không chèn vào giữa trang. Popover đóng khi focus rời vùng tìm hoặc bấm Esc. Đặt `onMouseDown={e => e.preventDefault()}` trên popover để bấm nút trong đó không mất focus.

### 3.1 Chọn header theo loại trang

Header không phải lúc nào cũng là "logo bên trái, menu ở giữa, ảnh đại diện bên phải". Chọn kiểu theo **loại trang**, **đối tượng dùng** và **số mục điều hướng**. Trong **cùng một ứng dụng** thì giữ **một** kiểu cho mọi trang, để người dùng chỉ phải học một lần. Khác ứng dụng hoặc khác đối tượng (cán bộ, người dân, khách vãng lai) thì được và nên khác kiểu. Không mặc định dùng lại kiểu header của dự án trước.

| Kiểu header | Hợp với | Ghi chú |
|---|---|---|
| Thanh bên đầy đủ (biểu tượng + chữ) + tiêu đề trang | App làm việc, trang quản trị có từ khoảng 5 mục trở lên | Điều hướng chính nằm ở thanh bên. Tiêu đề trang chứa tên trang và nút thao tác **của trang đó**; không đặt điều hướng chính trong tiêu đề trang |
| Dải bên hẹp (biểu tượng + nhãn nhỏ) | App làm việc ít mục nhưng cần nhiều chỗ ngang (hộp thư nhiều cột) | Huy hiệu đếm trên biểu tượng, tài khoản ở đáy dải |
| Thanh trên có tab | App ít mục (2–5), cấu trúc phẳng | Tab có ô chọn trượt (4.7) |
| Hai tầng (dải nhận diện + điều hướng) | Cổng thông tin, dịch vụ công, trang nhiều mục | Tầng trên nhỏ: tên hệ thống, người đang đăng nhập. Tầng dưới: logo và điều hướng |
| Trong suốt trên ảnh, cuộn thì có nền | Landing, trang công khai có ảnh lớn ở đầu | Có lớp tối mờ ở mép trên ảnh để chữ trắng đủ tương phản. Cuộn qua ảnh thì chuyển nền đặc, chữ tối |
| Viên nổi cách mép | Landing, web cho người dùng phổ thông | Nền đặc, không trong mờ. Cuộn thì bóng đậm hơn |
| Tiêu đề lớn co lại khi cuộn | Màn hình gốc của app điện thoại | Tiêu đề lớn nằm trong vùng cuộn; cuộn qua thì thanh trên hiện tiêu đề nhỏ và có đường viền |
| Ẩn khi cuộn xuống, hiện khi cuộn lên | Trang đọc dài trên điện thoại | Hiện lại sau vài px cuộn lên, trượt 300–400ms |
| Thanh theo ngữ cảnh | Khi đang chọn nhiều mục | Header đổi thành số mục đã chọn và thao tác cho chúng; bỏ chọn thì trở lại như cũ |

Quy tắc chung:
- Header là neo cố định: **không** có hiệu ứng xuất hiện, đứng yên khi đổi nội dung (4.18).
- Header gọn, chỉ chứa thứ người dùng cần thường xuyên. Nền đặc, tương phản rõ với nội dung chạy bên dưới. Không dùng nền trong mờ khi có chữ chạy phía sau.
- Chuyển động của header khi cuộn (đổi nền, co tiêu đề, ẩn rồi hiện) nhanh và êm, không nhảy, không trễ rồi mới trượt vào.
- Header cho biết đang ở ứng dụng nào. Tiêu đề trang cho biết đang ở trang nào và làm được gì ở đó.
- Ghi một dòng vào báo cáo: chọn kiểu header nào, vì sao (loại trang, đối tượng, số mục).

### 3.2 Bộ header ưu tiên của chủ dự án (kiểu 1, 3, 4, 5)

Khi dự án chưa có design system quy định header, ưu tiên 4 kiểu dưới đây. Mỗi kiểu ghi cấu tạo, hành vi trên máy tính, máy tính bảng, điện thoại và chuyển động. Mỗi trang được dùng kiểu khác nhau nếu hợp với trang đó, nhưng các trang của cùng một ứng dụng và cùng một vai trò giữ cùng một kiểu.

**Kiểu 1: Thanh bên + tiêu đề trang** (app làm việc, quản trị)
- Cấu tạo: thanh bên tối bên trái. Đầu thanh là logo và tên hệ thống. Giữa là các mục điều hướng (biểu tượng + chữ, có thể chia nhóm), mục đang chọn có khối nền (4.7), huy hiệu đếm cho việc đang chờ. Đáy thanh là khu tài khoản (ảnh đại diện, tên, vai trò) mở menu "Hồ sơ cá nhân", "Đăng xuất". Vùng nội dung có tiêu đề trang: tên trang, một dòng mô tả, nút thao tác của trang bên phải.
- Màn rộng (từ 1024px): thanh bên đầy đủ khoảng 240–260px, có nút thu gọn thành dải hẹp khoảng 80px (biểu tượng + nhãn nhỏ). Nhớ lựa chọn thu gọn của người dùng.
- Máy tính bảng (760–1023px): tự thành dải hẹp.
- Điện thoại (dưới 760px): bỏ thanh bên. Từ 5 mục trở xuống thì thành thanh tab ở đáy (biểu tượng + nhãn, khối nền trượt, huy hiệu). Nhiều hơn 5 mục thì thành nút menu ở thanh trên, bấm mở ngăn kéo từ trái chứa đúng các mục của thanh bên, chọn mục thì ngăn kéo tự đóng. Chỉ có 1 mục thì chỉ cần thanh trên có tên trang và tài khoản. Tiêu đề trang nhỏ lại, nút thao tác thành nút rộng dưới tiêu đề.
- Chuyển động: thu gọn thì chữ mờ đi trước, khung co lại sau (khoảng 240ms). Mở ra thì khung giãn trước, chữ hiện sau. Ngăn kéo mở 300–340ms với `--ease-drawer`, đóng 200–220ms, nền tối mờ vào cùng lúc. Mở thì đưa focus vào ngăn kéo; Esc hoặc bấm nền tối để đóng.

**Kiểu 3: Trong suốt trên ảnh** (trang công khai, đăng nhập, đăng ký)
- Cấu tạo: ảnh lớn làm nền, lớp tối mờ ở mép trên và phía có chữ. Header không nền: logo, tên hệ thống, một nút phụ (Đăng ký hoặc Đăng nhập).
- Màn rộng: ảnh phủ toàn trang, chữ giới thiệu bên trái, thẻ form trắng bên phải. Trang dài thì cuộn qua ảnh, header chuyển nền trắng, chữ tối.
- Điện thoại: không chia đôi. Ảnh chiếm phần trên (khoảng 40–45% chiều cao). Header trong suốt chỉ còn logo và một nút. Tiêu đề lớn đặt trên ảnh. Form là tấm trắng bo góc trên, nằm sát đáy, đè lên mép dưới ảnh, cao vừa đủ nội dung. Bàn phím mở thì tấm form cuộn được, nút chính không bị che. Bỏ đoạn giới thiệu dài, chỉ giữ tiêu đề.
- Chuyển động khi mở trang: ảnh thu nhẹ từ 1.04–1.06 về 1 (khoảng 1.6s), tiêu đề nổi lên, tấm form trượt lên từ đáy 16–24px.

**Kiểu 4: Viên nổi** (web cho người dùng phổ thông trên máy tính)
- Cấu tạo: thanh dạng viên bo tròn, cách mép trên 12–16px, nền đặc, bóng mềm. Gồm logo + tên, nhóm điều hướng dạng viên có khối nền trượt, ảnh đại diện mở menu tài khoản. Nội dung bên dưới rộng tối đa khoảng 880–960px.
- Cuộn: bóng đậm hơn, viên giữ nguyên.
- Điện thoại: viên trên chỉ còn logo và ảnh đại diện. Điều hướng chuyển xuống viên nổi ở đáy (2–4 mục), trong tầm ngón cái. Cuối trang chừa khoảng trống để viên đáy không che nội dung.

**Kiểu 5: Tiêu đề lớn co lại khi cuộn** (màn hình gốc trên điện thoại)
- Kiểu 5 chỉ là cách hiển thị **tên trang**, không thay cho điều hướng. Màn hình gốc luôn đi kèm thanh tab ở đáy (kiểu 1 hoặc kiểu 4 trên điện thoại). Màn hình con đi kèm nút quay lại.
- Cấu tạo: thanh trên mỏng (khoảng 52px) có nút quay lại hoặc logo, chỗ cho tên nhỏ ở giữa, nút thao tác bên phải. Tên lớn (28–34px, đậm) nằm đầu nội dung, có thể kèm một dòng phụ.
- Hành vi: cuộn qua tên lớn thì tên nhỏ hiện ở thanh trên (mờ vào, trượt lên 4px, khoảng 200ms), thanh có nền và đường kẻ. Cuộn về đầu thì ngược lại. Dùng `IntersectionObserver` theo dõi tên lớn, không gắn sự kiện cuộn vào `window`.
- Màn rộng: thành tiêu đề trang bình thường của kiểu 1 hoặc kiểu 4.

### 3.3 Co giãn từng thành phần theo màn hình

Không chỉ header: mọi thành phần phải dùng tốt ở mọi bề rộng. Kiểm tra ở 360, 390, 768, 1024, 1280, 1440 và 1920px (xem thêm `ux-nen-tang` mục 7).

- Ưu tiên bố cục tự co giãn: flex `wrap` với `flex-basis`, `grid-template-columns: repeat(auto-fit, minmax(…, 1fr))`, `clamp()` cho cỡ chữ lớn. Chỉ dùng điểm gãy khi cấu trúc thay đổi.
- Đổi cấu trúc theo **bề rộng khung chứa** (`container-type: inline-size` + `@container`), không chỉ theo màn hình. Cùng một thành phần đặt trong cột hẹp hay cột rộng đều đúng.

| Thành phần | Màn rộng | Điện thoại |
|---|---|---|
| Danh sách + chi tiết (master–detail) | Hai, ba cột cạnh nhau | Hai màn hình nối tiếp: bấm mục thì mở chi tiết (shared axis X), nút quay lại ở thanh trên |
| Cột phụ (gợi ý, thông tin thêm) | Cột bên phải | Xuống dưới nội dung chính |
| Thao tác của màn chi tiết | Trong cột phụ | Thanh dính ở đáy có nút chính; nút phụ cạnh đó hoặc trong tấm từ đáy |
| Bảng dữ liệu | Bảng có đầu cột | Mỗi dòng thành một thẻ: dòng tiêu đề, các cặp nhãn–giá trị, nút thao tác ở chân thẻ. Không cuộn ngang, trừ bảng so sánh |
| Bộ lọc, tab nhiều mục | Một hàng | Cuộn ngang trong khung, hoặc một nút "Lọc" mở tấm từ đáy |
| Ngăn kéo bên phải | Trượt từ phải, rộng 420–480px | Tấm từ đáy, gần toàn màn hình |
| Hộp thoại xác nhận | Giữa màn hình | Tấm từ đáy |
| Form | 2–3 cột khi nhiều ô | 1 cột, nút chính rộng; form dài thì nút gửi dính đáy |
| Biểu đồ thanh, bảng số | Cạnh nhau | Xếp chồng, nhãn nằm trên thanh thay vì bên trái |
| Bản đồ | Cao 420–480px | Cao khoảng 280–320px, bộ lọc cuộn ngang |
| Ô số tóm tắt | Một hàng | Lưới 2 cột hoặc một câu tóm tắt |

- Vùng chạm ít nhất 44×44px trên cảm ứng. Chữ nội dung từ 15–16px trên điện thoại.
- Thứ dính (thanh trên, thanh đáy, nút gửi) dùng `position: sticky`. Cuối trang chừa khoảng trống bằng chiều cao thanh đáy.
- Chuyển động trên điện thoại: danh sách sang chi tiết dùng shared axis X, tấm từ đáy dùng `--ease-drawer`, vẫn theo 4.1 (thao tác lặp lại nhiều thì nhẹ).

---

## 4. Chuyển động (trọng tâm)

Mỗi chuyển động đi qua 5 câu hỏi, theo thứ tự:
1. Có nên chuyển động không? (4.1)
2. Bao lâu, đường cong nào? (4.2)
3. Mức chuyển cảnh nào, mẫu nào? (4.3, 4.4)
4. Nhiều thứ cùng chuyển động thì xếp thứ tự ra sao? (4.5)
5. Bị ngắt giữa chừng thì sao? (4.6)

### 4.1 Có nên chuyển động không (theo tần suất)

| Tần suất người dùng thấy | Quyết định |
|---|---|
| Hàng trăm lần mỗi ngày (phím tắt, mở/đóng bảng lệnh, di chuyển bằng phím mũi tên) | **Không animate.** Đổi ngay |
| Hàng chục lần (hover, chọn dòng, đổi tab) | Rất nhẹ, rất nhanh, không nảy |
| Thỉnh thoảng (modal, drawer, toast, thêm/xóa, chuyển màn hình) | Chuyển động chuẩn |
| Hiếm hoặc lần đầu (onboarding, hoàn thành việc lớn, landing) | Được biểu cảm, vui |

- **Thao tác bằng bàn phím không animate** (hoặc tối đa khoảng 100ms). Người dùng phím là người dùng nhanh.
- Hệ thống và thư viện component đã có sẵn chuyển động cho phần tử chuẩn. Không chồng thêm hiệu ứng lên trên.

### 4.2 Thời lượng và đường cong

**Hai chế độ** (theo IBM Carbon):
- **Gọn (productive):** cho lúc người dùng đang làm việc. Nhanh, không gây chú ý. Mặc định cho app làm việc.
- **Biểu cảm (expressive):** cho khoảnh khắc quan trọng, hiếm: mở trang mới, bấm nút hành động chính, thông báo hệ thống, landing. Chậm hơn, rõ hơn.

**Thời lượng theo loại:**

| Loại | Thời lượng |
|---|---|
| Phản hồi bấm (lún nút), đổi màu hover | 100–160ms |
| Tooltip, popover nhỏ | 125–200ms |
| Dropdown, menu, select | 150–250ms |
| Chữ đổi giá trị (mức 1) | 200–240ms |
| Thêm/xóa/sắp xếp danh sách (FLIP) | thoát 150–180ms, trượt 300–420ms lò xo |
| Ô chọn trượt | 300–450ms lò xo (cảm nhận khoảng 250ms) |
| Toast | 300–400ms |
| Modal, drawer, bottom sheet | 250–400ms, tối đa 500ms |
| Chuyển màn hình | 300–400ms |
| Số chạy | khoảng 500ms |
| Lóe sáng cập nhật | khoảng 1s (không chặn thao tác) |
| Landing, minh họa giải thích | dài hơn được |

- Quy tắc chung: thao tác thường ngày **dưới 300ms**. Modal, drawer, sheet, toast là ngoại lệ.
- **Thời lượng theo kích thước và quãng đường:** thứ nhỏ, đi gần thì nhanh; thứ to, đi xa thì chậm hơn một chút.
- **Ra nhanh hơn vào** (khoảng 2/3 thời lượng vào). Người dùng đã xong việc với thứ đang đóng.

**Đường cong, chọn theo thứ tự:**
1. Hiện ra hoặc biến mất: **ease-out** (bắt đầu nhanh, cảm giác phản hồi tức thì).
2. Di chuyển hoặc biến hình trên màn hình: **ease-in-out** hoặc lò xo.
3. Hover, đổi màu: **ease**.
4. Chuyển động đều liên tục (thanh tiến độ, chữ chạy): **linear**.
5. Không chắc: ease-out.

- **Không dùng `ease-in` thuần cho giao diện.** Nó bắt đầu chậm, làm trễ đúng lúc người dùng đang nhìn. Ngoại lệ duy nhất: phần tử **rời hẳn màn hình** (sheet trượt xuống đóng) được dùng đường tăng tốc ngắn `--ease-exit`.
- Đường có sẵn của CSS (`ease-out`...) quá yếu. Dùng đường mạnh trong tokens (Phụ lục A): `--ease-out: cubic-bezier(.23,1,.32,1)`, `--ease-in-out: cubic-bezier(.77,0,.175,1)`, `--ease-drawer: cubic-bezier(.32,.72,0,1)`, `--ease-exit: cubic-bezier(.2,0,1,.9)`.
- **Lò xo** cho: di chuyển vị trí (FLIP, ô chọn trượt), kéo thả, cử chỉ, thứ cần ngắt giữa chừng. Độ nảy 0.1–0.3. App làm việc gần như không nảy; nảy rõ chỉ cho kéo để đóng, segmented control, khoảnh khắc vui.

### 4.3 Chọn mức chuyển cảnh (làm trước mọi hiệu ứng đổi nội dung)

Hỏi: giữa trước và sau, **cấu trúc** có đổi không? Chọn mức **thấp nhất** đủ diễn tả thay đổi.

| Mức | Khi nào | Cái gì chuyển động |
|---|---|---|
| 1. Giá trị đổi | Cùng mẫu trang, khác chữ/số/màu: bản ghi khác, sản phẩm khác, tháng khác, tab có bố cục giống nhau | Chỉ chữ, số, màu nào khác (4.10). Khung, nhãn, viền, nút, đầu bảng đứng yên |
| 2. Thành phần danh sách đổi | Thêm, xóa, lọc, tìm, sắp xếp, đổi nhóm/danh mục/thư mục | Mục còn lại đứng yên hoặc lướt tới chỗ mới, mục đi mờ ra trước, mục mới hiện vào (4.8) |
| 3. Cấu trúc đổi | Sang màn hình khác hẳn, lần tải đầu, chưa chọn sang có chọn, skeleton sang nội dung thật | Chọn một mẫu chuyển màn hình (4.4) hoặc cho từng thành phần xuất hiện theo kiểu riêng (4.18). Neo cố định vẫn đứng yên |

Dùng mức 3 cho thay đổi mức 1 hoặc 2 là lỗi hay gặp nhất: trông như tải lại trang.

### 4.4 Mẫu chuyển màn hình (mức 3)

Bốn mẫu theo Material motion. Chọn theo **quan hệ** giữa hai màn hình:

| Mẫu | Khi nào | Cách làm |
|---|---|---|
| **Container transform** (thứ này biến thành thứ kia) | Thẻ → trang chi tiết, dòng → chi tiết, nút nổi → form soạn, ô tìm → trang tìm | Khung cũ giãn thành khung mới; nội dung bên trong mờ chéo. Web: `view-transition-name` giống nhau ở hai trạng thái, hoặc Motion `layoutId` |
| **Shared axis** (cùng trục) | Hai màn hình có quan hệ không gian hoặc trước–sau. X: wizard, onboarding, tab cùng cấp. Y: stepper dọc. Z: cha → con | Cũ và mới cùng trượt theo một trục (30–80px) kèm mờ. **Hướng theo điều hướng:** tiến thì nội dung đi sang trái, lùi thì sang phải. Z: mới phóng từ .92 lên 1 |
| **Fade through** (mờ qua) | Hai màn hình không liên quan nhau: đổi tab bar dưới đáy, đổi mục chính của sidebar | Cũ mờ ra **hết** rồi mới mới mờ vào (phóng từ .92). Không chồng hai lớp trong suốt lên nhau |
| **Fade** | Hiện/ẩn tại chỗ: dialog, menu, snackbar | Mờ vào/ra, có thể kèm phóng nhẹ |

- Mờ chéo hai lớp không khớp hoàn toàn (ví dụ hai ảnh khác tỉ lệ): thêm `filter: blur(2px)` trong lúc chuyển để che chỗ lệch. Blur giữ dưới 20px vì nặng máy, nhất là Safari.
- Web: dùng View Transitions API khi có (4.15). Không có thì tự làm bằng FLIP và Web Animations API.

### 4.5 Biên đạo: nhiều thứ cùng chuyển động

- **Ra trước, vào sau.** Thứ rời đi bắt đầu trước, thứ mới vào gối lên cuối (trễ khoảng 1/3 thời lượng ra) hoặc sau khi ra xong.
- **Một điểm nhấn mỗi lúc.** Mắt chỉ theo được một thứ. Thứ quan trọng nhất chuyển động rõ nhất, thứ phụ chỉ mờ.
- **Stagger (hiện lần lượt):** mỗi mục trễ 30–80ms (danh sách dài 20–30ms), tối đa 6–8 bậc, tổng không quá khoảng 400ms. Mỗi khung chứa chỉ một đợt vào. Stagger là trang trí: **không được chặn thao tác**, người dùng bấm được ngay cả khi chưa hiện xong.
- **Cùng hướng:** các thứ vào cùng lúc đi cùng một hướng. Hướng khớp với hướng điều hướng và với nơi thứ đó sinh ra.
- **Trượt ngắn:** vào/ra trượt 4–16px là đủ. Trượt dài chỉ khi phần tử thật sự đi từ ngoài màn hình vào (sheet, drawer).

### 4.6 Ngắt giữa chừng và bấm nhanh

Giao diện mượt là giao diện **phản hồi ngay, ngắt được, đổi hướng được**. Người dùng không bao giờ phải chờ animation chạy xong.

- **Thứ hay bị bật tắt liên tục** (toggle, toast, hover, popover) dùng CSS `transition`, không dùng `@keyframes`. Transition đổi đích được giữa chừng; keyframes thì chạy lại từ đầu nên giật.
- **Web Animations API:** trước khi chạy animation mới, đọc vị trí đang thấy (`getBoundingClientRect` hoặc `getComputedStyle`), hủy animation cũ (nhãn `fx`), rồi chạy từ vị trí đang thấy. Không nhảy về điểm đầu.
- **Lò xo giữ vận tốc:** khi đổi đích giữa chừng hoặc khi thả tay, chuyển động tiếp tục với vận tốc hiện tại, không dừng đột ngột rồi chạy lại. Motion tự làm việc này.
- **Bấm liên tục:** thao tác sau thắng. Mỗi lần bấm tăng một mã lượt; bước đang chờ của lượt cũ thì bỏ. Không xếp hàng animation. Dữ liệu cuối cùng luôn đúng với lần bấm cuối.
- Hiệu ứng thoát (chờ mờ ra rồi mới đổi dữ liệu) không được chặn lần bấm tiếp theo.

### 4.7 Ô chọn trượt (sliding / animated active indicator)
Tên khác: magic pill, moving highlight, shared layout indicator. Dùng cho tab, segmented control, sidebar, danh sách chọn, tab bar mobile, chip lọc.

Chỉ có **một** khối nền. Chọn mục khác thì khối đó trượt tới mục mới. Không tắt ô cũ rồi bật ô mới.

- **Mục vừa bấm phải sáng ngay** (dưới 100ms), kể cả khi khối nền còn đang trượt hay nội dung còn chờ hiệu ứng thoát. Tách "mục đang sáng trên giao diện" khỏi "dữ liệu đang lọc" thành hai trạng thái.
- Click, chạm thì trượt. **Phím mũi tên thì đặt thẳng** (hoặc dưới 100ms).
- Mức nảy giảm theo tần suất dùng: segmented control nảy rõ, sidebar nảy nhẹ, danh sách chính gần như không nảy.
- **Đặt thẳng, không cho bay** khi: lần hiện đầu tiên, khoảng cách quá xa (hơn 480px), mục được chọn vừa mới hiện ra, hoặc mục được chọn đang bị ẩn (khi đó ẩn khối nền). Mục được chọn vẫn còn sau khi lọc hoặc đổi nhóm thì khối nền lướt theo nó, cùng thời lượng và lò xo với FLIP.
- Đo vị trí bằng `offsetTop` / `offsetLeft` / `offsetHeight` (vị trí bố cục thật, không bị transform đang chạy làm sai). Đo lại khi font tải xong (`document.fonts.ready`) và khi khung đổi kích thước (`ResizeObserver`).
- Khối nền chỉ đi theo **lựa chọn**, không chạy theo chuột. Hover dùng nền mờ đứng yên.
- Mục đang chọn có `aria-current`, `aria-selected` hoặc `aria-pressed` tùy loại.
- React + Motion: `{selected && <motion.span layoutId="nav-pill" />}`, mỗi nhóm một `layoutId` riêng.

### 4.8 FLIP: thêm, xóa, sắp xếp, lọc (layout animation)
Dùng cho danh sách dọc, lưới thẻ, cột Kanban. Phần tử đi từ chỗ cũ tới chỗ mới bằng `transform`, không đổi chiều cao từng khung hình.

Bốn bước:
1. **First:** ngay trước khi đổi dữ liệu, chụp `getBoundingClientRect()` của mọi phần tử có id ổn định (`data-fid`).
2. **Last:** sau khi giao diện vẽ lại, đo vị trí mới.
3. **Invert:** đặt `transform: translate(cũ − mới)` cả x và y.
4. **Play:** animate về `translate(0)` bằng lò xo nhẹ.

Quy tắc:
- **Xóa:** phần tử mờ đi và trượt ngang khoảng 24px (trong lưới thì thu về .96) trong 150–180ms. Xong mới xóa khỏi dữ liệu, rồi FLIP các phần tử còn lại.
- **Thêm:** phần tử mới mờ vào, trượt 6px và phóng từ .97, trễ khoảng 60ms. Các phần tử khác FLIP nhường chỗ.
- Khung chứa có viền và nền (bảng, cột Kanban): animate **chiều cao của khung** bằng một animation riêng. Ngoại lệ được phép, vì chỉ một khối đổi.
- **Cấm** animate `height` hoặc `grid-template-rows` của từng dòng. Cả trang tính lại bố cục mỗi khung hình nên giật.
- Id ổn định theo dữ liệu, không dùng index, hai bản ghi khác nhau không trùng id. Ví dụ: `card:<mã sản phẩm>`, `task:<mã việc>`, `row:<mã cha>-<mã con>`.
- **Chuyển giữa hai danh sách** (thẻ Kanban sang cột khác): cùng một id ở cả hai nơi, FLIP từ vị trí cũ sang mới. Motion: `layoutId` theo id thẻ.
- Lựa chọn đổi cùng lúc với danh sách (xóa dòng đang chọn): giữ khối nền đứng yên để dòng kế tiếp trôi vào.
- Nhóm có tiêu đề (Hôm nay, Hôm qua): tiêu đề cũng có id và FLIP. Nhóm hết mục thì tiêu đề mờ đi cùng mục cuối.
- Đổi bản ghi đang xem trong lúc có FLIP chờ chạy thì bỏ FLIP của khung chi tiết, chạy mức 1 thay vào.
- Lưới lớn: chỉ FLIP các mục đang thấy (khoảng 30). Mục ngoài màn hình đặt thẳng.
- Xóa không hỏi lại thì **bắt buộc có Hoàn tác** trong toast (khoảng 6 giây). Hoàn tác thì phần tử hiện lại đúng chỗ cũ, phần tử khác FLIP nhường chỗ.
- React + Motion: `<AnimatePresence initial={false}>` + `<motion.div layout key={id} exit={{ opacity: 0, x: 24 }} />`. Vue: `<TransitionGroup>`. Svelte: `animate:flip`.

### 4.9 Đổi view (chỉ đổi cái khác)

**Đổi nhóm, danh mục, thư mục (mức 2):**
1. Mục vừa bấm sáng ngay, khối nền trượt tới.
2. Mục và tiêu đề nhóm **không còn** trong nhóm mới thì mờ ra và trượt ngang (150–180ms).
3. Sau đó mới đổi dữ liệu. Mục **còn lại** lướt tới chỗ mới bằng FLIP, mục **mới** hiện vào, mỗi mục trễ 30ms (tối đa 5–8 bậc).
4. Tiêu đề và số đếm đổi theo mức 1.
5. Không có mục nào phải đi (ví dụ sang "Tất cả") thì bỏ bước 2. Mục đang xem không còn trong nhóm mới thì chọn mục đầu tiên.

**Đổi mục đang xem (mức 1):** bản ghi khác, sản phẩm khác, tháng khác.
- Đứng yên: khung, nhãn, viền ô nhập, nút, đầu bảng, trục biểu đồ, các ô bento.
- Chữ khác (mã, trạng thái, ngày, chú thích): mờ vào và trượt lên 5px trong 200–240ms. Chữ giống thì đứng yên. Cách làm: gắn khóa và giá trị (`data-k`, `data-v`), lưu lần trước, chỉ animate phần tử có giá trị khác (Phụ lục C). Dùng framework thì đặt `key` theo **giá trị** cho phần tử chữ, không đặt `key` theo bản ghi cho cả khung (đặt thế là cả khung bị dựng lại).
- Chữ trong ô nhập: viền ô đứng yên, chỉ chữ hiện dần (animate `color` từ trong suốt về màu chữ).
- Số (kể cả số nhỏ): chạy từ số cũ sang số mới (4.10).
- Thứ đổi từ hiện sang ẩn hoặc ngược lại: mờ vào như chữ.
- Màu nền đổi theo trạng thái (ô cảnh báo): CSS `transition` 300ms trên `background-color` và `border-color`.
- Viên thuốc đang chọn trượt (4.7). Thanh tỉ lệ, biểu đồ cột đổi bằng `scaleX` / `scaleY`.
- Danh sách con (dòng bảng, ảnh, thường khác hẳn giữa hai mục): thân danh sách mờ vào 220ms cả khối, đầu danh sách đứng yên. Khung co giãn chiều cao êm từ cũ sang mới: đo bằng `scrollHeight` (khung có `overflow: hidden`), lưu lại sau mỗi lần vẽ; đang co giãn dở thì lấy chiều cao đang thấy làm điểm xuất phát.
- Đổi loại khiến cột hoặc trường ẩn hiện: như trên, thêm đầu bảng cùng mờ vào.
- Biểu đồ đổi kỳ: trục và lưới đứng yên, chỉ cột/đường chuyển từ giá trị cũ sang mới. Nhãn trục đổi thì mờ vào.

**Cấu trúc đổi (mức 3):** dùng mẫu ở 4.4, hoặc các khối hiện lần lượt từ dưới lên 8–12px (300ms, mỗi khối trễ 30ms, tối đa 6 bậc). Khung ngoài và neo cố định đứng yên. Lần đầu mở màn hình thì theo 4.18.

**Gõ tìm:** không stagger. Dùng FLIP: mục còn lại trượt vào chỗ, mục mới hiện vào, mục mất thì biến mất ngay (không chờ thoát, vì gõ phải thấy kết quả ngay).

### 4.10 Cập nhật giá trị
- **Lóe sáng (update flash):** dòng hoặc số vừa đổi lóe nền nhạt rồi tan trong khoảng 1 giây. Dùng một keyframe `{ backgroundColor: '#FFE7A0', offset: 0 }` để màu tự về màu gốc. Có design system thì dùng màu nhấn của họ.
- **Số chạy (count-up):** theo **thời gian cố định** khoảng 500ms, ease-out-cubic, từ số đang hiện tới số mới. Không dùng kiểu tiến dần theo tỉ lệ, vì vài chữ số cuối nhích mãi không dừng.
- Ghi số **thẳng vào phần tử chữ** (qua ref) trong `requestAnimationFrame`. Không `setState` hay vẽ lại cả trang mỗi khung hình.
- Huy hiệu đếm đổi số thì nảy `scale(1.3 → 1)`. Nhãn trạng thái đổi thì nảy `scale(.85 → 1)`.
- Thanh tỉ lệ, thanh tiến độ đổi bằng `transform: scaleX()` với lò xo. Không đổi `width`.

### 4.11 Vào và ra (enter / exit)
- **Không bao giờ bắt đầu từ `scale(0)`.** Không có gì ngoài đời hiện ra từ hư không. Bắt đầu từ `scale(.95–.97)` kèm `opacity: 0`. Ngoại lệ duy nhất: thanh và cột biểu đồ mọc từ 0 vì chúng biểu diễn độ lớn (4.18).
- **Popover, menu, tooltip phóng ra từ chỗ nút bấm:** đặt `transform-origin` về phía nút (menu mở xuống dưới thì `top`, mở lên thì `bottom`). Modal giữa màn hình giữ `center`.
- **Tooltip:** lần đầu có độ trễ (khoảng 400–600ms). Khi đang có tooltip mở mà rê sang nút khác thì hiện ngay, không trễ, không animation.
- **Toast, snackbar:** trượt từ mép gần nhất, xếp chồng thì toast cũ lùi lại (FLIP), vuốt để đóng trên cảm ứng.
- **Modal, drawer, sheet:** nền tối mờ vào cùng lúc. Sheet trượt từ mép với `--ease-drawer`. Đóng nhanh hơn mở.
- **Hiện từ `display: none` bằng CSS thuần:** `@starting-style` cho trạng thái đầu, thêm `display` vào `transition` và viết `transition-behavior: allow-discrete` **thành dòng riêng** sau dòng `transition` (Phụ lục C). Dùng cho `<dialog>`, `[popover]`, thẻ ẩn hiện.
- Gỡ phần tử khỏi DOM: chạy hiệu ứng ra xong mới gỡ (`animation.finished`, hoặc `AnimatePresence`).

### 4.12 Kéo thả và cử chỉ
Cử chỉ phải bám tay: vật đi theo ngón tay ngay từ khung hình đầu, thả ra thì tiếp tục với vận tốc của tay.

- Tay nắm riêng (biểu tượng sáu chấm) hoặc cả thẻ kéo được, `touch-action: none` trên vùng kéo, con trỏ `grab` / `grabbing`. Bắt đầu kéo thì `setPointerCapture`. Đang kéo thì bỏ qua ngón tay thứ hai.
- Chuột: bắt đầu kéo khi đã đi quá 4px. Cảm ứng: giữ khoảng 200ms rồi mới kéo, để không đè lên cuộn trang.
- Mục đang kéo: nổi lên (bóng đậm, `scale(1.02–1.03)`, z-index cao), đi theo tay bằng `transform`. Mục khác trượt nhường chỗ (khoảng 220ms) khi tâm mục kéo vượt qua tâm của chúng.
- **Đàn hồi:** kéo quá giới hạn thì lực cản tăng dần, không dừng cứng. Ví dụ `quá = phần_vượt^0.7`.
- **Buông theo vận tốc, không chỉ theo quãng đường:** vuốt nhanh một đoạn ngắn cũng phải đóng được sheet hoặc xóa được thẻ. Tính vận tốc = quãng đường / thời gian (px/ms) của vài khung hình cuối; vượt khoảng 0.11 px/ms thì coi là vuốt để đóng.
- **Bắt chỗ:** thả ra thì chạy lò xo từ vị trí đang thấy về ô mới, **truyền vận tốc tay** vào lò xo. Thả về chỗ cũ hoặc hủy (Esc) thì bật về.
- **Bàn phím bắt buộc:** focus tay nắm rồi bấm mũi tên để đổi chỗ (Kanban: trái/phải để đổi cột). Focus đi theo mục vừa chuyển.
- Có phản hồi sau khi thả, ví dụ toast "Đã chuyển … sang cột Đang làm".
- Trong lúc kéo không `setState`. Chỉ cập nhật dữ liệu một lần khi thả.
- Thư viện: dnd-kit (nhiều danh sách, Kanban), `Reorder` hoặc `drag` của Motion (một danh sách, sheet).

### 4.13 Đang tải và chờ
- Chỉ hiện skeleton khi tải lâu hơn khoảng 300ms. Nhanh hơn thì chờ rồi hiện thẳng, để không nháy. Đã hiện skeleton thì giữ ít nhất khoảng 300ms.
- Skeleton đúng hình dạng nội dung sắp hiện. Dải sáng quét qua bằng `transform: translateX()`, không animate `background-position`.
- Tải xong lần đầu là mức 3. Tải lại cùng mẫu là mức 1.
- Chờ trong nút (đang lưu): nút giữ nguyên kích thước, chữ đổi thành biểu tượng xoay nhỏ. Vòng xoay quay nhanh làm cảm giác tải nhanh hơn.
- Ảnh: giữ chỗ bằng `aspect-ratio`, mờ vào khi tải xong.
- Optimistic UI: thao tác hiện ngay. Server lỗi thì hoàn tác có hiệu ứng và báo rõ.

### 4.14 Cuộn (chỉ cho landing và trang giới thiệu)
- Hiện khi cuộn tới: mờ vào và trượt lên 12–16px, 400–600ms, **một lần**, cuộn lên không ẩn lại. Dùng `IntersectionObserver` (bỏ theo dõi sau lần đầu).
- Hiệu ứng **gắn theo vị trí cuộn** (thanh tiến độ đọc, ảnh phóng dần): CSS `animation-timeline: scroll()` / `view()`, chạy trên luồng riêng nên mượt. Luôn bọc trong `@supports (animation-timeline: view())`.
- Nội dung phải đọc được khi JS lỗi: chỉ ẩn bằng class do JS thêm (`.js .reveal { opacity: 0 }`).
- Không chiếm thanh cuộn (scroll-jacking). Parallax chỉ nhẹ và tắt hẳn khi giảm chuyển động.
- App làm việc **không** dùng hiệu ứng cuộn.

### 4.15 Công nghệ trình duyệt (dùng khi có, luôn có đường lùi)

| Công nghệ | Dùng cho | Lưu ý |
|---|---|---|
| View Transitions trong một trang (`document.startViewTransition`) | Chuyển màn hình, container transform, lọc lưới | Kiểm tra `if (!document.startViewTransition)` thì đổi DOM thẳng. React có `<ViewTransition>` |
| View Transitions giữa hai trang (`@view-transition { navigation: auto; }`) | Website nhiều trang | Cả hai trang cùng bật, cùng tên miền. Chưa đủ mọi trình duyệt: trình duyệt không hỗ trợ thì chuyển trang bình thường |
| `@starting-style` + `transition-behavior: allow-discrete` | Hiện/ẩn từ `display: none`, dialog, popover | Đã có ở mọi trình duyệt chính |
| Scroll-driven animations (`animation-timeline`) | Hiệu ứng gắn theo cuộn | Đã có ở mọi trình duyệt chính từ cuối 2026, vẫn bọc `@supports` cho máy cũ |
| `interpolate-size: allow-keywords` | Animate tới `height: auto` (accordion) | Chỉ Chrome/Edge. Trình duyệt khác nhảy thẳng tới kích thước đích: chấp nhận được cho accordion, còn khung cần mượt thì đo `scrollHeight` bằng JS |
| `linear()` | Đường cong lò xo trong CSS | Bọc `@supports`, có `cubic-bezier` dự phòng (Phụ lục A) |

### 4.16 Lò xo thật
- CSS: dùng `linear()` với chuỗi có sẵn ở **Phụ lục A**, không tự tính lại.
- JS: đọc chuỗi từ biến CSS để chỉ có một nguồn.
- Motion: `{ type: 'spring', visualDuration: 0.3, bounce: 0.15 }`. `visualDuration` là thời gian mắt thấy vật tới đích, dễ khớp với các animation khác hơn `stiffness`/`damping`. `bounce` 0 là không nảy.
- Gợi ý: ô chọn trượt `visualDuration 0.25–0.3, bounce 0.1–0.2`; FLIP danh sách `0.3, bounce 0–0.1`; thả kéo `0.35, bounce 0.2`; kéo để đóng sheet `0.4, bounce 0.25`.

### 4.17 Micro-interaction và cảm ứng
- **Mọi thứ bấm được** lún nhẹ khi bấm: `:active { transform: scale(.97) }` (khoảng .95–.98), `transition: transform 160ms var(--ease-out)`.
- Rê chuột: nút nhấc 1px hoặc đổi nền nhẹ. **Mọi hiệu ứng hover bọc trong `@media (hover: hover) and (pointer: fine)`**, vì chạm trên điện thoại tạo hover giả và bị dính.
- **Thời gian không đối xứng** cho thao tác cần chắc chắn (giữ để xóa): khi giữ thì chậy đều và chậm (ví dụ `clip-path` 1.5–2s linear), khi buông thì rút về nhanh (200ms ease-out).
- Toast nói rõ chuyện vừa xảy ra, có Hoàn tác khi cần.
- Ô nhập có vòng focus mềm `0 0 0 3px` màu chính mờ.
- Form báo lỗi: chữ lỗi mờ vào ngay dưới ô, viền đổi màu. Rung ngang nếu có thì nhỏ (dưới 6px, một lần) và tắt khi giảm chuyển động.
- Biểu tượng đổi trạng thái (sao → sao đặc, copy → đã copy): đổi bằng mờ + phóng nhẹ (.8 → 1), không đổi cái bụp.

### 4.18 Xuất hiện lần đầu theo từng thành phần

Khi một màn hình mở ra lần đầu (mức 3), mỗi phần hiện ra theo **kiểu hợp với bản chất của nó**, không dùng một kiểu mờ vào trượt lên cho mọi thứ. Mục đích: cho mắt biết trang gồm những phần nào và đọc theo thứ tự nào.

**Khi nào chạy**
- Chỉ lần đầu màn hình hiện ra: mở trang, tải xong dữ liệu lần đầu, mở drawer hay sheet có nhiều khối.
- Không chạy lại khi đổi giá trị (mức 1), lọc hay sắp xếp (mức 2), đổi kỳ, đổi tab cùng bố cục, dữ liệu tự cập nhật, thao tác bằng phím.
- Neo cố định (header, thanh bên, thanh lệnh, tab bar) **không** có hiệu ứng xuất hiện. Chúng có mặt ngay từ khung hình đầu để mắt có chỗ bám.
- Màn hình làm việc mở nhiều lần mỗi ngày: rút gọn, tổng khoảng 500–600ms, chỉ cho vùng nội dung.

**Thứ tự: khung, chữ, rồi dữ liệu**
1. Khung (thẻ, cột, section) hiện trước, theo thứ tự đọc (trái sang phải, trên xuống dưới), mỗi khung trễ 60–100ms.
2. Chữ tĩnh bên trong (tiêu đề, nhãn, trục) hiện cùng khung.
3. Dữ liệu (thanh, số, dòng, chấm) bắt đầu khi khung của nó đã hiện được khoảng 60%, mỗi loại một kiểu riêng (bảng dưới).
- Thứ quan trọng nhất (con số chính, việc chính) hiện sớm nhất.
- Cả trang xong trong khoảng 1 giây. Trong mỗi khung vẫn giữ luật stagger ở 4.5 (tối đa 6–8 bậc).

| Thành phần | Kiểu xuất hiện | Thông số gợi ý |
|---|---|---|
| Khung, thẻ, section | Mờ vào, trượt lên 8–14px | 400–450ms, ease-out |
| Tiêu đề, đoạn chữ | Mờ vào, trượt lên 4–6px, cả khối (không tách từng chữ) | 300–350ms |
| Con số chính, số trong biểu đồ | Chạy từ 0 tới số thật | 600–800ms, ease-out-cubic |
| Biểu đồ thanh ngang, thanh tỉ lệ | Thanh mọc từ gốc (`scaleX` từ 0), từng thanh một, số chạy cùng lúc | 500–600ms, mỗi thanh trễ 40–60ms |
| Biểu đồ cột | Cột mọc từ trục (`scaleY` từ 0, gốc ở đáy); trục và lưới hiện cùng khung | như trên |
| Biểu đồ đường | Đường vẽ dần từ trái (`stroke-dashoffset`), điểm hiện sau | 600–800ms |
| Biểu đồ tròn, vành khuyên | Quét theo chiều kim đồng hồ | khoảng 600ms |
| Danh sách, bảng xếp hạng | Từng dòng mờ vào và trượt ngang 12–16px từ phía có nhãn | 300–350ms, mỗi dòng trễ 35–50ms, tối đa 8 dòng; dòng sau đó hiện cùng dòng thứ 8 |
| Bảng dữ liệu | Đầu bảng hiện cùng khung; các dòng chỉ mờ vào lần lượt, không trượt | 240ms, mỗi dòng trễ 30ms, tối đa 8 dòng |
| Bản đồ, sơ đồ | Nền mờ vào trước; chấm, ghim nảy nhẹ từ `scale(.55–.6)` kèm mờ, theo từng cụm | chấm 280–320ms lò xo, mỗi chấm trễ 10–15ms, cả bản đồ dưới khoảng 500ms |
| Chip lọc, nhóm nút | Mờ vào, trượt lên 4–6px, lần lượt rất nhanh | 200–300ms, mỗi chip trễ 30ms |
| Ảnh | Mờ vào khi tải xong; ảnh nền lớn có thể thu nhẹ từ 1.04–1.06 về 1 | 300ms; ảnh nền lớn tới khoảng 1.6s |
| Thanh bước, thanh tiến trình | Phần đã xong mọc từ trái | 400–600ms |
| Form | Cả khối mờ vào một lần, không lần lượt từng ô | 300–400ms |
| Từ khóa tô màu, điểm nhấn | Vệt tô quét từ trái sang, sau khi chữ đã hiện | khoảng 340ms, mỗi từ trễ 60–70ms |

Thanh và cột biểu đồ được mọc từ 0 vì chúng biểu diễn độ lớn. Vật thể (chấm, thẻ, nút, menu) vẫn **không** bắt đầu từ `scale(0)` (4.11).

**Cách làm**
- Gắn kiểu và độ trễ bằng thuộc tính: `data-in="rise|lift|fade|slide|grow-x|grow-y|pop|count"` và `data-d="<ms>"`. Một hàm `enter(root)` chạy **một lần** khi màn hình gắn vào (React `useEffect(…, [])` hoặc `componentDidMount`), đọc thuộc tính rồi gọi `fx()` (Phụ lục C) với `fill: 'backwards'` để phần tử giữ trạng thái đầu trong lúc chờ đến lượt.
- **Không ẩn sẵn bằng CSS** (`opacity: 0` trong stylesheet). JS lỗi hoặc chạy chậm thì nội dung vẫn hiện đủ.
- Phần tử đã có `transform` riêng (thanh `scaleX(.7)`, chấm `scale(1)`): lấy `getComputedStyle(el).transform` làm điểm cuối, không ghi đè bằng `scaleX(1)`.
- Số chạy từ 0: đặt chữ về 0 ngay, chờ đến lượt rồi chạy theo 4.10. Không `setState` mỗi khung hình.
- Người dùng bấm hoặc gõ trong lúc đang xuất hiện: không chặn. Phần tử bị thao tác thì hủy hiệu ứng xuất hiện (nhãn `fx`) và về trạng thái cuối ngay.
- Giảm chuyển động: chỉ còn mờ vào khoảng 150ms, không trễ lần lượt; số và thanh hiện thẳng giá trị cuối.
- Có framework: Motion `initial`/`animate` với `transition.delay`, hoặc `variants` + `staggerChildren`, vẫn theo bảng trên.

```js
function enter(root) {
  root.querySelectorAll('[data-in]').forEach(el => {
    const k = el.dataset.in, o = { delay: +(el.dataset.d || 0), fill: 'backwards' };
    const end = getComputedStyle(el).transform, to = end === 'none' ? 'none' : end;
    if (k === 'rise')   fx(el, [{ opacity: 0, transform: 'translateY(14px)' }, { opacity: 1, transform: 'none' }], { ...o, duration: 440, easing: EASE_OUT });
    if (k === 'slide')  fx(el, [{ opacity: 0, transform: 'translateX(-14px)' }, { opacity: 1, transform: 'none' }], { ...o, duration: 340, easing: EASE_OUT });
    if (k === 'grow-x') fx(el, [{ transform: 'scaleX(0)' }, { transform: to }], { ...o, duration: 580, easing: EASE_OUT });
    if (k === 'pop')    fx(el, [{ opacity: 0, transform: 'scale(.55)' }, { opacity: 1, transform: to }], { ...o, duration: 320, easing: SPRING_SOFT });
  });
}
```

---

## 5. Hiệu năng (nguyên nhân giật hay gặp nhất)

- **Không vẽ lại cả trang mỗi khung hình.** Số chạy, khối nền trượt, FLIP điều khiển trực tiếp phần tử (ref, Web Animations API, CSS transition). Framework chỉ vẽ lại khi dữ liệu đổi.
- Chỉ animate `transform` và `opacity`. Ngoại lệ: chiều cao của **một** khung chứa, kích thước khối nền trượt, độ rộng sidebar, `clip-path`, màu nền/chữ (transition ngắn). Tránh animate `padding`, `margin`, `top`, `left`, `width`, `height` của nhiều phần tử.
- Đặt `transform` thẳng trên phần tử cần di chuyển. Không đổi biến CSS ở cha để điều khiển transform của nhiều con mỗi khung hình.
- **CSS cho chuyển động biết trước, JS cho chuyển động động hoặc cần ngắt.** CSS và Web Animations API (với transform/opacity) chạy mượt cả khi luồng chính đang bận tải trang. Animation lúc chuyển trang mà bị rơi khung hình thì chuyển sang CSS.
- Motion: `layout` và `layoutId` chạy trên luồng chính. Đừng bật cho hàng trăm phần tử cùng lúc.
- Đo hết rồi mới ghi. Không xen kẽ đọc vị trí và ghi style trong cùng vòng lặp.
- Mọi animation do mình tạo gắn nhãn (`a.id = 'fx'`). Trước khi chạy animation mới trên phần tử thì hủy animation cũ có nhãn đó.
- Hiệu ứng nhỏ ở nhiều phần tử **không** tốn hơn hiệu ứng cả khung, thường còn nhẹ hơn. Cái tốn là số phần tử chạy cùng lúc: khoảng 30 phần tử đang thấy trở xuống, phần còn lại đổi thẳng.
- `will-change` chỉ đặt ngay trước khi animate và gỡ sau đó, không rải khắp nơi. Blur dưới 20px.
- Ảnh có kích thước giữ chỗ, `loading="lazy"` cho ảnh ngoài màn hình. Danh sách vài trăm mục trở lên dùng virtualization (`@tanstack/react-virtual`).

---

## 6. Accessibility (bắt buộc)

- **Giảm chuyển động (`prefers-reduced-motion: reduce`) là ít và nhẹ hơn, không phải tắt sạch.** Bỏ mọi **di chuyển** (translate, scale, xoay, parallax, hiệu ứng theo cuộn, nảy, rung, số chạy). Giữ đổi độ mờ và đổi màu ngắn (khoảng 150ms) để người dùng vẫn biết có thay đổi.
- Phải tắt ở **cả CSS lẫn JS**. Media query CSS không chặn được animation tạo bằng `element.animate()` hay `requestAnimationFrame`, nên hàm animate chung phải kiểm tra `matchMedia` (Phụ lục C). Motion dùng `useReducedMotion` hoặc `<MotionConfig reducedMotion="user">`.
- Nhấp nháy không quá 3 lần mỗi giây. Chuyển động tự chạy quá 5 giây (carousel, nền động) phải có nút dừng.
- Focus nhìn thấy được (`:focus-visible`). Animation không được làm mất focus; phần tử đang focus bị xóa thì chuyển focus sang mục kế tiếp.
- Trạng thái (đang chọn, lỗi, cảnh báo) thể hiện bằng chữ hoặc nhãn, không chỉ bằng màu hay chuyển động.
- Dùng thẻ thật: `<button>`, `<a href>`, `<input>` + `<label>`. Nút chỉ có biểu tượng có `aria-label`. Biểu đồ nhỏ có `role="img"` và `aria-label` đọc ra số liệu.
- Toast dùng `role="status"`. Hoàn tác bấm được bằng bàn phím. Kéo thả và vuốt luôn có cách làm khác.

---

## 7. Công cụ

Trước khi thêm thư viện, kiểm tra dự án và framework đang có gì. Framework có sẵn thì dùng sẵn. Không thêm thư viện thứ hai làm cùng việc. Thêm thư viện mới thì ghi lý do vào báo cáo.

- **Motion** (gói `motion`, trước là Framer Motion; React, Vue và JS thường): `layout`, `layoutId`, `AnimatePresence`, `Reorder`, `drag`, `useSpring`, `useReducedMotion`, spring với `visualDuration` + `bounce`. React Spring là lựa chọn thay thế: chọn **một**.
- **Vue:** `<Transition>`, `<TransitionGroup>` (có sẵn FLIP qua `move-class`). **Svelte:** `transition:`, `animate:flip`, `crossfade`.
- **Không dùng được thư viện:** Web Animations API và FLIP tự viết (Phụ lục C).
- **dnd-kit:** kéo thả phức tạp, Kanban.
- **View Transitions API:** chuyển màn hình, chuyển trang.
- **NumberFlow** (`@number-flow/react`, có bản Vue/Svelte) hoặc `AnimateNumber` của Motion: số chạy.
- **Tailwind CSS + shadcn/ui:** làm nền. **Magic UI**, **Aceternity UI:** bento, number ticker, hiệu ứng landing.
- **Rive / Lottie:** minh họa động phức tạp. **GSAP:** timeline dài, landing theo cuộn.
- Tìm đường cong ở easing.dev hoặc easings.co, không tự nặn số.

---

## 8. Không được làm

- Đổi dữ liệu mà giao diện đổi "cái bụp" (trừ thao tác hàng trăm lần/ngày và phím tắt).
- Animate thao tác bàn phím hoặc thứ dùng hàng trăm lần mỗi ngày.
- Cho khung, nhãn, nút, đầu bảng mờ vào hoặc bay lại khi chỉ có giá trị đổi (dùng mức 3 cho thay đổi mức 1 hoặc 2).
- `ease-in` thuần cho giao diện. Animation thao tác thường ngày dài quá 300ms (trừ ngoại lệ ở 4.2).
- Bắt đầu từ `scale(0)`. Popover phóng ra từ giữa thay vì từ nút bấm.
- `@keyframes` cho thứ hay bị bật tắt liên tục. Animation xếp hàng hoặc chặn thao tác tiếp theo.
- Stagger chặn thao tác hoặc kéo dài quá khoảng 400ms.
- Mọi khối xuất hiện cùng một kiểu mờ vào trượt lên. Chạy lại hiệu ứng xuất hiện khi chỉ đổi kỳ, lọc hay đổi tab. Cho header, thanh điều hướng bay vào.
- Dùng một kiểu header cho mọi loại trang và mọi dự án mà không cân nhắc (3.1).
- Animate chiều cao từng dòng. `setState` mỗi khung hình để chạy animation.
- Ép bố cục 3 cột, bento hay bảng vào màn hình không cần. Đổi màu, font, bo góc của dự án đã có design system. Thêm tính năng chỉ để đủ checklist.
- Chèn kết quả tìm kiếm vào giữa trang làm mọi thứ bên dưới nhảy.
- Nảy mạnh ở thứ bấm hàng chục lần mỗi ngày.
- Hover không bọc `@media (hover: hover)`. Hiệu ứng nhấc trên thứ không bấm được.
- Spinner to giữa trang cho dữ liệu đang tải. Skeleton nháy với dữ liệu tải nhanh.
- Chiếm thanh cuộn. Parallax nặng. Nội dung chỉ hiện khi JS chạy.
- Tắt sạch mọi phản hồi khi giảm chuyển động, hoặc ngược lại quên tắt animation JS.
- Đồ trang trí chuyển động mãi (đĩa xoay, hạt lấp lánh, nền trôi) trên trang làm việc, trừ khi chủ dự án yêu cầu.

---

## 9. Rà soát trước khi báo xong

### A. Bắt buộc ở mọi giao diện
Đi qua từng dòng, ghi đã làm ở đâu.

- [ ] Đầu báo cáo có 3 câu trả lời của Mục 0.
- [ ] Ba nguyên tắc gốc và thứ tự ưu tiên khi vênh nhau.
- [ ] Tokens ở một chỗ, gồm thời lượng và đường cong. Dự án có design system thì không đổi nó.
- [ ] Mỗi chuyển động đã qua 5 câu hỏi ở đầu Mục 4: tần suất, thời lượng và đường cong, mức chuyển cảnh, biên đạo, ngắt giữa chừng.
- [ ] Không có `ease-in` thuần, không `scale(0)`, thao tác thường ngày dưới 300ms.
- [ ] Neo cố định đứng yên. Mọi số dùng `tabular-nums`.
- [ ] Đã ghi kiểu header chọn và lý do (3.1, 3.2).
- [ ] Mọi thành phần đã thử ở 390, 768 và 1280px: không cuộn ngang, không vỡ, đổi cấu trúc đúng bảng 3.3.
- [ ] Hiệu năng: không vẽ lại cả trang mỗi khung hình, chỉ animate transform và opacity (trừ ngoại lệ Mục 5), có nhãn `fx`.
- [ ] Giảm chuyển động: bỏ di chuyển, giữ mờ ngắn, ở cả CSS lẫn JS.
- [ ] Tương phản 4.5:1, focus nhìn thấy, aria cho mục đang chọn, trạng thái không chỉ dựa vào màu.
- [ ] Hover bọc `@media (hover: hover) and (pointer: fine)`, mọi thứ bấm được có `:active` lún nhẹ.

### B. Chỉ khi màn hình có tính năng tương ứng
Tính năng không có thì ghi "Không có". Đó là đúng, không phải thiếu.

- [ ] Nhóm lựa chọn (tab, segmented, sidebar, chip lọc, danh sách chọn): ô chọn trượt, sáng ngay khi bấm, phím mũi tên đặt thẳng, đúng quy tắc đặt thẳng.
- [ ] Danh sách/lưới thêm, xóa, lọc, sắp xếp: FLIP, xóa có Hoàn tác, khung chứa đổi chiều cao êm.
- [ ] Đổi nhóm/danh mục: mục đi mờ ra trước, mục ở lại lướt, mục mới hiện vào.
- [ ] Đổi mục đang xem: chỉ chữ, số, màu, thân danh sách đổi; khung chứa co giãn êm.
- [ ] Chuyển màn hình: đã chọn mẫu theo quan hệ (container transform, shared axis đúng hướng, fade through, fade).
- [ ] Popover, menu, tooltip, modal, sheet, toast: phóng từ nút, ra nhanh hơn vào, tooltip thứ hai hiện ngay.
- [ ] Số đổi: số chạy theo thời gian cố định, lóe sáng, huy hiệu nảy.
- [ ] Kéo thả, cử chỉ: đàn hồi, buông theo vận tốc, lò xo nhận vận tốc tay, bàn phím, toast, giữ để kéo trên cảm ứng.
- [ ] Tải dữ liệu lâu: skeleton sau 300ms. Ảnh giữ chỗ, mờ vào.
- [ ] Màn hình mở lần đầu: mỗi loại thành phần có kiểu xuất hiện riêng (4.18), khung trước dữ liệu sau, tổng khoảng 1 giây, không ẩn sẵn bằng CSS, không chạy lại khi chỉ đổi giá trị.
- [ ] Tìm kiếm gợi ý: popover.
- [ ] Landing có section dài: hiện một lần khi cuộn, đọc được khi JS lỗi, không parallax nặng.
- [ ] Công nghệ trình duyệt mới (4.15): có kiểm tra hỗ trợ và đường lùi.
- [ ] Phong cách ấm mềm (chỉ khi chưa có design system): hạt giấy bằng ảnh, màu phụ có nghĩa, dark mode nếu cần.

### C. Kiểm bằng hành vi, không chỉ đọc code
"Có hiệu ứng" chưa đủ. Hiệu ứng làm sai nguyên tắc gốc thì tính là **chưa làm**.

1. **Đổi qua lại:** bấm qua lại giữa hai mục (hai bản ghi, hai tháng, hai danh mục, hai tab) vài lần. Hỏi: thứ giống nhau có nhúc nhích không (có là sai)? Có gì đổi "cái bụp" không (có là thiếu)? Mục vừa bấm có sáng ngay không?
2. **Bấm nhanh và ngắt giữa chừng:** bấm liên tục 5 lần; mở rồi đóng ngay popover, sheet. Không giật, không nhảy về điểm đầu, không kẹt, kết quả cuối đúng.
3. **Quay chậm:** nhân thời lượng lên 2–5 lần hoặc dùng bảng Animations của Chrome DevTools. Xem: mờ chéo có sạch không, đường cong có dừng gắt không, `transform-origin` đúng chưa, các thứ đi cùng nhau có khớp nhịp không.
4. **Bật giảm chuyển động:** không còn gì di chuyển, chỉ còn mờ ngắn; không còn animation JS chạy.
5. **CPU chậm 4 lần** (DevTools): vẫn mượt.
6. **Điện thoại thật:** chạm không dính hover, vùng chạm đủ lớn, kéo không đè cuộn, vuốt nhanh đóng được.

---

## Phụ lục A: tokens chuyển động (dán dùng luôn)

Lò xo: soft vượt khoảng 1%, med khoảng 6%, bouncy khoảng 15%. Dùng với thời lượng 300–500ms.

```css
:root {
  --d-press: 140ms;
  --d-fast: 180ms;
  --d-base: 240ms;
  --d-move: 360ms;
  --d-sheet: 400ms;
  --ease-out: cubic-bezier(.23, 1, .32, 1);
  --ease-in-out: cubic-bezier(.77, 0, .175, 1);
  --ease-drawer: cubic-bezier(.32, .72, 0, 1);
  --ease-exit: cubic-bezier(.2, 0, 1, .9);
  --spring-soft: cubic-bezier(.34, 1.2, .64, 1);
  --spring-med: cubic-bezier(.34, 1.45, .64, 1);
  --spring-bouncy: cubic-bezier(.34, 1.7, .64, 1);
}
@supports (transition-timing-function: linear(0, 1)) {
  :root {
    --spring-soft: linear(0, 0.025, 0.089, 0.175, 0.273, 0.373, 0.47, 0.561, 0.643, 0.716, 0.778, 0.831, 0.874, 0.909, 0.937, 0.959, 0.976, 0.988, 0.997, 1.003, 1.007, 1.01, 1.011, 1.011, 1.011, 1.01, 1.009, 1.008, 1.007, 1.006, 1.005, 1.004, 1.003, 1.002, 1.002, 1);
    --spring-med: linear(0, 0.039, 0.136, 0.264, 0.405, 0.543, 0.67, 0.78, 0.87, 0.94, 0.992, 1.027, 1.049, 1.06, 1.063, 1.061, 1.055, 1.046, 1.038, 1.029, 1.021, 1.014, 1.008, 1.004, 1, 0.998, 0.997, 0.996, 0.996, 0.996, 0.997, 0.997, 0.998, 0.998, 0.999, 1);
    --spring-bouncy: linear(0, 0.063, 0.215, 0.41, 0.611, 0.792, 0.939, 1.044, 1.111, 1.142, 1.147, 1.133, 1.107, 1.078, 1.049, 1.023, 1.004, 0.99, 0.982, 0.978, 0.979, 0.981, 0.985, 0.99, 0.994, 0.998, 1, 1.002, 1.003, 1.003, 1.003, 1.003, 1.002, 1.001, 1.001, 1);
  }
}
```

Trong JS, đọc lại từ CSS để chỉ có một nguồn:

```js
const ease = name => getComputedStyle(document.documentElement).getPropertyValue(name).trim();
// ví dụ: el.animate(frames, { duration: 360, easing: ease('--spring-soft') })
```

## Phụ lục B: hạt giấy khi chưa có file ảnh

Có thư mục asset thì chạy một lần, lưu thành `grain.png` rồi dùng file. Không có thì chạy một lần lúc khởi động (không tải qua mạng).

```js
function makeGrain(size = 140, alpha = 16) {
  const c = document.createElement('canvas');
  c.width = c.height = size;
  const g = c.getContext('2d');
  const img = g.createImageData(size, size), d = img.data;
  for (let i = 0; i < d.length; i += 4) {
    const v = (Math.random() * 255) | 0;
    d[i] = d[i + 1] = d[i + 2] = v;
    d[i + 3] = alpha;
  }
  g.putImageData(img, 0, 0);
  return c.toDataURL('image/png');
}
document.documentElement.style.setProperty('--grain', `url(${makeGrain()})`);
/* CSS: body { background: var(--grain) repeat, var(--bg); } */
```

## Phụ lục C: code mẫu

**CSS nền: giảm chuyển động, hover, bấm, hiện từ `display: none`:**

```css
.btn { transition: transform var(--d-press) var(--ease-out), background-color var(--d-fast) ease; }
.btn:active { transform: scale(.97); }
@media (hover: hover) and (pointer: fine) {
  .btn:hover { transform: translateY(-1px); }
}

/* Hiện từ display:none bằng CSS thuần */
.panel {
  opacity: 1; translate: 0 0;
  transition: opacity var(--d-base) var(--ease-out), translate var(--d-base) var(--ease-out), display var(--d-base);
  transition-behavior: allow-discrete; /* dòng riêng, đặt sau transition */
}
.panel[hidden] { display: none; opacity: 0; translate: 0 8px; }
@starting-style { .panel { opacity: 0; translate: 0 8px; } }

/* Giảm chuyển động: bỏ di chuyển, giữ mờ ngắn */
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: .001ms !important;
    animation-iteration-count: 1 !important;
    scroll-behavior: auto !important;
  }
  .btn:active, .btn:hover { transform: none; }
  .panel { translate: 0 0; transition: opacity 150ms ease, display 150ms; }
}
```

**JS không thư viện:**

```js
const reduce = () => matchMedia('(prefers-reduced-motion: reduce)').matches;

// Hàm animate chung: hủy animation cũ cùng nhãn; giảm chuyển động thì bỏ di chuyển, giữ mờ ngắn.
function fx(el, frames, opts = {}) {
  if (!el) return null;
  el.getAnimations().forEach(a => a.id === 'fx' && a.cancel());
  if (reduce()) {
    frames = frames.map(({ transform, translate, scale, rotate, ...rest }) => rest);
    const hasProp = frames.some(f => Object.keys(f).some(k => k !== 'offset' && k !== 'easing'));
    if (!hasProp) return null;
    opts = { ...opts, duration: Math.min(opts.duration ?? 200, 150), delay: 0, easing: 'ease' };
  }
  const a = el.animate(frames, opts);
  a.id = 'fx';
  return a;
}

// FLIP. Dùng: const before = snap(list); đổi dữ liệu; sau khi vẽ xong gọi flip(list, before).
// snap đo vị trí ĐANG THẤY (kể cả đang bay dở), nên bị ngắt giữa chừng vẫn không giật.
function snap(root) {
  const m = new Map();
  root.querySelectorAll('[data-fid]').forEach(el => m.set(el.dataset.fid, el.getBoundingClientRect()));
  return m;
}
function flip(root, before) {
  const els = [...root.querySelectorAll('[data-fid]')];
  els.forEach(el => el.getAnimations().forEach(a => a.id === 'fx' && a.cancel()));
  const now = els.map(el => el.getBoundingClientRect()); // đo hết trước
  els.forEach((el, i) => {                               // rồi mới ghi
    const a = before.get(el.dataset.fid), b = now[i];
    if (!a) {
      fx(el, [{ opacity: 0, transform: 'translateY(6px) scale(.97)' }, { opacity: 1, transform: 'none' }],
        { duration: 240, delay: 60, easing: ease('--ease-out'), fill: 'backwards' });
      return;
    }
    const dx = a.left - b.left, dy = a.top - b.top;
    if (dx || dy) fx(el, [{ transform: `translate(${dx}px, ${dy}px)` }, { transform: 'none' }],
      { duration: 360, easing: ease('--spring-soft') });
  });
}

// Xóa: mờ ra trước, xong mới đổi dữ liệu. Không chặn lần bấm sau (dùng mã lượt).
let turn = 0;
function exitThen(els, done) {
  const my = ++turn;
  const anims = els.map(el => fx(el, [{ opacity: 1 }, { opacity: 0, transform: 'translateX(24px)' }],
    { duration: 160, easing: ease('--ease-out'), fill: 'forwards' })).filter(Boolean);
  const go = () => { if (my === turn) done(); };
  anims.length ? Promise.all(anims.map(a => a.finished)).then(go, go) : go();
}

// Số chạy theo thời gian cố định, ghi thẳng vào phần tử.
function countTo(el, from, to, format, ms = 500) {
  cancelAnimationFrame(el._raf);
  if (reduce()) { el.textContent = format(to); return; }
  const t0 = performance.now();
  const step = now => {
    const p = Math.min(1, (now - t0) / ms), e = 1 - Math.pow(1 - p, 3);
    el.textContent = format(from + (to - from) * e);
    if (p < 1) el._raf = requestAnimationFrame(step);
  };
  el._raf = requestAnimationFrame(step);
}

// Mức 1: chỉ animate chữ có giá trị đổi. Gắn data-k (khóa) và data-v (giá trị).
const grabValues = root => new Map([...root.querySelectorAll('[data-k]')].map(el => [el.dataset.k, el.dataset.v]));
function playValues(root, before) {
  root.querySelectorAll('[data-k]').forEach(el => {
    if (before.get(el.dataset.k) !== el.dataset.v)
      fx(el, [{ opacity: 0, transform: 'translateY(5px)' }, { opacity: 1, transform: 'none' }],
        { duration: 220, easing: ease('--ease-out') });
  });
}

// Chuyển màn hình bằng View Transitions, có đường lùi.
function swapView(update) {
  if (!document.startViewTransition || reduce()) { update(); return; }
  document.startViewTransition(update);
}
```

Thời điểm gọi `flip` / `playValues` sau khi vẽ: React `useLayoutEffect`, Vue `nextTick`, Svelte `tick()`, JS thường thì ngay sau khi sửa DOM.