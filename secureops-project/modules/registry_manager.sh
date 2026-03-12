#!/bin/bash

list_apps() {

    REGISTRY_FILE="configs/apps.conf"

    echo "Registered Applications"
    echo "-----------------------"

    if [ ! -f "$REGISTRY_FILE" ]; then
        echo "No applications registered"
        return
    fi

    while read APP; do

        if [ -d "apps/$APP" ]; then
            echo "- $APP"
        else
            echo "- $APP (missing directory)"
        fi

    done < $REGISTRY_FILE

}
