#!/bin/bash

echo "setting up the Python virtual environment using uv"
# if venv is activated, deactivate it
if [ -n "$VIRTUAL_ENV" ]; then
    deactivate
fi
rm -rf .venv
uv venv .venv --python 3.12
. .venv/bin/activate
uv pip install --upgrade --quiet pip wheel setuptools
uv pip install -e .