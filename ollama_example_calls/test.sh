curl http://localhost:11434/api/chat -d '{
  "model": "qwen3:4b-instruct-2507-q4_K_M",
  "options": {"num_ctx": 4096},
  "messages": [{"role": "user", "content": "Estrai beta, ic, vce0"}],
  "format": {
    "type": "object",
    "properties": {
      "beta": {"type": ["number", "null"]},
      "ic": {"type": ["number", "null"]},
      "vce0": {"type": ["number", "null"]}
    },
    "required": ["beta", "ic", "vce0"]
  },
  "stream": false
}'