#!/bin/bash -e

export UUID=$(cat /proc/sys/kernel/random/uuid)

target="$1"

data='{"id":"'$UUID'","from":"'$APP1_P1'","to":["'$target'"],"ttl":"120s","failure_strategy":{"retry":{"backoff_millisecs":1000,"max_tries":5}},"metadata":{"project":"my"},"body":"'$BODY_REQ'"}' 
curl -v -H "content-type: application/json" -H "$AUTH_HEADER" --data "$data" http://localhost:8081/v1/tasks
