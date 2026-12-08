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
| | lucian-uxui | Seokwoooo/lucian-uxui |
| agent | harness | revfactory/harness |
| writing | humanizer | blader/humanizer |
| | writing (tự viết) | repo này, `plugins/writing` (skill van-phong-viet) |

Skill của người khác không chép vào đây, chỉ ghi nguồn trong `install.ps1` để luôn nhận bản mới của tác giả.

## Thêm skill, thêm nhóm, cập nhật

Xem [AGENTS.md](AGENTS.md). Claude Code tự đọc file này (qua `CLAUDE.md`) mỗi khi mở phiên trong repo này.
