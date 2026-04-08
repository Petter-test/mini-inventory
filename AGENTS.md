# Agent Instructions

在实现新功能前，必须遵循 PRP (Product Requirements Proposal) 流程。

## 新功能开发流程

在开始编写任何新功能的代码之前，你 **必须** 执行以下操作：

1. 参考 `.prp/feature-template.md` 模板，在 `.prp/` 目录下创建一个新的需求文件（例如 `.prp/your-feature-name.md`）。
2. 在新文件中按模板结构详细填写需求，包括：
   - **目标 (Goals)**
   - **上下文 (Context)**
   - **验收标准 (Acceptance Criteria)**
   - **边界条件 (Edge Cases)**
   - **技术约束 (Technical Constraints)**
3. 只有在需求文件填写完成后，才能开始进行编码实现。

这确保了在编写代码之前，所有功能都经过了充分的定义并与项目目标保持一致。
