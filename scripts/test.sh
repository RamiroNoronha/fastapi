#!/usr/bin/env bash

set -e
set -x

export PYTHONPATH=./docs_src
if command -v coverage >/dev/null 2>&1; then
	coverage run -m pytest tests "$@"
else
	echo "warning: 'coverage' not found; running pytest directly. To enable coverage, run: pip install coverage"
	if command -v pytest >/dev/null 2>&1; then
		pytest tests "$@"
	else
		echo "error: 'pytest' not found. Install with: pip install pytest"
		exit 127
	fi
fi
