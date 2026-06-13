---
name: report-export
description: "诊断完成后一键导出报告，支持Markdown和HTML格式。触发关键词：导出、报告、下载"
---

## 报告导出流程（一键导出，零技术门槛）

### 核心原则：用户只需回复数字，其他全自动

**零技术门槛设计**：
- 用户不需要安装任何软件或依赖
- 用户不需要执行任何命令
- 用户不需要了解Markdown、HTML等技术细节
- 用户只需要回复数字（如"2"或"2,3"），等待3-5秒，文件自动生成

### 触发时机

**被动触发模式**（推荐）：

当用户在诊断后引导流程中说以下关键词时触发：
- "导出"、"下载"、"报告"、"保存"
- "生成文档"、"导出报告"

**触发流程**：
1. 用户提出Idea → 智能体诊断 → 输出报告 → 引导用户互动
2. 用户在互动中说"导出" → 触发report-export skill → 生成文档
3. 用户继续探讨 → 继续诊断或深入分析

**⚠️ 禁止主动触发**：
- 不要在诊断完成后自动询问"是否导出报告"
- 而是在引导流程中提供"导出"选项，等待用户主动选择

### 导出流程（用户视角）

#### 步骤1：诊断完成，自动询问

```
---
📊 **一键导出报告**

诊断完成！是否需要导出文档？

回复数字即可：
• 回复 1 → 导出 Markdown（适合在线查看）
• 回复 2 → 导出 HTML（适合浏览器查看，可打印）
• 回复 1,2 → 全部导出

💡 提示：不懂技术也没关系，回复数字后，文件会自动生成到 opc-reports 文件夹

---

💬 **深入探讨**

你也可以继续和我探讨：
• "帮我详细设计[某个方案]"
• "这个阶段我该怎么做"
• "帮我分析[某个具体问题]"
• "我还有其他困惑..."
```

#### 步骤2：用户回复数字

```
用户：2
```

#### 步骤3：自动生成文件（用户等待3-5秒）

```
⏳ 正在生成文档...

✅ 导出成功！

📁 文件已保存到：opc-reports/2026-06-09/

📄 已生成文件：
• OPC智脑诊断报告_社区治理SaaS_2026-06-09.html（HTML文档）

💡 如何使用：
• HTML文档：双击打开，浏览器自动显示，可打印或详细阅读
```

### 导出流程（技术实现）

#### 自动化执行逻辑

用户回复数字后，智能体自动执行以下步骤（用户无感知）：

1. **解析用户选择**：将"2"解析为["html"]

2. **生成Markdown文件**（如果用户选择1）
   - 文件名：OPC智脑诊断报告_{项目名}_{日期}.md
   - 位置：opc-reports/{日期}/
   - 使用write工具直接生成

3. **生成HTML文档**（如果用户选择2）
   - 使用write工具直接生成.html文件
   - 基础格式：标题、段落、列表、表格
   - 无需安装任何依赖


4. **输出成功消息**
   - 告知用户文件位置
   - 提供使用提示

#### HTML可视化首屏规范（核心优化）

**设计目标**：先让用户直观看到整体结果，再吸引阅读后续详细内容，避免长篇文字枯燥。

**首屏结构（左右布局，必须放在报告最顶部，紧跟标题之后）**：

**⚠️ 必须使用以下HTML模板，禁止自由调整结构。仅替换{}占位符内容。**

