#!/bin/bash

LOG_FILE="logs/pipeline.log"
DATA_FILE="data/data.csv"
echo "----- $(date) -----" >> $LOG_FILE
if ! command -v curl &> /dev/null
then
    echo "[ERROR] curl not installed" >> $LOG_FILE
    exit 1
fi
if [ ! -d "venv" ]; then
    python3 -m venv venv
fi
source venv/bin/activate
pip install pandas >> $LOG_FILE 2>&1
URL="https://people.sc.fsu.edu/~jburkardt/data/csv/airtravel.csv"
if ! curl -o $DATA_FILE $URL
then
    echo "[ERROR] Download failed" >> $LOG_FILE
    exit 1
fi
python3 scripts/process.py >> $LOG_FILE 2>&1

echo "[SUCCESS] Pipeline completed" >> $LOG_FILE
