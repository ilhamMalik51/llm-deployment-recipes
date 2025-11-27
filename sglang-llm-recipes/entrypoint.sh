#!/usr/bin/env bash
set -euo pipefail

: "${MODEL_ID:?You must set MODEL_ID}"

exec python3 -m sglang.launch_server \
    --model-path "$MODEL_ID" \
    --host "${HOST:-::}" \
    --port "${PORT:-8000}" \
    ${DTYPE:+--dtype "$DTYPE"} \
    ${TP_SIZE:+--tensor-parallel-size "$TP_SIZE"} \
    ${PP_SIZE:+--pipeline-parallel-size "$PP_SIZE"} \
    ${GPU_MEM_UTIL:+--mem-fraction-static "$GPU_MEM_UTIL"} \
    ${QUANTIZATION:+--quantization "$QUANTIZATION"} \
    ${KV_CACHE_DTYPE:+--kv-cache-dtype "$KV_CACHE_DTYPE"} \
    ${DOWNLOAD_DIR:+--download-dir "$DOWNLOAD_DIR"} \
    ${TRUST_REMOTE_CODE:+--trust-remote-code} \
    ${CONTEXT_LENGTH:+--context-length "$CONTEXT_LENGTH"} \
    ${DOWNLOAD_DIR:+--download-dir "$DOWNLOAD_DIR"}