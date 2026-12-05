---
name: "ux-nen-tang"
description: "Nguyên tắc UX bắt buộc cho mọi dự án có giao diện: tooltip, tối ưu luồng thao tác, bàn phím, truy cập, lớp z, responsive, checklist. Dùng khi thiết kế, review hoặc viết handoff giao diện."
---

# UX nền tảng (áp dụng mọi dự án)

Skill này chỉ chứa nguyên tắc **chung**. Phần **riêng từng dự án** (màu, font, khung, hình minh họa, animation, hành vi đã được duyệt) nằm trong tài liệu của dự án đó, mặc định `docs/ui-ux-guidelines.md`.

## 0. Cách dùng

1. Đọc `docs/ui-ux-guidelines.md` của dự án (nếu chưa có: tạo từ code hiện tại — màu, khung, font, component, hành vi đã duyệt — rồi ghi lại). Phần riêng của dự án thắng phần chung khi mâu thuẫn về thẩm mỹ; phần chung thắng khi liên quan truy cập, an toàn dữ liệu, bàn phím.
2. Mọi handoff giao diện phải có: mục tooltip, mục rà UX cho phần bị đụng tới, và checklist mục 9.
3. Khi chủ dự án duyệt một quyết định giao diện mới, cập nhật đúng mục trong `docs/ui-ux-guidelines.md` (không viết lại cả file).
4. Giao diện do chủ dự án tự thiết kế: chỉ bổ sung, không thiết kế lại nếu không được yêu cầu.

## 1. Tối ưu UX — cách rà một màn hình

Với mỗi phần giao diện mới hoặc bị sửa, trả lời và ghi vào handoff:
- **Việc chính** của người dùng trên màn hình này là gì? Phần phụ có đẩy việc chính xuống dưới màn hình không? → Thu gọn phần phụ, tự thu gọn khi người dùng bắt đầu việc chính, nhớ trạng thái.
- **Số bước** để hoàn thành việc chính; bớt được bước nào? (giá trị mặc định hợp lý, nhớ giá trị lần trước cho trường ít đổi, tự điền từ dữ liệu có sẵn).
- **Thứ tự trường** theo mức hay dùng, không theo cấu trúc kỹ thuật.
- **Chữ trên giao diện** là ngôn ngữ người dùng, không thuật ngữ kỹ thuật (không tên cột DB, số hàng, tên API).
- **Trạng thái rõ ràng:** đang lưu / đã lưu / lỗi; đã nhập bao nhiêu; cái gì chưa xong.
- **Tóm tắt khi thu gọn:** dùng thẻ (chip) xuống dòng được, không cắt chữ.
- **Không phá thao tác:** không tự xóa chữ người dùng đang gõ, không tự chọn thay họ, không đổi bố cục lúc họ đang thao tác (layout shift).
- Hành động phá hủy có xác nhận hoặc khôi phục được (thùng rác, hoàn tác).
- Chặn gửi chồng cho hành động bất đồng bộ (bấm nhanh hai lần, Enter liên tiếp).

## 2. Tooltip (bắt buộc)

- Có tooltip cho: nút chỉ có icon, nút có hậu quả (xóa, lưu, xuất), ô có cách dùng đặc biệt (phím tắt, gõ tự do), nhãn/trạng thái viết tắt, giá trị được tự điền.
- Component riêng (không thêm thư viện nếu tự viết được gọn):
  - Hiện khi rê chuột (trễ ~400 ms) **và** khi focus bàn phím; ẩn khi rời chuột, blur, `Esc`.
  - `role="tooltip"`, phần tử gốc có `aria-describedby`.
  - Render qua portal vào `body` (không bị `overflow-hidden` cắt), tự lật khi sát mép, không tràn màn hình.
  - Không che danh sách gợi ý/menu đang mở; không hiện cho ô đang mở danh sách.
  - Câu ngắn ≤ 80 ký tự, nói **cái gì xảy ra / cách dùng**, có thể kèm `<kbd>` phím tắt.
  - Thiết bị cảm ứng: không bắt buộc hiện; thông tin quan trọng không được chỉ nằm trong tooltip.
