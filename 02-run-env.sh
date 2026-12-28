#!/usr/bin/env bash

source "$(conda info --base)/etc/profile.d/conda.sh"

export ENV_NAME=$(awk '$1 == "name:" {print $2; exit}' environment.yml)

conda activate $ENV_NAME

# Startup file for the new shell; it removes itself once read
RC="$(mktemp)" || exit 1
cat > "$RC" <<RCFILE
rm -f "$RC"
[ -f ~/.bashrc ] && source ~/.bashrc
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate "$ENV_NAME"
RCFILE

export BASH_SILENCE_DEPRECATION_WARNING=1

bash --rcfile "$RC" -i