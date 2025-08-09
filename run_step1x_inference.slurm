#!/bin/bash
#SBATCH --job-name=step1x-edit-inference
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --gres=gpu:h100:1
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --time=00:10:00
#SBATCH --partition=aisc
#SBATCH --account=aisc
#SBATCH --qos=aisc
#SBATCH --output=logs/step1x_inference_%j.out
#SBATCH --error=logs/step1x_inference_%j.err

# Create logs directory if it doesn't exist
mkdir -p logs

# Activate conda environment
source ~/miniconda3/etc/profile.d/conda.sh
conda activate step1x-edit

# Set environment variables
export CUDA_VISIBLE_DEVICES=0

# Change to project directory
cd /sc/home/thomas.chille/Step1X-Edit

# Start inference
echo "Starting Step1X-Edit inference..."
echo "Node: $(hostname)"
echo "GPU: 0"

python inference.py \
    --input_dir ./examples \
    --model_path /sc/home/thomas.chille/data/step1x-edit/ \
    --json_path ./examples/prompt_en.json \
    --output_dir ./output_en \
    --seed 1234 \
    --size_level 1024
