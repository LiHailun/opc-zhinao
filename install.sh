#!/bin/bash

# OPC智脑 - 统一安装入口
# 作者：李屹镒（公众号：科技新潮。视频号：小李君与AI）
# 用法：bash install.sh [IDE类型] [目标项目路径]

set -e

# 颜色定义
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 获取脚本所在目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 显示帮助
show_help() {
    echo -e "${BLUE}OPC智脑 - 一键安装工具${NC}"
    echo ""
    echo "用法：bash install.sh [IDE类型] [目标项目路径]"
    echo ""
    echo "支持的IDE类型："
    echo "  codearts    码道IDE（完整功能，推荐）"
    echo "  cursor      Cursor IDE"
    echo "  vscode      VSCode + GitHub Copilot"
    echo "  prompt      通用Prompt（适用任何AI平台）"
    echo ""
    echo "示例："
    echo "  bash install.sh codearts /path/to/project"
    echo "  bash install.sh cursor ."
    echo "  bash install.sh prompt /path/to/project"
    echo ""
    echo "如果不指定IDE类型，会进入交互式选择。"
}

# 检查参数
if [ "$1" = "-h" ] || [ "$1" = "--help" ] || [ "$1" = "help" ]; then
    show_help
    exit 0
fi

# IDE类型和目标路径
IDE_TYPE="${1:-}"
TARGET_DIR="${2:-.}"

# 如果没有指定IDE类型，进入交互式选择
if [ -z "$IDE_TYPE" ]; then
    echo -e "${BLUE}========================================${NC}"
    echo -e "${BLUE}  OPC智脑 - 一键安装${NC}"
    echo -e "${BLUE}========================================${NC}"
    echo ""
    echo "请选择目标IDE："
    echo ""
    echo "  1) 码道IDE（完整功能，推荐）"
    echo "  2) Cursor IDE"
    echo "  3) VSCode + GitHub Copilot"
    echo "  4) 通用Prompt（适用任何AI平台）"
    echo ""
    read -p "请输入选项 [1-4]: " choice
    
    case $choice in
        1) IDE_TYPE="codearts" ;;
        2) IDE_TYPE="cursor" ;;
        3) IDE_TYPE="vscode" ;;
        4) IDE_TYPE="prompt" ;;
        *)
            echo -e "${YELLOW}无效选项，退出${NC}"
            exit 1
            ;;
    esac
    
    read -p "请输入目标项目路径（默认为当前目录）: " input_dir
    TARGET_DIR="${input_dir:-.}"
fi

# 执行对应的安装脚本
INSTALL_SCRIPT="$SCRIPT_DIR/install-$IDE_TYPE.sh"

if [ ! -f "$INSTALL_SCRIPT" ]; then
    echo -e "${YELLOW}错误：不支持的IDE类型 '$IDE_TYPE'${NC}"
    echo ""
    show_help
    exit 1
fi

echo ""
echo -e "${GREEN}正在为 $IDE_TYPE 安装OPC智脑...${NC}"
echo ""

bash "$INSTALL_SCRIPT" "$TARGET_DIR"