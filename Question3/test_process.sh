#!/bin/bash
echo "Background process started at $(date)"
for i in {1..60}; do
    echo "Running iteration $i at $(date)"
    sleep 2
done
echo "Background process completed at $(date)"
