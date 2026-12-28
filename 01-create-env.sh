#!/usr/bin/env bash

export CLAUDE_CODE_VERSION=2.1.346
export ENV_NAME=$(awk '$1 == "name:" {print $2; exit}' environment.yml)

echo creating conda env: $ENV_NAME

# Configure conda
source "$(conda info --base)/etc/profile.d/conda.sh"

# Create the environment if missing, then activate it
if ! conda env list | awk '{print $1}' |  grep -qF "$ENV_NAME"; then
  conda env create -f environment.yml || return 1
fi

conda activate $ENV_NAME
# Install Claude CLI if it is missing
if [[ ! -x "$CONDA_PREFIX/bin/claude" ]]; then
  npm install -g --prefix $CONDA_PREFIX @anthropic-ai/claude-code@${CLAUDE_CODE_VERSION}
fi
