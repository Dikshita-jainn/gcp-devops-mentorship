#!/usr/bin/env bash

first_function() {
    echo "Inside first function"
    return 0
    echo "This will not print"
}

first_function

echo "Script continues after return"

second_function() {
    echo "Inside second function"
    exit 1
}

second_function

echo "This will not print because of exit"
