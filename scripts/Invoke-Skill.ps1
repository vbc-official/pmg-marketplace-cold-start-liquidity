<#
.SYNOPSIS
PowerShell runner for standalone skill repository pmg-marketplace-cold-start-liquidity.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/pmg-marketplace-cold-start-liquidity'
)

$ErrorActionPreference = 'Stop'
$SkillId = '270'
$SkillSlug = 'pmg-marketplace-cold-start-liquidity'
$RepoUrl = 'https://github.com/vbc-official/pmg-marketplace-cold-start-liquidity.git'

$RequiredInputs = @(
    @{ Field = 'Supply & Demand Sides'; Detail = 'Who provides value, who consumes it, and which side is scarcer or harder to retain.' },
    @{ Field = 'Transaction Type & Frequency'; Detail = 'Average order value (AOV), repeat frequency, and whether matching is geographic or global.' },
    @{ Field = 'Current Funnel & Liquidity Data'; Detail = 'Existing listings, search queries with zero results, match conversion rate, and time-to-first-transaction.' },
    @{ Field = 'Launch Constraints'; Detail = 'Available ops/marketing budget, trust/safety requirements, and target launch wedge.' }
)
$Checklist = @(
    'Minimum Viable Wedge definition (geography/category/persona) and expansion gate criteria.',
    'Supply-seeding and single-player utility playbook for the constrained side.',
    'Liquidity dashboard spec tracking search-fill rate, time-to-match, and seller time-to-first-payout.',
    'Trust, safety, and anti-disintermediation mechanism checklist.'
)

$WorkflowSteps = @(
    @{ Step = 'Pick the Minimum Viable Wedge'; Actions = @('Constrain the initial market by geography, category, or time window until 10x density is achievable.', 'Verify the wedge has sufficient repeat frequency and pain to sustain organic word-of-mouth.') },
    @{ Step = 'Identify the Constrained Side and Seed Supply'; Actions = @('Determine whether supply or demand is the bottleneck and focus 80% of early acquisition there.', 'Use non-scalable seeding tactics: manual curation, single-player SaaS tools, or piggybacking on existing directories/communities.') },
    @{ Step = 'Engineer Trust, Matching, and Time-to-First-Win'; Actions = @('Design fast matching (curated recommendations or instant booking) so buyers do not face empty search results.', 'Add trust primitives (verified profiles, escrow, reviews, guarantees) to overcome stranger anxiety.') },
    @{ Step = 'Instrument True Liquidity Metrics'; Actions = @('Track Buyer Liquidity (search-to-match rate, zero-result search %) and Seller Liquidity (utilization rate, time-to-first-payout).', 'Set a strict density threshold before expanding to the next city or category.') },
    @{ Step = 'Prevent Disintermediation and Scale'; Actions = @('Ensure on-platform value (payments, insurance, workflow tools, reputation) exceeds the take rate so repeat users do not bypass the platform.', 'Replicate the validated wedge playbook into adjacent bowling-pin segments.') }
)
$Rules = @(
    'Liquidity Definition: `Buyer Liquidity = (Searches/Requests resulting in a transaction within T hours) / Total Searches`.',
    'Single-Player Utility Rule: Supply must get immediate standalone value (scheduling, invoicing, portfolio) even with 0 marketplace demand.',
    'Expansion Gate: Do not open Market N+1 until Market N hits sustainable liquidity (e.g., >= 40% match rate and positive unit economics).',
    'Take-Rate Justification: Platform value (trust, discovery, tooling) must visibly exceed the commission fee or users will disintermediate.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Solving Two-Sided Marketplace Cold-Start and Liquidity Challenges'
            Category = 'Product Management & Agile'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
