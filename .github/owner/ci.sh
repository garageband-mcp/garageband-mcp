set -euo pipefail
npm ci --no-audit --no-fund
if [ "$(uname)" = Darwin ]; then
  test -x /opt/homebrew/bin/ffmpeg || brew install ffmpeg
  npm run check
else
  npm run build:ts
git ls-files -z -- '*.swift' | xargs -0 -r -n1 swiftc -frontend -parse
fi
