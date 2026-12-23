<div align="center">

<img src="assets/logo.png" width="112" alt="阿狸 API Logo">

# 阿狸 API

**一个密钥，接入所有模型。**

AI 模型 API 中转站：OpenAI 兼容接口 · 多模型统一接入 · 分组路由 · 用量实时可查

[![官网](https://img.shields.io/badge/官网-lrmj.site-7fd1b9?style=for-the-badge)](https://lrmj.site)
[![模型广场](https://img.shields.io/badge/模型广场-分组与模型-3a3f47?style=for-the-badge)](https://lrmj.site/model-plaza)
[![QQ 群](https://img.shields.io/badge/QQ%20群-225951167-3a3f47?style=for-the-badge)](https://down.lrmj.site/getting-started/#contact)
[![合作联系](https://img.shields.io/badge/合作%20QQ-1284536496-3a3f47?style=for-the-badge)](#反馈与交流)

</div>

> 本仓库是阿狸 API 的项目主页，用于发布公告与收集反馈，不包含站点源码、配置与任何凭据。
> 密钥与额度请前往官网控制台获取：[lrmj.site](https://lrmj.site)

## 主要特性

- **OpenAI 兼容接口**：只换 base_url 与 api_key，现有 SDK 与客户端无需改动
- **多模型统一接入**：一个密钥调用多家模型，不必分别注册与充值
- **分组路由**：按分组划分可用模型范围，令牌可指定分组，路由自动匹配
- **流式输出**：完整支持 SSE 流式响应，适配聊天、编程与 Agent 场景
- **用量与额度**：控制台查看消耗明细、剩余额度与调用记录
- **多端可用**：聊天客户端、编程工具、自动化框架均可直接配置

## 分组

模型按**分组**组织：不同分组对应不同的可用模型范围，同一个令牌可指定使用哪个分组。

| 你想做的事 | 去哪里 |
| --- | --- |
| 查看当前有哪些分组 | [模型广场](https://lrmj.site/model-plaza) |
| 查看某个分组支持哪些模型 | [模型广场](https://lrmj.site/model-plaza) |
| 为令牌指定分组 | 官网控制台 → 令牌管理 |

> 分组名称与各分组下的模型以模型广场实时显示为准，本仓库不复制具体清单。

## 快速接入

| 项目 | 值 |
| --- | --- |
| 接口地址 | `https://lrmj.site/v1` |
| 认证方式 | `Authorization: Bearer <你的密钥>` |
| 密钥获取 | [官网控制台](https://lrmj.site) |
| 兼容格式 | OpenAI Chat Completions |

```bash
curl https://lrmj.site/v1/chat/completions \
  -H "Authorization: Bearer $API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "<模型名>",
    "messages": [{"role": "user", "content": "你好"}],
    "stream": true
  }'
```

> 可用模型名称与所属分组以模型广场显示为准。

## 反馈与交流

- 提交问题：在本仓库 [Issues](../../issues) 中描述问题、发生时间与错误提示，截图请遮挡 API Key 与个人信息
- QQ 群：**225951167**（安装与账户咨询）
- 合作联系：QQ **1284536496**

---

<div align="center">© 2026 阿狸 API · lrmj.site</div>
