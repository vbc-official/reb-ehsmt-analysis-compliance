#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="340"
SKILL_SLUG="reb-ehsmt-analysis-compliance"
REPO_URL="https://github.com/vbc-official/reb-ehsmt-analysis-compliance.git"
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
  printf '  - %s: %s\n' "Toàn văn E-HSMT và phụ lục" "Bảng dữ liệu đấu thầu (BDL), Tiêu chuẩn đánh giá (Chương III), Yêu cầu kỹ thuật/Bản vẽ (Chương V) và Điều kiện hợp đồng."
  printf '  - %s: %s\n' "Thông báo mời thầu (TBMT)" "Thời điểm đóng thầu, mở thầu, giá gói thầu, bảo đảm dự thầu, hình thức hợp đồng và thời gian thực hiện."
  printf '  - %s: %s\n' "Hồ sơ năng lực hiện có của nhà thầu" "Doanh thu bình quân 3 năm, hợp đồng tương tự, nhân sự chủ chốt, thiết bị và hạn mức tín dụng hiện có."
  printf '  - %s: %s\n' "Quy mô liên danh dự kiến (nếu có)" "Nhu cầu liên danh với đối tác hoặc sử dụng thầu phụ để bù đắp phần năng lực/kinh nghiệm còn thiếu."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Báo cáo phân tích E-HSMT và đề xuất quyết định Go / No-Go."
  printf '%s\n' "2. [ ] Bảng kiểm Ma trận tuân thủ (Compliance Matrix) cho toàn bộ tiêu chí Hợp lệ - Năng lực - Kỹ thuật - Tài chính."
  printf '%s\n' "3. [ ] Danh sách các điểm cần làm rõ E-HSMT (nếu có) gửi Bên mời thầu."
  printf '%s\n' "4. [ ] Kế hoạch tiến độ lập E-HSDT kèm phân công nhân sự phụ trách từng phần."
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
