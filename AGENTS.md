# Hướng dẫn repo my-skills

Repo này là bộ skill Claude Code cá nhân, dùng cho mọi dự án trên mọi máy.
Nó vừa là một plugin marketplace (chứa skill tự viết), vừa có `install.ps1` để cài cả skill của người khác.

Mọi thay đổi làm ở repo này trên máy chính, rồi push lên GitHub (`khanhkiet00/my-skills`). Máy khác chỉ kéo về.

## Khái niệm

| Tầng | File | Vai trò |
|---|---|---|
| Marketplace | `.claude-plugin/marketplace.json` | Danh mục: có những plugin (nhóm) nào, nằm ở thư mục nào |
| Plugin = 1 nhóm | `plugins/<nhóm>/.claude-plugin/plugin.json` | Tên và `version` của nhóm |
| Skill | `plugins/<nhóm>/skills/<tên>/SKILL.md` | Hướng dẫn cho Claude |

- Tên gọi skill = `<tên plugin>:<name trong SKILL.md>`, ví dụ `/frontend:ux-nen-tang`.
- `skills/` chỉ đọc một tầng: `skills/<tên>/SKILL.md`. Không lồng thư mục bên trong. Muốn chia nhóm thì tạo plugin mới.
- Skill thường: mở phiên chỉ nạp `name` + `description`, phần thân chỉ nạp khi Claude gọi. Vì vậy `description` phải nói rõ "làm gì" và "dùng khi nào".
- Muốn luôn áp dụng mọi phiên: plugin cần hook `SessionStart` (như superpowers, ponytail), hoặc viết vào `~/.claude/CLAUDE.md`. Nhóm trong `install.ps1` chỉ là danh sách cài, không làm plugin luôn bật.

## Cấu trúc

```
.claude-plugin/marketplace.json          danh mục plugin tự viết
plugins/frontend/.claude-plugin/plugin.json
plugins/frontend/skills/ux-nen-tang/SKILL.md
plugins/frontend/skills/giao-dien-dep-muot/SKILL.md
plugins/writing/.claude-plugin/plugin.json
plugins/writing/skills/van-phong-viet/SKILL.md
install.ps1                              cài skill tự viết + của người khác, chia nhóm
```

Nhóm trong `install.ps1`: `core` (superpowers, ponytail, karpathy), `frontend` (frontend tự viết, taste-skill, hallmark, unslop, lucian-uxui), `agent` (harness), `writing` (humanizer, writing tự viết: van-phong-viet).

## Quy tắc bắt buộc

1. Sửa hoặc thêm skill trong một nhóm thì tăng `version` trong `plugin.json` của nhóm đó (1.0.0 → 1.0.1). Không tăng thì máy khác không nhận bản mới.
2. `name` của plugin trong `plugin.json` phải trùng `name` của nó trong `marketplace.json`. `name` trong `SKILL.md` nên trùng tên thư mục skill.
3. Trước khi commit: `claude plugin validate .` phải báo "Validation passed".
4. Skill của người khác: chỉ thêm dòng nguồn vào `install.ps1`, không chép code vào repo (để nhận cập nhật của tác giả). Ngoại lệ: repo không có `marketplace.json` thì chép vào `plugins/<nhóm>/skills/` và ghi link nguồn ở đầu `SKILL.md`.
5. `install.ps1` phải lưu UTF-8 có BOM, nếu không Windows PowerShell 5.1 hiển thị sai tiếng Việt.
6. Một plugin chỉ xuất hiện ở một nhóm trong `install.ps1`, nếu không sẽ bị cài hai lần và script báo lỗi nhầm.
7. Trước khi thêm, cài hoặc cập nhật bất kỳ plugin/skill nào: chạy skill `skill-audit` trên đúng commit sẽ cài; chỉ thêm khi kết luận AN TOÀN. Ghi commit đã audit vào chú thích cuối dòng trong `$catalog`.

## Việc 1: Thêm skill tự viết vào nhóm có sẵn

1. Tạo `plugins/<nhóm>/skills/<tên>/SKILL.md`:
   ```markdown
   ---
   name: ten-skill
   description: Skill làm gì. Dùng khi nào.
   ---

   Nội dung hướng dẫn...
   ```
   Có thể nhờ Claude dùng skill `skill-creator` để viết.
2. Tăng `version` trong `plugins/<nhóm>/.claude-plugin/plugin.json`.
3. `claude plugin validate .` → commit → push.

Máy khác: `.\install.ps1 -Update`

## Việc 2: Thêm plugin của người khác

1. Mở `.claude-plugin/marketplace.json` trong repo của họ, lấy:
   - `name` ngoài cùng = tên marketplace
   - `name` trong `plugins[]` = tên plugin
