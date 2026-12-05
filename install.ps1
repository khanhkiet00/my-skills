# Cài (hoặc cập nhật) toàn bộ bộ skill lên máy này, phạm vi user = mọi dự án.
#   .\install.ps1                      cài tất cả các nhóm
#   .\install.ps1 -Groups frontend     chỉ cài nhóm frontend
#   .\install.ps1 -Update              kéo bản mới nhất của mọi thứ đã liệt kê
param(
    [ValidateSet('core', 'frontend', 'agent')]
    [string[]]$Groups = @('core', 'frontend', 'agent'),
    [switch]$Update
)

# Mỗi dòng: repo GitHub chứa marketplace  +  tên-plugin@tên-marketplace
$catalog = [ordered]@{
    # Luôn bật mọi phiên (các plugin này tự nạp qua hook)
    core     = @(
        @{ Repo = 'anthropics/claude-plugins-official';  Plugin = 'superpowers@claude-plugins-official' }
        @{ Repo = 'DietrichGebert/ponytail';             Plugin = 'ponytail@ponytail' }
        @{ Repo = 'forrestchang/andrej-karpathy-skills'; Plugin = 'andrej-karpathy-skills@karpathy-skills' }
    )
    # Giao diện: Claude tự gọi khi làm frontend
    frontend = @(
        @{ Repo = 'khanhkiet00/my-skills';  Plugin = 'frontend@my-skills' }      # skill tự viết
        @{ Repo = 'Leonxlnx/taste-skill';   Plugin = 'taste-skill@taste-skill' }
        @{ Repo = 'Nutlope/hallmark';       Plugin = 'hallmark@hallmark' }
        @{ Repo = '0design/unslop-skill';   Plugin = 'unslop@unslop' }
    )
    # Thiết kế đội agent và sinh skill
    agent    = @(
        @{ Repo = 'revfactory/harness';     Plugin = 'harness@harness-marketplace' }
    )
}

if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
    Write-Error 'Không tìm thấy lệnh "claude". Cài Claude Code CLI trước.'
    exit 1
}

if ($Update) { claude plugin marketplace update }

$failed = @()
foreach ($group in $Groups) {
    Write-Host "`n== Nhóm $group ==" -ForegroundColor Cyan
    foreach ($item in $catalog[$group]) {
        if ($Update) {
            claude plugin update $item.Plugin
        } else {
            # Marketplace đã có thì lệnh add chỉ báo trùng, không hỏng gì
            claude plugin marketplace add $item.Repo
            claude plugin install $item.Plugin --scope user
        }
        if ($LASTEXITCODE -ne 0) { $failed += $item.Plugin }
    }
}

if ($failed) {
    Write-Host "`nCó lỗi ở: $($failed -join ', ')" -ForegroundColor Yellow
} else {
    Write-Host "`nXong. Mở phiên Claude Code mới để dùng." -ForegroundColor Green
}