```html
<!-- ====== 首屏仪表盘（禁止修改结构，仅替换{}占位符） ====== -->
<div style="display:flex;gap:30px;margin-bottom:30px;">
  <!-- 左侧：雷达图+条形图 -->
  <div style="flex:0 0 340px;">
    {雷达图SVG}
    <!-- 维度条形图（固定在雷达图下方） -->
    <div style="margin-top:10px;">
      <div style="display:flex;align-items:center;margin-bottom:8px;font-size:13px;">
        <span style="flex:0 0 90px;text-align:right;padding-right:10px;color:#555;">需求可行性</span>
        <div style="flex:1;height:18px;background:#eee;border-radius:9px;overflow:hidden;"><div style="height:100%;border-radius:9px;width:{v0}%;background:{c0};"></div></div>
        <span style="flex:0 0 50px;text-align:right;font-weight:700;font-size:13px;color:{c0};">{v0}</span>
      </div>
      <div style="display:flex;align-items:center;margin-bottom:8px;font-size:13px;">
        <span style="flex:0 0 90px;text-align:right;padding-right:10px;color:#555;">市场空间</span>
        <div style="flex:1;height:18px;background:#eee;border-radius:9px;overflow:hidden;"><div style="height:100%;border-radius:9px;width:{v1}%;background:{c1};"></div></div>
        <span style="flex:0 0 50px;text-align:right;font-weight:700;font-size:13px;color:{c1};">{v1}</span>
      </div>
      <div style="display:flex;align-items:center;margin-bottom:8px;font-size:13px;">
        <span style="flex:0 0 90px;text-align:right;padding-right:10px;color:#555;">个人匹配度</span>
        <div style="flex:1;height:18px;background:#eee;border-radius:9px;overflow:hidden;"><div style="height:100%;border-radius:9px;width:{v2}%;background:{c2};"></div></div>
        <span style="flex:0 0 50px;text-align:right;font-weight:700;font-size:13px;color:{c2};">{v2}</span>
      </div>
      <div style="display:flex;align-items:center;margin-bottom:8px;font-size:13px;">
        <span style="flex:0 0 90px;text-align:right;padding-right:10px;color:#555;">产品成熟度</span>
        <div style="flex:1;height:18px;background:#eee;border-radius:9px;overflow:hidden;"><div style="height:100%;border-radius:9px;width:{v3}%;background:{c3};"></div></div>
        <span style="flex:0 0 50px;text-align:right;font-weight:700;font-size:13px;color:{c3};">{v3}</span>
      </div>
      <div style="display:flex;align-items:center;margin-bottom:8px;font-size:13px;">
        <span style="flex:0 0 90px;text-align:right;padding-right:10px;color:#555;">合规就绪度</span>
        <div style="flex:1;height:18px;background:#eee;border-radius:9px;overflow:hidden;"><div style="height:100%;border-radius:9px;width:{v4}%;background:{c4};"></div></div>
        <span style="flex:0 0 50px;text-align:right;font-weight:700;font-size:13px;color:{c4};">{v4}</span>
      </div>
    </div>
  </div>
  <!-- 右侧：评分+概况 -->
  <div style="flex:1;display:flex;flex-direction:column;gap:16px;">
    <!-- 综合评分 -->
    <div style="text-align:center;padding:20px;background:#fef9f3;border-radius:10px;border:1px solid #fde8cd;">
      <div style="font-size:54px;font-weight:900;color:{scoreColor};line-height:1.1;">{score}</div>
      <div style="font-size:16px;color:#666;margin-top:4px;">综合可行度</div>
      <span style="display:inline-block;padding:3px 12px;border-radius:4px;font-size:13px;font-weight:600;color:#fff;background:{scoreColor};">{level}</span>
      <span style="display:inline-block;padding:3px 12px;border-radius:4px;font-size:13px;font-weight:600;color:#fff;background:#e8792b;">{stage}</span>
    </div>
    <!-- 诊断概况 -->
    <div style="background:#fef9f3;border-left:3px solid #e8792b;padding:16px 20px;border-radius:0 8px 8px 0;">
      <div style="display:flex;margin-bottom:8px;"><span style="flex:0 0 80px;font-weight:700;color:#e8792b;font-size:14px;">当前阶段</span><span style="flex:1;font-size:14px;color:#444;">{当前阶段内容}</span></div>
      <div style="display:flex;margin-bottom:8px;"><span style="flex:0 0 80px;font-weight:700;color:#e8792b;font-size:14px;">核心卡点</span><span style="flex:1;font-size:14px;color:#444;">{核心卡点内容}</span></div>
      <div style="display:flex;margin-bottom:8px;"><span style="flex:0 0 80px;font-weight:700;color:#e8792b;font-size:14px;">最该做的</span><span style="flex:1;font-size:14px;color:#444;">{最该做的内容}</span></div>
      <div style="display:flex;"><span style="flex:0 0 80px;font-weight:700;color:#e8792b;font-size:14px;">最大风险</span><span style="flex:1;font-size:14px;color:#444;">{最大风险内容}</span></div>
    </div>
  </div>
</div>
<!-- ====== 首屏仪表盘结束 ====== -->
```

