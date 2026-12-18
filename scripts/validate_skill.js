#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
