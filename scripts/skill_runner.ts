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
  "id": "340",
  "slug": "reb-ehsmt-analysis-compliance",
  "title": "Phân tích Hồ sơ mời thầu (E-HSMT) và lập bảng kiểm tiêu chí đánh giá",
  "description": "Đọc hiểu, phân tích toàn diện Hồ sơ mời thầu điện tử (E-HSMT) theo Thông tư 06/2024/TT-BKHĐT, trích xuất mọi tiêu chí đánh giá (Tư cách hợp lệ, Năng lực kinh nghiệm, Kỹ thuật, Tài chính) và lập Bảng kiểm tuân thủ (Compliance Matrix) để tránh bị loại đáng tiếc.",
  "category": "Bất động sản, Xây dựng & Đấu thầu",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Toàn văn E-HSMT và phụ lục",
      "detail": "Bảng dữ liệu đấu thầu (BDL), Tiêu chuẩn đánh giá (Chương III), Yêu cầu kỹ thuật/Bản vẽ (Chương V) và Điều kiện hợp đồng."
    },
    {
      "field": "Thông báo mời thầu (TBMT)",
      "detail": "Thời điểm đóng thầu, mở thầu, giá gói thầu, bảo đảm dự thầu, hình thức hợp đồng và thời gian thực hiện."
    },
    {
      "field": "Hồ sơ năng lực hiện có của nhà thầu",
      "detail": "Doanh thu bình quân 3 năm, hợp đồng tương tự, nhân sự chủ chốt, thiết bị và hạn mức tín dụng hiện có."
    },
    {
      "field": "Quy mô liên danh dự kiến (nếu có)",
      "detail": "Nhu cầu liên danh với đối tác hoặc sử dụng thầu phụ để bù đắp phần năng lực/kinh nghiệm còn thiếu."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Trích xuất thông số cốt lõi từ Thông báo mời thầu & Bảng dữ liệu (BDL)",
      "actions": [
        "Ghi nhận chính xác: Mã TBMT, Thời điểm đóng thầu, Giá gói thầu, Giá trị và thời hạn hiệu lực Bảo đảm dự thầu, Thời gian hiệu lực E-HSDT.",
        "Kiểm tra phương pháp đánh giá (Giá thấp nhất, Giá đánh giá hay Kết hợp kỹ thuật và giá) và loại hợp đồng (Trọn gói, Đơn giá cố định, Đơn giá điều chỉnh)."
      ]
    },
    {
      "stepTitle": "Phân tích Tiêu chuẩn đánh giá Năng lực và Kinh nghiệm (Chương III)",
      "actions": [
        "Kiểm tra yêu cầu doanh thu bình quân hàng năm, giá trị tài sản ròng, nghĩa vụ thuế và số lượng/giá trị Hợp đồng tương tự.",
        "Rà soát yêu cầu về nhân sự chủ chốt (bằng cấp, chứng chỉ hành nghề, số năm kinh nghiệm, kinh nghiệm trong công việc tương tự) và thiết bị thi công chủ yếu."
      ]
    },
    {
      "stepTitle": "Phân tích Tiêu chuẩn đánh giá Kỹ thuật và Yêu cầu kỹ thuật (Chương V)",
      "actions": [
        "Tách riêng các tiêu chí Đạt/Không đạt (tiêu chí tiên quyết) và các tiêu chí chấm điểm (nếu đánh giá theo thang điểm, lưu ý điểm tối thiểu từng mục và tổng điểm tối thiểu).",
        "Kiểm tra các yêu cầu đặc thù về nhãn hiệu, xuất xứ hàng hóa, chứng chỉ ISO, giải pháp kỹ thuật, tiến độ thi công và cam kết bảo hành."
      ]
    },
    {
      "stepTitle": "Rà soát bất cập trong E-HSMT và đánh giá Go / No-Go",
      "actions": [
        "So sánh năng lực thực tế của công ty với từng yêu cầu của E-HSMT để xác định khoảng trống (Gap) cần liên danh, thuê thiết bị hoặc tuyển/huy động nhân sự.",
        "Phát hiện các điều khoản có dấu hiệu định hướng/hạn chế nhà thầu (như nêu đích danh nhãn hiệu mà không có cụm từ 'hoặc tương đương', yêu cầu nhân sự có đóng BHXH tại địa phương) để gửi yêu cầu làm rõ trước hạn."
      ]
    },
    {
      "stepTitle": "Lập Ma trận tuân thủ (Compliance Matrix) và phân công nhiệm vụ",
      "actions": [
        "Lập bảng checklist từng đầu mục tài liệu phải chuẩn bị (Webform trên hệ thống và file đính kèm) gắn người chịu trách nhiệm và deadline hoàn thành.",
        "Chốt mốc hoàn thành nháp E-HSDT trước ngày đóng thầu tối thiểu 48 giờ để rà soát chéo."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc đánh giá Hợp đồng tương tự (Thông tư 06/2024): Thông thường yêu cầu tối thiểu N hợp đồng có tính chất tương tự và giá trị mỗi hợp đồng >= 50% (hoặc 70% tùy gói thầu) giá trị công việc tương ứng trong gói thầu đang xét.",
    "Doanh thu bình quân hàng năm yêu cầu thường = (Giá gói thầu / Thời gian thực hiện gói thầu tính theo năm) x Hệ số k (thường k = 1,5).",
    "Nếu nhà thầu không đáp ứng chỉ 01 tiêu chí tiên quyết (Tính hợp lệ hoặc Năng lực kinh nghiệm bắt buộc), E-HSDT sẽ bị loại ở bước đánh giá sơ bộ mà không được xét đến giá dự thầu."
  ],
  "pitfalls": [
    "Chỉ đọc lướt Bảng dữ liệu mà bỏ qua các yêu cầu ẩn trong Chương V (Yêu cầu kỹ thuật) hoặc Điều kiện cụ thể của hợp đồng.",
    "Tính sai thời hạn hiệu lực của Bảo đảm dự thầu (phải >= thời gian hiệu lực E-HSDT + 30 ngày theo quy định).",
    "Bỏ lỡ thời hạn gửi văn bản yêu cầu làm rõ E-HSMT (tối thiểu 03 ngày làm việc trước ngày có thời điểm đóng thầu)."
  ],
  "checklist": [
    "Báo cáo phân tích E-HSMT và đề xuất quyết định Go / No-Go.",
    "Bảng kiểm Ma trận tuân thủ (Compliance Matrix) cho toàn bộ tiêu chí Hợp lệ - Năng lực - Kỹ thuật - Tài chính.",
    "Danh sách các điểm cần làm rõ E-HSMT (nếu có) gửi Bên mời thầu.",
    "Kế hoạch tiến độ lập E-HSDT kèm phân công nhân sự phụ trách từng phần."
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
