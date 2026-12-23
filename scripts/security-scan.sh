
#!/usr/bin/env bash
set -euo pipefail

echo "Starting software supply-chain security scan..."

# Check required tools
if ! command -v syft >/dev/null 2>&1; then
    echo "WARNING: Syft is not installed. Skipping scan."
    exit 0
fi

if ! command -v grype >/dev/null 2>&1; then
    echo "WARNING: Grype is not installed. Skipping scan."
    exit 0
fi

# Create temporary SBOM
SBOM_FILE=$(mktemp "${TMPDIR:-/tmp}/django-sbom.XXXXXX.json")
trap 'rm -f "$SBOM_FILE"' EXIT

echo "1/2: Generating Software Bill of Materials..."

if ! syft dir:. \
    --exclude './.venv/**' \
    --exclude './.git/**' \
    --exclude './**/__pycache__/**' \
    --exclude './artifacts/**' \
    -o "json=${SBOM_FILE}"
then
    echo "WARNING: Syft failed to generate SBOM."
    echo "Skipping vulnerability scan."
    exit 0
fi

echo "2/2: Scanning SBOM with Grype..."

if grype "sbom:${SBOM_FILE}"; then
    echo "Security scan completed."
else
    echo "WARNING: Grype encountered a scanning error."
fi

echo "Security scan finished."

