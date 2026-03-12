#!/bin/bash

create_app() {

    APP_NAME=$1
    APP_PATH="apps/$APP_NAME"

    if [ -d "$APP_PATH" ]; then
        echo "Application already exists"
        log_error "App creation failed - already exists: $APP_NAME"
        return 1
    fi

    echo "Creating application structure..."

    mkdir -p $APP_PATH/{config,logs,secrets,tmp}
    mkdir -p $APP_PATH/releases/{current,archive}

    touch $APP_PATH/config/app.conf
    touch $APP_PATH/logs/app.log
    touch $APP_PATH/secrets/credentials.env

    echo $APP_NAME >> configs/apps.conf

    log_info "Application created: $APP_NAME"

    echo "Application $APP_NAME created successfully"
}

delete_app() {

    APP_NAME=$1
    APP_PATH="apps/$APP_NAME"

    if [ ! -d "$APP_PATH" ]; then
        echo "Application does not exist"
        return 1
    fi

    echo "Are you sure you want to delete application '$APP_NAME'? (yes/no)"
    read CONFIRM

    if [ "$CONFIRM" != "yes" ]; then
        echo "Deletion cancelled"
        return 0
    fi

    rm -rf "$APP_PATH"

    sed -i "/^$APP_NAME$/d" configs/apps.conf

    log_info "Application deleted: $APP_NAME"

    echo "Application $APP_NAME deleted successfully"

}
