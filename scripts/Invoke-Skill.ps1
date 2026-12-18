<#
.SYNOPSIS
PowerShell runner for standalone skill repository reb-ehsmt-analysis-compliance.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/reb-ehsmt-analysis-compliance'
)

$ErrorActionPreference = 'Stop'
$SkillId = '340'
$SkillSlug = 'reb-ehsmt-analysis-compliance'
$RepoUrl = 'https://github.com/vbc-official/reb-ehsmt-analysis-compliance.git'

$RequiredInputs = @(
    @{ Field = 'Toàn văn E-HSMT và phụ lục'; Detail = 'Bảng dữ liệu đấu thầu (BDL), Tiêu chuẩn đánh giá (Chương III), Yêu cầu kỹ thuật/Bản vẽ (Chương V) và Điều kiện hợp đồng.' },
    @{ Field = 'Thông báo mời thầu (TBMT)'; Detail = 'Thời điểm đóng thầu, mở thầu, giá gói thầu, bảo đảm dự thầu, hình thức hợp đồng và thời gian thực hiện.' },
    @{ Field = 'Hồ sơ năng lực hiện có của nhà thầu'; Detail = 'Doanh thu bình quân 3 năm, hợp đồng tương tự, nhân sự chủ chốt, thiết bị và hạn mức tín dụng hiện có.' },
    @{ Field = 'Quy mô liên danh dự kiến (nếu có)'; Detail = 'Nhu cầu liên danh với đối tác hoặc sử dụng thầu phụ để bù đắp phần năng lực/kinh nghiệm còn thiếu.' }
)
$Checklist = @(
    'Báo cáo phân tích E-HSMT và đề xuất quyết định Go / No-Go.',
    'Bảng kiểm Ma trận tuân thủ (Compliance Matrix) cho toàn bộ tiêu chí Hợp lệ - Năng lực - Kỹ thuật - Tài chính.',
    'Danh sách các điểm cần làm rõ E-HSMT (nếu có) gửi Bên mời thầu.',
    'Kế hoạch tiến độ lập E-HSDT kèm phân công nhân sự phụ trách từng phần.'
)

$WorkflowSteps = @(
    @{ Step = 'Trích xuất thông số cốt lõi từ Thông báo mời thầu & Bảng dữ liệu (BDL)'; Actions = @('Ghi nhận chính xác: Mã TBMT, Thời điểm đóng thầu, Giá gói thầu, Giá trị và thời hạn hiệu lực Bảo đảm dự thầu, Thời gian hiệu lực E-HSDT.', 'Kiểm tra phương pháp đánh giá (Giá thấp nhất, Giá đánh giá hay Kết hợp kỹ thuật và giá) và loại hợp đồng (Trọn gói, Đơn giá cố định, Đơn giá điều chỉnh).') },
    @{ Step = 'Phân tích Tiêu chuẩn đánh giá Năng lực và Kinh nghiệm (Chương III)'; Actions = @('Kiểm tra yêu cầu doanh thu bình quân hàng năm, giá trị tài sản ròng, nghĩa vụ thuế và số lượng/giá trị Hợp đồng tương tự.', 'Rà soát yêu cầu về nhân sự chủ chốt (bằng cấp, chứng chỉ hành nghề, số năm kinh nghiệm, kinh nghiệm trong công việc tương tự) và thiết bị thi công chủ yếu.') },
    @{ Step = 'Phân tích Tiêu chuẩn đánh giá Kỹ thuật và Yêu cầu kỹ thuật (Chương V)'; Actions = @('Tách riêng các tiêu chí Đạt/Không đạt (tiêu chí tiên quyết) và các tiêu chí chấm điểm (nếu đánh giá theo thang điểm, lưu ý điểm tối thiểu từng mục và tổng điểm tối thiểu).', 'Kiểm tra các yêu cầu đặc thù về nhãn hiệu, xuất xứ hàng hóa, chứng chỉ ISO, giải pháp kỹ thuật, tiến độ thi công và cam kết bảo hành.') },
    @{ Step = 'Rà soát bất cập trong E-HSMT và đánh giá Go / No-Go'; Actions = @('So sánh năng lực thực tế của công ty với từng yêu cầu của E-HSMT để xác định khoảng trống (Gap) cần liên danh, thuê thiết bị hoặc tuyển/huy động nhân sự.', 'Phát hiện các điều khoản có dấu hiệu định hướng/hạn chế nhà thầu (như nêu đích danh nhãn hiệu mà không có cụm từ ''hoặc tương đương'', yêu cầu nhân sự có đóng BHXH tại địa phương) để gửi yêu cầu làm rõ trước hạn.') },
    @{ Step = 'Lập Ma trận tuân thủ (Compliance Matrix) và phân công nhiệm vụ'; Actions = @('Lập bảng checklist từng đầu mục tài liệu phải chuẩn bị (Webform trên hệ thống và file đính kèm) gắn người chịu trách nhiệm và deadline hoàn thành.', 'Chốt mốc hoàn thành nháp E-HSDT trước ngày đóng thầu tối thiểu 48 giờ để rà soát chéo.') }
)
$Rules = @(
    'Nguyên tắc đánh giá Hợp đồng tương tự (Thông tư 06/2024): Thông thường yêu cầu tối thiểu N hợp đồng có tính chất tương tự và giá trị mỗi hợp đồng >= 50% (hoặc 70% tùy gói thầu) giá trị công việc tương ứng trong gói thầu đang xét.',
    'Doanh thu bình quân hàng năm yêu cầu thường = (Giá gói thầu / Thời gian thực hiện gói thầu tính theo năm) x Hệ số k (thường k = 1,5).',
    'Nếu nhà thầu không đáp ứng chỉ 01 tiêu chí tiên quyết (Tính hợp lệ hoặc Năng lực kinh nghiệm bắt buộc), E-HSDT sẽ bị loại ở bước đánh giá sơ bộ mà không được xét đến giá dự thầu.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Phân tích Hồ sơ mời thầu (E-HSMT) và lập bảng kiểm tiêu chí đánh giá'
            Category = 'Bất động sản, Xây dựng & Đấu thầu'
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
