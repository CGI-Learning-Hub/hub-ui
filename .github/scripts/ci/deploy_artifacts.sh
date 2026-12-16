#!/bin/sh

set -eu

pnpm config set registry https://registry.npmjs.org/

echo "Reading branch $BRANCH_NAME"

if [ "$BRANCH_NAME" = "main" ]; then
    pnpm run publish
elif [ "$BRANCH_NAME" = "dev" ]; then
    pnpm run publish:dev
fi