#!/bin/bash

# Submit the SLURM job and capture the job ID
echo "Submitting SLURM job..."
JOB_OUTPUT=$(sbatch run_step1x_inference.slurm)

# Parse job ID from sbatch output (format: "Submitted batch job 123456")
JOB_ID=$(echo "$JOB_OUTPUT" | grep -o '[0-9]\+')

if [ -z "$JOB_ID" ]; then
    echo "Error: Could not parse job ID from: $JOB_OUTPUT"
    exit 1
fi

echo "Job submitted with ID: $JOB_ID"

# Create log files immediately
LOG_DIR="logs"
OUT_LOG="${LOG_DIR}/step1x_inference_${JOB_ID}.out"
ERR_LOG="${LOG_DIR}/step1x_inference_${JOB_ID}.err"

mkdir -p "$LOG_DIR"
touch "$OUT_LOG"
touch "$ERR_LOG"

echo "Created log files:"
echo "  Output: $OUT_LOG"
echo "  Error:  $ERR_LOG"
echo ""
echo "Starting to tail output log (Ctrl+C to stop)..."
echo "----------------------------------------"

# Tail both output and error logs with colored output
{
    tail -f "$OUT_LOG" &
    tail -f "$ERR_LOG" | while IFS= read -r line; do
        printf '\e[31m%s\e[0m\n' "$line"
    done &
    wait
}
