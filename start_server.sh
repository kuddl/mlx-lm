#!/usr/bin/env bash

# Determine the directory where this script resides
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

# Check if the virtual environment exists
if [ ! -d "$DIR/mlx_env" ]; then
    echo "Error: Virtual environment 'mlx_env' not found in $DIR."
    echo "Please set up the environment first by running the commands in the README."
    exit 1
fi

# Default model
MODEL="mlx-community/Qwen3.5-4B-MLX-8bit"

# Allow overriding model via command line argument
if [ ! -z "$1" ]; then
    MODEL="$1"
fi

echo "========================================================"
echo "Starting MLX-LM Server with model: $MODEL"
echo "API Endpoint: http://127.0.0.1:8080/v1/chat/completions"
echo "Press Ctrl+C to stop the server."
echo "========================================================"

# Run the server using the python environment directly
"$DIR/mlx_env/bin/mlx_lm.server" --model "$MODEL"
