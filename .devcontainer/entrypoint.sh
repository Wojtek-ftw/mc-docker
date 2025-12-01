#!/bin/bash
set -e

JAVA_BIN="/server/jre/21.0.4+7-LTS/bin/java"

if [ ! -x "$JAVA_BIN" ]; then
    echo "ERROR: Java not found at $JAVA_BIN"
    exit 1
fi

echo "Starting Minecraft server with bundled JRE: $JAVA_BIN"
exec "$JAVA_BIN" $(cat user_jvm_args.txt) @libraries/net/neoforged/neoforge/21.1.172/unix_args.txt nogui
