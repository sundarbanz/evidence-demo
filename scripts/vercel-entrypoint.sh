#!/bin/sh
set -eu
cd /project

if [ -z "${MOTHERDUCK_TOKEN:-}" ]; then
  echo "ERROR: MOTHERDUCK_TOKEN is not set in this Vercel deployment." >&2
  echo "Add it under Settings → Environment Variables for Production, then Redeploy." >&2
  exit 1
fi

# Strip common paste mistakes: whitespace, CR, surrounding quotes
TOKEN=$(printf '%s' "$MOTHERDUCK_TOKEN" | tr -d '\r\n' | sed 's/^"//; s/"$//; s/^'\''//; s/'\''$//')

if [ "${#TOKEN}" -lt 40 ]; then
  echo "ERROR: MOTHERDUCK_TOKEN looks too short (${#TOKEN} chars). Re-paste the full eyJ... token." >&2
  exit 1
fi

case "$TOKEN" in
  eyJ*) ;;
  *)
    echo "ERROR: MOTHERDUCK_TOKEN should start with eyJ (got: $(printf '%s' "$TOKEN" | cut -c1-8)...)" >&2
    exit 1
    ;;
esac

# Keep ${VAR} form so Evidence does its own interpolation from the cleaned env.
export MOTHERDUCK_TOKEN="$TOKEN"
cat > connection.yaml <<'EOF'
type: motherduck
token: ${MOTHERDUCK_TOKEN}
database: ttc
EOF

echo "MotherDuck token ready (length ${#TOKEN}, starts $(printf '%s' "$TOKEN" | cut -c1-5)...)"

# Self-host requires basic auth unless explicitly disabled.
if [ -z "${EVIDENCE_BASIC_USER:-}" ] && [ -z "${EVIDENCE_AUTH_DISABLED:-}" ]; then
  export EVIDENCE_AUTH_DISABLED=true
  echo "EVIDENCE_AUTH_DISABLED=true (no basic auth env vars set)"
fi

# Smoke-test the warehouse before serving so logs show a clear auth failure.
if ! evidence query "SELECT 1 AS ok" >/tmp/md-smoke.json 2>/tmp/md-smoke.err; then
  echo "ERROR: MotherDuck connection failed:" >&2
  cat /tmp/md-smoke.err >&2
  exit 1
fi
echo "MotherDuck smoke test passed: $(cat /tmp/md-smoke.json)"

# Match the official evidencedev/serve CMD.
exec evidence serve --host 0.0.0.0 --no-open --port "${PORT:-3000}"
