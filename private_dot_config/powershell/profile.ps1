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

# The default is a blue background, unreadable in Catppuccin
$PSStyle.FileInfo.Directory = $PSStyle.Bold + $PSStyle.Foreground.Blue

Set-PSReadLineOption -EditMode Vi -ViModeIndicator Cursor -HistoryNoDuplicates
Set-PSReadLineOption -PredictionSource HistoryAndPlugin -PredictionViewStyle InlineView
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
if ($IsWindows) {
    # The defaults use white, greys and yellow, too faint on Catppuccin Latte's light background
    Set-PSReadLineOption -Colors @{
        Command          = $PSStyle.Foreground.Blue
        Parameter        = $PSStyle.Foreground.Cyan
        Operator         = "`e[39m" # default text
        Number           = "`e[39m" # default text
        Type             = "`e[39m" # default text
        Member           = "`e[39m" # default text
        InlinePrediction = $PSStyle.Foreground.FromRgb(0x8C8FA1)
    }
}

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
