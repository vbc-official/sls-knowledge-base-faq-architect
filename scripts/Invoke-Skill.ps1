<#
.SYNOPSIS
PowerShell runner for standalone skill repository sls-knowledge-base-faq-architect.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/sls-knowledge-base-faq-architect'
)

$ErrorActionPreference = 'Stop'
$SkillId = '199'
$SkillSlug = 'sls-knowledge-base-faq-architect'
$RepoUrl = 'https://github.com/vbc-official/sls-knowledge-base-faq-architect.git'

$RequiredInputs = @(
    @{ Field = 'Lịch sử 200-500 ticket/tin nhắn gần nhất'; Detail = 'Dữ liệu các câu hỏi lặp lại nhiều nhất từ Hotline, Chat và Email trong 3 tháng qua.' },
    @{ Field = 'Tài liệu sản phẩm & Chính sách nội bộ'; Detail = 'Hướng dẫn sử dụng, quy định bảo hành, thanh toán, giao nhận mới nhất.' },
    @{ Field = 'Nền tảng lưu trữ Help Center'; Detail = 'Website FAQ, Notion public, Zendesk Guide, Intercom Articles hoặc dữ liệu nạp cho Chatbot AI.' },
    @{ Field = 'Ngôn ngữ thương hiệu (Tone of Voice)'; Detail = 'Văn phong thân thiện, dễ hiểu, nhất quán với khách hàng mục tiêu.' }
)
$Checklist = @(
    'Sơ đồ cấu trúc danh mục Kho tri thức (Knowledge Base Taxonomy).',
    'Bộ mẫu chuẩn bài viết FAQ & Hướng dẫn từng bước (Standard Article Template).',
    'Danh sách 20-30 bài viết FAQ ưu tiên giải quyết 70-80% câu hỏi lặp lại.',
    'Quy trình bảo trì, đo lường Helpfulness Score và đồng bộ dữ liệu cho Chatbot/CSKH.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Xây dựng Kho câu hỏi thường gặp (FAQ) và tài liệu tự phục vụ khách hàng'
            Category = 'Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng'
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
