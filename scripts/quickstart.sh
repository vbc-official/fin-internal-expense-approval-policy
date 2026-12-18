#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="240"
SKILL_SLUG="fin-internal-expense-approval-policy"
REPO_URL="https://github.com/vbc-official/fin-internal-expense-approval-policy.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Sơ đồ tổ chức & Cấp bậc nhân sự" "Các cấp quản lý (Trưởng nhóm, Trưởng phòng, Giám đốc khối, CFO, CEO, Chủ tịch HĐQT)."
  printf '  - %s: %s\n' "Danh mục các nhóm chi phí thường xuyên" "Công tác phí (vé máy bay, khách sạn, phụ cấp), tiếp khách, mua sắm tài sản/CCDC, marketing, thuê dịch vụ ngoài."
  printf '  - %s: %s\n' "Mức ngân sách & Quy mô giao dịch" "Giá trị đơn hàng trung bình và mức độ rủi ro mà từng cấp quản lý được phép tự quyết."
  printf '  - %s: %s\n' "Yêu cầu chứng từ kế toán thuế" "Quy định hóa đơn điện tử, hợp đồng, biên bản nghiệm thu, bảng kê để đảm bảo chi phí hợp lệ về thuế."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Văn bản Quy chế chi tiêu nội bộ hoàn chỉnh (có hiệu lực thi hành)."
  printf '%s\n' "2. [ ] Bảng Ma trận phân quyền phê duyệt (DOA Matrix) theo ngưỡng tiền và loại chi phí."
  printf '%s\n' "3. [ ] Bảng Định mức công tác phí, tiếp khách và phụ cấp theo cấp bậc."
  printf '%s\n' "4. [ ] Bộ biểu mẫu chuẩn (Đề nghị tạm ứng, Thanh toán, Hoàn ứng) và Checklist chứng từ hợp lệ."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
