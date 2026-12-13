#!/usr/bin/env bash
# OPT-IN live end-to-end tests against a real model (never run by CI).
#
#   bash tools/live_test.sh [powershell] [runs]
#
# Reads NEBIUS_API_KEY from .env.local in the repo root (gitignored, never printed or copied;
# only that one variable is loaded). An exported NEBIUS_API_KEY works too. This host runs its
# real LLM client, runtime and renderer against the model, checks the result and records the
# stream to <host>/samples/live/ (*.stream.json and *.oui). Costs a few model calls per run.
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
which="${1:-powershell}"
runs="${2:-1}"

if [ -z "${NEBIUS_API_KEY:-}" ] && [ -f "$ROOT/.env.local" ]; then
	NEBIUS_API_KEY="$(sed -n 's/^NEBIUS_API_KEY=//p' "$ROOT/.env.local" | head -n1 | tr -d '\r"'"'")"
	export NEBIUS_API_KEY
fi
if [ -z "${NEBIUS_API_KEY:-}" ]; then
	echo "SKIP live tests: no NEBIUS_API_KEY (put it in .env.local or export it)"
	exit 0
fi
# The presets pick NEBIUS_API_KEY themselves; make sure no other key shadows it.
unset OPENUI_API_KEY OPENUI_BASE_URL OPENUI_MODEL

status=0

for i in $(seq 1 "$runs"); do
	echo "######## live run $i/$runs"
	if [ "$which" = powershell ]; then
		script="$(cygpath -w "$ROOT/powershell/tests/Live-Wpf.ps1" 2>/dev/null || echo "$ROOT/powershell/tests/Live-Wpf.ps1")"
		echo "== powershell 5.1"
		powershell.exe -NoProfile -STA -ExecutionPolicy Bypass -File "$script" || status=1
		pwsh_exe="$(type -P pwsh 2>/dev/null || echo "/c/Users/$USERNAME/AppData/Local/Microsoft/WindowsApps/pwsh.exe")"
		if [ -x "$pwsh_exe" ]; then
			echo "== powershell 7"
			"$pwsh_exe" -NoProfile -STA -ExecutionPolicy Bypass -File "$script" || status=1
		fi
	fi
done
exit $status
