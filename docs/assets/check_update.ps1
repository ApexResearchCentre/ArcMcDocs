# ==================================================
# 基本設定（倉庫、超時、自訂下載頁、測試模式）
# ==================================================
$GITHUB_REPO = "ApexResearchCentre/ArcMinecraft"
$TIMEOUT_SEC = 8
$CUSTOM_URL  = "https://mc.arc.ac.cn/download"
$TEST_MODE   = $false

# Amber CRT visual settings. The 30-frame loop runs at 10 FPS (3 seconds).
# 琥珀色 CRT 視覺動畫設定與執行期狀態變數
$ANIMATION_ENABLED = $true
$ANIMATION_FPS     = 10
$ANIMATION_FRAMES  = 30
$BOOT_DURATION_MS  = 2000
$AUTO_MAXIMIZE_WINDOW = $true
$script:BootSequencePlayed = $false
$script:VTAvailable = $false
$script:ANIMATION_RUNTIME_ENABLED = $false
$script:VTOutputHandle = [IntPtr]::Zero
$script:VTOriginalMode = [uint32]0

# 路徑與 API 設定（以腳本所在資料夾作為當前實例目錄）
$CURRENT_VER_DIR = $PSScriptRoot
$LAST_RUN_FILE   = Join-Path $CURRENT_VER_DIR ".last_check"
$LANG_FILE       = Join-Path $CURRENT_VER_DIR ".arc_lang"
$API_URL         = "https://api.github.com/repos/$GITHUB_REPO/releases/latest"

# 強制使用 TLS 1.2，並將主控台輸出設為 UTF-8
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# 大型 ASCII Logo（Full 排版模式顯示）
$LOGO = @(
    '  █████╗ ██████╗  ██████╗    ███████╗███████╗██████╗ ██╗   ██╗███████╗██████╗ '
    ' ██╔══██╗██╔══██╗██╔════╝    ██╔════╝██╔════╝██╔══██╗██║   ██║██╔════╝██╔══██╗'
    ' ███████║██████╔╝██║         ███████╗█████╗  ██████╔╝██║   ██║█████╗  ██████╔╝'
    ' ██╔══██║██╔══██╗██║         ╚════██║██╔══╝  ██╔══██╗╚██╗ ██╔╝██╔══╝  ██╔══██╗'
    ' ██║  ██║██║  ██║╚██████╗    ███████║███████╗██║  ██║ ╚████╔╝ ███████╗██║  ██║'
    ' ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝    ╚══════╝╚══════╝╚═╝  ╚═╝  ╚═══╝  ╚══════╝╚═╝  ╚═╝'
)

# 多語言文案字典（簡體中文 / 繁體中文 / 英文）
$I18N = @{
    zh_CN = @{
        Hint         = "↑/↓ 选择   Enter 确认   Esc 跳过"
        ImportTitle  = "首次启动：是否从旧整合包导入设置？"
        ImportSub    = "将复制游戏设置、光影设置与存档"
        SkipImport   = "跳过，不导入"
        ShaderTag    = "光影设置"
        SavesTag     = "存档"
        ImportDone   = "导入完成："
        ImportNone   = "所选文件夹中未找到可导入的设置文件。"
        ResourcePackErrorTitle = "无法固定资源包顺序"
        ResourcePackError = "写入 options.txt 失败，已中止启动：{0}"
        ShaderCount  = "shaderpacks\*.txt（共 {0} 个光影设置）"
        SavesCount   = "存档（共 {0} 项）"
        DeleteTitle  = "迁移完成：是否将旧整合包移至回收站？"
        DeleteSub    = "旧整合包将可从回收站还原"
        DeleteYes    = "移至回收站"
        DeleteNo     = "保留旧整合包"
        DeleteDone   = "旧整合包已移至回收站。"
        DeleteFailed = "无法将旧整合包移至回收站：{0}"
        UpdateTitle  = "发现新版本！"
        UpdateVer    = "最新版本：{0}"
        UpdateTime   = "发布时间：{0}"
        UpdateTest   = "[测试模式]"
        UpdateYes    = "立即前往下载"
        UpdateNo     = "暂不更新，直接启动"
    }
    zh_TW = @{
        Hint         = "↑/↓ 選擇   Enter 確認   Esc 跳過"
        ImportTitle  = "首次啟動：是否從舊整合包匯入設定？"
        ImportSub    = "將複製遊戲設定、光影設定與存檔"
        SkipImport   = "跳過，不匯入"
        ShaderTag    = "光影設定"
        SavesTag     = "存檔"
        ImportDone   = "匯入完成："
        ImportNone   = "所選資料夾中未找到可匯入的設定檔。"
        ResourcePackErrorTitle = "無法固定資源包順序"
        ResourcePackError = "寫入 options.txt 失敗，已中止啟動：{0}"
        ShaderCount  = "shaderpacks\*.txt（共 {0} 個光影設定）"
        SavesCount   = "存檔（共 {0} 項）"
        DeleteTitle  = "遷移完成：是否將舊整合包移至回收筒？"
        DeleteSub    = "舊整合包之後仍可從回收筒還原"
        DeleteYes    = "移至回收筒"
        DeleteNo     = "保留舊整合包"
        DeleteDone   = "舊整合包已移至回收筒。"
        DeleteFailed = "無法將舊整合包移至回收筒：{0}"
        UpdateTitle  = "發現新版本！"
        UpdateVer    = "最新版本：{0}"
        UpdateTime   = "發佈時間：{0}"
        UpdateTest   = "[測試模式]"
        UpdateYes    = "立即前往下載"
        UpdateNo     = "暫不更新，直接啟動"
    }
    en = @{
        Hint         = "Up/Down Select   Enter Confirm   Esc Skip"
        ImportTitle  = "First Launch: Import settings from an old modpack?"
        ImportSub    = "Copies game settings, shader settings, and saves"
        SkipImport   = "Skip import"
        ShaderTag    = "Shaders"
        SavesTag     = "Saves"
        ImportDone   = "Imported:"
        ImportNone   = "No settings files found in the selected folder."
        ResourcePackErrorTitle = "Could Not Set Resource Pack Order"
        ResourcePackError = "Failed to update options.txt. Launch was stopped: {0}"
        ShaderCount  = "shaderpacks\*.txt ({0} shader configs)"
        SavesCount   = "Saves ({0} items)"
        DeleteTitle  = "Migration complete: Move the old modpack to the Recycle Bin?"
        DeleteSub    = "The old modpack can be restored from the Recycle Bin"
        DeleteYes    = "Move to Recycle Bin"
        DeleteNo     = "Keep old modpack"
        DeleteDone   = "The old modpack was moved to the Recycle Bin."
        DeleteFailed = "Could not move the old modpack to the Recycle Bin: {0}"
        UpdateTitle  = "New Version Available!"
        UpdateVer    = "Latest Version: {0}"
        UpdateTime   = "Published At:   {0}"
        UpdateTest   = "[TEST MODE]"
        UpdateYes    = "Open download page"
        UpdateNo     = "Skip and launch game"
    }
}

# 取得目前終端機視窗寬高（最小防呆為 12x5）
function Get-TerminalSize {
    $width = 80
    $height = 24
    try {
        $width = [Console]::WindowWidth
        $height = [Console]::WindowHeight
    } catch {
        try {
            $window = $Host.UI.RawUI.WindowSize
            $width = $window.Width
            $height = $window.Height
        } catch {}
    }

    if ($width -lt 12) { $width = 12 }
    if ($height -lt 5) { $height = 5 }
    return [pscustomobject]@{ Width = [int]$width; Height = [int]$height }
}

