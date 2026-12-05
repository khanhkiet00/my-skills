# my-skills

Bộ skill Claude Code cá nhân, dùng cho mọi dự án trên mọi máy.

## Cài trên máy mới

```powershell
git clone https://github.com/khanhkiet00/my-skills
.\my-skills\install.ps1
```

Chỉ cài một nhóm: `.\install.ps1 -Groups frontend`
Cập nhật tất cả: `.\install.ps1 -Update`

## Các nhóm

| Nhóm | Plugin | Nguồn |
|---|---|---|
| core (luôn bật) | superpowers | anthropics/claude-plugins-official |
| | ponytail | DietrichGebert/ponytail |
| | andrej-karpathy-skills | forrestchang/andrej-karpathy-skills |
| frontend | frontend (tự viết) | repo này, `plugins/frontend` |
| | taste-skill | Leonxlnx/taste-skill |
| | hallmark | Nutlope/hallmark |
| | unslop | 0design/unslop-skill (kèm MCP server từ xa) |
| agent | harness | revfactory/harness |

Skill của người khác không chép vào đây, chỉ ghi nguồn trong `install.ps1` để luôn nhận bản mới của tác giả.

## Cấu trúc

```
.claude-plugin/marketplace.json     danh sách plugin tự viết trong repo này
plugins/<nhóm>/.claude-plugin/plugin.json
plugins/<nhóm>/skills/<tên-skill>/SKILL.md
install.ps1                         cài skill tự viết + skill của người khác
```

## Thêm skill tự viết

1. Tạo `plugins/<nhóm>/skills/<tên>/SKILL.md` (frontmatter có `name`, `description`).
2. Tăng `version` trong `plugins/<nhóm>/.claude-plugin/plugin.json`.
3. Nhóm mới: tạo thư mục `plugins/<nhóm>/` có `plugin.json`, thêm một dòng vào `marketplace.json` và vào `$catalog` trong `install.ps1`.
4. Kiểm tra: `claude plugin validate .`, rồi push.

## Thêm skill của người khác

Thêm một dòng `@{ Repo = '<chủ>/<repo>'; Plugin = '<plugin>@<marketplace>' }` vào nhóm phù hợp trong `install.ps1`.
Tên `<plugin>` và `<marketplace>` lấy từ file `.claude-plugin/marketplace.json` trong repo đó.
