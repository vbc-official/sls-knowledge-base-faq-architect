#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="199"
SKILL_SLUG="sls-knowledge-base-faq-architect"
REPO_URL="https://github.com/vbc-official/sls-knowledge-base-faq-architect.git"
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
  printf '  - %s: %s\n' "Lịch sử 200-500 ticket/tin nhắn gần nhất" "Dữ liệu các câu hỏi lặp lại nhiều nhất từ Hotline, Chat và Email trong 3 tháng qua."
  printf '  - %s: %s\n' "Tài liệu sản phẩm & Chính sách nội bộ" "Hướng dẫn sử dụng, quy định bảo hành, thanh toán, giao nhận mới nhất."
  printf '  - %s: %s\n' "Nền tảng lưu trữ Help Center" "Website FAQ, Notion public, Zendesk Guide, Intercom Articles hoặc dữ liệu nạp cho Chatbot AI."
  printf '  - %s: %s\n' "Ngôn ngữ thương hiệu (Tone of Voice)" "Văn phong thân thiện, dễ hiểu, nhất quán với khách hàng mục tiêu."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Sơ đồ cấu trúc danh mục Kho tri thức (Knowledge Base Taxonomy)."
  printf '%s\n' "2. [ ] Bộ mẫu chuẩn bài viết FAQ & Hướng dẫn từng bước (Standard Article Template)."
  printf '%s\n' "3. [ ] Danh sách 20-30 bài viết FAQ ưu tiên giải quyết 70-80% câu hỏi lặp lại."
  printf '%s\n' "4. [ ] Quy trình bảo trì, đo lường Helpfulness Score và đồng bộ dữ liệu cho Chatbot/CSKH."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Khai thác dữ liệu câu hỏi thực tế (Top 20% Drivers)"
  printf '   - %s\n' "Phân loại 200-500 yêu cầu hỗ trợ gần nhất để tìm ra Top 20-30 câu hỏi chiếm 70-80% tổng lưu lượng hỏi đáp."
  printf '   - %s\n' "Ghi nhận chính xác các từ khóa tự nhiên mà khách hàng hay gõ/nói thay vì dùng thuật ngữ kỹ thuật nội bộ."
  printf '%s\n' "2. Thiết kế Cấu trúc danh mục (Taxonomy) trực quan"
  printf '   - %s\n' "Chia cây thư mục tối đa 2-3 cấp (Ví dụ: Bắt đầu sử dụng -> Thanh toán & Hóa đơn -> Giao nhận & Đổi trả -> Xử lý sự cố)."
  printf '   - %s\n' "Đặt thanh tìm kiếm (Search Bar) nổi bật và ghim 5-6 câu hỏi phổ biến nhất ngay trang chủ Help Center."
  printf '%s\n' "3. Biên soạn bài viết hướng dẫn chuẩn (Article Template)"
  printf '   - %s\n' "Đặt tiêu đề bài viết dưới dạng câu hỏi hoặc hành động cụ thể (ví dụ: 'Làm thế nào để xuất hóa đơn GTGT?')."
  printf '   - %s\n' "Trình bày câu trả lời theo từng bước đánh số (1, 2, 3), in đậm tên nút bấm, chèn ảnh chụp màn hình có khoanh đỏ hoặc video ngắn <= 60 giây."
  printf '%s\n' "4. Tích hợp nút đánh giá hữu ích và lối thoát liên hệ nhân viên"
  printf '   - %s\n' "Đặt nút phản hồi 'Bài viết này có hữu ích không? (Có / Không)' ở cuối mỗi bài để đo chất lượng nội dung."
  printf '   - %s\n' "Luôn cung cấp nút 'Liên hệ hỗ trợ' rõ ràng nếu bài viết chưa giải quyết được vấn đề, tránh bẫy khách hàng trong vòng lặp tự động."
  printf '%s\n' "5. Thiết lập quy trình cập nhật đồng bộ với sản phẩm mới"
  printf '   - %s\n' "Quy định mỗi khi ra tính năng mới hoặc đổi chính sách, tài liệu FAQ phải được cập nhật trước hoặc chậm nhất trong ngày phát hành."
  printf '   - %s\n' "Rà soát các từ khóa khách tìm kiếm nhưng trả về '0 kết quả' hàng tháng để bổ sung bài viết mới."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Quy tắc 3 cú nhấp (3-Click Rule): Khách hàng phải tìm thấy câu trả lời mình cần trong tối đa 3 lần nhấp chuột hoặc 1 lần tìm kiếm."
  printf '  * %s\n' "Tỷ lệ hữu ích mục tiêu (Article Helpfulness): >= 80% lượt đánh giá 'Có'; bài viết nào dưới 60% phải được viết lại ngay."
  printf '  * %s\n' "Chuẩn độ dài bài FAQ: Trả lời trực diện ngay 2 dòng đầu tiên, toàn bài lý tưởng trong 150-400 từ."
    ;;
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
