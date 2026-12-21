MODEL_1="Qwen30.6bDeterministic"
MODEL_2="qwen3:0.6b"
MODEL_3="qwen3:4b-instruct-2507-q4_K_M"

MODEL=${MODEL_3}

URL="http://host.docker.internal:11434"

ENDPOINT_API="api/generate"
ENDPOINT_CHAT="v1/chat/completions"
ENDPOINT="${ENDPOINT_CHAT}"

PROMPT_FILE="${1}"

sed "s|__MODEL__|${MODEL}|g" ${PROMPT_FILE} | curl "${URL}/${ENDPOINT}"  \
  -H "Content-Type: application/json" \
  -d @-  

echo "esito: $?"