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
# model_name='Qwen3_8B_Base_sft_filter_code_sorted_myself_triple_377w'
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
model_name='total_general_datas_474w_v2_shuffle_true'
model_name='NVIDIA-Nemotron-3-Nano-30B-A3B-BF16-Thinking'
model_name='Nanbeige4_3b_Base_sft_457w'
model_name='Nanbeige4_3b_Base_sft_457w_chat_template'
model_name='Qwen3_4B_Instruct_2507_Prune_sft_47w'
model_name='DAPO_Code_step100'
model_name='Qwen3_4B_Instruct_2507_Prune_457w_epoch2'
model_name='Qwen3_4B_Instruct_2507_Prune_457w_epoch3_9'
model_name='Nemotron-Cascade-8B-no-think'
model_name='Nemotron-Cascade-8B-SFT-no-think'
model_name='Nemotron-Cascade-8B-think'
model_name='DMT_second_stage_general_knowledge_370w_step2000'
model_name='Qwen3_4B_Instruct_2507_sft_457w_cat_nvidia_stage_2_r1_response_50w_step2748'
model_name='qwen3-4b-instruct-ours-RL-sgl-tool-agent-verify-n32-split-answer'
model_name='qwen3-4b-instruct-prune-457w-RL-math-step200'
model_name='Nanbeige4-1-3B-v3'
model_name='Qwen3.5-397B-A17B-FP8-Thinking'
model_name='Qwen3.5-397B-A17B-FP8-no-Thinking'
model_name='Qwen3.5-122b-a10b-no-Thinking'
model_name='Qwen3.5-122b-a10b-Thinking'
model_name='Qwen3.5-35B-A3B-Thinking'
model_name='Qwen3.5-35B-A3B-no-Thinking'
model_name='Qwen3.5-27B-no-Thinking-final'
model_name='Qwen3.5-27B-Thinking-final'
model_name='Qwen3.5-27B-Thinking-v1'
model_name='Qwen3.5-9B-no-Thinking'
model_name='Qwen3.5-9B-Thinking-v2'
model_name='Qwen3.5-4B-no-Thinking'
model_name='Qwen3.5-4B-Thinking-temperature-1'
model_name="Qwen3-Omni-0312" # 数据配比为 2:1:1
model_name="Qwen3.5-35B-A3B-single-checkpoint-32000-if-rl-ckpt500-hf-cat-vision-vlm-rl-406"
# model_name="plus_2025" # "LingGanVL-2026-01"
model_name="Qwen3_6_33000" # "LingGanVL-2026-01"
model_name="Qwen3_Instruct_2507_4B_RL_ReasoningGym_300steps"
model_name="Qwen35_4B_OPD_RL_MATH_200steps"
model_name="Qwen35_4B_OPD_By_Domain_300steps"
model_name="Qwen35_4B_OPD_By_Domain_1000steps"
model_name="Qwen35_4B_OPD_By_Domain_2000steps"


# python gen_api_answer.py --bench-name live_bench/coding --model $model_name  --api-base "http://10.159.0.45:8027/v1" --parallel 25 --force-temperature 1.0 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/math --model $model_name  --api-base "http://10.159.0.45:8027/v1" --parallel 25 --force-temperature 1.0 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/language --model $model_name  --api-base "http://10.159.0.45:8027/v1" --parallel 25 --force-temperature 1.0 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/reasoning --model $model_name  --api-base "http://10.159.0.45:8027/v1" --parallel 25 --force-temperature 1.0 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/data_analysis --model $model_name  --api-base "http://10.159.0.45:8027/v1" --parallel 25 --force-temperature 1.0 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/instruction_following --model $model_name  --api-base "http://10.159.0.45:8027/v1" --parallel 25 --force-temperature 1.0 --retry-failures --resume


# python gen_api_answer.py --bench-name live_bench/coding --model $model_name  --api-base "http://10.159.0.45:8027/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/math --model $model_name  --api-base "http://10.159.0.45:8027/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/language --model $model_name  --api-base "http://10.159.0.45:8027/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/reasoning --model $model_name  --api-base "http://10.159.0.45:8027/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/data_analysis --model $model_name  --api-base "http://10.159.0.45:8027/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume
# python gen_api_answer.py --bench-name live_bench/instruction_following --model $model_name  --api-base "http://10.159.0.45:8027/v1" --parallel 25 --force-temperature 0.6 --retry-failures --resume


python gen_api_answer.py --bench-name live_bench/coding --model $model_name  --api-base "http://202.90.21.77:35032/v1" --parallel 25 --force-temperature 0.7 --retry-failures --resume
python gen_api_answer.py --bench-name live_bench/math --model $model_name  --api-base "http://202.90.21.77:35032/v1" --parallel 25 --force-temperature 0.7 --retry-failures --resume
python gen_api_answer.py --bench-name live_bench/language --model $model_name  --api-base "http://202.90.21.77:35032/v1" --parallel 25 --force-temperature 0.7 --retry-failures --resume
python gen_api_answer.py --bench-name live_bench/reasoning --model $model_name  --api-base "http://202.90.21.77:35032/v1" --parallel 25 --force-temperature 0.7 --retry-failures --resume
python gen_api_answer.py --bench-name live_bench/data_analysis --model $model_name  --api-base "http://202.90.21.77:35032/v1" --parallel 25 --force-temperature 0.7 --retry-failures --resume
python gen_api_answer.py --bench-name live_bench/instruction_following --model $model_name  --api-base "http://202.90.21.77:35032/v1" --parallel 25 --force-temperature 0.7 --retry-failures --resume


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
