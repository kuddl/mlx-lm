# MLX-LM Server Guide & Work Log

A workspace guide for running and managing local large language models (LLMs) on Apple Silicon using `mlx-lm`.

---

## 🚀 Installation & Setup

Here is the step-by-step history of how the environment and packages were installed and configured:

```bash
# 1. Update/install python and pip via Homebrew if needed
brew install python

# 2. Create a Python virtual environment to keep packages isolated
python3 -m venv mlx_env

# 3. Activate the virtual environment
source mlx_env/bin/activate

# 4. Install mlx-lm safely inside the environment
pip install mlx-lm

# 5. Install huggingface_hub for managing and downloading models
pip install huggingface_hub

# 6. (Optional) Log in to Hugging Face if you need access to gated models
hf auth login
```

---

## 🏃 Run Commands & Usage

### Running the Server

Start an OpenAI-compatible HTTP server running a local model (e.g., `Qwen3.5-4B-MLX-8bit`).

You can easily launch the server using the provided startup script:

```bash
./start_server.sh
```

Or manually:

```bash
# Activate your environment
source mlx_env/bin/activate

# Start the MLX Http Server
mlx_lm.server --model mlx-community/Qwen3.5-4B-MLX-8bit
```

Other parameters you can pass to `mlx_lm.server`:

- `--host`: Host to bind (default: `127.0.0.1`)
- `--port`: Port for the HTTP server (default: `8080`)
- `--temp`: Sampling temperature (default: `0.0`)
- `--max-tokens`: Max tokens to generate (default: `512`)
- `--limit-gpus`: Limit visible Apple Silicon GPUs/Neural Engine

### Querying the Server

Once running, you can test it with `curl` using the standard OpenAI chat completions endpoint format:

```bash
curl -X POST http://127.0.0.1:8080/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "default_model",
    "messages": [
      {"role": "user", "content": "Hello!"}
    ]
  }'
```

---

## 🛠 Useful CLI Tools & Model Management

`mlx-lm` provides built-in utilities to manage your downloaded models and perform common tasks.

### 1. Listing & Scanning Downloaded Models

To scan your Hugging Face cache for downloaded MLX models:

```bash
mlx_lm.manage --scan
```

### 2. Deleting Cached Models

To free up disk space by deleting a specific model from your local cache:

```bash
mlx_lm.manage --delete --pattern "Qwen3.5-4B"
```

### 3. Other Commands in the Suite

With the environment activated, you have access to several helper scripts:

- **`mlx_lm.chat`**: Quickly chat with any model in your terminal.
  ```bash
  mlx_lm.chat --model mlx-community/Qwen3.5-4B-MLX-8bit
  ```
- **`mlx_lm.generate`**: Generate text from a prompt.
  ```bash
  mlx_lm.generate --model mlx-community/Qwen3.5-4B-MLX-8bit --prompt "Write a python function to merge lists."
  ```
- **`mlx_lm.convert`**: Convert Hugging Face PyTorch/Safetensors weights to MLX-compatible NPZ/Safetensors.
- **`mlx_lm.benchmark`**: Run performance benchmarks on a model.
