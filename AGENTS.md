# AI Agent 指南

## API 开发流程 (OpenAPI-First)

在本项目中，我们采用 **API-First** 开发策略。所有新增或修改的 API 功能必须遵循以下流程：

1. **定义 API Schema**:
   在实现任何代码逻辑之前，必须先在 `api/openapi.yaml` 文件中定义新的 endpoint 或更新现有的 schema。这包括：
   - Path 路径
   - HTTP 方法 (GET, POST, 等)
   - 请求参数 (Query, Path, Body)
   - 响应格式 (Response Body, Status Codes)

2. **代码实现**:
   在 OpenAPI 定义通过评审（或自我确认符合规范）后，再在相应的 Django 视图 (views) 和 URL 配置 (urls.py) 中进行代码实现。

3. **保持同步**:
   如果代码实现过程中发现 API 定义需要调整，必须同时更新 `api/openapi.yaml`，确保文档与代码保持 100% 一致。

## 现有 API 规范

所有的 API 响应应尽可能保持一致的结构，例如：
- 成功响应包含 `success: true`。
- 错误响应包含 `success: false` 和 `message` 描述错误。

## 工具建议

- 使用 Swagger 或 Redoc 等工具预览 `api/openapi.yaml`。
- 在开发过程中参考 `api/openapi.yaml` 确保接口对接的一致性。
