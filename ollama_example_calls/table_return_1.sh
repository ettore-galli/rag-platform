MODEL_1="Qwen30.6bDeterministic"
MODEL_2="qwen3:0.6b"

MODEL=${MODEL_2}

curl http://host.docker.internal:11434/api/generate -d @- <<EOF
{
  "model": "${MODEL}",
  "prompt": "Genera una tabella con i numeri da 1 a 10, la loro radice quadrata e la loro radice cubica.",
  "stream": false,
  "format": {
    "type": "object",
    "properties": {
      "tabella": {
        "type": "array",
        "items": {
          "type": "object",
          "properties": {
            "numero": { "type": "integer" },
            "radice_quadrata": { "type": "number" },
            "radice_cubica": { "type": "number" }
          },
          "required": ["numero", "radice_quadrata", "radice_cubica"]
        }
      }
    },
    "required": ["tabella"]
  }
}
EOF