# 計算單一 Unicode 字碼點在終端機佔用的欄寬（0 / 1 / 2）
function Get-CellWidthForCodePoint {
    param([int]$CodePoint)

    # Combining marks occupy no additional terminal cell.
    if (($CodePoint -ge 0x0300 -and $CodePoint -le 0x036F) -or
        ($CodePoint -ge 0x1AB0 -and $CodePoint -le 0x1AFF) -or
        ($CodePoint -ge 0x1DC0 -and $CodePoint -le 0x1DFF) -or
        ($CodePoint -ge 0x20D0 -and $CodePoint -le 0x20FF) -or
        ($CodePoint -ge 0xFE20 -and $CodePoint -le 0xFE2F)) {
        return 0
    }

    # Approximate wcwidth for CJK/full-width characters used in menu text.
    if (($CodePoint -ge 0x1100 -and $CodePoint -le 0x11FF) -or
        ($CodePoint -ge 0x2E80 -and $CodePoint -le 0xA4CF) -or
        ($CodePoint -ge 0xAC00 -and $CodePoint -le 0xD7A3) -or
        ($CodePoint -ge 0xF900 -and $CodePoint -le 0xFAFF) -or
        ($CodePoint -ge 0xFE10 -and $CodePoint -le 0xFE6F) -or
        ($CodePoint -ge 0xFF00 -and $CodePoint -le 0xFF60) -or
        ($CodePoint -ge 0xFFE0 -and $CodePoint -le 0xFFE6) -or
        ($CodePoint -ge 0x20000 -and $CodePoint -le 0x3FFFD)) {
        return 2
    }

    return 1
}

# 計算整串文字的終端機顯示寬度（支援代理對字元）
function Get-DisplayWidth {
    param([string]$Text)

    if ([string]::IsNullOrEmpty($Text)) { return 0 }
    $cells = 0
    for ($i = 0; $i -lt $Text.Length; $i++) {
        $codePoint = [int][char]$Text[$i]
        if ([char]::IsHighSurrogate($Text[$i]) -and ($i + 1) -lt $Text.Length -and [char]::IsLowSurrogate($Text[$i + 1])) {
            $codePoint = [char]::ConvertToUtf32($Text[$i], $Text[$i + 1])
            $i++
        }
        $cells += Get-CellWidthForCodePoint -CodePoint $codePoint
    }
    return $cells
}

# 依最大欄寬截斷文字，避免超出終端機寬度導致換行錯位
function Limit-DisplayText {
    param(
        [string]$Text,
        [int]$MaxCells
    )

    if ([string]::IsNullOrEmpty($Text) -or $MaxCells -le 0) { return "" }
    $builder = New-Object System.Text.StringBuilder
    $cells = 0

    for ($i = 0; $i -lt $Text.Length; $i++) {
        $start = $i
        $length = 1
        $codePoint = [int][char]$Text[$i]
        if ([char]::IsHighSurrogate($Text[$i]) -and ($i + 1) -lt $Text.Length -and [char]::IsLowSurrogate($Text[$i + 1])) {
            $codePoint = [char]::ConvertToUtf32($Text[$i], $Text[$i + 1])
            $length = 2
        }

        $charCells = Get-CellWidthForCodePoint -CodePoint $codePoint
        if (($cells + $charCells) -gt $MaxCells) { break }
        [void]$builder.Append($Text.Substring($start, $length))
        $cells += $charCells
        $i += ($length - 1)
    }

    return $builder.ToString()
}

# 將文字截斷並向右補空白至指定欄寬
function Pad-DisplayText {
    param(
        [string]$Text,
        [int]$Width
    )

    if ($Width -le 0) { return "" }
    $fitted = Limit-DisplayText -Text $Text -MaxCells $Width
    $used = Get-DisplayWidth -Text $fitted
    if ($used -lt $Width) { $fitted += (" " * ($Width - $used)) }
    return $fitted
}

# 在指定座標輸出文字（不支援 VT 時的後備繪製方式）
function Write-ConsoleAt {
    param(
        [int]$X,
        [int]$Y,
        [string]$Text,
        [ConsoleColor]$ForegroundColor = [ConsoleColor]::Gray,
        [ConsoleColor]$BackgroundColor = [ConsoleColor]::Black,
        [switch]$UseBackground
    )

    if ([string]::IsNullOrEmpty($Text)) { return }
    $size = Get-TerminalSize
    if ($X -lt 0 -or $Y -lt 0 -or $Y -ge $size.Height -or $X -ge ($size.Width - 1)) { return }

    $maxCells = $size.Width - $X - 1
    $textToWrite = Limit-DisplayText -Text $Text -MaxCells $maxCells
    if ([string]::IsNullOrEmpty($textToWrite)) { return }

    $oldForeground = [Console]::ForegroundColor
    $oldBackground = [Console]::BackgroundColor
    try {
        [Console]::SetCursorPosition($X, $Y)
        [Console]::ForegroundColor = $ForegroundColor
        if ($UseBackground) { [Console]::BackgroundColor = $BackgroundColor }
        [Console]::Write($textToWrite)
    } catch {
        # Some embedded hosts do not expose cursor positioning; normal console use is unaffected.
    } finally {
        try {
            [Console]::ForegroundColor = $oldForeground
            [Console]::BackgroundColor = $oldBackground
        } catch {}
    }
}

# 清空畫面並將背景色重設為黑色
function Clear-ConsoleScreen {
    try {
        [Console]::BackgroundColor = [ConsoleColor]::Black
        [Console]::Clear()
        [Console]::SetCursorPosition(0, 0)
    } catch {
        Clear-Host
    }
}

# 依終端機寬高動態計算 Full / Compact / Tiny 三種排版座標
function Get-MenuLayout {
    param(
        [int]$Width,
        [int]$Height,
        [string]$Subtitle,
        [int]$ItemCount
    )

    $subtitleLines = @()
    if (-not [string]::IsNullOrWhiteSpace($Subtitle)) {
        $subtitleLines = @($Subtitle -split '\r?\n' | Select-Object -First 3)
    }

    $minimumRows = [Math]::Max(1, [Math]::Min(3, $ItemCount))
    $fullRequired = 15 + 1 + $subtitleLines.Count + 1 + $minimumRows + 3
    $compactRequired = 8 + 1 + $subtitleLines.Count + 1 + $minimumRows + 3

    if ($Width -ge 84 -and $Height -ge $fullRequired) {
        $mode = "Full"
        # On taller terminals, move the menu block down to use the available
        # vertical space while keeping the logo in a quiet upper position.
        $titleY = [Math]::Max(15, [int][Math]::Floor($Height * 0.48))
    } elseif ($Width -ge 44 -and $Height -ge $compactRequired) {
        $mode = "Compact"
        $titleY = 8
    } else {
        $mode = "Tiny"
        $titleY = 1
    }

    $hintY = if ($Height -le 8) { $Height - 1 } else { $Height - 2 }
    $maxSubtitleLines = [Math]::Max(0, $hintY - $titleY - $minimumRows - 2)
    $shownSubtitle = @($subtitleLines | Select-Object -First ([Math]::Min(3, $maxSubtitleLines)))
    $menuY = $titleY + 1 + $shownSubtitle.Count + 1
    $availableRows = [Math]::Max(1, $hintY - $menuY - 1)

    return [pscustomobject]@{
        Mode = $mode
        TitleY = $titleY
        SubtitleLines = $shownSubtitle
        MenuY = $menuY
        HintY = $hintY
        AvailableRows = $availableRows
        Width = $Width
        Height = $Height
        LogoTopY = $(if ($mode -eq "Full") { 4 } elseif ($mode -eq "Compact") { 3 } else { -1 })
        BrandY = $(if ($mode -eq "Full") { 2 } elseif ($mode -eq "Compact") { 1 } else { -1 })
        RuleY = $(if ($mode -eq "Full") { 12 } elseif ($mode -eq "Compact") { 5 } else { -1 })
    }
}

