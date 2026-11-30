#!/bin/sh
# 启动 OpenMontage 的 Remotion Studio（本机开发模式，端口 3333）
#
# 必须清掉两类环境变量，否则 npm / remotion 启动即失败：
#   1) 代理：本机 shell 里的 NO_PROXY 含 [::1]
#   2) provider 密钥：ANTHROPIC_AUTH_TOKEN 等会被上游当成不该出现的密钥
set -e
cd "$(dirname "$0")"
mkdir -p /tmp/openmontage-dsh

if [ ! -d remotion-composer ]; then
  echo "找不到 remotion-composer/。" >&2
  exit 1
fi

cd remotion-composer
if [ ! -d node_modules ]; then
  echo "首次：在 remotion-composer 安装依赖…" >&2
  env -u HTTP_PROXY -u HTTPS_PROXY -u http_proxy -u https_proxy \
     -u NO_PROXY -u no_proxy -u ALL_PROXY -u all_proxy -u NODE_USE_ENV_PROXY \
     -u ANTHROPIC_AUTH_TOKEN -u ANTHROPIC_API_KEY \
     -u CLAUDE_CODE_OAUTH_TOKEN \
     -u ARK_API_KEY -u XAI_API_KEY -u GEMINI_API_KEY -u VIDU_API_KEY \
     -u DASHSCOPE_API_KEY -u MINIMAX_API_KEY -u AGNES_API_KEY \
     -u OPENAI_API_KEY -u GOOGLE_APPLICATION_CREDENTIALS npm install
fi

exec env -u HTTP_PROXY -u HTTPS_PROXY -u http_proxy -u https_proxy \
     -u NO_PROXY -u no_proxy -u ALL_PROXY -u all_proxy -u NODE_USE_ENV_PROXY \
     -u ANTHROPIC_AUTH_TOKEN -u ANTHROPIC_API_KEY \
     -u CLAUDE_CODE_OAUTH_TOKEN \
     -u ARK_API_KEY -u XAI_API_KEY -u GEMINI_API_KEY -u VIDU_API_KEY \
     -u DASHSCOPE_API_KEY -u MINIMAX_API_KEY -u AGNES_API_KEY \
     -u OPENAI_API_KEY -u GOOGLE_APPLICATION_CREDENTIALS \
     npx remotion studio --port 3333 \
     >> /tmp/openmontage-dsh/studio.log 2>&1
