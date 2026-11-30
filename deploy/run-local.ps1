# Run Hassouna Green on this computer only.
#
#   .\deploy\run-local.ps1
#
# The app listens on 127.0.0.1, so only this machine can reach it: not the
# phone on the same Wi-Fi, not the rest of the network, not the internet.
# No tunnel is started. Ctrl+C stops the app.
$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$python = Join-Path $root ".venv\Scripts\python.exe"
if (-not (Test-Path $python)) {
	throw "No virtual environment found. Run: python -m venv .venv  and then install the requirements."
}

Write-Host "Starting Hassouna Green for this computer only..." -ForegroundColor Cyan
Write-Host "Open http://127.0.0.1:8501 in your browser." -ForegroundColor Green
Write-Host ""

& $python -m streamlit run 22_updated.py `
	--server.address 127.0.0.1 --server.port 8501 --server.headless true
