#!/bin/bash

deploy_app() {

    APP_NAME=$1
    VERSION=$2

    APP_PATH="apps/$APP_NAME"
    RELEASE_DIR="$APP_PATH/releases"
    VERSION_DIR="$RELEASE_DIR/$VERSION"

    if [ ! -d "$APP_PATH" ]; then
        echo "Application does not exist"
        log_error "Deployment failed - app not found: $APP_NAME"
        return 1
    fi

    if [ -z "$VERSION" ]; then
        echo "Version not provided"
        return 1
    fi

    echo "Deploying $APP_NAME version $VERSION"

    mkdir -p $VERSION_DIR

    # simulate deployment artifact
    echo "Application version $VERSION deployed at $(date)" > $VERSION_DIR/build.txt

    cd $RELEASE_DIR

    ln -sfn $VERSION current

    log_info "Deployment successful: $APP_NAME version $VERSION"

    echo "Deployment successful"
}
