# Specify Agents Guidelines

## 开发流程
在实现任何新功能或对现有功能进行重大修改前，请依次执行以下 Speckit 命令：

1. **/speckit.specify** - 编写或更新功能规格说明书（`specs/*.spec.md`）。
2. **/speckit.plan** - 基于规格说明书制定详细的实施计划。
3. **/speckit.tasks** - 将计划分解为具体的可执行任务。
4. **/speckit.implement** - 按照任务列表进行代码编写和测试。

## 规格驱动开发 (Spec-Driven Development)
- 始终以 `specs/` 目录下的规格文件作为单一事实来源。
- 如果代码库逻辑发生变化，必须首先同步更新对应的规格文件。
- 在讨论新需求时，应直接修改规格文件。