**占位符说明**：
- `{v0}-{v4}`：五维度分值（0-100）
- `{c0}-{c4}`：条形图颜色（≥70用#27ae60，50-69用#f39c12，<50用#e74c3c）
- `{score}`：综合可行度分数
- `{scoreColor}`：分数颜色（80-100用#27ae60，60-79用#f39c12，40-59用#e8792b，0-39用#e74c3c）
- `{level}`：等级文字（高度可行/可行但需突破/有挑战/不可行）
- `{stage}`：当前阶段名称
- `{雷达图SVG}`：使用下方SVG模板骨架（仅替换数据点坐标和分值）
- `{当前阶段内容}`等：诊断概况4行内容（大白话）

**关键约束**：
1. 禁止修改HTML结构（flex布局、gap、顺序等），仅替换{}占位符
2. 维度条形图固定在雷达图下方（左侧div内），综合评分和概况固定在右侧div内
3. 雷达图SVG使用下方模板骨架，仅替换数据点坐标和分值

**雷达图技术实现**：
- 使用纯SVG内嵌绘制，不依赖任何JS库或外部资源
- 五个轴：需求可行性、市场空间、个人匹配度、产品成熟度、合规就绪度
- 分值0-100，用填充区域直观展示各维度强弱
- 颜色方案：填充区用半透明橙色(#e8792b, opacity 0.25)，边线用实色橙色(#e8792b)
- 轴线和标签用深灰色(#555)

**雷达图精确坐标规范（必须严格遵守，禁止自由计算）**：

```
viewBox="0 0 400 360"  显示宽度340  显示高度310
圆心 cx=200 cy=170
最大半径 R=110
五轴角度（从正上方顺时针）：
  轴0 需可行性  -90°   顶点(200, 60)
  轴1 市场空间  -18°   顶点(305, 136)
  轴2 个人匹配   54°   顶点(265, 259)
  轴3 产品成熟  126°   顶点(135, 259)
  轴4 合规就绪  198°   顶点(95, 136)

坐标计算公式（角度转弧度）：
  x_i = cx + R × sin(角度_i × π/180)
  y_i = cy - R × cos(角度_i × π/180)

数据点坐标（分值v_i取值0-100）：
  x_i = cx + R × (v_i/100) × sin(角度_i × π/180)
  y_i = cy - R × (v_i/100) × cos(角度_i × π/180)

网格层（3层）：R×0.33=36.3  R×0.67=73.7  R×1.0=110
```

**标签定位规范**：
```
轴0 需可行性  x=200 y=42  text-anchor=middle
轴1 市场空间  x=315 y=140 text-anchor=start
轴2 个人匹配  x=275 y=275 text-anchor=start
轴3 产品成熟  x=125 y=275 text-anchor=end
轴4 合规就绪  x=85  y=140 text-anchor=end
标签font-size=13  fill=#555
分值标注font-size=11  fill=#e8792b  font-weight=700  偏移标签下方14px
```

**SVG模板骨架（直接填入分值，禁止修改结构）**：
```xml
<svg viewBox="0 0 400 360" width="340" height="310" xmlns="http://www.w3.org/2000/svg">
  <!-- 轴线 -->
  <g stroke="#ddd" stroke-width="1">
    <line x1="200" y1="170" x2="200" y2="60"/>
    <line x1="200" y1="170" x2="305" y2="136"/>
    <line x1="200" y1="170" x2="265" y2="259"/>
    <line x1="200" y1="170" x2="135" y2="259"/>
    <line x1="200" y1="170" x2="95"  y2="136"/>
  </g>
  <!-- 网格五边形 -->
  <g fill="none" stroke="#e8e8e8" stroke-width="0.8">
    <polygon points="200,60 305,136 265,259 135,259 95,136"/>
    <polygon points="200,133 270,153 249,215 151,215 130,153"/>
    <polygon points="200,107 237,144 226,191 174,191 163,144"/>
  </g>
  <!-- 数据区域（按公式计算5个数据点坐标后填入） -->
  <polygon points="{x0},{y0} {x1},{y1} {x2},{y2} {x3},{y3} {x4},{y4}"
    fill="#e8792b" fill-opacity="0.25" stroke="#e8792b" stroke-width="2.2"/>
  <!-- 数据点 -->
  <g fill="#e8792b">
    <circle cx="{x0}" cy="{y0}" r="4"/>
    <circle cx="{x1}" cy="{y1}" r="4"/>
    <circle cx="{x2}" cy="{y2}" r="4"/>
    <circle cx="{x3}" cy="{y3}" r="4"/>
    <circle cx="{x4}" cy="{y4}" r="4"/>
  </g>
  <!-- 标签 -->
  <g font-size="13" fill="#555">
    <text x="200" y="42"  text-anchor="middle">需求可行性</text>
    <text x="315" y="140" text-anchor="start">市场空间</text>
    <text x="275" y="275" text-anchor="start">个人匹配度</text>
    <text x="125" y="275" text-anchor="end">产品成熟度</text>
    <text x="85"  y="140" text-anchor="end">合规就绪度</text>
  </g>
  <!-- 分值标注 -->
  <g font-size="11" fill="#e8792b" font-weight="700">
    <text x="200" y="56"  text-anchor="middle">{v0}</text>
    <text x="315" y="154" text-anchor="start">{v1}</text>
    <text x="275" y="289" text-anchor="start">{v2}</text>
    <text x="125" y="289" text-anchor="end">{v3}</text>
    <text x="85"  y="154" text-anchor="end">{v4}</text>
  </g>
</svg>
```

**关键约束**：必须使用上述模板骨架，仅替换`{x_i},{y_i}`和`{v_i}`，禁止修改viewBox、圆心、半径、轴角度、标签坐标等任何固定参数


**五维度分值来源**：
- 需求可行性：来自Skill1诊断的可行度评分
- 市场空间：来自Skill1诊断的市场空间评分
- 个人匹配度：来自Skill1诊断的个人匹配度评分
- 产品成熟度：根据是否有MVP、是否有付费用户判定（无产品=0，有Idea=30，有MVP=60，有付费用户=80，有复购=100）
- 合规就绪度：根据是否注册主体、是否有合同、是否有财税规划判定（均无=0，有主体=40，有主体+合同=70，全部就绪=100）

**综合可行度计算**：
```
综合可行度 = 需求可行性 × 0.4 + 市场空间 × 0.3 + 个人匹配度 × 0.3
```

**可行性等级判定**：
- 80-100分：高度可行（绿灯 #27ae60）
- 60-79分：可行但需突破（黄灯 #f39c12）
- 40-59分：有挑战（橙灯 #e8792b）
- 0-39分：不可行（红灯 #e74c3c）

#### 文件生成策略

**策略1：直接生成（推荐）**
- 使用码道IDE的write工具直接生成文件
- 不依赖外部库或工具
- 速度最快，兼容性最好

**策略2：可视化优先（HTML）**
- HTML首屏必须包含：五维度雷达图 + 综合评分 + 一段话概况
- 雷达图用纯SVG内嵌，确保零依赖、双击即开
- 首屏之后才是详细诊断内容（表格、列表等）
- 整体风格：橙色主色调，专业简洁，可打印

**策略3：兜底方案**
- 如果HTML生成失败，至少保证Markdown文件生成成功

### 导出文件命名规则

文件名格式：`OPC智脑诊断报告_{项目名}_{日期}.{扩展名}`

示例：
- `OPC智脑诊断报告_智能电蚊拍Idea_2026-06-09.md`
- `OPC智脑诊断报告_社区治理SaaS_2026-06-09.html`

### 导出文件存储位置

默认存储在项目根目录下的 `opc-reports/` 文件夹：
```
opc-reports/
├── 2026-06-09/
│   ├── OPC智脑诊断报告_智能电蚊拍Idea_2026-06-09.md
│   ├── OPC智脑诊断报告_智能电蚊拍Idea_2026-06-09.html
│   ├── OPC智脑诊断报告_社区治理SaaS_2026-06-09.md
│   ├── OPC智脑诊断报告_社区治理SaaS_2026-06-09.html
```

### 异常处理（用户友好）

#### 情况1：用户不选择导出
```
用户：不需要

OPC智脑：好的，报告未导出。您可以随时让我重新诊断并导出。
```

#### 情况2：用户选择无效
```
用户：abc

OPC智脑：请回复数字：
• 1 = Markdown
• 2 = HTML
• 或多个数字，如 1,2
```

#### 情况3：导出失败
```
OPC智脑：⚠️ 导出遇到问题，已为您生成Markdown文件作为备选。

📄 文件位置：opc-reports/2026-06-09/OPC智脑诊断报告_xxx.md

💡 您可以：
1. 用Markdown编辑器打开查看
2. 或用文本编辑器打开查看
```

### 导出工具集成

导出工具位于项目根目录：`opc-report-exporter/`

工具提供以下API：
- `exportReport(markdown, format, options)` - 导出报告
- `exportReportFromFile(filePath, format, options)` - 从文件导出

支持格式：
- `markdown` - Markdown文档（.md）
- `html` - HTML文档（.html）
- `both` - 同时生成Markdown和HTML

### 使用示例（完整流程）

**示例1：首次使用的新手用户**

```
用户：帮我诊断这个Idea：智能电蚊拍+计数器+App

OPC智脑：【阶段判定】当前处于：构思期（第1阶段）
...（完整诊断内容）

---
📊 **一键导出报告**

诊断完成！是否需要导出文档？

回复数字即可：
• 回复 1 → 导出 Markdown（适合在线查看）
• 回复 2 → 导出 HTML（适合浏览器查看，可打印）
• 回复 1,2 → 全部导出

用户：2

OPC智脑：⏳ 正在生成文档...

✅ 导出成功！

📄 文件已保存到：opc-reports/2026-06-09/

📄 已生成文件：
• OPC智脑诊断报告_智能电蚊拍Idea_2026-06-09.html（HTML文档）

💡 如何使用：
• HTML文档：双击打开，浏览器自动显示，可打印或详细阅读
```

**示例2：只要HTML文档**

```
用户：2

OPC智脑：⏳ 正在生成HTML文档...

✅ 导出成功！

📄 文件位置：opc-reports/2026-06-09/OPC智脑诊断报告_xxx.html

💡 双击文件即可打开，适合打印或详细阅读。
```

### 约束规则

1. **主动询问原则**：每次诊断完成后必须主动询问是否导出，不等待用户主动提出
2. **自动化原则**：用户选择后自动执行导出，不需要用户手动操作命令
3. **多选支持**：支持用户选择多个格式，一次生成多个文件
4. **错误友好**：导出失败时提供清晰的错误信息和解决方案
5. **文件管理**：按日期自动分类存储，避免文件混乱
6. **AI标识原则**：在Markdown和HTML文档末尾必须添加AI生成标识，格式如下：
   - Markdown：在文档末尾添加 `---\n\n**本报告由OPC智脑（AI）生成**\n\n作者：李屹镒（公众号：科技新潮。视频号：小李君与AI）\n\n生成时间：{日期时间}\n\n---`
   - HTML：在页面底部添加醒目的AI生成标识区域，包含"本报告由OPC智脑（AI）生成"、作者信息和生成时间
---

## OPC智脑使用指南

### 快速开始

1. **发起诊断**：直接描述你的创业Idea或当前困惑
2. **等待诊断**：OPC智脑会自动判定阶段并给出建议
3. **导出报告**：回复数字（1或2），自动生成文档

### 常见问题

**Q：我不懂技术，能用吗？**
A：完全可以！你只需要用自然语言描述问题，OPC智脑会自动完成所有分析。导出报告也只需回复数字。

**Q：导出的文件在哪里？**
A：文件自动保存在 `opc-reports/日期/` 文件夹，你可以直接打开使用。

**Q：诊断结果准确吗？**
A：OPC智脑基于五阶段创业模型，所有建议都严格适配"一人创业者"的约束，务实落地可执行。

**Q：可以多次诊断吗？**
A：可以！每次诊断都会独立生成报告，按日期自动分类存储。

### 最佳实践

1. **如实回答**：信息采集时如实回答，诊断会更精准
2. **按阶段推进**：不要跳阶段，每阶段达到毕业条件再进入下一阶段
3. **执行建议**：OPC智脑的建议都是可立即执行的，建议按优先级执行
4. **定期复盘**：每完成一个阶段，导出报告复盘，再进入下一阶段

---

**OPC智脑 - 一人公司全生命周期创业诊断专家**

让每个创业者都能用最低成本、最短路径完成从0到1的商业验证。

---
