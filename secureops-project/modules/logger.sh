#!/bin/bash

LOG_FILE="/var/log/secureops.log"

log_info() {

    MESSAGE=$1
    TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

    echo "$TIMESTAMP [INFO] $MESSAGE" >> $LOG_FILE
}

log_error() {

    MESSAGE=$1
    TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

    echo "$TIMESTAMP [ERROR] $MESSAGE" >> $LOG_FILE
}
