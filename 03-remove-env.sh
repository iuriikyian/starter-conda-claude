#!/usr/bin/env bash

source "$(conda info --base)/etc/profile.d/conda.sh"

export ENV_NAME=$(awk '$1 == "name:" {print $2; exit}' environment.yml)
echo removing conda environment $ENV_NAME

conda env remove -n $ENV_NAME -y
