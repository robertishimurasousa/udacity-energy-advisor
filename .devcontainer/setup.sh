#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

venv="$HOME/.venvs/energy-advisor"
uv venv --python 3.11 --seed --allow-existing "$venv"
uv pip install --python "$venv/bin/python" 'setuptools>=84.1.0' -r requirements.txt
"$venv/bin/python" -m pip check
"$venv/bin/python" -m ipykernel install --user --name udacity-energy-advisor --display-name "EcoHome Energy Advisor (Python 3.11)"