# 透過 Win32 API 啟用虛擬終端機（VT / ANSI TrueColor）輸出
function Enable-VirtualTerminalOutput {
    # VT output lets us compose a complete frame and send it in one Console.Write.
    # This avoids the many cursor/color writes that made the previous animation flash.
    try {
        if (-not ("ArcMinecraft.ConsoleNative" -as [type])) {
            $nativeCode = @"
using System;
using System.Runtime.InteropServices;
namespace ArcMinecraft {
    public static class ConsoleNative {
        [DllImport("kernel32.dll", SetLastError=true)]
        public static extern IntPtr GetStdHandle(int nStdHandle);
        [DllImport("kernel32.dll", SetLastError=true)]
        public static extern bool GetConsoleMode(IntPtr hConsoleHandle, out uint lpMode);
        [DllImport("kernel32.dll", SetLastError=true)]
        public static extern bool SetConsoleMode(IntPtr hConsoleHandle, uint dwMode);
    }
}
"@
            Add-Type -TypeDefinition $nativeCode -ErrorAction Stop | Out-Null
        }

        $handle = [ArcMinecraft.ConsoleNative]::GetStdHandle(-11)
        [uint32]$mode = 0
        if ($handle -eq [IntPtr]::Zero -or -not [ArcMinecraft.ConsoleNative]::GetConsoleMode($handle, [ref]$mode)) {
            return $false
        }

        $script:VTOutputHandle = $handle
        $script:VTOriginalMode = $mode
        $newMode = [uint32]($mode -bor 0x0001 -bor 0x0004)
        return [ArcMinecraft.ConsoleNative]::SetConsoleMode($handle, $newMode)
    } catch {
        return $false
    }
}

# 還原原本的主控台輸出模式
function Restore-VirtualTerminalOutput {
    try {
        if ($script:VTOutputHandle -ne [IntPtr]::Zero) {
            [void][ArcMinecraft.ConsoleNative]::SetConsoleMode($script:VTOutputHandle, $script:VTOriginalMode)
        }
    } catch {}
    $script:VTOutputHandle = [IntPtr]::Zero
}

# 將指定座標與 ANSI 顏色的文字附加到 StringBuilder 緩衝區
function Add-VTText {
    param(
        [System.Text.StringBuilder]$Builder,
        [int]$X,
        [int]$Y,
        [string]$Text,
        [string]$ColorCode,
        [int]$Width
    )

    if ([string]::IsNullOrEmpty($Text) -or $Y -lt 0 -or $X -lt 0 -or $X -ge ($Width - 1)) { return }
    $fitted = Limit-DisplayText -Text $Text -MaxCells ($Width - $X - 1)
    if ([string]::IsNullOrEmpty($fitted)) { return }

    $esc = [char]27
    [void]$Builder.Append([string]$esc + "[" + ($Y + 1) + ";" + ($X + 1) + "H")
    [void]$Builder.Append([string]$esc + "[" + $ColorCode + "m")
    [void]$Builder.Append($fitted)
}

# 一次合成並輸出完整標題區影格（含 Logo、掃描光帶動畫、分隔線與標題）
function Write-HeaderBatch {
    param(
        [string]$Title,
        [string]$Subtitle = "",
        [int]$Frame = 0,
        [int]$ItemCount = 0,
        [int]$Width = 0,
        [int]$Height = 0
    )

    if ($Width -le 0 -or $Height -le 0) {
        $size = Get-TerminalSize
        $Width = $size.Width
        $Height = $size.Height
    }

    $layout = Get-MenuLayout -Width $Width -Height $Height -Subtitle $Subtitle -ItemCount $ItemCount
    $rowWidth = [Math]::Max(1, $Width - 1)
    $canvasBottom = [Math]::Min($Height - 1, [Math]::Max($layout.MenuY - 1, $layout.RuleY))
    $builder = New-Object System.Text.StringBuilder
    $esc = [char]27
    $phase = (2.0 * [Math]::PI * $Frame) / [Math]::Max(1, $ANIMATION_FRAMES)

    $logoTop = $layout.LogoTopY
    $logoWidth = 0
    $logoX = 0
    if ($layout.Mode -eq "Full") {
        $logoWidth = Get-DisplayWidth -Text $LOGO[0]
        $logoX = [Math]::Max(1, [int][Math]::Floor(($Width - $logoWidth) / 2))
    } elseif ($layout.Mode -eq "Compact") {
        $compactWordmark = "A R C   /   M I N E C R A F T"
        $logoWidth = Get-DisplayWidth $compactWordmark
        $logoX = [Math]::Max(1, [int][Math]::Floor(($Width - $logoWidth) / 2))
    }

    # A slow vertical phosphor sweep crosses the full logo. In compact layouts,
    # a short amber trace glides beneath the single-line wordmark instead.
    $scanY = -1
    $compactScanX = -1
    if ($script:ANIMATION_RUNTIME_ENABLED -and $layout.Mode -eq "Full") {
        $wave = (1.0 - [Math]::Cos($phase)) / 2.0
        $scanY = $logoTop + [int][Math]::Round($wave * ($LOGO.Count - 1))
    } elseif ($script:ANIMATION_RUNTIME_ENABLED -and $layout.Mode -eq "Compact") {
        $wave = (1.0 - [Math]::Cos($phase)) / 2.0
        $compactScanX = $logoX + [int][Math]::Round($wave * [Math]::Max(0, $logoWidth - 1))
        $scanY = 4
    }

    # 使用同步更新模式（DECSET 2026）減少畫面閃爍
    [void]$builder.Append([string]$esc + "[?2026h")
    for ($y = 0; $y -le $canvasBottom; $y++) {
        $cells = New-Object 'char[]' $rowWidth
        $tones = New-Object 'int[]' $rowWidth
        for ($x = 0; $x -lt $rowWidth; $x++) {
            $cells[$x] = ' '
            $tones[$x] = 0
        }

        if ($scanY -ge 0 -and $layout.Mode -eq "Full" -and $y -eq $scanY) {
            $from = [Math]::Max(0, $logoX - 3)
            $to = [Math]::Min($rowWidth - 1, $logoX + $logoWidth + 2)
            for ($x = $from; $x -le $to; $x++) {
                if (($x % 5) -eq 0) { $cells[$x] = [char]'·' } else { $cells[$x] = [char]'─' }
                $tones[$x] = 1
            }
        } elseif ($scanY -ge 0 -and $layout.Mode -eq "Full" -and $y -eq ($scanY + 1)) {
            $from = [Math]::Max(0, $logoX - 1)
            $to = [Math]::Min($rowWidth - 1, $logoX + $logoWidth)
            for ($x = $from; $x -le $to; $x += 4) {
                $cells[$x] = [char]'·'
                $tones[$x] = 1
            }
        } elseif ($scanY -ge 0 -and $layout.Mode -eq "Compact" -and $y -eq $scanY) {
            $from = [Math]::Max($logoX, $compactScanX - 2)
            $to = [Math]::Min($rowWidth - 1, $compactScanX + 2)
            for ($x = $from; $x -le $to; $x++) {
                if ($x -eq $compactScanX) { $cells[$x] = [char]'·' } else { $cells[$x] = [char]'─' }
                $tones[$x] = 1
            }
        }

        [void]$builder.Append([string]$esc + "[" + ($y + 1) + ";1H")
        $x = 0
        while ($x -lt $rowWidth) {
            $tone = $tones[$x]
            $runStart = $x
            while (($x + 1) -lt $rowWidth -and $tones[$x + 1] -eq $tone) { $x++ }
            $runLength = $x - $runStart + 1
            $colorCode = switch ($tone) {
                1 { "38;2;91;48;20"; break }
                default { "38;2;9;7;4" }
            }
            [void]$builder.Append([string]$esc + "[" + $colorCode + "m")
            [void]$builder.Append([string]::new([char[]]$cells, [int]$runStart, [int]$runLength))
            $x++
        }
    }

    # Small brand signature, not a second title or a simulated system dashboard.
    if ($layout.BrandY -ge 0) {
        $brand = "APEX RESEARCH CENTRE"
        $brandX = [Math]::Max(1, [int][Math]::Floor(($Width - (Get-DisplayWidth $brand)) / 2))
        Add-VTText -Builder $builder -X $brandX -Y $layout.BrandY -Text $brand -ColorCode "38;2;143;83;37" -Width $Width
    }

    # 繪製對應尺寸的 Logo / 文字標誌
    if ($layout.Mode -eq "Full") {
        for ($i = 0; $i -lt $LOGO.Count; $i++) {
            $rowY = $logoTop + $i
            if ($rowY -eq $scanY) {
                $logoColor = "38;2;255;222;166"
            } elseif ($rowY -eq ($scanY - 1) -or $rowY -eq ($scanY + 1)) {
                $logoColor = "38;2;242;177;96"
            } elseif (($i % 3) -eq 1) {
                $logoColor = "38;2;179;105;48"
            } else {
                $logoColor = "38;2;235;157;72"
            }
            Add-VTText -Builder $builder -X $logoX -Y $rowY -Text $LOGO[$i] -ColorCode $logoColor -Width $Width
        }
    } elseif ($layout.Mode -eq "Compact") {
        $wordmark = "A R C   /   M I N E C R A F T"
        $wordX = [Math]::Max(1, [int][Math]::Floor(($Width - (Get-DisplayWidth $wordmark)) / 2))
        Add-VTText -Builder $builder -X $wordX -Y 3 -Text $wordmark -ColorCode "38;2;235;157;72" -Width $Width
    } else {
        $wordmark = "ARC / MINECRAFT"
        Add-VTText -Builder $builder -X 2 -Y 0 -Text $wordmark -ColorCode "38;2;179;105;48" -Width $Width
    }

    # 繪製分隔線、主標題與副標題
    if ($layout.RuleY -ge 0) {
        $ruleWidth = [Math]::Max(1, $Width - 5)
        $rule = "─" * $ruleWidth
        Add-VTText -Builder $builder -X 2 -Y $layout.RuleY -Text $rule -ColorCode "38;2;88;51;24" -Width $Width
    }

    Add-VTText -Builder $builder -X 2 -Y $layout.TitleY -Text "›" -ColorCode "38;2;255;194;111" -Width $Width
    Add-VTText -Builder $builder -X 5 -Y $layout.TitleY -Text $Title -ColorCode "38;2;245;194;133" -Width $Width
    for ($i = 0; $i -lt $layout.SubtitleLines.Count; $i++) {
        Add-VTText -Builder $builder -X 5 -Y ($layout.TitleY + 1 + $i) -Text $layout.SubtitleLines[$i] -ColorCode "38;2;165;111;62" -Width $Width
    }

    [void]$builder.Append([string]$esc + "[0m" + [string]$esc + "[?2026l")
    [Console]::Write($builder.ToString())
    [Console]::Out.Flush()
    return $layout
}

