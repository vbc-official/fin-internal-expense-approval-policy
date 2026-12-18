import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
