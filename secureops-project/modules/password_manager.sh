#!/bin/bash

generate_password() {

    APP_NAME=$1
    SECRET_DIR="apps/$APP_NAME/secrets"
    SECRET_FILE="$SECRET_DIR/credentials.env"

    if [ ! -d "apps/$APP_NAME" ]; then
        echo "Application does not exist"
        log_error "Password generation failed - app not found: $APP_NAME"
        return 1
    fi

    PASSWORD=$(openssl rand -base64 16)

    echo "APP_PASSWORD=$PASSWORD" > $SECRET_FILE

    log_info "Password generated for app: $APP_NAME"

    echo "Password generated successfully"
}


rotate_password() {

    APP_NAME=$1
    SECRET_DIR="apps/$APP_NAME/secrets"
    SECRET_FILE="$SECRET_DIR/credentials.env"
    HISTORY_DIR="$SECRET_DIR/password_history"

    if [ ! -d "apps/$APP_NAME" ]; then
        echo "Application does not exist"
        log_error "Password rotation failed - app not found: $APP_NAME"
        return 1
    fi

    mkdir -p $HISTORY_DIR

    if [ -f "$SECRET_FILE" ]; then

        TIMESTAMP=$(date "+%Y%m%d_%H%M%S")

        mv $SECRET_FILE "$HISTORY_DIR/password_$TIMESTAMP"

        log_info "Old password archived for $APP_NAME"
    fi

    NEW_PASSWORD=$(openssl rand -base64 16)

    echo "APP_PASSWORD=$NEW_PASSWORD" > $SECRET_FILE

    log_info "Password rotated for app: $APP_NAME"

    echo "Password rotated successfully"
}
