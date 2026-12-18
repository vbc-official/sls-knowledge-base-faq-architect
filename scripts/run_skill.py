#!/usr/bin/env python3
"""Python runner and input validator for sls-knowledge-base-faq-architect."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "199",
  "slug": "sls-knowledge-base-faq-architect",
  "title": "Xây dựng Kho câu hỏi thường gặp (FAQ) và tài liệu tự phục vụ khách hàng",
  "description": "Thiết kế cấu trúc Kho tri thức khách hàng (Knowledge Base / Help Center) và bộ câu hỏi thường gặp (FAQ) chuẩn hóa, dễ tìm kiếm bằng ngôn ngữ đời thường, giúp khách hàng tự giải quyết vấn đề nhanh chóng (Self-service) và giảm tải 30-50% lượng ticket cho đội CSKH.",
  "category": "Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Lịch sử 200-500 ticket/tin nhắn gần nhất",
      "detail": "Dữ liệu các câu hỏi lặp lại nhiều nhất từ Hotline, Chat và Email trong 3 tháng qua."
    },
    {
      "field": "Tài liệu sản phẩm & Chính sách nội bộ",
      "detail": "Hướng dẫn sử dụng, quy định bảo hành, thanh toán, giao nhận mới nhất."
    },
    {
      "field": "Nền tảng lưu trữ Help Center",
      "detail": "Website FAQ, Notion public, Zendesk Guide, Intercom Articles hoặc dữ liệu nạp cho Chatbot AI."
    },
    {
      "field": "Ngôn ngữ thương hiệu (Tone of Voice)",
      "detail": "Văn phong thân thiện, dễ hiểu, nhất quán với khách hàng mục tiêu."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Khai thác dữ liệu câu hỏi thực tế (Top 20% Drivers)",
      "actions": [
        "Phân loại 200-500 yêu cầu hỗ trợ gần nhất để tìm ra Top 20-30 câu hỏi chiếm 70-80% tổng lưu lượng hỏi đáp.",
        "Ghi nhận chính xác các từ khóa tự nhiên mà khách hàng hay gõ/nói thay vì dùng thuật ngữ kỹ thuật nội bộ."
      ]
    },
    {
      "stepTitle": "Thiết kế Cấu trúc danh mục (Taxonomy) trực quan",
      "actions": [
        "Chia cây thư mục tối đa 2-3 cấp (Ví dụ: Bắt đầu sử dụng -> Thanh toán & Hóa đơn -> Giao nhận & Đổi trả -> Xử lý sự cố).",
        "Đặt thanh tìm kiếm (Search Bar) nổi bật và ghim 5-6 câu hỏi phổ biến nhất ngay trang chủ Help Center."
      ]
    },
    {
      "stepTitle": "Biên soạn bài viết hướng dẫn chuẩn (Article Template)",
      "actions": [
        "Đặt tiêu đề bài viết dưới dạng câu hỏi hoặc hành động cụ thể (ví dụ: 'Làm thế nào để xuất hóa đơn GTGT?').",
        "Trình bày câu trả lời theo từng bước đánh số (1, 2, 3), in đậm tên nút bấm, chèn ảnh chụp màn hình có khoanh đỏ hoặc video ngắn <= 60 giây."
      ]
    },
    {
      "stepTitle": "Tích hợp nút đánh giá hữu ích và lối thoát liên hệ nhân viên",
      "actions": [
        "Đặt nút phản hồi 'Bài viết này có hữu ích không? (Có / Không)' ở cuối mỗi bài để đo chất lượng nội dung.",
        "Luôn cung cấp nút 'Liên hệ hỗ trợ' rõ ràng nếu bài viết chưa giải quyết được vấn đề, tránh bẫy khách hàng trong vòng lặp tự động."
      ]
    },
    {
      "stepTitle": "Thiết lập quy trình cập nhật đồng bộ với sản phẩm mới",
      "actions": [
        "Quy định mỗi khi ra tính năng mới hoặc đổi chính sách, tài liệu FAQ phải được cập nhật trước hoặc chậm nhất trong ngày phát hành.",
        "Rà soát các từ khóa khách tìm kiếm nhưng trả về '0 kết quả' hàng tháng để bổ sung bài viết mới."
      ]
    }
  ],
  "rules": [
    "Quy tắc 3 cú nhấp (3-Click Rule): Khách hàng phải tìm thấy câu trả lời mình cần trong tối đa 3 lần nhấp chuột hoặc 1 lần tìm kiếm.",
    "Tỷ lệ hữu ích mục tiêu (Article Helpfulness): >= 80% lượt đánh giá 'Có'; bài viết nào dưới 60% phải được viết lại ngay.",
    "Chuẩn độ dài bài FAQ: Trả lời trực diện ngay 2 dòng đầu tiên, toàn bài lý tưởng trong 150-400 từ."
  ],
  "pitfalls": [
    "Viết FAQ bằng ngôn ngữ pháp lý khô khan hoặc thuật ngữ kỹ thuật nội bộ mà khách hàng phổ thông không hiểu.",
    "Không cập nhật khi giao diện phần mềm hoặc chính sách giá thay đổi, dẫn đến ảnh hướng dẫn sai lệch khiến khách làm theo bị lỗi.",
    "Giấu kín nút liên hệ nhân viên để ép khách dùng FAQ/Chatbot, gây ức chế tột độ khi gặp sự cố khẩn cấp."
  ],
  "checklist": [
    "Sơ đồ cấu trúc danh mục Kho tri thức (Knowledge Base Taxonomy).",
    "Bộ mẫu chuẩn bài viết FAQ & Hướng dẫn từng bước (Standard Article Template).",
    "Danh sách 20-30 bài viết FAQ ưu tiên giải quyết 70-80% câu hỏi lặp lại.",
    "Quy trình bảo trì, đo lường Helpfulness Score và đồng bộ dữ liệu cho Chatbot/CSKH."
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
