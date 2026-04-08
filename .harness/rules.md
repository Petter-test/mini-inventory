# Harness Rules

## 禁止修改的文件清单 (Forbidden Files)
- `manage.py`: 核心 Django 管理脚本。
- `Dockerfile`: 环境定义文件。
- `docker-compose.yml`: 服务编排文件。

## 质量门禁 (Quality Gates)
所有提交必须通过以下工具的检查：
- **pytest**: 确保所有自动化测试通过。
- **flake8**: 确保代码符合 PEP 8 风格指南。
- **mypy**: 确保类型检查通过。

## 错误重试规则 (Retry Rules)
- 如果自动化测试或检查失败，允许进行修复并重试。
- 错误重试次数最多为 **3 次**。超过 3 次仍未通过质量门禁，需重新评估变更方案。
