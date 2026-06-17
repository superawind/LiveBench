cd /code/yehangcheng/LiveBench/livebench
# pip install anthropic
# pip install tenacity
export HF_ENDPOINT=https://hf-mirror.com
export LIVEBENCH_API_KEY="5d38d81e0738796f6ca2c7c88cd38c59"
export OPENAI_API_KEY="5d38d81e0738796f6ca2c7c88cd38c59"
# model_name='Qwen3-8B-rw-livebench-32B'
model_name='Qwen3-8B-sft-am-thinking-26w-epoch2'

# python gen_api_answer.py --bench-name live_bench/coding --model $model_name  --api-base "http://172.8.217.79:8032/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/math --model $model_name  --api-base "http://172.8.217.79:8032/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/language --model $model_name  --api-base "http://172.8.217.79:8032/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/reasoning --model $model_name  --api-base "http://172.8.217.79:8032/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/data_analysis --model $model_name  --api-base "http://172.8.217.79:8032/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/instruction_following --model $model_name  --api-base "http://172.8.217.79:8032/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume

# # python gen_api_answer.py --bench-name live_bench/coding --model $model_name  --api-base "http://172.8.181.59:8025/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# # python gen_api_answer.py --bench-name live_bench/math --model $model_name  --api-base "http://172.8.181.59:8025/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# # python gen_api_answer.py --bench-name live_bench/language --model $model_name  --api-base "http://172.8.181.59:8025/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# # python gen_api_answer.py --bench-name live_bench/reasoning --model $model_name  --api-base "http://172.8.181.59:8025/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# # python gen_api_answer.py --bench-name live_bench/data_analysis --model $model_name  --api-base "http://172.8.181.59:8025/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# # python gen_api_answer.py --bench-name live_bench/instruction_following --model $model_name  --api-base "http://172.8.181.59:8025/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume

# # # python gen_api_answer.py --bench-name live_bench/coding --model $model_name  --api-base "http://localhost:8023/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# # # python gen_api_answer.py --bench-name live_bench/math --model $model_name  --api-base "http://localhost:8023/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# # # python gen_api_answer.py --bench-name live_bench/language --model $model_name  --api-base "http://localhost:8023/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# # # python gen_api_answer.py --bench-name live_bench/reasoning --model $model_name  --api-base "http://localhost:8023/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# # # python gen_api_answer.py --bench-name live_bench/data_analysis --model $model_name  --api-base "http://localhost:8023/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# # # python gen_api_answer.py --bench-name live_bench/instruction_following --model $model_name  --api-base "http://localhost:8023/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume

# python gen_ground_truth_judgment.py --bench-name live_bench/coding --model $model_name
# python gen_ground_truth_judgment.py --bench-name live_bench/math --model $model_name
# python gen_ground_truth_judgment.py --bench-name live_bench/language --model $model_name
# python gen_ground_truth_judgment.py --bench-name live_bench/reasoning --model $model_name
# python gen_ground_truth_judgment.py --bench-name live_bench/data_analysis --model $model_name
# python gen_ground_truth_judgment.py --bench-name live_bench/instruction_following --model $model_name

# python show_livebench_result.py --bench-name live_bench/coding
# python show_livebench_result.py --bench-name live_bench/math
# python show_livebench_result.py --bench-name live_bench/language

# python gen_api_answer.py --bench-name live_bench --api-base "http://localhost:8000/v1" --parallel 25 --force-temperature 0.6.6 --retry-failures
# python gen_ground_truth_judgment.py --bench-name live_bench --model $model_name
python show_livebench_result.py --bench-name live_bench --model $model_name
#  --model $model_name
