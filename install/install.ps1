# harness-setup installer — wires skills + prompt-commands into Claude Code, Pi, and oh-my-pi.
# Safe to re-run. Detects which harnesses are installed and copies (or links) into each.
# Usage: .\install.ps1 [-Link]

param(
    [switch]$Link
)

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RootDir = Resolve-Path (Join-Path $ScriptDir "..")

$SkillsSrc = Join-Path $RootDir "skills"
$PromptsSrc = Join-Path $RootDir "prompts"

$Skills = @("harness-init", "session-start", "session-wrap")
$Prompts = @("init-harness.md", "resume-work.md", "wrap-session.md", "context-low.md", "review-gate.md")

$installed = 0
$skipped = 0

function Copy-Or-Link {
    param(
        [string]$Src,
        [string]$Dst
    )
    if ($Link) {
        # Use directory junction on Windows (requires admin or Developer Mode for symlinks)
        $parent = Split-Path -Parent $Dst
        if (-not (Test-Path $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
        # Remove existing before linking
        if (Test-Path $Dst) { Remove-Item $Dst -Recurse -Force }
        New-Item -ItemType Junction -Path $Dst -Target $Src | Out-Null
        Write-Host "  linked: $Dst -> $Src"
    } else {
        $parent = Split-Path -Parent $Dst
        if (-not (Test-Path $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
        if (Test-Path $Dst) { Remove-Item $Dst -Recurse -Force }
        Copy-Item -Path $Src -Destination $Dst -Recurse
        Write-Host "  copied: $Dst"
    }
}

# --- Claude Code ---
$ClaudeSkills = Join-Path $env:USERPROFILE ".claude\skills"
$ClaudeCommands = Join-Path $env:USERPROFILE ".claude\commands"
$ClaudeDir = Join-Path $env:USERPROFILE ".claude"

if ((Test-Path $ClaudeDir) -or (Test-Path $ClaudeSkills)) {
    Write-Host ""
    Write-Host "=== Claude Code ==="
    foreach ($skill in $Skills) {
        $src = Join-Path $SkillsSrc $skill
        if (Test-Path $src) {
            Copy-Or-Link $src (Join-Path $ClaudeSkills $skill)
            $installed++
        }
    }
    foreach ($prompt in $Prompts) {
        $src = Join-Path $PromptsSrc $prompt
        if (Test-Path $src) {
            Copy-Or-Link $src (Join-Path $ClaudeCommands $prompt)
            $installed++
        }
    }
} else {
    Write-Host ""
    Write-Host "=== Claude Code: skipped (no ~/.claude directory) ==="
    $skipped++
}

# --- Pi ---
$PiSkills = Join-Path $env:USERPROFILE ".pi\agent\skills"
$PiPrompts = Join-Path $env:USERPROFILE ".pi\agent\prompts"
$PiDir = Join-Path $env:USERPROFILE ".pi"

if ((Test-Path $PiDir) -or (Test-Path (Join-Path $env:USERPROFILE ".pi\agent"))) {
    Write-Host ""
    Write-Host "=== Pi ==="
    foreach ($skill in $Skills) {
        $src = Join-Path $SkillsSrc $skill
        if (Test-Path $src) {
            Copy-Or-Link $src (Join-Path $PiSkills $skill)
            $installed++
        }
    }
    foreach ($prompt in $Prompts) {
        $src = Join-Path $PromptsSrc $prompt
        if (Test-Path $src) {
            Copy-Or-Link $src (Join-Path $PiPrompts $prompt)
            $installed++
        }
    }
} else {
    Write-Host ""
    Write-Host "=== Pi: skipped (no ~/.pi directory) ==="
    $skipped++
}

# --- oh-my-pi ---
$OmpSkills = Join-Path $env:USERPROFILE ".omp\agent\skills"
$OmpCommands = Join-Path $env:USERPROFILE ".omp\agent\commands"
$OmpDir = Join-Path $env:USERPROFILE ".omp"

if ((Test-Path $OmpDir) -or (Test-Path (Join-Path $env:USERPROFILE ".omp\agent"))) {
    Write-Host ""
    Write-Host "=== oh-my-pi ==="
    foreach ($skill in $Skills) {
        $src = Join-Path $SkillsSrc $skill
        if (Test-Path $src) {
            Copy-Or-Link $src (Join-Path $OmpSkills $skill)
            $installed++
        }
    }
    foreach ($prompt in $Prompts) {
        $src = Join-Path $PromptsSrc $prompt
        if (Test-Path $src) {
            Copy-Or-Link $src (Join-Path $OmpCommands $prompt)
            $installed++
        }
    }
} else {
    Write-Host ""
    Write-Host "=== oh-my-pi: skipped (no ~/.omp directory) ==="
    $skipped++
}

Write-Host ""
Write-Host "=== Summary ==="
Write-Host "Installed: $installed item(s)"
Write-Host "Skipped:   $skipped harness(es) not found"
Write-Host ""

if ($installed -eq 0) {
    Write-Host "No harness directories found. Install at least one of:"
    Write-Host "  - Claude Code (creates ~/.claude on first run)"
    Write-Host "  - Pi (creates ~/.pi on first run)"
    Write-Host "  - oh-my-pi (creates ~/.omp on first run)"
}