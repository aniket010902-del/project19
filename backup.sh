#!/bin/bash



# 1. Get current date and time

TIMESTAMP=$(date "+%Y-%m-%d_%H-%M-%S")

FILENAME="log-$TIMESTAMP.txt"



# 2. Create a dummy log file

echo "System Log Entry for $TIMESTAMP" > $FILENAME

echo "Backup performed successfully." >> $FILENAME



# 3. Upload to S3

# REPLACE WITH YOUR BUCKET NAME BELOW

aws s3 cp $FILENAME s3://aniket-backup-logs-101/



# 4. Remove local file to save space

rm $FILENAME
