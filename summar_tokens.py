import os
import json

def calculate_average_total_output_tokens(root_folder, pattern, target_key):
    """
    统计指定文件夹及其子文件夹中所有符合特定名称模式的 JSON 文件中某个键的值，并计算平均值

    参数:
        root_folder (str): 要搜索的根文件夹路径
        pattern (str): 文件名模式，例如 "l1_max-ds-1.5b-120steps-2k.jsonl"
        target_key (str): 要统计的 JSON 键，例如 "total_output_tokens"

    返回:
        tuple: (平均值, 总文件数, 总记录数)
    """
    total_value = 0
    total_files = 0
    total_records = 0

    # 遍历根文件夹及其子文件夹
    total_counts = []
    for foldername, subfolders, filenames in os.walk(root_folder):
        for filename in filenames:
            # 检查文件名是否符合模式
            if pattern in filename:
                file_path = os.path.join(foldername, filename)
                # if not ('live_bench/language' in file_path or 'live_bench/math' in file_path):
                # if not ('live_bench/language' in file_path):
                # if not ('live_bench/reasoning' in file_path):
                #     continue
                # print(file_path)
                
                total_files += 1
                total_cases = 0
                over_length_cases = 0 # 超长 cases
                try:
                    # 打开并读取文件
                    with open(file_path, 'r', encoding='utf-8') as file:
                        for line in file:
                            total_cases += 1
                            try:
                                # 解析 JSON 对象
                                json_obj = json.loads(line.strip())
                                # 检查目标键是否存在
                                if target_key in json_obj:
                                    total_value += json_obj[target_key]
                                    total_records += 1
                                # 判断是否超长
                                if json_obj['choices'][0]['turns'] == ["zxd"]:
                                    over_length_cases += 1
                            except json.JSONDecodeError as e:
                                print(f"解析 JSON 错误在文件 {file_path}: {e}")
                    total_counts.append((over_length_cases, total_cases))
                except IOError as e:
                    print(f"读取文件 {file_path} 时出错: {e}")

                print('file_name',file_path, over_length_cases, total_cases)
    # 计算平均值
    if total_records > 0:
        average_value = total_value / total_records
    else:
        average_value = 0
    
    over_ = 0; total_  = 0
    for elem in total_counts:
        over_ += elem[0]
        total_ += elem[1]
    
    print(over_, total_)

    return average_value, total_files, total_records

# 设置根文件夹路径、文件名模式和目标键
root_folder = "/mnt/code/zhaoxudong03/evaluation/LiveBench/livebench/data/live_bench"
pattern = "Nanbeige4-3B-Thinking-2511.jsonl"
pattern = "Qwen3_4B_Instruct_2507_sft_457w_cat_nvidia_stage_2_r1_response_50w_step2748.jsonl"
pattern = "Qwen3_4B_Instruct_2507_Prune_457w_epoch3_9.jsonl"
pattern = "Nanbeige4_3b_Base_sft_457w_chat_template.jsonl"
pattern = "Nanbeige4-1-3B-v3.jsonl"
pattern = "Qwen3.5-27B-Thinking-final.jsonl"  # 9403.79
pattern = "Qwen3.5-27B-no-Thinking-final.jsonl"  # 2790.71
pattern = "Qwen3.5-397B-A17B-FP8-Thinking.jsonl" # 7186.05
pattern = "Qwen3.5-397B-A17B-FP8-no-Thinking.jsonl" # 1881.93
pattern = "Qwen3-235B-A22B-2507-FP8.jsonl"
pattern = "Qwen3.5-35B-A3B-Thinking.jsonl"  # 9862.02
pattern = "Qwen3.5-35B-A3B-no-Thinking.jsonl"  # 3277.08
pattern = "Qwen3.5-122b-a10b-no-Thinking.jsonl" # 2663.64
pattern = "Qwen3.5-122b-a10b-Thinking.jsonl"    # 9957.62
pattern = "Qwen3.5-9B-Thinking.jsonl"
# pattern = "Qwen3.5-4B-Thinking.jsonl" 
# pattern = "Qwen3.5-9B-no-Thinking.jsonl"
# pattern = "Qwen3.5-4B-no-Thinking.jsonl"
# pattern = "Qwen3_4_Pruning_474w_BF16_true.jsonl"
# pattern = 'Nanbeige4_3b_Base_sft_457w.jsonl'
# pattern = 'Nanbeige4_3b_Base_sft_457w_chat_template.jsonl'
# pattern = 'Qwen3_4_Pruning_474w_BF16_true.jsonl'
# pattern = 'Qwen3-8b.jsonl'
# pattern = 'Qwen3-14B.jsonl'
# pattern = 'Qwen3_4B_Instruct_2507_Prune_sft_47w.jsonl'
target_key = "total_output_tokens"

# 调用函数计算平均值
average, file_count, record_count = calculate_average_total_output_tokens(root_folder, pattern, target_key)

# 打印结果
print(f"统计完成:")
print(f"总文件数: {file_count}")
print(f"总记录数: {record_count}")
print(f"total_output_tokens 的平均值: {average:.2f}")
