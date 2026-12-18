#!/bin/bash

if [[ $1 == cron ]]; then
    cd app/server/cron || exit 1
    wrangler dev --env-file ../../../.env
else
    npm run build || exit 1
    adb kill-server
    adb start-server
    adb reverse tcp:8788 tcp:8788
    wrangler pages dev --cwd app/server ../client/dist
fi