- **Gắn tooltip vào chính phần tử** người dùng đang nhìn: nút, nhãn, tiêu đề cột, nhãn trạng thái, con số. **Không** đặt biểu tượng (?) hay (i) riêng để chứa giải thích. Phần tử chữ có tooltip đổi con trỏ thành `help` khi rê chuột; không thêm dấu hiệu nào hiện sẵn.
- Nhãn hoặc tiêu đề cột không đi kèm ô nhập thì phần tử chữ nhận được focus (`tabIndex=0`) để người dùng bàn phím đọc được. Nhãn của ô nhập thì gắn câu giải thích vào `aria-describedby` của ô.
- Nút đang mờ (không bấm được) vẫn phải hiện tooltip nói **vì sao** mờ. Phần tử `disabled` không nhận sự kiện chuột, nên dùng `aria-disabled` kèm chặn bấm, hoặc bọc nút trong một phần tử nhận hover và focus.
- Không dùng thuộc tính `title=` thay tooltip. Tooltip không thay `aria-label`.
- Kiểu (màu, bo góc, cỡ chữ) theo tài liệu riêng của dự án. Dự án chưa quy định thì dùng mặc định: hộp nền tối gần đen, chữ sáng cỡ nhỏ, bo góc nhỏ, có mũi tên nhỏ chỉ vào phần tử, rộng tối đa khoảng 280 px.

## 3. Bàn phím

- Việc chính làm được **hoàn toàn bằng bàn phím**.
- Thứ tự Tab theo luồng làm việc; Enter trong form nhiều ô → sang ô kế; ô cuối → hoàn tất và đưa focus về việc chính.
- Combobox/ô gợi ý: ↓/↑ di chuyển, Enter chọn, Esc đóng; danh sách cuộn theo dòng sáng; không đổi kích thước dòng khi sáng (giữ chỗ chữ đậm); chuột và phím chung một dòng sáng; nếu cho gõ tự do thì không tự chọn dòng đầu.
- Ô số: ↑/↓ tăng giảm, có giới hạn.
- Focus luôn nhìn thấy rõ.

## 4. Khả năng truy cập

- Hình trang trí: `aria-hidden="true"`, không focus, `pointer-events: none`.
- Nút chỉ có icon có `aria-label`. Thông báo trạng thái trong `aria-live="polite"`.
- Tương phản chữ đủ; hiệu ứng không làm mờ chữ.
- `prefers-reduced-motion: reduce` → tắt animation trang trí; chức năng đủ.

## 5. Lớp z và stacking context

- Menu/gợi ý/tooltip/hộp thoại phải nổi trên mọi khối phía sau. Tooltip, hộp thoại dùng portal.
- Không để lại `transform`/`filter`/`opacity<1`/`will-change` cố định trên khối chứa menu (animation xuất hiện dùng fill-mode `backwards`). Viền/ánh sáng động vẽ bằng pseudo-element.
- Khối chứa menu đặt `z-index` cao hơn khối nằm sau nó trong DOM.
- Sau mọi thay đổi hiệu ứng: kiểm tra lại mọi menu/gợi ý.

## 6. Animation (kỷ luật chung)

- Chỉ animate `transform`, `opacity` (hoặc biến CSS khai báo bằng `@property`). Không long task > 50 ms.
- Trang trí chậm, nhẹ, không nhấp nháy, không chặn thao tác; cấu hình xác định (không ngẫu nhiên mỗi lần render); dừng khi tab ẩn.
- Hiệu ứng phản hồi (ăn mừng, nháy dòng) chạy một lần mỗi sự kiện thành công, không chạy khi lỗi, không chạy khi khôi phục dữ liệu.
- Không dùng `transition` cho phản hồi phải tức thì (dòng sáng khi dùng phím).

## 7. Responsive và in

- Kiểm tra 375 / 768 / 1280 / 1920 px; không cuộn ngang trang (bảng được cuộn ngang trong khung).
- Form: 1 cột điện thoại, 2 cột tablet, 3 cột màn rộng khi nhiều ô.
- Trang trí ẩn khi in.

## 8. Lưu trạng thái phía trình duyệt

- `localStorage` chỉ cho tiện ích cá nhân (nháp, giá trị lần trước, mở/thu); bọc `try/catch`; dữ liệu hỏng → bỏ qua êm. Dữ liệu dùng chung/cần bền → lưu phía máy chủ.

## 9. Checklist nghiệm thu giao diện (đưa vào mọi handoff)

1. Việc chính làm được bằng bàn phím từ đầu đến cuối.
2. Menu/gợi ý không bị che, không giật.
3. Tooltip: rê chuột, Tab tới, Esc đúng; không bị cắt; có `aria-describedby`; gắn thẳng vào phần tử, không còn biểu tượng (?) riêng; nút đang mờ vẫn hiện tooltip.
4. Reduced motion: tắt hiệu ứng, chức năng đủ.
5. 375 px: không cuộn ngang, không vỡ bố cục.
6. In: không trang trí.
7. Không long task > 50 ms.
8. Ảnh chụp trước/sau (desktop + mobile) trong ghi chép.
9. `docs/ui-ux-guidelines.md` của dự án đã cập nhật nếu có quyết định giao diện mới.