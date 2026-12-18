#!/usr/bin/env python3
"""Python runner and input validator for fin-internal-expense-approval-policy."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "240",
  "slug": "fin-internal-expense-approval-policy",
  "title": "Xây dựng Quy chế chi tiêu nội bộ và ma trận phê duyệt thanh toán",
  "description": "Soạn thảo Quy chế chi tiêu nội bộ (Internal Expense Policy) và Ma trận phân quyền phê duyệt (DOA - Delegation of Authority) rõ ràng, giúp kiểm soát chặt ngân sách, minh bạch định mức công tác phí/tiếp khách và tăng tốc độ giải ngân.",
  "category": "Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Sơ đồ tổ chức & Cấp bậc nhân sự",
      "detail": "Các cấp quản lý (Trưởng nhóm, Trưởng phòng, Giám đốc khối, CFO, CEO, Chủ tịch HĐQT)."
    },
    {
      "field": "Danh mục các nhóm chi phí thường xuyên",
      "detail": "Công tác phí (vé máy bay, khách sạn, phụ cấp), tiếp khách, mua sắm tài sản/CCDC, marketing, thuê dịch vụ ngoài."
    },
    {
      "field": "Mức ngân sách & Quy mô giao dịch",
      "detail": "Giá trị đơn hàng trung bình và mức độ rủi ro mà từng cấp quản lý được phép tự quyết."
    },
    {
      "field": "Yêu cầu chứng từ kế toán thuế",
      "detail": "Quy định hóa đơn điện tử, hợp đồng, biên bản nghiệm thu, bảng kê để đảm bảo chi phí hợp lệ về thuế."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Phân loại các nhóm chi phí và thiết lập Định mức chi tiêu chuẩn",
      "actions": [
        "Xây dựng bảng định mức cụ thể theo cấp bậc nhân sự cho Công tác phí (hạng vé, định mức phòng khách sạn theo tỉnh/thành, tiền ăn/ngày), Tiếp khách và Cước điện thoại/xăng xe.",
        "Quy định rõ các khoản chi KHÔNG được hoàn ứng (chi phí cá nhân, phạt vi phạm giao thông, chi không có chứng từ hợp lệ)."
      ]
    },
    {
      "stepTitle": "Thiết kế Ma trận phân quyền phê duyệt (DOA Matrix)",
      "actions": [
        "Phân chia ngưỡng giá trị phê duyệt (ví dụ: < 5 triệu, 5-30 triệu, 30-200 triệu, > 200 triệu) gắn với từng chức danh ký duyệt.",
        "Tách biệt 2 luồng: Khoản chi ĐÃ nằm trong ngân sách năm được duyệt (duyệt nhanh) và Khoản chi NGOÀI ngân sách (cần CFO/CEO phê duyệt bổ sung)."
      ]
    },
    {
      "stepTitle": "Chuẩn hóa quy trình Tạm ứng - Thanh toán - Hoàn ứng (P2P)",
      "actions": [
        "Quy định thời hạn hoàn ứng bắt buộc (ví dụ: trong vòng 5-7 ngày làm việc sau khi kết thúc công tác) và chặn tạm ứng mới nếu chưa hoàn ứng cũ.",
        "Quy định bộ chứng từ tối thiểu cho từng loại chi phí (Đề nghị thanh toán, PO/Hợp đồng, Biên bản bàn giao, Hóa đơn GTGT)."
      ]
    },
    {
      "stepTitle": "Thiết lập nguyên tắc kiểm soát chống lách ngưỡng",
      "actions": [
        "Đưa điều khoản cấm chia nhỏ hóa đơn hoặc tách một hợp đồng lớn thành nhiều đơn hàng nhỏ để lách hạn mức phê duyệt.",
        "Áp dụng quy tắc phân tách nhiệm vụ: Người đề xuất chi, Người phê duyệt, Người giữ tiền/chuyển khoản và Người hạch toán không được là cùng một người."
      ]
    },
    {
      "stepTitle": "Ban hành, đào tạo nội bộ và số hóa luồng duyệt",
      "actions": [
        "Trình cấp có thẩm quyền ký ban hành Quy chế và phổ biến đến toàn bộ nhân viên kèm biểu mẫu chuẩn.",
        "Cấu hình ma trận duyệt lên phần mềm (ERP, Base, Lark hoặc Google Form/Sheet) kèm SLA thời gian xử lý thanh toán cố định."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc 3 khớp khi duyệt chi: Khớp Ngân sách (hoặc có duyệt vượt) + Khớp Thẩm quyền DOA + Khớp Chứng từ thực tế.",
    "Giới hạn tạm ứng: Mỗi cá nhân không giữ quá 2 khoản tạm ứng chưa hoàn hoặc quá hạn 15 ngày.",
    "Thanh toán qua ngân hàng: Bắt buộc chuyển khoản từ tài khoản công ty cho hóa đơn từ ngưỡng luật định trở lên để được khấu trừ thuế GTGT và tính chi phí được trừ."
  ],
  "pitfalls": [
    "Dồn mọi chữ ký lên Tổng Giám đốc (kể cả mua văn phòng phẩm vài trăm nghìn), khiến sếp quá tải và quy trình đình trệ.",
    "Quy định định mức công tác phí quá chung chung ('chi theo thực tế hợp lý'), tạo kẽ hở chi tiêu xa hoa và tranh cãi khi quyết toán.",
    "Nhân viên giữ tiền tạm ứng hàng tháng trời không hoàn ứng, đến cuối năm dồn đống hóa đơn không hợp lệ."
  ],
  "checklist": [
    "Văn bản Quy chế chi tiêu nội bộ hoàn chỉnh (có hiệu lực thi hành).",
    "Bảng Ma trận phân quyền phê duyệt (DOA Matrix) theo ngưỡng tiền và loại chi phí.",
    "Bảng Định mức công tác phí, tiếp khách và phụ cấp theo cấp bậc.",
    "Bộ biểu mẫu chuẩn (Đề nghị tạm ứng, Thanh toán, Hoàn ứng) và Checklist chứng từ hợp lệ."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
