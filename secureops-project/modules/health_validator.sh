#!/bin/bash

validate_app() {

    APP_NAME=$1
    APP_PATH="apps/$APP_NAME"

    if [ ! -d "$APP_PATH" ]; then
        echo "[FAIL] Application does not exist"
        log_error "Validation failed - app not found: $APP_NAME"
        return 1
    fi

    echo "Validating application: $APP_NAME"
    echo ""

    # Config check
    if [ -f "$APP_PATH/config/app.conf" ]; then
        echo "[PASS] Config exists"
    else
        echo "[FAIL] Config missing"
    fi

    # Logs check
    if [ -d "$APP_PATH/logs" ]; then
        echo "[PASS] Logs directory exists"
    else
        echo "[FAIL] Logs directory missing"
    fi

    # Secrets check
    if [ -f "$APP_PATH/secrets/credentials.env" ]; then
        echo "[PASS] Secrets exist"
    else
        echo "[FAIL] Secrets missing"
    fi

    # Deployment check
    if [ -L "$APP_PATH/releases/current" ]; then
        VERSION=$(readlink "$APP_PATH/releases/current")
        echo "[PASS] Deployment active ($VERSION)"
    else
        echo "[FAIL] No active deployment"
    fi

    # Log file check
    if [ -f "$APP_PATH/logs/app.log" ]; then
        echo "[PASS] Application log exists"
    else
        echo "[FAIL] Application log missing"
    fi

    log_info "Validation executed for $APP_NAME"

}
