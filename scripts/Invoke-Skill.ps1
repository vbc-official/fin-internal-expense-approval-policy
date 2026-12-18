<#
.SYNOPSIS
PowerShell runner for standalone skill repository fin-internal-expense-approval-policy.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/fin-internal-expense-approval-policy'
)

$ErrorActionPreference = 'Stop'
$SkillId = '240'
$SkillSlug = 'fin-internal-expense-approval-policy'
$RepoUrl = 'https://github.com/vbc-official/fin-internal-expense-approval-policy.git'

$RequiredInputs = @(
    @{ Field = 'Sơ đồ tổ chức & Cấp bậc nhân sự'; Detail = 'Các cấp quản lý (Trưởng nhóm, Trưởng phòng, Giám đốc khối, CFO, CEO, Chủ tịch HĐQT).' },
    @{ Field = 'Danh mục các nhóm chi phí thường xuyên'; Detail = 'Công tác phí (vé máy bay, khách sạn, phụ cấp), tiếp khách, mua sắm tài sản/CCDC, marketing, thuê dịch vụ ngoài.' },
    @{ Field = 'Mức ngân sách & Quy mô giao dịch'; Detail = 'Giá trị đơn hàng trung bình và mức độ rủi ro mà từng cấp quản lý được phép tự quyết.' },
    @{ Field = 'Yêu cầu chứng từ kế toán thuế'; Detail = 'Quy định hóa đơn điện tử, hợp đồng, biên bản nghiệm thu, bảng kê để đảm bảo chi phí hợp lệ về thuế.' }
)
$Checklist = @(
    'Văn bản Quy chế chi tiêu nội bộ hoàn chỉnh (có hiệu lực thi hành).',
    'Bảng Ma trận phân quyền phê duyệt (DOA Matrix) theo ngưỡng tiền và loại chi phí.',
    'Bảng Định mức công tác phí, tiếp khách và phụ cấp theo cấp bậc.',
    'Bộ biểu mẫu chuẩn (Đề nghị tạm ứng, Thanh toán, Hoàn ứng) và Checklist chứng từ hợp lệ.'
)

$WorkflowSteps = @(
    @{ Step = 'Phân loại các nhóm chi phí và thiết lập Định mức chi tiêu chuẩn'; Actions = @('Xây dựng bảng định mức cụ thể theo cấp bậc nhân sự cho Công tác phí (hạng vé, định mức phòng khách sạn theo tỉnh/thành, tiền ăn/ngày), Tiếp khách và Cước điện thoại/xăng xe.', 'Quy định rõ các khoản chi KHÔNG được hoàn ứng (chi phí cá nhân, phạt vi phạm giao thông, chi không có chứng từ hợp lệ).') },
    @{ Step = 'Thiết kế Ma trận phân quyền phê duyệt (DOA Matrix)'; Actions = @('Phân chia ngưỡng giá trị phê duyệt (ví dụ: < 5 triệu, 5-30 triệu, 30-200 triệu, > 200 triệu) gắn với từng chức danh ký duyệt.', 'Tách biệt 2 luồng: Khoản chi ĐÃ nằm trong ngân sách năm được duyệt (duyệt nhanh) và Khoản chi NGOÀI ngân sách (cần CFO/CEO phê duyệt bổ sung).') },
    @{ Step = 'Chuẩn hóa quy trình Tạm ứng - Thanh toán - Hoàn ứng (P2P)'; Actions = @('Quy định thời hạn hoàn ứng bắt buộc (ví dụ: trong vòng 5-7 ngày làm việc sau khi kết thúc công tác) và chặn tạm ứng mới nếu chưa hoàn ứng cũ.', 'Quy định bộ chứng từ tối thiểu cho từng loại chi phí (Đề nghị thanh toán, PO/Hợp đồng, Biên bản bàn giao, Hóa đơn GTGT).') },
    @{ Step = 'Thiết lập nguyên tắc kiểm soát chống lách ngưỡng'; Actions = @('Đưa điều khoản cấm chia nhỏ hóa đơn hoặc tách một hợp đồng lớn thành nhiều đơn hàng nhỏ để lách hạn mức phê duyệt.', 'Áp dụng quy tắc phân tách nhiệm vụ: Người đề xuất chi, Người phê duyệt, Người giữ tiền/chuyển khoản và Người hạch toán không được là cùng một người.') },
    @{ Step = 'Ban hành, đào tạo nội bộ và số hóa luồng duyệt'; Actions = @('Trình cấp có thẩm quyền ký ban hành Quy chế và phổ biến đến toàn bộ nhân viên kèm biểu mẫu chuẩn.', 'Cấu hình ma trận duyệt lên phần mềm (ERP, Base, Lark hoặc Google Form/Sheet) kèm SLA thời gian xử lý thanh toán cố định.') }
)
$Rules = @(
    'Nguyên tắc 3 khớp khi duyệt chi: Khớp Ngân sách (hoặc có duyệt vượt) + Khớp Thẩm quyền DOA + Khớp Chứng từ thực tế.',
    'Giới hạn tạm ứng: Mỗi cá nhân không giữ quá 2 khoản tạm ứng chưa hoàn hoặc quá hạn 15 ngày.',
    'Thanh toán qua ngân hàng: Bắt buộc chuyển khoản từ tài khoản công ty cho hóa đơn từ ngưỡng luật định trở lên để được khấu trừ thuế GTGT và tính chi phí được trừ.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Xây dựng Quy chế chi tiêu nội bộ và ma trận phê duyệt thanh toán'
            Category = 'Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn'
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
