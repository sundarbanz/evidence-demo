#!/bin/sh
set -eu
cd /project

if [ -z "${MOTHERDUCK_TOKEN:-}" ]; then
  echo "ERROR: MOTHERDUCK_TOKEN is not set. Add it in Vercel → Settings → Environment Variables, then redeploy." >&2
  exit 1
fi

# Write a concrete connection.yaml so Evidence doesn't depend on ${VAR} expansion.
escaped=$(printf '%s' "$MOTHERDUCK_TOKEN" | sed 's/\\/\\\\/g; s/"/\\"/g')
cat > connection.yaml <<EOF
type: motherduck
token: "${escaped}"
database: ttc
EOF

echo "MotherDuck token loaded (length ${#MOTHERDUCK_TOKEN})"

# Vercel sets PORT; bind on all interfaces for the container runtime.
exec evidence serve --host 0.0.0.0 --port "${PORT:-3000}"