# 繪製標題區（支援 VT 時走批次輸出，否則退回傳統 Console 輸出）
function Render-Header {
    param(
        [string]$Title,
        [string]$Subtitle = "",
        [int]$Frame = 0,
        [int]$ItemCount = 0,
        [int]$Width = 0,
        [int]$Height = 0
    )

    if ($Width -le 0 -or $Height -le 0) {
        $size = Get-TerminalSize
        $Width = $size.Width
        $Height = $size.Height
    }

    if ($script:VTAvailable) {
        return Write-HeaderBatch -Title $Title -Subtitle $Subtitle -Frame $Frame `
            -ItemCount $ItemCount -Width $Width -Height $Height
    }

    $layout = Get-MenuLayout -Width $Width -Height $Height -Subtitle $Subtitle -ItemCount $ItemCount
    if ($layout.BrandY -ge 0) {
        $brand = "APEX RESEARCH CENTRE"
        $brandX = [Math]::Max(1, [int][Math]::Floor(($Width - (Get-DisplayWidth $brand)) / 2))
        Write-ConsoleAt -X $brandX -Y $layout.BrandY -Text $brand -ForegroundColor ([ConsoleColor]::DarkYellow)
    }

    if ($layout.Mode -eq "Full") {
        $logoWidth = Get-DisplayWidth -Text $LOGO[0]
        $logoX = [Math]::Max(1, [int][Math]::Floor(($Width - $logoWidth) / 2))
        for ($i = 0; $i -lt $LOGO.Count; $i++) {
            $logoColor = if (($i % 3) -eq 1) { [ConsoleColor]::DarkYellow } else { [ConsoleColor]::Yellow }
            Write-ConsoleAt -X $logoX -Y (4 + $i) -Text $LOGO[$i] -ForegroundColor $logoColor
        }
    } elseif ($layout.Mode -eq "Compact") {
        $wordmark = "A R C   /   M I N E C R A F T"
        $wordX = [Math]::Max(1, [int][Math]::Floor(($Width - (Get-DisplayWidth $wordmark)) / 2))
        Write-ConsoleAt -X $wordX -Y 3 -Text $wordmark -ForegroundColor ([ConsoleColor]::Yellow)
    } else {
        Write-ConsoleAt -X 2 -Y 0 -Text "ARC / MINECRAFT" -ForegroundColor ([ConsoleColor]::DarkYellow)
    }

    if ($layout.RuleY -ge 0) {
        $rule = "─" * [Math]::Max(1, $Width - 5)
        Write-ConsoleAt -X 2 -Y $layout.RuleY -Text $rule -ForegroundColor ([ConsoleColor]::DarkYellow)
    }
    Write-ConsoleAt -X 2 -Y $layout.TitleY -Text "›" -ForegroundColor ([ConsoleColor]::Yellow)
    Write-ConsoleAt -X 5 -Y $layout.TitleY -Text $Title -ForegroundColor ([ConsoleColor]::Yellow)
    for ($i = 0; $i -lt $layout.SubtitleLines.Count; $i++) {
        Write-ConsoleAt -X 5 -Y ($layout.TitleY + 1 + $i) -Text $layout.SubtitleLines[$i] -ForegroundColor ([ConsoleColor]::DarkYellow)
    }
    return $layout
}

# 更新一幀標題區掃描動畫
function Render-AnimationFrame {
    param(
        [int]$Frame,
        [int]$Width,
        [int]$Height,
        [string]$Title,
        [string]$Subtitle,
        [int]$ItemCount
    )

    # A complete header frame is composed in memory and emitted in one write.
    if (-not $script:VTAvailable -or -not $script:ANIMATION_RUNTIME_ENABLED) { return }
    [void](Write-HeaderBatch -Title $Title -Subtitle $Subtitle -Frame $Frame `
        -ItemCount $ItemCount -Width $Width -Height $Height)
}

# 清屏並顯示單頁標題（供匯入完成結果等非選單畫面使用）
function Show-Header {
    param(
        [string]$Title,
        [string]$Subtitle = ""
    )

    Clear-ConsoleScreen
    $size = Get-TerminalSize
    $layout = Render-Header -Title $Title -Subtitle $Subtitle -Frame 7 -ItemCount 0 -Width $size.Width -Height $size.Height
    try { [Console]::SetCursorPosition(2, [Math]::Min($layout.MenuY, $size.Height - 1)) } catch {}
    return $layout
}

