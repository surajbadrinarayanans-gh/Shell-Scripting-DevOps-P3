#!/bin/bash

validate_app_name() {

    APP_NAME=$1

    # Regex rule
    if [[ ! "$APP_NAME" =~ ^[a-z][a-z0-9-]{2,20}$ ]]; then
        echo "Invalid application name"
        echo "Rules:"
        echo "- must start with a letter"
        echo "- lowercase letters only"
        echo "- numbers allowed"
        echo "- hyphen allowed"
        echo "- length 3-20 characters"
        return 1
    fi

    return 0
}
