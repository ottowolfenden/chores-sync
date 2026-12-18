#!/bin/bash

if [[ $1 == cron ]]; then
    cd app/server/cron || exit 1
    wrangler deploy
else
    npm run build -- --deploy-mode || exit 1
    wrangler pages deploy --cwd app/server ../client/dist
fi