# 繪製完整選單影格（含捲動視窗計算、高亮選項與底部計數器）
function Render-MenuFrame {
    param(
        [string]$Title,
        [string]$Subtitle,
        [string[]]$Items,
        [string]$Hint,
        [int]$Selected,
        [int]$Frame,
        [int]$Width,
        [int]$Height
    )

    $layout = Render-Header -Title $Title -Subtitle $Subtitle -Frame $Frame -ItemCount $Items.Count -Width $Width -Height $Height
    $visibleCount = [Math]::Min($Items.Count, $layout.AvailableRows)
    $startIndex = 0
    if ($Items.Count -gt $visibleCount) {
        $startIndex = [Math]::Max(0, [Math]::Min($Selected - [int][Math]::Floor($visibleCount / 2), $Items.Count - $visibleCount))
    }

    $menuRowWidth = [Math]::Max(1, $Width - 5)
    $counter = "{0:00} / {1:00}" -f ($Selected + 1), $Items.Count
    if ($Items.Count -gt $visibleCount) {
        $counter = "{0}-{1}/{2}" -f ($startIndex + 1), ($startIndex + $visibleCount), $Items.Count
    }

    $footer = Limit-DisplayText -Text $Hint -MaxCells $menuRowWidth
    $counterWidth = Get-DisplayWidth $counter
    if ($menuRowWidth -ge ($counterWidth + 5)) {
        $hintRoom = [Math]::Max(0, $menuRowWidth - $counterWidth - 2)
        $footer = Limit-DisplayText -Text $Hint -MaxCells $hintRoom
        $gapWidth = [Math]::Max(1, $menuRowWidth - (Get-DisplayWidth $footer) - $counterWidth)
        $footer = $footer + (" " * $gapWidth) + $counter
    }
    $footer = Pad-DisplayText -Text $footer -Width $menuRowWidth

    if ($script:VTAvailable) {
        $builder = New-Object System.Text.StringBuilder
        $esc = [char]27
        [void]$builder.Append([string]$esc + "[?2026h")
        for ($slot = 0; $slot -lt $visibleCount; $slot++) {
            $itemIndex = $startIndex + $slot
            $number = "{0:00}" -f ($itemIndex + 1)
            if ($itemIndex -eq $Selected) {
                $line = Pad-DisplayText -Text ("▶  $number   $($Items[$itemIndex])") -Width $menuRowWidth
                Add-VTText -Builder $builder -X 3 -Y ($layout.MenuY + $slot) -Text $line -ColorCode "38;2;255;220;166" -Width $Width
            } else {
                $line = Pad-DisplayText -Text ("   $number   $($Items[$itemIndex])") -Width $menuRowWidth
                Add-VTText -Builder $builder -X 3 -Y ($layout.MenuY + $slot) -Text $line -ColorCode "38;2;157;99;48" -Width $Width
            }
        }

        Add-VTText -Builder $builder -X 2 -Y $layout.HintY -Text $footer -ColorCode "38;2;111;72;39" -Width $Width
        [void]$builder.Append([string]$esc + "[0m" + [string]$esc + "[?2026l")
        [Console]::Write($builder.ToString())
        [Console]::Out.Flush()
    } else {
        for ($slot = 0; $slot -lt $visibleCount; $slot++) {
            $itemIndex = $startIndex + $slot
            $number = "{0:00}" -f ($itemIndex + 1)
            if ($itemIndex -eq $Selected) {
                $line = Pad-DisplayText -Text ("▶  $number   $($Items[$itemIndex])") -Width $menuRowWidth
                Write-ConsoleAt -X 3 -Y ($layout.MenuY + $slot) -Text $line -ForegroundColor ([ConsoleColor]::Yellow)
            } else {
                $line = Pad-DisplayText -Text ("   $number   $($Items[$itemIndex])") -Width $menuRowWidth
                Write-ConsoleAt -X 3 -Y ($layout.MenuY + $slot) -Text $line -ForegroundColor ([ConsoleColor]::DarkYellow)
            }
        }
        Write-ConsoleAt -X 2 -Y $layout.HintY -Text $footer -ForegroundColor ([ConsoleColor]::DarkYellow)
    }
}

# 繪製單一開機動畫影格（逐行揭露 Logo 與底部進度條）
function Write-BootFrame {
    param(
        [int]$Frame,
        [int]$Width,
        [int]$Height,
        [int]$LogoTopY,
        [int]$VisibleLines,
        [int]$LogoX,
        [int]$LogoWidth,
        [switch]$Compact
    )

    $builder = New-Object System.Text.StringBuilder
    $esc = [char]27
    $rowWidth = [Math]::Max(1, $Width - 1)
    [void]$builder.Append([string]$esc + "[?2026h")

    # Build a complete black frame in memory, then overlay the logo and progress bar.
    for ($y = 0; $y -lt $Height; $y++) {
        [void]$builder.Append([string]$esc + "[" + ($y + 1) + ";1H")
        [void]$builder.Append(" " * $rowWidth)
    }

    if ($Compact) {
        $wordmark = "A R C   /   M I N E C R A F T"
        $wordX = [Math]::Max(1, [int][Math]::Floor(($Width - (Get-DisplayWidth $wordmark)) / 2))
        if ($Frame -ge 7) {
            $brand = "APEX RESEARCH CENTRE"
            $brandX = [Math]::Max(1, [int][Math]::Floor(($Width - (Get-DisplayWidth $brand)) / 2))
            Add-VTText -Builder $builder -X $brandX -Y ([Math]::Max(0, $LogoTopY - 2)) -Text $brand -ColorCode "38;2;143;83;37" -Width $Width
        }
        if ($VisibleLines -gt 0) {
            Add-VTText -Builder $builder -X $wordX -Y $LogoTopY -Text $wordmark -ColorCode "38;2;242;169;87" -Width $Width
        }
        $logoWidth = Get-DisplayWidth $wordmark
    } else {
        if ($Frame -ge 7) {
            $brand = "APEX RESEARCH CENTRE"
            $brandX = [Math]::Max(1, [int][Math]::Floor(($Width - (Get-DisplayWidth $brand)) / 2))
            Add-VTText -Builder $builder -X $brandX -Y ([Math]::Max(0, $LogoTopY - 2)) -Text $brand -ColorCode "38;2;143;83;37" -Width $Width
        }
        for ($i = 0; $i -lt [Math]::Min($VisibleLines, $LOGO.Count); $i++) {
            $rowColor = if (($i % 3) -eq 1) { "38;2;179;105;48" } else { "38;2;235;157;72" }
            Add-VTText -Builder $builder -X $LogoX -Y ($LogoTopY + $i) -Text $LOGO[$i] -ColorCode $rowColor -Width $Width
        }
        $logoWidth = Get-DisplayWidth $LOGO[0]
    }

    # A fine phosphor line travels across the mark while it is being revealed.
    if ($Frame -lt 22) {
        $lineY = [Math]::Min($Height - 4, $LogoTopY + [Math]::Min(5, [Math]::Max(0, $Frame % 12)))
        $lineStart = [Math]::Max(1, $LogoX - 2)
        $lineLength = [Math]::Min($logoWidth + 4, $Width - $lineStart - 2)
        if ($Frame -lt 4) { $lineLength = [Math]::Max(1, [int][Math]::Round($lineLength * (($Frame + 1) / 4.0))) }
        if ($lineLength -gt 0) {
            $lineText = ("─" * $lineLength)
            Add-VTText -Builder $builder -X $lineStart -Y $lineY -Text $lineText -ColorCode "38;2;91;48;20" -Width $Width
        }
    }

    # The progress indicator is deliberately brief and disappears on the final transition frame.
    if ($Frame -lt 29) {
        $progressWidth = 20
        $filled = [Math]::Min($progressWidth, [int][Math]::Round(($Frame / 28.0) * $progressWidth))
        $bar = "[" + ("=" * $filled) + ("." * ($progressWidth - $filled)) + "]"
        $status = "STARTING ARCMINECRAFT  " + $bar
        $statusX = [Math]::Max(1, [int][Math]::Floor(($Width - (Get-DisplayWidth $status)) / 2))
        Add-VTText -Builder $builder -X $statusX -Y ($Height - 3) -Text $status -ColorCode "38;2;190;119;52" -Width $Width
    }

    [void]$builder.Append([string]$esc + "[0m" + [string]$esc + "[?2026l")
    [Console]::Write($builder.ToString())
    [Console]::Out.Flush()
}

