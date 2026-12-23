#!/usr/bin/bash

# Variable
stamp=$(date +%Y%m%d-%H%M%S) || exit 1

mkdir -p backups || exit 1

target="backups/snapshot-$stamp"

mkdir "$target" || exit 1

    if tar -czf "$target/files.tar.gz" data config; 
        then
            echo "Backup created: $target/files.tar.gz $(date)"
        else
            echo "Backup failed: $target" >&2
            exit 1
    fi