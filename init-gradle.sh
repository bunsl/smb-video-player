#!/bin/bash
# Android Studio 项目初始化脚本
# 在 Windows Git Bash / MSYS2 / Linux 环境中运行

set -e

echo "=== VoidPlayer Android 项目初始化 ==="
echo ""

# 检查必需工具
command -v java >/dev/null 2>&1 || { echo "错误: 未找到 Java。请先安装 JDK 17+" >&2; exit 1; }
command -v git >/dev/null 2>&1 || { echo "警告: 未找到 Git" >&2; }

# 设置变量
PROJECT_ROOT="$(cd "$(dirname "$0")" && pwd)"
GRADLE_WRAPPER_URL="https://raw.githubusercontent.com/gradle/gradle/v8.7.0/gradle/wrapper"

mkdir -p "$PROJECT_ROOT/gradle/wrapper"

echo "下载 Gradle Wrapper..."

# 创建 gradle-wrapper.properties
cat > "$PROJECT_ROOT/gradle/wrapper/gradle-wrapper.properties" << 'EOF'
distributionBase=GRADLE_USER_HOME
distributionPath=wrapper/dists
distributionUrl=https\://services.gradle.org/distributions/gradle-8.7-bin.zip
networkTimeout=10000
validateDistributionUrl=true
zipStoreBase=GRADLE_USER_HOME
zipStorePath=wrapper/dists
EOF

echo "Gradle wrapper 配置完成"
echo ""
echo "请在 Android Studio 中打开此项目，或运行:"
echo "  ./gradlew build"
echo ""
echo "Windows 环境请使用:"
echo "  gradlew.bat build"
