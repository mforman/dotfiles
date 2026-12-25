# macOS/Linux pwsh loads this path natively; on Windows the profile in Documents
# dot-sources it (see run_onchange_after_setup-powershell.ps1.tmpl).

$env:EDITOR = 'nvim'
$env:VISUAL = 'nvim'

Set-Alias g git
Set-Alias cm chezmoi
Set-Alias vi nvim
Set-Alias vim nvim

function la { Get-ChildItem -Force @args }
function ll { Get-ChildItem -Force @args | Sort-Object LastWriteTime -Descending }
function glg { git log --all --graph --decorate @args }
function vimdiff { nvim -d @args }
if ($IsWindows) {
    function bup { winget upgrade --all }
}

function dotcheck {
    $drift = chezmoi diff
    if ($drift) { "🔀 Drift:"; $drift } else { "✅ No drift" }
}

# Everything below needs a real terminal; PSReadLine throws when output is redirected.
if ([Console]::IsInputRedirected -or [Console]::IsOutputRedirected) { return }

if ($IsWindows -and [Environment]::IsPrivilegedProcess) {
    # Admin shells: red tab (264 is Windows Terminal's palette slot for it), brick background
    # and lighter text colors, since Solarized's are unreadable on brick.
    & {
        $colors = @{
            1 = 'ff9c8f'; 2 = 'b9cc4a'; 3 = 'ebc04f'; 4 = '8cc8f5'; 5 = 'f7a3c8'; 6 = '7fd6cc'
            8 = 'c5bdb0'; 9 = 'ffaa80'; 10 = 'b9cc4a'; 11 = 'ebc04f'; 12 = '8cc8f5'; 13 = 'c3c6f5'; 14 = '7fd6cc'
            264 = 'dc322f'
        }
        foreach ($slot in $colors.Keys) { [Console]::Write("`e]4;$slot;#$($colors[$slot])`e\") }
        [Console]::Write("`e]10;#eee8d5`e\`e]11;#7a2e25`e\")
    }
}

# The default is a blue background, unreadable in Catppuccin
$PSStyle.FileInfo.Directory = $PSStyle.Bold + $PSStyle.Foreground.Blue

Set-PSReadLineOption -EditMode Vi -ViModeIndicator Cursor -HistoryNoDuplicates
Set-PSReadLineOption -PredictionSource HistoryAndPlugin -PredictionViewStyle InlineView
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete

if (Get-Command fzf -ErrorAction Ignore) {
    foreach ($mode in 'Insert', 'Command') {
        Set-PSReadLineKeyHandler -Chord Ctrl+r -ViMode $mode -BriefDescription FzfHistory -ScriptBlock {
            $line = $null
            [Microsoft.PowerShell.PSConsoleReadLine]::GetBufferState([ref]$line, [ref]$null)
            $history = [Microsoft.PowerShell.PSConsoleReadLine]::GetHistoryItems().CommandLine
            [array]::Reverse($history)
            $picked = $history | Where-Object { $_ -notmatch "`n" } | Select-Object -Unique |
                fzf --scheme=history --height=40% --reverse --query="$line"
            [Microsoft.PowerShell.PSConsoleReadLine]::InvokePrompt()
            if ($picked) {
                [Microsoft.PowerShell.PSConsoleReadLine]::Replace(0, $line.Length, $picked)
            }
        }
    }
}

if (Get-Command mise -ErrorAction Ignore) {
    mise activate pwsh | Out-String | Invoke-Expression
}
if (Get-Command starship -ErrorAction Ignore) {
    starship init powershell | Out-String | Invoke-Expression
}
# zoxide wraps the prompt function, so it must come after starship.
if (Get-Command zoxide -ErrorAction Ignore) {
    zoxide init powershell | Out-String | Invoke-Expression
}
