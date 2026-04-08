# AGENTS.md

## Harness 三步法 (The Harness Three-Step Method)

为了确保代码质量和系统的稳定性，本项目采用 Harness 三步法：

1.  **写规矩 (Define Rules)**
    - 在 `.harness/rules.md` 中明确哪些文件不可动，哪些标准必须遵守。
    - 确立清晰的开发边界和质量要求。

2.  **建护栏 (Build Guardrails)**
    - 建立自动化测试和检查机制（如 `pytest`, `flake8`, `mypy`）。
    - 确保任何偏离规矩的改动都能被自动识别并拦截。

3.  **建反馈循环 (Build Feedback Loop)**
    - 当护栏报警（测试失败）时，进入反馈循环。
    - 允许根据错误信息进行修复和重试（最多 3 次）。
    - 这种闭环机制确保了问题在进入主分支前被解决。
