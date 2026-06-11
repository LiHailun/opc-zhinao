<!-- @author 李屹镒（公众号：科技新潮。视频号：小李君与AI） @date 2026-06-11 -->

# OPC智脑 - 常见问题解答（FAQ）

> 本文档解答用户在使用OPC智脑过程中遇到的常见问题

---

## 目录

- [安装问题](#安装问题)
- [使用问题](#使用问题)
- [配置问题](#配置问题)
- [兼容性问题](#兼容性问题)
- [其他问题](#其他问题)

---

## 安装问题

### Q1：安装后IDE没有识别到OPC智脑？

**通用检查清单**：
1. ✅ `AGENTS.md` 文件存在
2. ✅ Skills目录存在（路径因IDE而异，见下表）
3. ✅ 配置文件正确（路径因IDE而异，见下表）

**不同IDE的检查路径**：

| IDE | Skills路径 | 配置文件 | 验证命令 |
|-----|----------|---------|---------|
| 码道IDE | `.codeartsdoer/skills/` | `.codeartsdoer/agents/opc-zhinao.json` | `cat .codeartsdoer/agents/opc-zhinao.json` |
| CodeBuddy | `.codebuddy/skills/` | `.codebuddy/skills-registry.json` | `cat .codebuddy/skills-registry.json` |
| Cursor | `skills/` | `.cursorrules` | `cat .cursorrules` |
| VSCode | `skills/` | `.github/copilot-instructions.md` | `cat .github/copilot-instructions.md` |
| 其他IDE | `skills/` | `AGENTS.md` | `cat AGENTS.md` |

**解决方案**：
- 检查IDE是否支持Skills功能
- 重启IDE
- 检查文件权限

---

### Q2：如何验证skills是否安装成功？

**方法1：检查skills数量**

根据你的IDE，使用对应命令：

```bash
# 码道IDE
ls -d .codeartsdoer/skills/*/ | wc -l

# CodeBuddy
ls -d .codebuddy/skills/*/ | wc -l

# Cursor/VSCode/其他IDE
ls -d skills/*/ | wc -l

# 应该输出：8（8个skills）
```

**方法2：检查每个skill的SKILL.md**

```bash
# 码道IDE
for skill in .codeartsdoer/skills/*/; do
  echo "$(basename $skill): $(ls $skill/*.md 2>/dev/null | wc -l) files"
done

# CodeBuddy
for skill in .codebuddy/skills/*/; do
  echo "$(basename $skill): $(ls $skill/*.md 2>/dev/null | wc -l) files"
done

# Cursor/VSCode/其他IDE
for skill in skills/*/; do
  echo "$(basename $skill): $(ls $skill/*.md 2>/dev/null | wc -l) files"
done
```

**方法3：使用验证脚本**
```bash
bash verify-install.sh
```

---

### Q3：可以在已有项目中安装吗？

**可以！** OPC智脑不会覆盖你的现有文件，只会添加：
- `AGENTS.md`（如果已存在会提示）
- Skills目录（路径因IDE而异，不会影响其他文件）

**注意事项**：
- 如果项目已有Skills目录，安装脚本会提示是否覆盖
- 建议先备份现有配置

---

### Q4：如何卸载OPC智脑？

**码道IDE项目**：
```bash
rm AGENTS.md
rm -rf .codeartsdoer/agents/opc-zhinao.json
rm -rf .codeartsdoer/skills/
```

**CodeBuddy项目**：
```bash
rm AGENTS.md
rm -rf .codebuddy/skills-registry.json
rm -rf .codebuddy/skills/
```

**通用项目**：
```bash
rm -rf AGENTS.md skills/ opc-zhinao-prompt.md
```

---

### Q5：安装失败提示"权限不足"怎么办？

**原因**：当前用户没有写入权限

**解决方案**：
```bash
# 方案1：使用sudo
sudo bash install-prompt.sh /path/to/project

# 方案2：修改目录权限
chmod -R 755 /path/to/project
```

---

### Q6：安装失败提示"路径不存在"怎么办？

**原因**：目标路径不存在或路径错误

**解决方案**：
```bash
# 方案1：先创建目录
mkdir -p /path/to/your-project
bash install-prompt.sh /path/to/your-project

# 方案2：使用绝对路径
cd /Users/yourname/projects
bash install-prompt.sh $(pwd)/my-project
```

---

### Q7：安装失败提示"文件冲突"怎么办？

**原因**：目标项目已存在相同文件

**解决方案**：
- 安装脚本会提示是否覆盖
- 选择"y"覆盖，选择"n"跳过
- 建议先备份现有文件

---

## 使用问题

### Q8：Skills无法触发怎么办？

**检查步骤**：
1. 确认已正确安装（见Q2）
2. 确认触发关键词正确（见下方触发词列表）
3. 确认IDE已重启
4. 检查IDE的Skills功能是否启用

**触发关键词列表**：
| Skill | 触发关键词 |
|-------|----------|
| Skill1-Idea可行性研判 | 创业Idea、想法、点子、可行性、需求验证 |
| Skill2-MVP精益设计 | MVP、产品设计、功能裁剪、交付成本、首单 |
| Skill3-OPC合规落地 | 注册公司、个体户、合规、财税、经营范围 |
| Skill4-种子用户冷启动 | 获客、种子用户、冷启动、定价、付费验证 |
| Skill5-规模化增长 | 规模化、增长引擎、自动化、品牌、复购 |

---

### Q9：输出格式异常怎么办？

**可能原因**：
1. AGENTS.md文件损坏
2. IDE版本不兼容
3. Skills配置错误

**解决方案**：
```bash
# 重新安装
bash install-prompt.sh .

# 或重新复制AGENTS.md
cp /path/to/opc-skills/AGENTS.md ./AGENTS.md
```

---

### Q10：阶段判定错误怎么办？

**原因**：输入信息不足或不准确

**解决方案**：
1. 提供完整的6项核心信息（见AGENTS.md）
2. 使用量化数据，避免模糊表述
3. 如实回答，不要夸大或隐瞒

---

### Q11：如何查看当前处于哪个阶段？

**方法1：直接询问**
```
"我现在处于哪个阶段？"
```

**方法2：查看诊断报告**
- 每次诊断会输出当前阶段
- 报告会标注阶段名称和毕业条件

---

### Q12：如何跳过某个阶段？

**⚠️ 不建议跳阶段！**

OPC智脑设计为严格按阶段推进，每个阶段都有毕业条件。

**如果坚持跳阶段**：
- OPC智脑会输出风险警告
- 标注被跳过阶段需补课事项
- 建议后续补齐缺失阶段

---

## 配置问题

### Q13：如何自定义Skills？

**方法1：修改现有Skill**

根据你的IDE，编辑对应路径的SKILL.md：

```bash
# 码道IDE
vim .codeartsdoer/skills/skill1-idea-feasibility/SKILL.md

# CodeBuddy
vim .codebuddy/skills/skill1-idea-feasibility/SKILL.md

# Cursor/VSCode/其他IDE
vim skills/skill1-idea-feasibility/SKILL.md
```

**方法2：创建新Skill**

根据你的IDE，在对应路径创建新skill：

```bash
# 码道IDE
mkdir -p .codeartsdoer/skills/my-custom-skill
cat > .codeartsdoer/skills/my-custom-skill/SKILL.md << 'EOF'
---
name: my-custom-skill
description: 自定义Skill
---
# 自定义Skill内容
EOF

# CodeBuddy
mkdir -p .codebuddy/skills/my-custom-skill
cat > .codebuddy/skills/my-custom-skill/SKILL.md << 'EOF'
---
name: my-custom-skill
description: 自定义Skill
---
# 自定义Skill内容
EOF

# Cursor/VSCode/其他IDE
mkdir -p skills/my-custom-skill
cat > skills/my-custom-skill/SKILL.md << 'EOF'
---
name: my-custom-skill
description: 自定义Skill
---
# 自定义Skill内容
EOF
```

---

### Q14：如何修改触发关键词？

**编辑AGENTS.md**：
```markdown
## 九、Skills 触发规则

| 触发关键词 | 调度Skill |
|-----------|----------|
| 创业Idea、想法、点子 | Skill1-Idea可行性研判 |
```

修改后重启IDE生效。

---

### Q15：不同IDE的skills路径有什么区别？

| IDE | Skills路径 | 配置文件 |
|-----|----------|---------|
| 码道IDE | `.codeartsdoer/skills/` | `.codeartsdoer/agents/opc-zhinao.json` |
| CodeBuddy | `.codebuddy/skills/` | `.codebuddy/skills-registry.json` |
| Cursor | `skills/` | `.cursorrules` |
| VSCode | `skills/` | `.github/copilot-instructions.md` |
| 其他IDE | `skills/` | `AGENTS.md` |

---

## 兼容性问题

### Q16：支持哪些IDE？

**国内主流IDE**：
- ✅ 码道IDE（CodeArts）
- ✅ 通义灵码（阿里云）
- ✅ 百度Comate
- ✅ 腾讯云AI代码助手
- ✅ 豆包MarsCode（字节跳动）
- ✅ CodeGeeX（智谱）
- ✅ 讯飞iFlyCode

**国际主流IDE**：
- ✅ Cursor
- ✅ VSCode + Copilot
- ✅ Windsurf
- ✅ CodeBuddy/WorkBuddy

**其他平台**：
- ✅ OpenAI API
- ✅ Claude API
- ✅ Coze
- ✅ Dify
- ✅ LangChain

---

### Q17：如何更新到最新版本？

**方法1：重新下载安装**
```bash
# 删除旧版本
rm -rf opc-skills/

# 下载最新版本
git clone https://gitee.com/zx_allen_li/opc_skills.git

# 重新安装
cd opc-skills
bash install-prompt.sh /path/to/your-project
```

**方法2：Git更新**
```bash
cd opc-skills
git pull origin main
bash install-prompt.sh /path/to/your-project
```

---

## 其他问题

### Q18：OPC智脑能做什么？

**✅ 能做什么**：
- 创业Idea可行性诊断
- MVP精益设计
- OPC合规落地指导
- 种子用户冷启动策略
- 规模化增长引擎设计
- 创业阶段判定和路径规划

**❌ 不能做什么**：
- 技术代码实现（请用Cursor、GitHub Copilot等代码助手）
- 法律合同起草（请咨询律师）
- 财务税务操作（请咨询会计师）
- 行业专业咨询（请咨询行业专家）
- 数据采集爬虫（违法风险）
- 违法违规建议（坚决拒绝）

---

### Q19：如何获取帮助？

**官方渠道**：
- 🌐 官网：http://opc.soberli.com
- 📦 仓库：https://gitee.com/zx_allen_li/opc_skills.git
- 📧 作者：李屹镒（公众号：科技新潮。视频号：小李君与AI）

**文档**：
- [五阶段模型详解](stage-model.md)
- [Skill参考手册](skill-reference.md)
- [集成指南](integration-guide.md)
- [故障排查](troubleshooting.md)

---

### Q20：如何反馈问题或建议？

**方式1：提交Issue**
```
https://gitee.com/zx_allen_li/opc_skills/issues
```

**方式2：联系作者**
- 公众号：科技新潮
- 视频号：小李君与AI

---

**最后更新**：2026-06-11