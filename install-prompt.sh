#!/bin/bash

# OPC智脑 - 通用安装脚本（生成Prompt文件）
# 作者：李屹镒（公众号：科技新潮。视频号：小李君与AI）
# 用法：bash install-prompt.sh [目标项目路径]
# 说明：生成opc-zhinao-prompt.md文件，可用于任何AI平台

set -e

# 颜色定义
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 获取脚本所在目录
SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 目标项目路径
TARGET_DIR="${1:-.}"

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  OPC智脑 - 通用Prompt安装${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# 检查目标目录
if [ ! -d "$TARGET_DIR" ]; then
    echo -e "${YELLOW}目标目录不存在，正在创建：$TARGET_DIR${NC}"
    mkdir -p "$TARGET_DIR"
fi

cd "$TARGET_DIR"
TARGET_DIR="$(pwd)"

echo -e "${GREEN}✓ 源目录：$SOURCE_DIR${NC}"
echo -e "${GREEN}✓ 目标目录：$TARGET_DIR${NC}"
echo ""

# 生成opc-zhinao-prompt.md
echo -e "${BLUE}生成opc-zhinao-prompt.md...${NC}"

if [ -f "$SOURCE_DIR/src/prompts/system-persona.md" ]; then
    cat "$SOURCE_DIR/src/prompts/system-persona.md" > "$TARGET_DIR/opc-zhinao-prompt.md"
    echo "" >> "$TARGET_DIR/opc-zhinao-prompt.md"
    echo "---" >> "$TARGET_DIR/opc-zhinao-prompt.md"
    echo "" >> "$TARGET_DIR/opc-zhinao-prompt.md"
    
    if [ -f "$SOURCE_DIR/src/prompts/core-hub.md" ]; then
        cat "$SOURCE_DIR/src/prompts/core-hub.md" >> "$TARGET_DIR/opc-zhinao-prompt.md"
    fi
    
    echo -e "${GREEN}  ✓ opc-zhinao-prompt.md 已生成${NC}"
else
    echo -e "${YELLOW}  ⚠ prompts文件不存在，跳过${NC}"
fi

# 完成
echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  ✓ OPC智脑安装完成！${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${BLUE}已生成文件：${NC}"
echo "  └── opc-zhinao-prompt.md  # 通用Prompt文件"
echo ""
echo -e "${BLUE}使用方式：${NC}"
echo ""
echo "  **OpenAI / Claude / 文心一言 / 通义千问等：**"
echo "  1. 打开opc-zhinao-prompt.md"
echo "  2. 复制全部内容"
echo "  3. 粘贴到AI对话的System Prompt或开头"
echo ""
echo "  **Coze / Dify / FastGPT等：**"
echo "  1. 创建新的Bot/应用"
echo "  2. 将opc-zhinao-prompt.md内容作为System Prompt"
echo "  3. 配置触发关键词"
echo ""
echo "  **LangChain / AutoGPT等：**"
echo "  1. 读取opc-zhinao-prompt.md"
echo "  2. 作为SystemMessage或PromptTemplate"
echo ""

# 清理opc-skills目录
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  清理安装源文件${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

CURRENT_DIR="$(pwd)"

if [ -f "$SOURCE_DIR/install-prompt.sh" ]; then
    echo -e "${YELLOW}检测到opc-skills目录：$SOURCE_DIR${NC}"
    echo -e "${YELLOW}是否删除opc-skills目录以保持项目清爽？[y/N]: ${NC}"
    read -p "" confirm_delete
    
    if [ "$confirm_delete" = "y" ] || [ "$confirm_delete" = "Y" ]; then
        if [ "$SOURCE_DIR" != "$CURRENT_DIR" ]; then
            rm -rf "$SOURCE_DIR"
            echo -e "${GREEN}✓ opc-skills目录已删除${NC}"
        else
            echo -e "${YELLOW}⚠ 当前在opc-skills目录内，请手动删除${NC}"
        fi
    fi
fi