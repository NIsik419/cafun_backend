#!/bin/sh
set -e

echo "Running database migrations..."
node ./node_modules/typeorm/cli.js migration:run -d dist/db/data-source.js

echo "Starting CaFun backend..."
exec node dist/main.js
