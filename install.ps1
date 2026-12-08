# Cài (hoặc cập nhật) toàn bộ bộ skill lên máy này, phạm vi user = mọi dự án.
#   .\install.ps1                      cài tất cả các nhóm
#   .\install.ps1 -Groups frontend     chỉ cài nhóm frontend
#   .\install.ps1 -Update              kéo bản mới nhất của mọi thứ đã liệt kê
#   .\install.ps1 -Replace harness     gỡ plugin cùng tên từ nguồn khác, cài bản trong danh sách này
param(
    [ValidateSet('core', 'frontend', 'agent', 'writing')]
    [string[]]$Groups = @('core', 'frontend', 'agent', 'writing'),
    [switch]$Update,
    [string[]]$Replace = @()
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
        @{ Repo = 'Seokwoooo/lucian-uxui';  Plugin = 'lucian-uxui@lucian-uxui' }
    )
    # Thiết kế đội agent và sinh skill
    agent    = @(
        @{ Repo = 'revfactory/harness';     Plugin = 'harness@harness-marketplace' }
    )
    # Viết lách: Claude tự gọi khi sửa văn bản
    writing  = @(
        @{ Repo = 'blader/humanizer';       Plugin = 'humanizer@humanizer' }     # audit an toàn @ a32f244
        @{ Repo = 'khanhkiet00/my-skills';  Plugin = 'writing@my-skills' }       # tự viết: van-phong-viet
    )
}

if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
    Write-Error 'Không tìm thấy lệnh "claude". Cài Claude Code CLI trước.'
    exit 1
}

if ($Update) { claude plugin marketplace update }

# Plugin đã cài, theo tên (bỏ phần @marketplace): cùng plugin có thể đã cài từ marketplace khác,
# vd superpowers@anthropic-plugin-directory. Cài thêm bản thứ hai sẽ nạp skill và hook hai lần.
$installed = @{}
((claude plugin list --json) -join "`n" | ConvertFrom-Json) | ForEach-Object {
    $installed[($_.id -split '@')[0]] = $_.id
}
# Tên marketplace -> repo GitHub, để biết plugin đã cài đến từ đâu
$marketRepo = @{}
((claude plugin marketplace list --json) -join "`n" | ConvertFrom-Json) | ForEach-Object {
    $marketRepo[$_.name] = $_.repo
}

$failed = @()
$conflicts = @()
foreach ($group in $Groups) {
    Write-Host "`n== Nhóm $group ==" -ForegroundColor Cyan
    foreach ($item in $catalog[$group]) {
        $name = ($item.Plugin -split '@')[0]
        $existing = $installed[$name]
        if ($Update) {
            if (-not $existing) { Write-Host "Bỏ qua $name`: chưa cài"; continue }
            claude plugin update $existing
        } elseif ($existing -eq $item.Plugin) {
            Write-Host "Đã có $existing (đúng nguồn $($item.Repo)), bỏ qua." -ForegroundColor DarkGray
            continue
        } elseif ($existing -and $Replace -notcontains $name) {
            $existingMarket = ($existing -split '@')[1]
            $existingRepo = $marketRepo[$existingMarket]
            if (-not $existingRepo) { $existingRepo = 'không rõ (cài từ ứng dụng hoặc marketplace đã gỡ)' }
            Write-Host ""
            Write-Host "CHÚ Ý: KHÔNG cài $($item.Plugin) vì máy đã có plugin cùng tên '$name' từ nguồn KHÁC." -ForegroundColor Yellow
            Write-Host "   Muốn cài : $($item.Plugin)   <- $($item.Repo)" -ForegroundColor Yellow
            Write-Host "   Đang có  : $existing   <- $existingRepo" -ForegroundColor Yellow
            Write-Host "   Cùng một plugin (vd bản cài từ ứng dụng)? Không cần làm gì." -ForegroundColor Yellow
            Write-Host "   Khác nhau và muốn dùng bản trong danh sách? Chạy lại với:" -ForegroundColor Yellow
            Write-Host "      .\install.ps1 -Replace $name" -ForegroundColor Yellow
            Write-Host "   (Không cài song song được: cả hai cùng tên '$name', skill sẽ đè nhau.)" -ForegroundColor Yellow
            $conflicts += "$($item.Plugin) (đang có $existing)"
            continue
        } else {
            if ($existing) {
                Write-Host "Thay $existing bằng $($item.Plugin) (theo -Replace)" -ForegroundColor Magenta
                claude plugin uninstall $existing
                if ($LASTEXITCODE -ne 0) { $failed += "gỡ $existing"; continue }
            }
            # Marketplace đã có thì lệnh add chỉ báo trùng, không hỏng gì
            claude plugin marketplace add $item.Repo
            claude plugin install $item.Plugin --scope user
        }
        if ($LASTEXITCODE -ne 0) { $failed += $item.Plugin }
    }
}

# Cảnh báo skill trùng tên giữa các plugin đang bật và ~/.claude/skills (chỉ báo, không sửa gì).
# shortcut: không thấy được skill "Do bạn tạo" trong ứng dụng; cần thì kiểm tra tay trên trang plugin.
$owners = @{}
$sources = @(((claude plugin list --json) -join "`n" | ConvertFrom-Json) |
    Where-Object enabled | ForEach-Object { @{ Name = $_.id; Path = $_.installPath } })
foreach ($src in $sources) {
    if (-not (Test-Path $src.Path)) { continue }
    Get-ChildItem $src.Path -Recurse -Filter SKILL.md -ErrorAction SilentlyContinue |
        ForEach-Object { $_.Directory.Name } | Sort-Object -Unique |
        ForEach-Object { $owners[$_] = @($owners[$_]) + $src.Name | Where-Object { $_ } }
}
# ~/.claude/skills: duyệt từng thư mục con thay vì -Recurse, vì skill cài bằng "npx skills add"
# là symlink và Windows PowerShell 5.1 không đi vào symlink khi -Recurse.
$userSkills = Join-Path $env:USERPROFILE '.claude\skills'
if (Test-Path $userSkills) {
    Get-ChildItem $userSkills -Directory | Where-Object { Test-Path (Join-Path $_.FullName 'SKILL.md') } |
        ForEach-Object { $owners[$_.Name] = @($owners[$_.Name]) + '~/.claude/skills' | Where-Object { $_ } }
}
$dupes = $owners.GetEnumerator() | Where-Object { $_.Value.Count -gt 1 }
foreach ($d in $dupes) {
    Write-Host "Skill '$($d.Key)' trùng ở: $($d.Value -join ', ')" -ForegroundColor Yellow
}

if ($conflicts) {
    Write-Host "`nCẦN KIỂM TRA - bị bỏ qua vì trùng tên với plugin từ nguồn khác (xem chi tiết ở trên):" -ForegroundColor Yellow
    $conflicts | ForEach-Object { Write-Host "   - $_" -ForegroundColor Yellow }
}
if ($failed) {
    Write-Host "`nCó lỗi ở: $($failed -join ', ')" -ForegroundColor Yellow
} elseif (-not $conflicts) {
    Write-Host "`nXong. Mở phiên Claude Code mới để dùng." -ForegroundColor Green
}
