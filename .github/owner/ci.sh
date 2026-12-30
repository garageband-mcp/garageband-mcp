set -euo pipefail
npm ci --no-audit --no-fund
if [ "$(uname)" = Darwin ]; then
  npm run check
else
  npm run build:ts
git ls-files -z -- '*.swift' | xargs -0 -r -n1 swiftc -frontend -parse
fi
