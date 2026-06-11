<!-- @author 李屹镒（公众号：科技新潮。视频号：小李君与AI） @date 2026-06-11 -->

# OPC智脑 - 故障排查指南

> 本文档帮助用户诊断和解决使用OPC智脑过程中遇到的问题

---

## 目录

- [安装问题](#安装问题)
- [使用问题](#使用问题)
- [配置问题](#配置问题)
- [性能问题](#性能问题)
- [兼容性问题](#兼容性问题)

---

## 安装问题

### 问题1：权限不足

**症状**：
```
Error: Permission denied
安装失败：无法创建目录
```

**原因**：
- 当前用户没有写入权限
- 目标目录被保护

**解决方案**：

**方案1：使用sudo**
```bash
sudo bash install-prompt.sh /path/to/project
```

**方案2：修改目录权限**
```bash
chmod -R 755 /path/to/project
```

**方案3：切换到有权限的用户**
```bash
su - youruser
cd /path/to/project
bash install-prompt.sh .
```

---

### 问题2：路径不存在

**症状**：
```
Error: No such file or directory
目标路径不存在
```

**原因**：
- 目标路径错误
- 路径拼写错误
- 路径包含特殊字符

**解决方案**：

**方案1：先创建目录**
```bash
mkdir -p /path/to/your-project
bash install-prompt.sh /path/to/your-project
```

**方案2：使用绝对路径**
```bash
# 获取当前路径
pwd
# 输出：/Users/yourname/projects

# 使用绝对路径
bash install-prompt.sh /Users/yourname/projects/my-project
```

**方案3：使用相对路径**
```bash
cd /Users/yourname/projects
bash install-prompt.sh ./my-project
```

---

### 问题3：文件冲突

**症状**：
```
警告：AGENTS.md 已存在
是否覆盖？[y/N]
```

**原因**：
- 目标项目已存在相同文件
- 之前安装过OPC智脑

**解决方案**：

**方案1：覆盖安装**
```bash
# 输入 y 覆盖
y
```

**方案2：备份后安装**
```bash
# 备份现有文件（根据你的IDE选择对应目录）
mv AGENTS.md AGENTS.md.backup

# 码道IDE
mv .codeartsdoer .codeartsdoer.backup

# CodeBuddy
mv .codebuddy .codebuddy.backup

# 其他IDE
mv skills skills.backup

# 重新安装
bash install-prompt.sh .
```

**方案3：跳过冲突文件**
```bash
# 输入 n 跳过
n
# 安装脚本会跳过已存在的文件
```

---

### 问题4：网络问题

**症状**：
```
Error: Failed to download
网络连接失败
```

**原因**：
- 网络连接问题
- 仓库地址错误
- 防火墙阻止

**解决方案**：

**方案1：检查网络连接**
```bash
ping gitee.com
```

**方案2：使用镜像源**
```bash
# 使用Gitee镜像
git clone https://gitee.com/zx_allen_li/opc_skills.git
```

**方案3：手动下载**
```bash
# 浏览器下载ZIP包
# https://gitee.com/zx_allen_li/opc_skills/repository/archive/main.zip

# 解压后安装
unzip opc_skills-main.zip
cd opc_skills-main
bash install-prompt.sh /path/to/project
```

---

### 问题5：依赖缺失

**症状**：
```
Error: Command not found
bash: git: command not found
```

**原因**：
- 缺少必要工具（git、bash等）
- 环境变量配置错误

**解决方案**：

**方案1：安装缺失工具**
```bash
# macOS（使用Homebrew）
brew install git

# Ubuntu/Debian
sudo apt-get install git

# CentOS/RHEL
sudo yum install git
```

**方案2：检查环境变量**
```bash
# 检查git是否在PATH中
which git

# 如不在，添加到PATH
export PATH=$PATH:/usr/local/git/bin
```

---

## 使用问题

### 问题6：Skills无法触发

**症状**：
- 输入触发关键词，无响应
- IDE没有识别到Skills
- 诊断功能不可用

**排查步骤**：

**步骤1：检查安装是否成功**

根据你的IDE，检查对应文件：

```bash
# 通用检查
ls -la AGENTS.md

# 码道IDE
ls -la .codeartsdoer/agents/opc-zhinao.json
ls -la .codeartsdoer/skills/

# CodeBuddy
ls -la .codebuddy/skills-registry.json
ls -la .codebuddy/skills/

# Cursor/VSCode/其他IDE
ls -la skills/

# 应该看到文件列表
```

**步骤2：检查Skills数量**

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

**步骤3：检查触发关键词**

确认使用正确的触发关键词：
| Skill | 触发关键词 |
|-------|----------|
| Skill1 | 创业Idea、想法、点子、可行性、需求验证 |
| Skill2 | MVP、产品设计、功能裁剪、交付成本、首单 |
| Skill3 | 注册公司、个体户、合规、财税、经营范围 |
| Skill4 | 获客、种子用户、冷启动、定价、付费验证 |
| Skill5 | 规模化、增长引擎、自动化、品牌、复购 |

**步骤4：重启IDE**
```bash
# 完全退出IDE
# 重新打开IDE
# 再次尝试触发
```

**步骤5：检查IDE配置**

不同IDE的检查方式：
- **码道IDE**：检查.codeartsdoer/agents/目录
- **CodeBuddy**：检查.codebuddy/skills-registry.json
- **Cursor**：检查.cursorrules文件
- **VSCode**：检查.github/copilot-instructions.md

---

### 问题7：输出格式异常

**症状**：
- 输出内容格式混乱
- 缺少章节或内容
- Markdown渲染错误

**原因**：
- AGENTS.md文件损坏
- IDE渲染问题
- 编码问题

**解决方案**：

**方案1：重新安装**
```bash
# 备份现有配置（根据你的IDE选择对应目录）
# 码道IDE
mv .codeartsdoer .codeartsdoer.backup

# CodeBuddy
mv .codebuddy .codebuddy.backup

# 其他IDE
mv skills skills.backup

# 重新安装
bash install-prompt.sh .
```

**方案2：检查文件完整性**
```bash
# 检查AGENTS.md文件大小
ls -lh AGENTS.md
# 应该在50-100KB之间

# 检查文件编码
file AGENTS.md
# 应该显示：UTF-8 Unicode text
```

**方案3：手动修复**
```bash
# 重新下载AGENTS.md
curl -o AGENTS.md https://gitee.com/zx_allen_li/opc_skills/raw/main/AGENTS.md
```

---

### 问题8：阶段判定错误

**症状**：
- 阶段判定与实际情况不符
- 评分不准确
- 建议不合适

**原因**：
- 输入信息不足
- 信息不准确
- 信息模糊

**解决方案**：

**方案1：提供完整信息**

确保提供6项核心信息：
1. 行业赛道
2. 是否有创业Idea
3. 是否有成型产品
4. 是否注册OPC公司
5. 是否有付费种子用户
6. 个人背景与资源

**方案2：使用量化数据**

**✅ 正确示例**：
```
我有一个AI代码审查工具的想法。
已开发原型，给5个朋友试用过。
未注册公司，无付费用户。
我的背景：5年开发经验，有一些程序员朋友。
```

**❌ 错误示例**：
```
我有一个很好的想法，肯定能成功！
```

**方案3：重新诊断**
```
请重新诊断我的情况：
[提供完整信息]
```

---

### 问题9：响应速度慢

**症状**：
- 响应时间超过10秒
- 卡顿明显
- 超时错误

**原因**：
- 网络延迟
- IDE性能问题
- 文件过大

**解决方案**：

**方案1：检查网络**
```bash
ping api.openai.com
# 或其他AI服务API
```

**方案2：优化IDE性能**
- 关闭不必要的插件
- 增加IDE内存
- 清理缓存

**方案3：简化输入**
- 分步骤提问
- 避免一次性输入过多信息

---

## 配置问题

### 问题10：自定义Skills不生效

**症状**：
- 修改了SKILL.md，但无变化
- 新建Skills，但未识别
- 配置修改无效

**原因**：
- 未重启IDE
- 配置格式错误
- 文件权限问题

**解决方案**：

**方案1：重启IDE**
```bash
# 完全退出IDE
# 重新打开IDE
```

**方案2：检查配置格式**

SKILL.md格式示例：
```markdown
---
name: my-custom-skill
description: 自定义Skill说明
---

# Skill内容

## 使用方式
...
```

**方案3：检查文件权限**

根据你的IDE，检查对应路径：

```bash
# 码道IDE
chmod 644 .codeartsdoer/skills/my-skill/SKILL.md
chmod 755 .codeartsdoer/skills/my-skill/

# CodeBuddy
chmod 644 .codebuddy/skills/my-skill/SKILL.md
chmod 755 .codebuddy/skills/my-skill/

# Cursor/VSCode/其他IDE
chmod 644 skills/my-skill/SKILL.md
chmod 755 skills/my-skill/
```

---

### 问题11：触发关键词不生效

**症状**：
- 修改了触发关键词，但无变化
- 新增触发词无效

**原因**：
- 未修改正确的配置文件
- 格式错误
- 未重启IDE

**解决方案**：

**方案1：修改AGENTS.md**
```markdown
## 九、Skills 触发规则

| 触发关键词 | 调度Skill |
|-----------|----------|
| 创业Idea、想法、点子、新关键词 | Skill1-Idea可行性研判 |
```

**方案2：重启IDE**
```bash
# 修改后必须重启IDE
```

**方案3：验证修改**
```bash
# 检查AGENTS.md是否包含新关键词
grep "新关键词" AGENTS.md
```

---

### 问题12：路径配置错误

**症状**：
- Skills文件找不到
- 配置文件路径错误
- IDE无法识别

**原因**：
- 不同IDE的路径不同
- 路径配置错误

**解决方案**：

**检查正确的路径**：

| IDE | Skills路径 | 配置文件路径 |
|-----|----------|------------|
| 码道IDE | `.codeartsdoer/skills/` | `.codeartsdoer/agents/opc-zhinao.json` |
| CodeBuddy | `.codebuddy/skills/` | `.codebuddy/skills-registry.json` |
| Cursor | `skills/` | `.cursorrules` |
| VSCode | `skills/` | `.github/copilot-instructions.md` |
| 其他 | `skills/` | `AGENTS.md` |

**修正路径**：
```bash
# 示例：修正码道IDE路径
mv skills .codeartsdoer/skills
```

---

## 性能问题

### 问题13：内存占用过高

**症状**：
- IDE内存占用超过2GB
- 系统变慢
- 频繁GC

**原因**：
- Skills文件过多
- IDE缓存过大
- 同时加载过多Skills

**解决方案**：

**方案1：清理缓存**

根据你的IDE，清理对应缓存：

```bash
# 码道IDE
rm -rf .codeartsdoer/cache/

# CodeBuddy
rm -rf .codebuddy/cache/

# 其他IDE通常不需要清理缓存
```

**方案2：减少加载的Skills**

只保留需要的Skills（根据你的IDE选择对应路径）：

```bash
# 码道IDE
mv .codeartsdoer/skills .codeartsdoer/skills-backup
mkdir -p .codeartsdoer/skills
cp -r .codeartsdoer/skills-backup/skill1-idea-feasibility .codeartsdoer/skills/
cp -r .codeartsdoer/skills-backup/skill2-mvp-design .codeartsdoer/skills/

# CodeBuddy
mv .codebuddy/skills .codebuddy/skills-backup
mkdir -p .codebuddy/skills
cp -r .codebuddy/skills-backup/skill1-idea-feasibility .codebuddy/skills/
cp -r .codebuddy/skills-backup/skill2-mvp-design .codebuddy/skills/

# Cursor/VSCode/其他IDE
mv skills skills-backup
mkdir -p skills
cp -r skills-backup/skill1-idea-feasibility skills/
cp -r skills-backup/skill2-mvp-design skills/
```

**方案3：增加IDE内存**

修改IDE配置文件，增加内存限制。

---

### 问题14：响应内容过长

**症状**：
- 输出内容过长，难以阅读
- 包含过多细节
- 重点不突出

**原因**：
- 输入信息过多
- 触发了多个Skills

**解决方案**：

**方案1：简化输入**
```
请简洁回答：我的创业Idea是否可行？
```

**方案2：分步骤提问**
```
第一步：只评估需求可行性
第二步：只评估市场空间
第三步：只评估个人匹配度
```

**方案3：要求结构化输出**
```
请按以下格式输出：
1. 当前阶段
2. 评分
3. 关键发现
4. 下一步建议
```

---

## 兼容性问题

### 问题15：IDE版本不兼容

**症状**：
- Skills功能不可用
- 配置文件无法识别
- 功能异常

**原因**：
- IDE版本过旧
- 不支持Skills功能

**解决方案**：

**方案1：升级IDE**
- 升道IDE：升级到最新版本
- Cursor：升级到0.40+
- VSCode：升级到最新版本

**方案2：使用兼容模式**

如IDE不支持Skills，使用通用Prompt模式：
```bash
bash install-prompt.sh /path/to/project
# 使用opc-zhinao-prompt.md
```

**方案3：更换IDE**

推荐使用支持Skills的IDE：
- 码道IDE（完整支持）
- Cursor（部分支持）
- VSCode + Copilot（部分支持）

---

### 问题16：操作系统不兼容

**症状**：
- 脚本执行失败
- 路径格式错误
- 权限问题

**原因**：
- 脚本不支持当前系统
- 路径分隔符不同

**解决方案**：

**Windows系统**：
```bash
# 使用Git Bash执行
# 或使用WSL（Windows Subsystem for Linux）

# 安装Git Bash
# https://git-scm.com/download/win

# 执行脚本
bash install-prompt.sh /c/path/to/project
```

**macOS/Linux系统**：
```bash
# 直接执行
bash install-prompt.sh /path/to/project
```

---

### 问题17：编码问题

**症状**：
- 中文乱码
- 文件无法读取
- 特殊字符显示异常

**原因**：
- 文件编码不一致
- 系统编码设置错误

**解决方案**：

**方案1：检查文件编码**
```bash
file AGENTS.md
# 应该显示：UTF-8 Unicode text
```

**方案2：转换编码**
```bash
# 转换为UTF-8
iconv -f GBK -t UTF-8 AGENTS.md > AGENTS-utf8.md
mv AGENTS-utf8.md AGENTS.md
```

**方案3：设置系统编码**
```bash
# macOS/Linux
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# Windows（PowerShell）
$OutputEncoding = [System.Text.Encoding]::UTF8
```

---

## 快速诊断流程

### 流程图

```
遇到问题
    ↓
检查安装是否成功 → 否 → 重新安装
    ↓ 是
检查文件是否完整 → 否 → 修复文件
    ↓ 是
检查IDE是否识别 → 否 → 重启IDE
    ↓ 是
检查触发关键词 → 否 → 修正关键词
    ↓ 是
检查配置格式 → 否 → 修正配置
    ↓ 是
问题未解决 → 查看FAQ → 联系支持
```

### 快速检查命令

根据你的IDE，使用对应的检查命令：

```bash
# 一键检查（通用）
echo "=== OPC智脑诊断 ==="
echo "1. 检查AGENTS.md"
ls -lh AGENTS.md

echo "2. 检查文件编码"
file AGENTS.md

# 码道IDE
echo "3. 检查配置文件"
ls -la .codeartsdoer/agents/opc-zhinao.json
echo "4. 检查Skills数量"
ls -d .codeartsdoer/skills/*/ | wc -l
echo "5. 检查文件权限"
ls -la .codeartsdoer/skills/

# CodeBuddy
echo "3. 检查配置文件"
ls -la .codebuddy/skills-registry.json
echo "4. 检查Skills数量"
ls -d .codebuddy/skills/*/ | wc -l
echo "5. 检查文件权限"
ls -la .codebuddy/skills/

# Cursor/VSCode/其他IDE
echo "3. 检查Skills数量"
ls -d skills/*/ | wc -l
echo "4. 检查文件权限"
ls -la skills/

echo "=== 诊断完成 ==="
```

---

## 获取帮助

### 自助资源

1. **FAQ文档**：[docs/faq.md](faq.md)
2. **使用场景**：[docs/usage-scenarios.md](usage-scenarios.md)
3. **Skill参考**：[docs/skill-reference.md](skill-reference.md)
4. **集成指南**：[docs/integration-guide.md](integration-guide.md)

### 官方支持

- 🌐 官网：http://opc.soberli.com
- 📦 仓库：https://gitee.com/zx_allen_li/opc_skills.git
- 📧 作者：李屹镒（公众号：科技新潮。视频号：小李君与AI）

### 提交Issue

如问题仍未解决，请提交Issue：

**Issue模板**：
```markdown
## 问题描述
[描述遇到的问题]

## 环境信息
- 操作系统：[macOS/Windows/Linux]
- IDE：[码道IDE/Cursor/VSCode等]
- IDE版本：[版本号]
- OPC智脑版本：[版本号]

## 复现步骤
1. [步骤1]
2. [步骤2]
3. [步骤3]

## 期望结果
[描述期望的结果]

## 实际结果
[描述实际的结果]

## 截图/日志
[如有，请附上截图或日志]
```

**提交地址**：
```
https://gitee.com/zx_allen_li/opc_skills/issues
```

---

**最后更新**：2026-06-11