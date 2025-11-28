# LLM Chat completion
docker run --rm --gpus all --shm-size 32g -v "e:\Blog\Natural Language Processing\llm-models:/llm/models" -p 8000:30000 --ipc=host lmsysorg/sglang:latest python3 -m sglang.launch_server --model-path /llm/models/Qwen3-4B-AWQ --context-length 4096 --host 0.0.0.0 --port 30000 --mem-fraction-static 0.875 --kv-cache-dtype fp8_e5m2 --download-dir /llm/models --schedule-conservativeness 0.1 --schedule-policy dfs-weight

# SGLang Benchmark
python3 -m sglang.bench_serving --backend vllm --base-url http://127.0.0.1:30000 --num-prompts 100