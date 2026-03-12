#!/bin/bash

view_logs() {

    APP_NAME=$1
    MODE=$2
    LOG_FILE="apps/$APP_NAME/logs/app.log"

    if [ ! -f "$LOG_FILE" ]; then
        echo "Log file not found for application: $APP_NAME"
        return 1
    fi

    if [ "$MODE" == "tail" ]; then
        echo "Streaming live logs for $APP_NAME (Press CTRL+C to stop)"
        tail -f "$LOG_FILE"

    elif [ "$MODE" == "errors" ]; then
        echo "Showing error logs for $APP_NAME"
        grep -i "ERROR" "$LOG_FILE"

    else
        echo "Showing logs for $APP_NAME"
        cat "$LOG_FILE"
    fi

}



simulate_traffic() {

    APP_NAME=$1
    LOG_FILE="apps/$APP_NAME/logs/app.log"

    if [ ! -f "$LOG_FILE" ]; then
        echo "Log file not found for application: $APP_NAME"
        return 1
    fi

    echo "Simulating application traffic..."

    EVENTS=(
        "INFO Application started"
        "INFO Request received"
        "INFO Processing request"
        "INFO Database query executed"
        "ERROR Database timeout"
        "INFO Retry successful"
        "INFO Payment processed"
        "INFO Response sent to client"
    )

    for EVENT in "${EVENTS[@]}"
    do
        TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
        echo "$TIMESTAMP $EVENT" >> "$LOG_FILE"
        sleep 1
    done

    echo "Traffic simulation completed"

}
