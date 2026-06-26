# MLX-LM Workspace Memory Profile
This file serves as long-term memory/context for AI agents (like `pi`, Cursor, Copilot, etc.) interacting with this workspace.

---

## 📌 Project Overview
* **Name**: MLX-LM Local LLM Workspace
* **Purpose**: Run, benchmark, test, and manage lightweight large language models locally on Apple Silicon using Apple's MLX Framework (`mlx-lm`).
* **Main Environment**: Python virtual environment located in `./mlx_env` (run `source mlx_env/bin/activate` to use).

## 🛠 Active Configurations & Models
* **Default Active Model**: `mlx-community/Qwen3.5-4B-MLX-8bit`
  * *Reason*: Great quality-to-size ratio, natively optimized for MLX, quantized to 8-bit.
* **Server Port**: `8080` (OpenAI-compatible endpoints at `/v1/chat/completions`).

## 🧠 System Context & Tips for Agents
1. **Always use the Virtual Environment**: Avoid global pip installs. Use `./mlx_env/bin/python`, `./mlx_env/bin/pip`, or activate the environment via `source mlx_env/bin/activate` first.
2. **Model Management**:
   * Hugging Face cache is stored in `~/.cache/huggingface/hub/`.
   * Use `mlx_lm.manage --scan` to inspect downloaded MLX models.
3. **Common Executables** (available inside `mlx_env/bin/`):
   * `mlx_lm.server` - Starts the API server.
   * `mlx_lm.chat` - Interactive CLI chat.
   * `mlx_lm.generate` - Simple prompt-generation.
   * `mlx_lm.manage` - Manage caching and storage.
4. **Testing local endpoints**: Use `curl -X POST http://127.0.0.1:8080/v1/chat/completions` with JSON payload.
