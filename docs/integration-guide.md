<!-- @author 李屹镒（公众号：科技新潮。视频号：小李君与AI） @date 2026-06-08 -->

# OPC智脑 - 集成指南

## 概述

opc-skills是一个纯TypeScript实现的npm包，零外部依赖，可以集成到任何支持TypeScript/JavaScript的环境中。本文档介绍在各种平台和框架中集成opc-skills的方法。

## 安装

```bash
npm install opc-skills
```

或直接从源码使用：

```bash
git clone https://github.com/opc-brain/opc-skills.git
cd opc-skills
npm install
npm run build
```

## 核心API

### 阶段判定

```typescript
import { classifyStage, type BusinessDimensions } from 'opc-skills';

const dimensions: BusinessDimensions = {
  demandValidation: 30,    // 需求验证度（0-100）
  solutionMaturity: 20,    // 方案成熟度（0-100）
  complianceReadiness: 10, // 合规完备度（0-100）
  userAcquisition: 5,      // 用户获取度（0-100）
  scalabilityLevel: 0,     // 规模化度（0-100）
};

const result = classifyStage(dimensions);
// result.stage        → 'IDEA'
// result.stageLabel   → '构思期'
// result.confidence   → 0.72
// result.recommendedSkill → 'skill1-idea-feasibility'
```

### 矛盾检测

```typescript
import { detectContradiction } from 'opc-skills';

const result = detectContradiction(dimensions);
// result.hasContradiction → true/false
// result.contradictions   → 矛盾列表
// result.healthScore      → 健康度（0-100）
```

### 执行Skill

```typescript
import { executeSkill1, type Skill1Input } from 'opc-skills';

const input: Skill1Input = {
  projectInfo: {
    projectName: '微团队CRM',
    description: '专为3-5人微团队的轻量CRM',
    industry: 'SaaS工具',
    targetUsers: '3-5人微团队创始人',
    valueProposition: '极简CRM，1/10价格',
    founderBackground: '5年SaaS产品经理',
    budget: 10000,
    availableTime: 30,
  },
  demandDescription: '微团队需要极简CRM',
  personalSkills: ['产品经理', '基础编程'],
  budget: 10000,
  availableTime: 30,
};

const result = executeSkill1(input);
// result.success → true
// result.prompt  → 完整的Prompt文本（可直接传给大模型）
```

## 集成方式

### 1. OpenAI Function Calling

```typescript
import OpenAI from 'openai';
import { executeSkill1, skill1OutputSchema } from 'opc-skills';

const openai = new OpenAI({ apiKey: 'your-key' });
const skillResult = executeSkill1(input);

const response = await openai.chat.completions.create({
  model: 'gpt-4o',
  messages: [
    { role: 'system', content: '你是OPC智脑创业诊断专家' },
    { role: 'user', content: skillResult.prompt },
  ],
  functions: [{
    name: 'feasibility_report',
    description: '输出可行性分析报告',
    parameters: skill1OutputSchema,
  }],
  function_call: { name: 'feasibility_report' },
});
```

### 2. LangChain

```typescript
import { ChatOpenAI } from '@langchain/openai';
import { StructuredOutputParser } from 'langchain/output_parsers';
import { executeSkill1 } from 'opc-skills';

const skillResult = executeSkill1(input);
// 将skillResult.prompt作为System Prompt传给LangChain
```

### 3. Coze平台

1. 创建Bot，将`system-persona.md`和`core-hub.md`粘贴到人设Prompt
2. 创建5个工作流，每个对应一个Skill的Prompt
3. 配置触发条件，根据用户输入自动路由

详见 [examples/coze-example.md](../examples/coze-example.md)

### 4. Dify平台

1. 创建Chatflow应用
2. 添加问题分类器节点，根据输入路由到对应Skill
3. 每个Skill分支使用对应的Prompt

详见 [examples/dify-example.md](../examples/dify-example.md)

### 5. 自定义集成

opc-skills的核心输出是**Prompt文本**，你可以将它发送给任何大模型：

```typescript
import { executeSkill1 } from 'opc-skills';

const result = executeSkill1(input);
if (result.success) {
  // 将result.prompt发送给你选择的任何大模型
  const aiResponse = await yourLLM.generate(result.prompt);
  
  // 解析AI返回的结构化JSON
  const report = JSON.parse(aiResponse);
}
```

## Prompt文件使用

opc-skills的Prompt文件位于`src/prompts/`目录，可以直接用于任何AI平台：

| 文件 | 用途 | 使用方式 |
|------|------|---------|
| system-persona.md | 智能体人设 | 作为System Prompt |
| core-hub.md | 核心中枢调度 | 作为System Prompt的一部分 |
| skill1.md | Idea可行性研判 | Skill1的完整Prompt |
| skill2.md | MVP精益设计 | Skill2的完整Prompt |
| skill3.md | OPC合规落地 | Skill3的完整Prompt |
| skill4.md | 种子用户冷启动 | Skill4的完整Prompt |
| skill5.md | 规模化增长 | Skill5的完整Prompt |

### 在Coze/Dify中使用Prompt文件

直接将Prompt文件的内容复制粘贴到对应平台的Prompt配置中即可。Prompt文件是纯Markdown格式，与所有主流AI平台兼容。

## 输出Schema

opc-skills为每个Skill提供了标准JSON Schema，可用于：

1. **OpenAI Function Calling**：直接作为`parameters`传入
2. **LangChain**：转换为Zod Schema后使用StructuredOutputParser
3. **Dify/Coze**：配置输出变量类型
4. **自定义解析**：用于验证AI输出的格式

```typescript
import { skill1OutputSchema, getOutputSchema } from 'opc-skills';

// 直接获取Schema
console.log(skill1OutputSchema);

// 按Skill ID获取
const schema = getOutputSchema('skill1-idea-feasibility');
```

## TypeScript类型

opc-skills提供了完整的TypeScript类型定义：

```typescript
import type {
  BusinessDimensions,    // 五维度输入
  StageResult,           // 阶段判定结果
  ContradictionResult,   // 矛盾检测结果
  Skill1Input,           // Skill1输入
  Skill2Input,           // Skill2输入
  Skill3Input,           // Skill3输入
  Skill4Input,           // Skill4输入
  Skill5Input,           // Skill5输入
  SkillResult,           // Skill执行结果
  ProjectInfo,           // 项目信息
} from 'opc-skills';
```

## 常见问题

### Q：是否必须使用TypeScript？

A：不是。opc-skills编译后的JS可以直接在Node.js中使用。但推荐使用TypeScript以获得完整的类型提示。

### Q：是否依赖特定的大模型？

A：不依赖。opc-skills的核心输出是Prompt文本，可以发送给任何大模型（GPT-4、Claude、文心一言等）。

### Q：可以在浏览器中使用吗？

A：可以。opc-skills是纯TypeScript实现，无Node.js特有API，可以在浏览器中直接使用。

### Q：Prompt文件可以单独使用吗？

A：可以。Prompt文件是纯Markdown，可以直接复制到Coze、Dify等平台使用，不需要安装npm包。

### Q：如何自定义Prompt？

A：可以fork本项目，修改`src/prompts/`下的Markdown文件，然后重新构建。或者直接修改Skill的`buildPrompt`函数。