# 播放一次性的開機動畫序列（從畫面中央揭露後上移至頂部）
function Invoke-BootSequence {
    if ($script:BootSequencePlayed) { return $false }
    $script:BootSequencePlayed = $true
    if (-not $script:VTAvailable) { return $false }

    $size = Get-TerminalSize
    $bootLayout = Get-MenuLayout -Width $size.Width -Height $size.Height -Subtitle "" -ItemCount 3
    if ($bootLayout.Mode -eq "Tiny" -or $size.Height -lt 16) { return $false }

    $compact = $bootLayout.Mode -eq "Compact"
    if ($compact) {
        $logoWidth = Get-DisplayWidth "A R C   /   M I N E C R A F T"
        $targetTop = 3
        $lineCount = 1
        $logoX = [Math]::Max(1, [int][Math]::Floor(($size.Width - $logoWidth) / 2))
    } else {
        $logoWidth = Get-DisplayWidth $LOGO[0]
        $targetTop = 4
        $lineCount = $LOGO.Count
        $logoX = [Math]::Max(1, [int][Math]::Floor(($size.Width - $logoWidth) / 2))
    }

    $startTop = [Math]::Max(2, [int][Math]::Floor(($size.Height - $lineCount) / 2))
    $frameCount = [Math]::Max(1, [int][Math]::Round(($BOOT_DURATION_MS * $ANIMATION_FPS) / 1000.0))
    $frameDelay = [Math]::Max(1, [int][Math]::Round(1000.0 / $ANIMATION_FPS))

    for ($frame = 0; $frame -lt $frameCount; $frame++) {
        if ($frame -lt 4) {
            $visible = 0
        } elseif ($compact) {
            $visible = 1
        } else {
            $visible = [Math]::Min($LOGO.Count, [int][Math]::Floor(($frame - 4) / 2) + 1)
        }

        if ($frame -lt 22) {
            $logoTop = $startTop
        } else {
            $t = ($frame - 22) / 7.0
            $logoTop = [int][Math]::Round($startTop + (($targetTop - $startTop) * $t))
        }
        if ($frame -eq ($frameCount - 1)) { $logoTop = $targetTop; $visible = $lineCount }

        Write-BootFrame -Frame $frame -Width $size.Width -Height $size.Height `
            -LogoTopY $logoTop -VisibleLines $visible -LogoX $logoX -LogoWidth $logoWidth -Compact:$compact
        Start-Sleep -Milliseconds $frameDelay
    }
    return $true
}

# 嘗試最大化傳統主控台視窗（略過 Windows Terminal / VS Code 等內嵌終端）
function Try-MaximizeConsoleWindow {
    if (-not $AUTO_MAXIMIZE_WINDOW) { return }
    # Windows Terminal and embedded terminals manage their own window geometry.
    if (-not [string]::IsNullOrWhiteSpace($env:WT_SESSION) -or
        -not [string]::IsNullOrWhiteSpace($env:TERM_PROGRAM) -or
        -not [string]::IsNullOrWhiteSpace($env:VSCODE_PID)) { return }

    try {
        if (-not ("ArcMinecraft.WindowNative" -as [type])) {
            $windowCode = @"
using System;
using System.Runtime.InteropServices;
namespace ArcMinecraft {
    public static class WindowNative {
        [DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow();
        [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
    }
}
"@
            Add-Type -TypeDefinition $windowCode -ErrorAction Stop | Out-Null
        }
        $window = [ArcMinecraft.WindowNative]::GetConsoleWindow()
        if ($window -ne [IntPtr]::Zero) {
            [void][ArcMinecraft.WindowNative]::ShowWindow($window, 3) # SW_MAXIMIZE
        }
    } catch {}
}

# 全屏互動選單主迴圈（支援 ↑/↓、W/S、Home/End、PageUp/PageDown、Enter、Esc）
function Show-Menu {
    param(
        [string]$Title,
        [string]$Subtitle = "",
        [string[]]$Items,
        [string]$Hint = "Up/Down Select   Enter Confirm   Esc Skip"
    )

    $selected = 0
    $script:VTAvailable = Enable-VirtualTerminalOutput
    $script:ANIMATION_RUNTIME_ENABLED = $ANIMATION_ENABLED -and $script:VTAvailable
    $oldVisible = $true
    try {
        $oldVisible = [Console]::CursorVisible
        [Console]::CursorVisible = $false
    } catch {}

    try {
        $bootShown = Invoke-BootSequence
        if (-not $bootShown) { Clear-ConsoleScreen }
        $size = Get-TerminalSize
        $lastSize = "{0}x{1}" -f $size.Width, $size.Height
        $frame = 0
        $frameInterval = [Math]::Max(1, [int][Math]::Round(1000.0 / [Math]::Max(1, $ANIMATION_FPS)))
        $clock = [Diagnostics.Stopwatch]::StartNew()
        $nextFrameAt = 0
        $dirty = $true

        while ($true) {
            # 偵測視窗大小變化並強制重繪
            $size = Get-TerminalSize
            $sizeKey = "{0}x{1}" -f $size.Width, $size.Height
            if ($sizeKey -ne $lastSize) {
                $lastSize = $sizeKey
                Clear-ConsoleScreen
                $dirty = $true
                $frame = 0
            }

            if ($dirty) {
                Render-MenuFrame -Title $Title -Subtitle $Subtitle -Items $Items -Hint $Hint `
                    -Selected $selected -Frame $frame -Width $size.Width -Height $size.Height
                $dirty = $false
                $nextFrameAt = $clock.ElapsedMilliseconds + $frameInterval
            } elseif ($script:ANIMATION_RUNTIME_ENABLED -and $clock.ElapsedMilliseconds -ge $nextFrameAt) {
                Render-AnimationFrame -Frame $frame -Width $size.Width -Height $size.Height `
                    -Title $Title -Subtitle $Subtitle -ItemCount $Items.Count
                $frame = ($frame + 1) % $ANIMATION_FRAMES
                $nextFrameAt = $clock.ElapsedMilliseconds + $frameInterval
            }

            # 非阻塞讀取鍵盤輸入，保持背景動畫流暢
            $hasKey = $false
            try { $hasKey = [Console]::KeyAvailable } catch {}
            if ($hasKey) {
                $key = [Console]::ReadKey($true)
                switch ($key.Key) {
                    "UpArrow" {
                        $selected--
                        if ($selected -lt 0) { $selected = $Items.Count - 1 }
                        $dirty = $true
                    }
                    "DownArrow" {
                        $selected++
                        if ($selected -ge $Items.Count) { $selected = 0 }
                        $dirty = $true
                    }
                    "Home" { $selected = 0; $dirty = $true }
                    "End" { $selected = $Items.Count - 1; $dirty = $true }
                    "PageUp" { $selected = [Math]::Max(0, $selected - 5); $dirty = $true }
                    "PageDown" { $selected = [Math]::Min($Items.Count - 1, $selected + 5); $dirty = $true }
                    "Enter" { return $selected }
                    "Escape" { return -1 }
                }

                if ($key.KeyChar -eq 'w' -or $key.KeyChar -eq 'W') {
                    $selected--
                    if ($selected -lt 0) { $selected = $Items.Count - 1 }
                    $dirty = $true
                } elseif ($key.KeyChar -eq 's' -or $key.KeyChar -eq 'S') {
                    $selected++
                    if ($selected -ge $Items.Count) { $selected = 0 }
                    $dirty = $true
                }
            }

            Start-Sleep -Milliseconds 8
        }
    } finally {
        # 離開時還原游標可見性、顏色與 VT 模式
        try { [Console]::CursorVisible = $oldVisible } catch {}
        try { [Console]::ResetColor() } catch {}
        Restore-VirtualTerminalOutput
        $script:VTAvailable = $false
        $script:ANIMATION_RUNTIME_ENABLED = $false
    }
}

# ==================================================
# 主流程開始
# ==================================================
Try-MaximizeConsoleWindow

# 定位 .minecraft\versions\ 資料夾
$versionsDir = Split-Path -Path $CURRENT_VER_DIR -Parent
if ((Split-Path -Path $versionsDir -Leaf) -ne "versions" -or -not (Test-Path $versionsDir)) {
    $fallback = Join-Path (Get-Location).Path "versions"
    if (Test-Path $fallback) {
        $versionsDir = $fallback
    } else {
        $versionsDir = $null
    }
}

# 讀取已保存的語言偏好
$langCode = $null
if (Test-Path $LANG_FILE) {
    $savedLang = (Get-Content $LANG_FILE -Raw -Encoding UTF8).Trim()
    if ($I18N.ContainsKey($savedLang)) {
        $langCode = $savedLang
    }
}

# 首次執行或測試模式時顯示語言選擇選單
if (-not $langCode -or $TEST_MODE) {
    $langChoice = Show-Menu `
        -Title "Select Language / 选择语言 / 選擇語言" `
        -Items @("简体中文", "繁體中文", "English") `
        -Hint "Up/Down Select   Enter Confirm"
    switch ($langChoice) {
        0 { $langCode = "zh_CN" }
        1 { $langCode = "zh_TW" }
        2 { $langCode = "en" }
        default { $langCode = "zh_TW" }
    }
    $langCode | Set-Content $LANG_FILE -Encoding UTF8
}

$T = $I18N[$langCode]

# 每次啟動前強制固定 options.txt 的資源包順序
function Set-ResourcePackOrder {
    $optionsPath = Join-Path $CURRENT_VER_DIR "options.txt"
    $resourcePackLine = 'resourcePacks:["serilum_mod_translations","vanilla","mod_resources","moonlight:merged_pack","generated/fragmentum_layer","mod/punchy:resourcepacks/punchy","file/Stay_True_1.21.zip","file/xali\u0027s potion v1.2.0.zip","scholar:colored_books","scholar:chiseled_bookshelf_colored_books","mod/subtle_effects:resourcepacks/biome_color_water_particles","file/RAYs_3D_Ladders_v2.5.zip","file/EvenBetterEnchants_v2_r1.zip","file/Better+Lanterns+v1.2(mc-1.21).zip","continuity:default","continuity:glass_pane_culling_fix","file/Create_Ultra_2.8.zip","file/CozyUI+_v1.11.zip","file/FreshAnimations_v1.11.2_1.20+.zip","file/FA+All_Extensions-v1.10.2.zip","file/FA+Player-v1.1.zip","file/arc-resource.zip","fabric"]'

    try {
        if (Test-Path -LiteralPath $optionsPath -PathType Leaf) {
            $content = [System.IO.File]::ReadAllText($optionsPath)
        } else {
            $content = ""
        }

        # 保留原檔案的換行格式與其他設定，只替換 resourcePacks 行。
        if ($content.Contains("`r`n")) {
            $newline = "`r`n"
        } elseif ($content.Contains("`n")) {
            $newline = "`n"
        } elseif ($content.Contains("`r")) {
            $newline = "`r"
        } else {
            $newline = [System.Environment]::NewLine
        }

        $hasTrailingNewline = $content.EndsWith("`n") -or $content.EndsWith("`r")
        if ([string]::IsNullOrEmpty($content)) {
            $lines = @()
        } else {
            $lines = [regex]::Split($content, "\r\n|\n|\r")
        }

        $resultLines = New-Object 'System.Collections.Generic.List[string]'
        $resourcePackInserted = $false

        foreach ($line in $lines) {
            if ($line -match '^resourcePacks:') {
                if (-not $resourcePackInserted) {
                    $resultLines.Add($resourcePackLine)
                    $resourcePackInserted = $true
                }
                continue
            }
            $resultLines.Add($line)
        }

        # 舊 options.txt 沒有 resourcePacks 行時，新增在檔案末尾。
        if (-not $resourcePackInserted) {
            if ($hasTrailingNewline -and $resultLines.Count -gt 0 -and $resultLines[$resultLines.Count - 1] -eq "") {
                $resultLines.Insert($resultLines.Count - 1, $resourcePackLine)
            } else {
                $resultLines.Add($resourcePackLine)
            }
        }

        $newContent = [string]::Join($newline, $resultLines.ToArray())
        # 使用 UTF-8 無 BOM，避免改變 Minecraft options.txt 的文字格式。
        [System.IO.File]::WriteAllText($optionsPath, $newContent, [System.Text.UTF8Encoding]::new($false))
    } catch {
        $detail = $_.Exception.Message
        try {
            $errorLayout = Show-Header -Title $T.ResourcePackErrorTitle -Subtitle $optionsPath
            $errorY = [Math]::Min($errorLayout.MenuY, $errorLayout.Height - 2)
            Write-ConsoleAt -X 3 -Y $errorY -Text ($T.ResourcePackError -f $detail) -ForegroundColor ([ConsoleColor]::Red)
            try { [Console]::ReadKey($true) | Out-Null } catch { Read-Host | Out-Null }
        } catch {
            Write-Error ($T.ResourcePackError -f $detail)
        }
        exit 1
    }
}

# 讀取上次檢查更新時間（UTC）
$hasLastRun = Test-Path $LAST_RUN_FILE
if ($hasLastRun) {
    try {
        $lastRun = [DateTimeOffset]::Parse((Get-Content $LAST_RUN_FILE -Raw -Encoding UTF8).Trim()).ToUniversalTime()
    } catch {
        $hasLastRun = $false
    }
}

# 首次啟動：提示選擇舊整合包並匯入設定檔
if (-not $hasLastRun) {
    if ($versionsDir) {
        # 列出除當前實例外的所有版本資料夾
        $currentFull = [System.IO.Path]::GetFullPath($CURRENT_VER_DIR).TrimEnd('\')
        $candidates  = @(Get-ChildItem -Path $versionsDir -Directory -ErrorAction SilentlyContinue | Where-Object {
            [System.IO.Path]::GetFullPath($_.FullName).TrimEnd('\') -ne $currentFull
        })

        if ($candidates.Count -gt 0) {
            $menuItems = @($T.SkipImport)
            foreach ($dir in $candidates) {
                $tags = @()
                if (Test-Path (Join-Path $dir.FullName "options.txt")) { $tags += "options.txt" }
                if ((Test-Path (Join-Path $dir.FullName "config\iris.properties")) -or
                    (Test-Path (Join-Path $dir.FullName "optionsshaders.txt"))) { $tags += $T.ShaderTag }
                if ((Test-Path (Join-Path $dir.FullName "saves") -PathType Container) -or
                    (Test-Path (Join-Path $dir.FullName ".voxy\saves") -PathType Container)) {
                    $tags += $T.SavesTag
                }
                $tagText = if ($tags.Count -gt 0) { " [" + ($tags -join ", ") + "]" } else { "" }
                $menuItems += "$($dir.Name)$tagText"
            }

            $choice = Show-Menu `
                -Title $T.ImportTitle `
                -Subtitle $T.ImportSub `
                -Items $menuItems `
                -Hint $T.Hint

            if ($choice -gt 0) {
                $oldDir   = $candidates[$choice - 1].FullName
                $imported = @()

                # 複製遊戲選項與 Iris / OptiFine 光影設定檔
                $filesToCopy = @(
                    "options.txt",
                    "optionsshaders.txt",
                    "config\iris.properties"
                )

                foreach ($relPath in $filesToCopy) {
                    $src = Join-Path $oldDir $relPath
                    $dst = Join-Path $CURRENT_VER_DIR $relPath
                    if (Test-Path $src) {
                        $dstParent = Split-Path -Path $dst -Parent
                        if (-not (Test-Path $dstParent)) {
                            New-Item -ItemType Directory -Path $dstParent -Force -ErrorAction Stop | Out-Null
                        }
                        Copy-Item -Path $src -Destination $dst -Force -ErrorAction Stop
                        $imported += $relPath
                    }
                }

                # 複製各光影包的個別設定檔（shaderpacks\*.txt）
                $oldShaders = Join-Path $oldDir "shaderpacks"
                if (Test-Path $oldShaders) {
                    $shaderTxts = @(Get-ChildItem -Path $oldShaders -Filter "*.txt" -File -ErrorAction Stop)
                    if ($shaderTxts.Count -gt 0) {
                        $dstShaders = Join-Path $CURRENT_VER_DIR "shaderpacks"
                        if (-not (Test-Path $dstShaders)) {
                            New-Item -ItemType Directory -Path $dstShaders -Force -ErrorAction Stop | Out-Null
                        }
                        foreach ($f in $shaderTxts) {
                            Copy-Item -Path $f.FullName -Destination (Join-Path $dstShaders $f.Name) -Force -ErrorAction Stop
                        }
                        $imported += ($T.ShaderCount -f $shaderTxts.Count)
                    }
                }

                # 遞迴合併舊整合包的 Minecraft / Voxy 存檔
                # 同名文件以舊整合包的版本覆蓋，不刪除新整合包中多出的文件
                $savePaths = @(
                    "saves",
                    ".voxy\saves",
                    "diorama"
                )

                foreach ($saveRelPath in $savePaths) {
                    $oldSaves = Join-Path $oldDir $saveRelPath

                    if (-not (Test-Path -LiteralPath $oldSaves -PathType Container)) {
                        continue
                    }

                    $saveEntries = @(Get-ChildItem -LiteralPath $oldSaves -Force -ErrorAction Stop)

                    if ($saveEntries.Count -eq 0) {
                        continue
                    }

                    $dstSaves = Join-Path $CURRENT_VER_DIR $saveRelPath

                    if (-not (Test-Path -LiteralPath $dstSaves -PathType Container)) {
                        New-Item -ItemType Directory -Path $dstSaves -Force -ErrorAction Stop | Out-Null
                    }

                    foreach ($saveEntry in @(Get-ChildItem -LiteralPath $oldSaves -Force -Recurse -ErrorAction Stop)) {
                        $relativePath = $saveEntry.FullName.Substring($oldSaves.TrimEnd('\').Length).TrimStart('\')
                        $dstPath = Join-Path $dstSaves $relativePath

                        if ($saveEntry.PSIsContainer) {
                            if (-not (Test-Path -LiteralPath $dstPath -PathType Container)) {
                                New-Item -ItemType Directory -Path $dstPath -Force -ErrorAction Stop | Out-Null
                            }
                        } else {
                            $dstParent = Split-Path -Path $dstPath -Parent

                            if (-not (Test-Path -LiteralPath $dstParent -PathType Container)) {
                                New-Item -ItemType Directory -Path $dstParent -Force -ErrorAction Stop | Out-Null
                            }

                            Copy-Item -LiteralPath $saveEntry.FullName `
                                -Destination $dstPath -Force -ErrorAction Stop
                        }
                    }

                    $imported += ("{0} ({1} items)" -f $saveRelPath, $saveEntries.Count)
                }

                # 顯示匯入結果摘要並停留 2 秒
                $resultLayout = Show-Header -Title $T.ImportTitle -Subtitle $candidates[$choice - 1].Name
                $resultY = [Math]::Min($resultLayout.MenuY, $resultLayout.Height - 2)
                if ($imported.Count -gt 0) {
                    Write-ConsoleAt -X 3 -Y $resultY -Text $T.ImportDone -ForegroundColor ([ConsoleColor]::DarkYellow)
                    $resultY++
                    foreach ($item in $imported) {
                        Write-ConsoleAt -X 5 -Y $resultY -Text ("• " + $item) -ForegroundColor ([ConsoleColor]::DarkYellow)
                        $resultY++
                    }
                } else {
                    Write-ConsoleAt -X 3 -Y $resultY -Text $T.ImportNone -ForegroundColor ([ConsoleColor]::Yellow)
                }
                Start-Sleep -Seconds 2

                if ($imported.Count -gt 0) {
                    $deleteChoice = Show-Menu `
                        -Title $T.DeleteTitle `
                        -Subtitle $T.DeleteSub `
                        -Items @($T.DeleteYes, $T.DeleteNo) `
                        -Hint $T.Hint

                    if ($deleteChoice -eq 0) {
                        try {
                            Add-Type -AssemblyName Microsoft.VisualBasic -ErrorAction Stop
                            [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteDirectory(
                                $oldDir,
                                [Microsoft.VisualBasic.FileIO.UIOption]::OnlyErrorDialogs,
                                [Microsoft.VisualBasic.FileIO.RecycleOption]::SendToRecycleBin
                            )
                            $deleteMessage = $T.DeleteDone
                            $deleteColor = [ConsoleColor]::DarkYellow
                        } catch {
                            $deleteMessage = $T.DeleteFailed -f $_.Exception.Message
                            $deleteColor = [ConsoleColor]::Red
                        }

                        $deleteLayout = Show-Header -Title $T.DeleteTitle -Subtitle $candidates[$choice - 1].Name
                        $deleteY = [Math]::Min($deleteLayout.MenuY, $deleteLayout.Height - 2)
                        Write-ConsoleAt -X 3 -Y $deleteY -Text $deleteMessage -ForegroundColor $deleteColor
                        Start-Sleep -Seconds 2
                    }
                }
            }
        }
    }

    [DateTimeOffset]::UtcNow.ToString("o") | Set-Content $LAST_RUN_FILE -Encoding UTF8

    if (-not $TEST_MODE) {
        # 首次啟動流程會提前結束，因此必須在此先套用資源包順序。
        Set-ResourcePackOrder
        exit 0
    }
}

# 非首次啟動也會在更新檢查之前套用，確保網路或更新分支不影響設定。
Set-ResourcePackOrder

# 檢查 GitHub 最新 Release 是否有更新（測試模式直接模擬有新版）
$hasUpdate = $false
$tag       = ""
$localDt   = ""
$openUrl   = $CUSTOM_URL

if ($TEST_MODE) {
    $hasUpdate = $true
    $tag       = "vTest-9.9.9 $($T.UpdateTest)"
    $localDt   = [DateTimeOffset]::Now.ToString("yyyy-MM-dd HH:mm")
    if ([string]::IsNullOrWhiteSpace($openUrl)) {
        $openUrl = "https://github.com/$GITHUB_REPO/releases"
    }
} else {
    try {
        $release = Invoke-RestMethod -Uri $API_URL -TimeoutSec $TIMEOUT_SEC -ErrorAction Stop
    } catch {
        exit 0
    }

    if (-not $release.published_at) { exit 0 }

    $publishedAt = [DateTimeOffset]::Parse($release.published_at.ToString()).ToUniversalTime()
    if ($publishedAt -gt $lastRun) {
        $hasUpdate = $true
        $tag       = $release.tag_name
        $localDt   = $publishedAt.ToLocalTime().ToString("yyyy-MM-dd HH:mm")
        if ([string]::IsNullOrWhiteSpace($openUrl)) {
            $openUrl = $release.html_url
        }
    }
}

# 有更新時顯示升級選單，選擇「立即前往下載」會開啟瀏覽器
if ($hasUpdate) {
    $sub = ($T.UpdateVer -f $tag) + "`n  " + ($T.UpdateTime -f $localDt)
    $updChoice = Show-Menu `
        -Title $T.UpdateTitle `
        -Subtitle $sub `
        -Items @($T.UpdateYes, $T.UpdateNo) `
        -Hint $T.Hint

    if ($updChoice -eq 0) {
        Start-Process $openUrl

        $waitMsg = switch ($langCode) {
            "zh_CN" { "已打开下载页面，请关闭启动器完成更新。若要继续启动游戏，请按任意键退出。" }
            "zh_TW" { "已開啟下載頁面，請關閉啟動器完成更新。若要繼續啟動遊戲，請按任意鍵退出。" }
            default { "Download page opened. Close the launcher to update, or press any key to continue launching." }
        }
        $waitLayout = Show-Header -Title $T.UpdateYes -Subtitle $openUrl
        $waitY = [Math]::Min($waitLayout.MenuY, $waitLayout.Height - 2)
        Write-ConsoleAt -X 3 -Y $waitY -Text $waitMsg -ForegroundColor ([ConsoleColor]::Yellow)
        try { [Console]::ReadKey($true) | Out-Null } catch { Read-Host | Out-Null }
    }
}

exit 0