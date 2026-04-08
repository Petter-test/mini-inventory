# Agent 协作指南 (AGENTS.md)

为了确保代码质量、架构一致性以及业务逻辑的正确性，所有 Agent 在执行任务前必须遵循以下准则。

## 1. 核心原则
在实现任何新功能或修复 Bug 前，必须先阅读并参考以下文档：
- **PRD**: `docs/prd.md` - 了解业务需求、功能范围和用户价值。
- **架构文档**: `docs/architecture.md` - 了解技术栈、目录结构和模型设计规范。

## 2. BMAD 多 Agent 角色分工
本项目采用 BMAD (Business, Model, Action, Display) 角色分工模式。当任务涉及复杂改动时，应按此分工或思维序列执行：

### 💼 Business (业务逻辑层)
- **职责**：分析 `docs/prd.md`，明确业务规则。
- **行动**：确定业务边界，考虑异常流程（如库存不足、会员余额不足）。

### 🏗️ Model (数据模型层)
- **职责**：设计或修改 `inventory/models/` 下的数据结构。
- **准则**：
  - 遵循 Django 模型最佳实践。
  - 保持模型字段的 `verbose_name` 准确且为中文。
  - 必要时在 `save()` 方法或信号中处理联动逻辑（如销售触库存更新）。

### ⚙️ Action (处理逻辑层)
- **职责**：实现 `inventory/views/` 或 `inventory/services/` 中的业务逻辑。
- **准则**：
  - 复杂业务逻辑应封装在 `services/` 中。
  - 确保事务一致性（使用 `transaction.atomic`）。
  - 处理所有可能的异常并记录日志。

### 🎨 Display (展现层)
- **职责**：修改 `inventory/templates/` 和前端静态资源。
- **准则**：
  - 使用 Bootstrap 5 保持 UI 风格统一。
  - 确保操作反馈友好（如使用 Django Messages 提示成功或失败）。

## 3. 执行流程
1. **探索**：使用 `list_files` 和 `read_file` 熟悉相关代码。
2. **对齐**：对照 `docs/prd.md` 确认改动是否符合业务预期。
3. **设计**：对照 `docs/architecture.md` 确认改动是否符合架构规范。
4. **实施**：按 BMAD 顺序依次实现 Model、Action 和 Display。
5. **验证**：运行现有测试或编写新测试，确保功能正常且无回归。

## 4. 提交规范
- 提交信息应简洁明了。
- 严禁直接修改 `inventory/models.py`（该文件为过渡文件），应修改 `inventory/models/` 下的具体文件。