2. Thêm vào nhóm phù hợp trong `$catalog` của `install.ps1`:
   ```powershell
   @{ Repo = 'chủ/tên-repo'; Plugin = 'tên-plugin@tên-marketplace' }
   ```
3. Commit → push.

Máy khác: `git pull` rồi `.\install.ps1 -Groups <nhóm>` (plugin mới phải cài, `-Update` không cài plugin mới).

## Việc 3: Thêm nhóm mới (ví dụ `backend`)

1. Tạo `plugins/backend/.claude-plugin/plugin.json` (chép của frontend, đổi `name`, `description`, đặt `version` 1.0.0) và thư mục `plugins/backend/skills/`.
2. Thêm vào `plugins` trong `.claude-plugin/marketplace.json`:
   ```json
   { "name": "backend", "source": "./plugins/backend", "description": "..." }
   ```
3. Sửa `install.ps1` ba chỗ: thêm `'backend'` vào `ValidateSet`, vào `$Groups` mặc định, và thêm nhóm vào `$catalog`:
   ```powershell
   backend = @(
       @{ Repo = 'khanhkiet00/my-skills'; Plugin = 'backend@my-skills' }
   )
   ```
4. `claude plugin validate .` → commit → push.

Máy khác: `git pull` rồi `.\install.ps1 -Groups backend`

## Máy khác cần chạy gì

| Vừa làm gì | Máy khác chạy |
|---|---|
| Sửa/thêm skill tự viết trong nhóm có sẵn | `.\install.ps1 -Update` |
| Thêm plugin của người khác | `git pull` → `.\install.ps1` |
| Thêm nhóm mới | `git pull` → `.\install.ps1` |
| Tác giả khác ra bản mới | `.\install.ps1 -Update` |
| Máy mới hoàn toàn | `git clone https://github.com/khanhkiet00/my-skills` → `.\my-skills\install.ps1` |

Sau khi cài hoặc cập nhật, mở phiên Claude Code mới thì mới có hiệu lực.

## Lưu ý

- Repo private: máy khác phải đăng nhập GitHub thì `marketplace add` mới tải được.
- Skill tạo trong ứng dụng Claude (mục "Do bạn tạo") đi theo tài khoản. Sau khi cài plugin `frontend`, tắt bản trong ứng dụng để không trùng `ux-nen-tang`, `giao-dien-dep-muot`.
- `unslop` (0design/unslop-skill) kết nối một MCP server từ xa, chỉ đọc, mỗi phiên.
- Có nhiều repo cùng tên hallmark và unslop; repo này dùng `Nutlope/hallmark` và `0design/unslop-skill`.
- Chống trùng trong `install.ps1`, tự áp dụng cho mọi plugin thêm vào `$catalog` sau này (không cần sửa code):
  - Trước khi cài: đọc `claude plugin list`, plugin nào đã có cùng tên (bỏ phần `@marketplace`) thì bỏ qua. Vd đã có `superpowers@anthropic-plugin-directory` thì không cài `superpowers@claude-plugins-official`.
  - Sau khi cài: quét `SKILL.md` của mọi plugin đang bật và `~/.claude/skills`, báo vàng nếu một tên skill nằm ở từ 2 nguồn trở lên. Chỉ báo, không sửa: tự quyết tắt bản nào (`claude plugin disable <id>`).
  - Plugin cùng tên nhưng khác nguồn (vd nhiều repo tên `harness`): script KHÔNG cài, in khối vàng "CHÚ Ý" ghi rõ nguồn muốn cài và nguồn đang có, rồi liệt kê lại ở mục "CẦN KIỂM TRA" cuối cùng. Cùng một plugin thì bỏ qua; khác nhau và muốn dùng bản trong `$catalog` thì chạy `.\install.ps1 -Replace <tên>` (nhiều tên: `-Replace harness,unslop`): script gỡ bản đang có rồi cài bản trong danh sách. Không cài song song hai plugin cùng tên được vì skill cùng tiền tố `<tên>:` sẽ đè nhau; muốn giữ cả hai thì phải có một bên đổi tên plugin.
  - Trên máy chính, superpowers luôn hiện mục "CẦN KIỂM TRA" vì bản đang có cài từ ứng dụng (`anthropic-plugin-directory`, repo gốc `obra/superpowers`): cùng một plugin, không cần làm gì.
  - Giới hạn: không thấy skill "Do bạn tạo" trong ứng dụng (kiểm tra tay).
- File trên máy: `~/.claude/plugins/known_marketplaces.json` (marketplace đã thêm), `installed_plugins.json` (plugin đã cài), `cache/` (bản sao plugin theo version), `~/.claude/settings.json` → `enabledPlugins`.
- Xem lệnh: `claude plugin --help`, `claude plugin marketplace --help`.
