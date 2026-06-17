cd /mnt/code/zhaoxudong03/evaluation/LiveBench/livebench
# pip install anthropic
# pip install tenacity
export HF_ENDPOINT=https://hf-mirror.com
export LIVEBENCH_API_KEY="5d38d81e0738796f6ca2c7c88cd38c59"
export OPENAI_API_KEY="5d38d81e0738796f6ca2c7c88cd38c59"
# model_name='Qwen3-8B-rw-livebench-32B'
# model_name='Qwen3-8B-chat-am-thinking-25w-no-think-5w-epoch1'
# model_name='am-thinking-25w-concat-rw-livebench-chat-epoch3'
# model_name='am-thinking-if-5w-geneby-32B-sft-8b-base'
# model_name='dpo_general_rw_livebench_after_sft'
# model_name='sft_general_0619_think'
# model_name='sft_general_0623_if_datas_think'
# model_name='sft_distill_r1_qwen3_8B_0709_AM_if_54k_by_32B_r1_template'
# model_name='base_purning_sft_26w'
# model_name='Qwen3-235B-A22B-2507-FP8'
# model_name='Qwen3_8B_Base_sft_rw_livebench_2507_125k_cat_if_188k_and_zh_110k'
# model_name='MindLink-32B-0801'
# model_name='chatling-turbo3-old'
# model_name='Qwen3_8B_Base_sft_filter_code_and_data_analysis_39w_epoch3'
# model_name='Qwen3_8B_Base_sft_filter_code_99w_epoch3'
model_name='Qwen3_8B_Base_sft_filter_code_sorted_myself_triple_377w'
# model_name='Qwen3_8B_Base_sft_filter_code_and_data_analysis_39w_concat_rw_code_26w'
# model_name='Qwen3_30B_A3B_Base_sft_total_over_8_to_10_168w_concat_rw_livebench_if_leetcode_zh_202w_epoch3'
# model_name='Qwen3-8b-base-sft-202w-cat-domain-70w-no-thinking'
# model_name='Qwen3-30b-a3b-base-sft-188k-if-compare-swift-v1'
# model_name='Qwen3-8b-base-sft-202w-after-domain-70w'
# model_name='Qwen3_30B_A3B_Base_sft_total_over_8_to_10_168w_concat_rw_livebench_if_leetcode_zh_202w_epoch3_v2'
# model_name='Qwen3_8b_base_sft_300w_gene_100w_domain_200w_v11_xurui'
# model_name='Qwen3_8B_Base_sft_total_over_8_to_10_168w_concat_if_leetcode_zh_198w_no_rw'
# model_name='if_eval_qwen3_4b_ins_del_try_step_800'
# model_name='qwen3_8b_base_full_sft_total_202w_concat_domain_150w_total_352w'
# model_name='qwen3_8b_base_full_sft_total_over_9_to_10_120w_step8500_no_thinking_v2'
# model_name='chatling_plus_0819_moe_standard'
# model_name='qwen3_8b_base_full_sft_total_over_9_to_10_120w_step11500'
# model_name='qwen3_8b_base_full_sft_total_over_9_to_10_120w'
# model_name='qwen3_8b_base_full_sft_total_over_9_to_10_120w_true'
model_name='Qwen3_8B_Base_Purne_sft_total_over_8_to_10_168w_concat_rw_livebench_if_leetcode_zh_202w'
model_name='total_general_datas_474w_test_47w'
model_name='Qwen3_4_Pruning_474w_BF16_true'
model_name='ministerial-3-v3'
model_name='Qwen3-30B-A3B-REAP-sft-188k-if'
model_name='Qwen3_30B_A3B_Base_sft_if_188k'
model_name='total_general_datas_474w_v2_shuffle'
model_name='Nanbeige4-3B-Thinking-2511'
model_name='Qwen3-4B-Instruct-2507-Prune'
model_name='DAPO_Code_step150-temperature-0'
model_name='DMT_first_stage_profess_knowledge_144w'
model_name='DMT_second_stage_general_knowledge_370w'
model_name='test-omni'

python gen_api_answer.py --bench-name live_bench/coding --model $model_name  --api-base "http://10.16.80.150:6037/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
python gen_api_answer.py --bench-name live_bench/math --model $model_name  --api-base "http://10.16.80.150:6037/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
python gen_api_answer.py --bench-name live_bench/language --model $model_name  --api-base "http://10.16.80.150:6037/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
python gen_api_answer.py --bench-name live_bench/reasoning --model $model_name  --api-base "http://10.16.80.150:6037/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
python gen_api_answer.py --bench-name live_bench/data_analysis --model $model_name  --api-base "http://10.16.80.150:6037/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
python gen_api_answer.py --bench-name live_bench/instruction_following --model $model_name  --api-base "http://10.16.80.150:6037/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume


# python gen_api_answer.py --bench-name live_bench/coding --model $model_name  --api-base "http://10.16.80.150:6037/v1" --parallel 25 --force-temperature 0.7 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/math --model $model_name  --api-base "http://10.16.80.150:6037/v1" --parallel 25 --force-temperature 0.7 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/language --model $model_name  --api-base "http://10.16.80.150:6037/v1" --parallel 25 --force-temperature 0.7 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/reasoning --model $model_name  --api-base "http://10.16.80.150:6037/v1" --parallel 25 --force-temperature 0.7 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/data_analysis --model $model_name  --api-base "http://10.16.80.150:6037/v1" --parallel 25 --force-temperature 0.7 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/instruction_following --model $model_name  --api-base "http://10.16.80.150:6037/v1" --parallel 25 --force-temperature 0.7 --retry-failures --resume

# python gen_api_answer.py --bench-name live_bench/coding --model $model_name  --api-base "http://172.8.181.59:8025/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/math --model $model_name  --api-base "http://172.8.181.59:8025/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/language --model $model_name  --api-base "http://172.8.181.59:8025/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/reasoning --model $model_name  --api-base "http://172.8.181.59:8025/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/data_analysis --model $model_name  --api-base "http://172.8.181.59:8025/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/instruction_following --model $model_name  --api-base "http://172.8.181.59:8025/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume

# # python gen_api_answer.py --bench-name live_bench/coding --model $model_name  --api-base "http://localhost:8023/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# # python gen_api_answer.py --bench-name live_bench/math --model $model_name  --api-base "http://localhost:8023/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# # python gen_api_answer.py --bench-name live_bench/language --model $model_name  --api-base "http://localhost:8023/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# # python gen_api_answer.py --bench-name live_bench/reasoning --model $model_name  --api-base "http://localhost:8023/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# # python gen_api_answer.py --bench-name live_bench/data_analysis --model $model_name  --api-base "http://localhost:8023/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# # python gen_api_answer.py --bench-name live_bench/instruction_following --model $model_name  --api-base "http://localhost:8023/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume

python gen_ground_truth_judgment.py --bench-name live_bench/coding --model $model_name
python gen_ground_truth_judgment.py --bench-name live_bench/math --model $model_name
python gen_ground_truth_judgment.py --bench-name live_bench/language --model $model_name
python gen_ground_truth_judgment.py --bench-name live_bench/reasoning --model $model_name
python gen_ground_truth_judgment.py --bench-name live_bench/data_analysis --model $model_name
python gen_ground_truth_judgment.py --bench-name live_bench/instruction_following --model $model_name

# python show_livebench_result.py --bench-name live_bench/coding
# python show_livebench_result.py --bench-name live_bench/math
# python show_livebench_result.py --bench-name live_bench/language

# python gen_api_answer.py --bench-name live_bench --api-base "http://localhost:8000/v1" --parallel 25 --force-temperature 0.6.6 --retry-failures
# python gen_ground_truth_judgment.py --bench-name live_bench --model $model_name
python show_livebench_result.py --bench-name live_bench --model $model_name
#  --model $model_name
